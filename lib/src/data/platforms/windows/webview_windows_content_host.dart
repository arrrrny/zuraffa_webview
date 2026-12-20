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

part 'webview_windows_capabilities.dart';
part 'webview_windows_unsupported.dart';
part 'webview_windows_view.dart';

/// The real WebView2-backed [WebViewContentHost] for Windows.
///
/// It owns one `webview_windows` controller per view and translates that
/// package's streams into typed events. Anything the package cannot do is a
/// typed unsupported failure, never a silent no-op.
final class WebviewWindowsContentHost
    with _WindowsUnsupportedOperations
    implements WebViewContentHost {
  WebviewWindowsContentHost({
    ww.WebviewController Function()? controllerFactory,
    Future<String?> Function()? runtimeVersion,
  }) : _controllerFactory = controllerFactory ?? ww.WebviewController.new,
       _runtimeVersion =
           runtimeVersion ?? ww.WebviewController.getWebViewVersion;

  /// Builds the WebView2 controller; overridden in tests, which cannot open a
  /// real WebView2 engine off Windows.
  final ww.WebviewController Function() _controllerFactory;

  /// Reads the installed WebView2 Runtime version, `null` when it is absent.
  final Future<String?> Function() _runtimeVersion;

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
    _WindowsView? view;
    String? id;
    try {
      // WebView2 is a system component on Windows: a missing runtime would
      // otherwise surface as an opaque platform exception (FR-004).
      final runtimeVersion = await _runtimeVersion();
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
      final controller = _controllerFactory();
      view = _WindowsView(controller);
      await controller.initialize();
      id = 'windows-${_nextId++}';
      _views[id] = view;
      _liveControllers[id] = controller;
      _listen(view, id);
      await controller.loadUrl(initialUrl);
      _emit(view, Created.fromTrusted(webViewId: id));
      return Result.ok(id);
    } on Object catch (error, stackTrace) {
      // A failed initial navigation must not leave the view registered, its
      // five subscriptions live, or the controller undisposed: the maps are
      // the only handles to any of them.
      if (id != null) {
        _views.remove(id);
        _liveControllers.remove(id);
      }
      final failedView = view;
      if (failedView != null) {
        try {
          await failedView.dispose();
        } on Object {
          // The navigation failure is the cause worth reporting; a failure
          // while releasing the half-built view must not mask it.
        }
      }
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
      baseUri == null ? html : _withBaseHref(html, baseUri),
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
  Stream<TraceEvent> get traceEvents => const Stream<TraceEvent>.empty();
}

AppFailure _gone() =>
    AppFailure.notFound(message: 'Unknown WebView', code: 'webview.disposed');
