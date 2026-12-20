import 'dart:async';
import 'dart:convert';

import 'package:webview_windows/webview_windows.dart' as ww;
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../../domain/entities/navigation_state/navigation_state.dart';
import '../../../domain/entities/context_menu_entry/context_menu_entry.dart';
import '../../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../../domain/entities/dropped_file/dropped_file.dart';
import '../../../domain/entities/embedded_view_size/embedded_view_size.dart';
import '../../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/entities/trace_event/trace_event.dart';
import '../../../domain/entities/user_script/user_script.dart';
import '../../../domain/entities/web_notification/web_notification.dart';
import '../../../domain/entities/web_view_event/web_view_event.dart';
import '../base_href.dart';
import '../webview_content_host.dart';
import 'webview2_scripts.dart';

/// What the WebView2 host serves.
///
/// Every declared operation is implemented below; an operation the wrapper
/// cannot serve is absent and the adapter answers `webview.unsupported`.
PlatformCapabilities windowsWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'windows',
      supportedOperations: const [
        'createView',
        'disposeView',
        'readNavigationState',
        'loadRequest',
        'reload',
        'stopLoading',
        'goBack',
        'goForward',
        'evaluateJavaScript',
        'writeStorage',
        'readStorage',
        'clearStorage',
        'clearCookies',
        'openBrowser',
        'closeBrowser',
        'applySettings',
        'addUserScript',
        'removeUserScript',
        'sendBridgeMessage',
        'goToHistoryEntry',
        'readWebHistory',
        'readPageInfo',
      ],
      supportsEmbedded: true,
      supportsHeadless: false,
      supportsBrowser: true,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: false,
      supportsFileAccess: false,
      notes:
          'Cookie reads and writes are not exposed by the WebView2 wrapper; '
          'only clearing is. History is recorded from the navigation stream, '
          'so repeated URLs resolve to the nearest entry. Page progress is '
          'derived (1 loaded, 0 loading). Storage is served through script '
          'evaluation.',
    );

/// The real WebView2-backed [WebViewContentHost] for Windows.
///
/// It owns one `webview_windows` controller per view and translates that
/// package's streams into typed events. Anything the package cannot do is a
/// typed unsupported failure, never a silent no-op.
final class WebviewWindowsContentHost implements WebViewContentHost {
  WebviewWindowsContentHost();

  final Map<String, _WindowsView> _views = <String, _WindowsView>{};
  int _nextId = 0;

  @override
  PlatformCapabilities get capabilities => windowsWebViewCapabilities();

  /// The controller rendering [webViewId], for the platform-view surface.
  ///
  /// The surface is a plain widget function that only receives a handle, so
  /// the live controllers are reachable here by id.
  static ww.WebviewController? controllerFor(String webViewId) =>
      _liveControllers[webViewId];

  static final Map<String, ww.WebviewController> _liveControllers =
      <String, ww.WebviewController>{};

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
    String profileId = 'default',
  }) async {
    try {
      // WebView2 is a system component on Windows: a missing runtime would
      // otherwise surface as an opaque platform exception (FR-004).
      final runtimeVersion = await ww.WebviewController.getWebViewVersion();
      if (runtimeVersion == null) {
        return Result.err(
          AppFailure.unexpected(
            message:
                'The WebView2 Runtime is not installed. Install the Evergreen '
                'WebView2 Runtime from '
                'https://developer.microsoft.com/microsoft-edge/webview2/ '
                'and retry.',
            code: 'webview.unsupported',
          ),
        );
      }
      final controller = ww.WebviewController();
      await controller.initialize();
      final id = 'windows-${_nextId++}';
      final view = _WindowsView(controller);
      _views[id] = view;
      _liveControllers[id] = controller;
      _listen(view, id);
      await controller.loadUrl(initialUrl);
      _emit(view, Created.fromTrusted(webViewId: id));
      return Result.ok(id);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  void _listen(_WindowsView view, String id) {
    final controller = view.controller;
    view.subscriptions
      ..add(
        controller.url.listen((url) {
          final uri = Uri.tryParse(url);
          view.url = uri;
          view.record(uri, view.title);
          _emit(
            view,
            LoadStarted.fromTrusted(webViewId: id, url: uri ?? Uri()),
          );
        }),
      )
      ..add(
        controller.title.listen((title) {
          view.title = title;
          view.updateCurrentTitle(title);
        }),
      )
      ..add(
        controller.loadingState.listen((state) {
          view.isLoading = state == ww.LoadingState.loading;
          if (state == ww.LoadingState.navigationCompleted) {
            _emit(
              view,
              LoadStopped.fromTrusted(
                webViewId: id,
                url: view.url,
                title: view.title,
              ),
            );
          }
        }),
      )
      ..add(
        controller.historyChanged.listen((history) {
          view.canGoBack = history.canGoBack;
          view.canGoForward = history.canGoForward;
        }),
      )
      ..add(
        controller.onLoadError.listen((error) {
          _emit(
            view,
            LoadFailed.fromTrusted(
              webViewId: id,
              code: error.name,
              message: error.name,
              isMainFrame: true,
            ),
          );
        }),
      );
  }

  void _emit(_WindowsView view, WebViewEvent event) {
    if (!view.events.isClosed) view.events.add(event);
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    final view = _views.remove(webViewId);
    if (view == null) return Result.ok(null);
    _liveControllers.remove(webViewId);
    await view.dispose();
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> navigate(
    String webViewId,
    Uri uri, {
    String method = 'GET',
    Map<String, String> headers = const <String, String>{},
    String? body,
  }) {
    if (!_views.containsKey(webViewId)) {
      return Future.value(Result.err(_gone()));
    }
    if (method.toUpperCase() != 'GET' ||
        headers.isNotEmpty ||
        (body != null && body.isNotEmpty)) {
      return Future.value(
        Result<void, AppFailure>.err(_unsupported('navigate')),
      );
    }
    return _run(webViewId, (view) => view.controller.loadUrl(uri.toString()));
  }

  @override
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  }) => _run(
    webViewId,
    (view) => view.controller.loadStringContent(
      baseUri == null ? html : '${baseHrefTag(baseUri)}$html',
    ),
  );

  @override
  Future<Result<void, AppFailure>> reload(String webViewId) =>
      _run(webViewId, (view) => view.controller.reload());

  @override
  Future<Result<void, AppFailure>> stop(String webViewId) =>
      _run(webViewId, (view) => view.controller.stop());

  @override
  Future<Result<void, AppFailure>> goBack(String webViewId) =>
      _run(webViewId, (view) => view.controller.goBack());

  @override
  Future<Result<void, AppFailure>> goForward(String webViewId) =>
      _run(webViewId, (view) => view.controller.goForward());

  @override
  Future<Result<Object?, AppFailure>> evaluateJavaScript(
    String webViewId,
    String script,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      return Result.ok(await view.controller.executeScript(script));
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<void, AppFailure>> setCookie(
    String webViewId,
    Map<String, Object?> cookie,
  ) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('setCookie'));
  }

  @override
  Future<Result<Object?, AppFailure>> readCookies(
    String webViewId,
    Uri url,
  ) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('readCookies'));
  }

  @override
  Future<Result<void, AppFailure>> deleteCookie(
    String webViewId,
    String name,
    String? domain,
    String? path,
  ) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('deleteCookie'));
  }

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) =>
      _run(webViewId, (view) => view.controller.clearCookies());

  @override
  Future<Result<void, AppFailure>> writeStorage(
    String webViewId,
    String area,
    Map<String, String> entries,
  ) => _run(webViewId, (view) {
    final store = _store(area);
    final script = entries.entries
        .map(
          (entry) =>
              '$store.setItem(${jsonEncode(entry.key)}, ${jsonEncode(entry.value)});',
        )
        .join();
    return view.controller.executeScript(script);
  });

  @override
  Future<Result<Object?, AppFailure>> readStorage(
    String webViewId,
    String area,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final store = _store(area);
      final raw = await view.controller.executeScript(
        'JSON.stringify(Object.fromEntries('
        'Object.keys($store).map((k) => [k, $store.getItem(k)])));',
      );
      if (raw is String && raw.isNotEmpty) {
        return Result.ok(jsonDecode(raw));
      }
      return Result.ok(const <String, String>{});
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<void, AppFailure>> clearStorage(
    String webViewId,
    String area,
  ) => _run(
    webViewId,
    (view) => view.controller.executeScript('${_store(area)}.clear();'),
  );

  @override
  Future<Result<Object?, AppFailure>> listStorageOrigins(
    String webViewId,
    String? area,
  ) async => Result.err(_unsupported('listStorageOrigins'));

  @override
  Future<Result<Object?, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) async => Result.err(_unsupported('readOriginStorage'));

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin,
    String? area,
  ) async => Result.err(_unsupported('deleteOriginStorage'));

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) async =>
      Result.err(_unsupported('deleteAllStorage'));

  @override
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final settings = (jsonDecode(changedSettingsJson) as Map)
          .cast<String, Object?>();
      final userAgent = settings['userAgent'];
      if (userAgent is String) await view.controller.setUserAgent(userAgent);
      return Result.ok(null);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final scriptId = await view.controller
          .addScriptToExecuteOnDocumentCreated(script.source);
      if (scriptId != null) view.scripts[script.id] = scriptId;
      return Result.ok(null);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    final nativeId = view.scripts.remove(scriptId);
    if (nativeId == null) return Result.ok(null);
    try {
      await view.controller.removeScriptToExecuteOnDocumentCreated(nativeId);
      return Result.ok(null);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      await view.controller.executeScript(
        'window.dispatchEvent(new CustomEvent("zuraffaWebview.message", '
        '{detail: {handler: ${jsonEncode(handler)}, '
        'payloadJson: ${jsonEncode(payloadJson)}}}));',
      );
      return Result.ok(null);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<String, AppFailure>> createMessageChannel(
    String webViewId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('createMessageChannel'));
  }

  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('postWebMessage'));
  }

  @override
  Future<Result<void, AppFailure>> closeMessageChannel(
    String webViewId,
    String channelId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('closeMessageChannel'));
  }

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    String webViewId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.ok(
      NavigationState.fromTrusted(
        url: view.url,
        title: view.title.isEmpty ? null : view.title,
        isLoading: view.isLoading,
        progress: view.isLoading ? 0 : 1,
        canGoBack: view.canGoBack,
        canGoForward: view.canGoForward,
      ),
    );
  }

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) async => Result.err(_unsupported('setPullToRefresh'));

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) async => Result.err(_unsupported('takeDroppedFiles'));

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<ContextMenuEntry> entries,
  ) async => Result.err(_unsupported('setContextMenuEntries'));

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  ) async => Result.err(_unsupported('reportViewSize'));

  @override
  Future<Result<void, AppFailure>> insertText(
    String webViewId,
    String text,
  ) async => Result.err(_unsupported('insertText'));

  @override
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  ) async => Result.err(_unsupported('printPage'));

  @override
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  ) async => Result.err(_unsupported('createPdf'));

  @override
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  }) async => Result.err(_unsupported('captureScreenshot'));

  @override
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId) async =>
      Result.err(_unsupported('saveWebArchive'));

  @override
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  ) async => Result.err(_unsupported('openWebArchive'));

  @override
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  ) async => Result.err(_unsupported('findInPage'));

  @override
  Future<Result<Object?, AppFailure>> findNext(String webViewId) async =>
      Result.err(_unsupported('findNext'));

  @override
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId) async =>
      Result.err(_unsupported('findPrevious'));

  @override
  Future<Result<Object?, AppFailure>> clearFind(String webViewId) async =>
      Result.err(_unsupported('clearFind'));

  @override
  Future<Result<Object?, AppFailure>> stopMediaCapture(
    String webViewId,
  ) async => Result.err(_unsupported('stopMediaCapture'));

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _views[webViewId]?.events.stream ?? const Stream<WebViewEvent>.empty();

  Future<Result<void, AppFailure>> _run(
    String webViewId,
    Future<void> Function(_WindowsView view) operation,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      await operation(view);
      return Result.ok(null);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  static String _store(String area) =>
      area == 'session' ? 'sessionStorage' : 'localStorage';

  static AppFailure _gone() =>
      AppFailure.notFound(message: 'Unknown WebView', code: 'webview.disposed');

  @override
  Future<Result<void, AppFailure>> goToHistoryEntry(
    String webViewId,
    int index,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    final delta = historyDelta(
      currentIndex: view.historyIndex,
      target: index,
      length: view.history.length,
    );
    if (delta == null) {
      return Result.err(
        AppFailure.unexpected(
          message: 'History index $index is out of range',
          code: 'webview.invalidRequest',
        ),
      );
    }
    // history.go(0) reloads the page per the HTML spec, so selecting the
    // current entry must do nothing.
    if (delta == 0) return Result.ok(null);
    try {
      await view.controller.executeScript('history.go($delta)');
      return Result.ok(null);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.ok(<String, Object?>{
      'currentIndex': view.historyIndex,
      'entries': [
        for (var index = 0; index < view.history.length; index++)
          <String, Object?>{
            'index': index,
            'url': view.history[index].url?.toString(),
            'title': view.history[index].title,
            'isCurrent': index == view.historyIndex,
          },
      ],
    });
  }

  @override
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId) =>
      // WebView2's wrapper exposes no cache-bypassing reload, so the
      // operation is not declared and the adapter refuses it.
      Future.value(Result.err(_unsupported('reloadFromOrigin')));

  @override
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final raw = await view.controller.executeScript(pageInfoScript);
      return Result.ok(decodePageInfo(raw));
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    Map<String, Object?> result,
  ) => Future.value(Result.err(_unsupported('respondToPasskey')));

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    String permission,
  ) =>
      Future.value(Result.err(_unsupported('respondToNotificationPermission')));

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => Future.value(Result.err(_unsupported('respondToJavaScriptDialog')));

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => Future.value(Result.err(_unsupported('respondToPermission')));

  @override
  Future<Result<String?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) => Future.value(Result.err(_unsupported('respondToWindow')));

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) => Future.value(Result.err(_unsupported('respondToNavigation')));

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => Future.value(Result.err(_unsupported('respondToFileChooser')));

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  ) => Future.value(Result.err(_unsupported('respondToDownload')));

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => Future.value(Result.err(_unsupported('respondToContextMenu')));

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => Future.value(Result.err(_unsupported('addContentBlockerRules')));

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => Future.value(Result.err(_unsupported('removeContentBlockerRules')));

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => Future.value(Result.err(_unsupported('showNotification')));

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    Map<String, Object?> response,
  ) => Future.value(Result.err(_unsupported('respondToAuthChallenge')));

  @override
  Future<Result<Object?, AppFailure>> readEffectiveSettings(String webViewId) =>
      Future.value(Result.err(_unsupported('readEffectiveSettings')));

  static AppFailure _unsupported(String operation) => AppFailure.unexpected(
    message: 'The Windows host does not support $operation',
    code: 'webview.unsupported',
  );

  @override
  Stream<TraceEvent> get traceEvents => const Stream<TraceEvent>.empty();

  @override
  Future<Result<void, AppFailure>> setProxy(Map<String, Object?> settings) =>
      Future.value(Result.err(_unsupported('setProxy')));

  @override
  Future<Result<void, AppFailure>> clearProxy({String? profileId}) =>
      Future.value(Result.err(_unsupported('clearProxy')));

  @override
  Future<Result<Object?, AppFailure>> readProxy({String? profileId}) =>
      Future.value(Result.err(_unsupported('readProxy')));

  @override
  Future<Result<Object?, AppFailure>> storeCredentials(
    Map<String, Object?> credentials,
  ) => Future.value(Result.err(_unsupported('storeCredentials')));

  @override
  Future<Result<Object?, AppFailure>> readCredentials(
    String host,
    String realm,
  ) => Future.value(Result.err(_unsupported('readCredentials')));

  @override
  Future<Result<void, AppFailure>> deleteCredentials(
    String host,
    String realm,
  ) => Future.value(Result.err(_unsupported('deleteCredentials')));

  @override
  Future<Result<Object?, AppFailure>> startLocalhostServer(
    String root,
    int port,
  ) => Future.value(Result.err(_unsupported('startLocalhostServer')));

  @override
  Future<Result<Object?, AppFailure>> stopLocalhostServer() =>
      Future.value(Result.err(_unsupported('stopLocalhostServer')));

  @override
  Future<Result<Object?, AppFailure>> listServiceWorkers() =>
      Future.value(Result.err(_unsupported('listServiceWorkers')));

  @override
  Future<Result<Object?, AppFailure>> unregisterServiceWorker(String scope) =>
      Future.value(Result.err(_unsupported('unregisterServiceWorker')));

  @override
  Future<Result<void, AppFailure>> configureTracing(
    Map<String, Object?> settings,
  ) => Future.value(Result.err(_unsupported('configureTracing')));

  @override
  Future<Result<Object?, AppFailure>> startTracing() =>
      Future.value(Result.err(_unsupported('startTracing')));

  @override
  Future<Result<Object?, AppFailure>> stopTracing() =>
      Future.value(Result.err(_unsupported('stopTracing')));

  @override
  Future<Result<Object?, AppFailure>> startWebAuthSession(
    String url,
    String callbackScheme,
  ) => Future.value(Result.err(_unsupported('startWebAuthSession')));

  @override
  Future<Result<Object?, AppFailure>> listPrintJobs() =>
      Future.value(Result.err(_unsupported('listPrintJobs')));

  @override
  Future<Result<Object?, AppFailure>> cancelPrintJob(String jobId) =>
      Future.value(Result.err(_unsupported('cancelPrintJob')));

  @override
  Future<Result<Object?, AppFailure>> sweepOrphanedStores(
    List<String> activeProfileIds,
  ) => Future.value(Result.err(_unsupported('sweepOrphanedStores')));
}

final class _WindowsView {
  _WindowsView(this.controller);

  final ww.WebviewController controller;
  final StreamController<WebViewEvent> events =
      StreamController<WebViewEvent>.broadcast();
  final List<StreamSubscription<Object?>> subscriptions =
      <StreamSubscription<Object?>>[];
  final Map<String, ww.ScriptID> scripts = <String, ww.ScriptID>{};

  Future<void> dispose() async {
    for (final subscription in subscriptions) {
      await subscription.cancel();
    }
    await controller.dispose();
    await events.close();
  }

  /// The navigation history recorded from the engine's URL stream.
  final List<_HistoryEntry> history = <_HistoryEntry>[];
  int historyIndex = -1;
  Uri? url;
  String title = '';
  bool isLoading = false;
  bool canGoBack = false;
  bool canGoForward = false;

  /// Records [uri] as a history entry, or moves to the existing one.
  ///
  /// The wrapper reports URL changes only, not the back-forward index, so a
  /// URL already in the recorded history resolves to its nearest entry and a
  /// new URL truncates the forward entries, exactly like a fresh push.
  void record(Uri? uri, String title) {
    if (uri == null) return;
    final current = historyIndex >= 0 && historyIndex < history.length
        ? history[historyIndex].url
        : null;
    if (current == uri) {
      updateCurrentTitle(title);
      return;
    }
    var nearest = -1;
    var distance = history.length;
    for (var index = 0; index < history.length; index++) {
      final candidateDistance = (index - historyIndex).abs();
      if (history[index].url == uri && candidateDistance < distance) {
        nearest = index;
        distance = candidateDistance;
      }
    }
    if (nearest >= 0) {
      historyIndex = nearest;
      updateCurrentTitle(title);
      return;
    }
    if (historyIndex < history.length - 1) {
      history.removeRange(historyIndex + 1, history.length);
    }
    history.add(_HistoryEntry(uri, title));
    historyIndex = history.length - 1;
  }

  void updateCurrentTitle(String value) {
    if (historyIndex < 0 || historyIndex >= history.length) return;
    history[historyIndex] = _HistoryEntry(history[historyIndex].url, value);
  }
}

final class _HistoryEntry {
  _HistoryEntry(this.url, this.title);

  final Uri? url;
  final String title;
}
