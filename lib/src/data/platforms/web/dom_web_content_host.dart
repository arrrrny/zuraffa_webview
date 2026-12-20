import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:web/web.dart' as web;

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
import 'web_webview_capabilities.dart';

/// The real iframe-backed [WebViewContentHost] for Flutter Web.
///
/// It is deliberately thin: it owns iframe elements and translates browser
/// answers into typed results. Cross-origin access is a browser security
/// boundary, so it is reported as a typed `policyDenied` failure instead of
/// being swallowed. The Flutter widget layer decides where the iframe is
/// shown; this host only manages the element and its events.
final class DomWebViewContentHost implements WebViewContentHost {
  DomWebViewContentHost({web.HTMLElement? container})
    : _container = container ?? _documentBody();

  /// The document body, or a clear [StateError] before one exists.
  static web.HTMLElement _documentBody() {
    final body = web.document.body;
    if (body == null) {
      throw StateError(
        'DomWebViewContentHost needs an explicit container before the '
        'document has a body',
      );
    }
    return body;
  }

  final web.HTMLElement _container;
  final Map<String, _DomView> _views = <String, _DomView>{};
  int _nextId = 0;

  @override
  PlatformCapabilities capabilities = webWebViewCapabilities();

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
    String profileId = 'default',
  }) async {
    final id = 'web-${_nextId++}';
    final iframe = web.HTMLIFrameElement()
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%';
    final view = _DomView(iframe: iframe);
    final onLoad = ((web.Event event) {
      if (view.events.isClosed) return;
      final state = _readState(iframe, id);
      if (state.isOk) {
        final s = state.valueOrNull!;
        view.events.add(
          NavigationStateChanged.fromTrusted(
            webViewId: id,
            state: s.copyWith(progress: 1, isLoading: false),
          ),
        );
      } else {
        final failure = state.errorOrNull!;
        view.events.add(
          LoadFailed.fromTrusted(
            webViewId: id,
            code: failure.code ?? 'webview.unknown',
            message: failure.message,
            statusCode: null,
            isMainFrame: true,
          ),
        );
      }
    }).toJS;

    view.onLoad = onLoad;
    iframe.addEventListener('load', onLoad);
    iframe.src = initialUrl;
    _container.append(iframe);
    _views[id] = view;
    return Result.ok(id);
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    final view = _views.remove(webViewId);
    if (view == null) return Result.ok(null);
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
  }) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    if (method.toUpperCase() != 'GET' ||
        headers.isNotEmpty ||
        (body != null && body.isNotEmpty)) {
      return Result.err(_unsupported('navigate'));
    }
    view.iframe.src = uri.toString();
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  }) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    view.iframe.srcdoc =
        (baseUri == null ? html : '${baseHrefTag(baseUri)}$html').toJS;
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('applySettings'));
  }

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('addUserScript'));
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return Result.err(_unsupported('removeUserScript'));
  }

  @override
  Future<Result<void, AppFailure>> goToHistoryEntry(
    String webViewId,
    int index,
  ) => Future.value(Result.err(_unsupported('goToHistoryEntry')));

  @override
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId) =>
      Future.value(Result.err(_unsupported('readWebHistory')));

  @override
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId) =>
      Future.value(Result.err(_unsupported('reloadFromOrigin')));

  @override
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId) =>
      Future.value(Result.err(_unsupported('readPageInfo')));

  @override
  Future<Result<Object?, AppFailure>> readEffectiveSettings(String webViewId) =>
      Future.value(Result.err(_unsupported('readEffectiveSettings')));

  @override
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  ) => Future.value(Result.err(_unsupported('printPage')));

  @override
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  ) => Future.value(Result.err(_unsupported('createPdf')));

  @override
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  }) => Future.value(Result.err(_unsupported('captureScreenshot')));

  @override
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId) =>
      Future.value(Result.err(_unsupported('saveWebArchive')));

  @override
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  ) => Future.value(Result.err(_unsupported('openWebArchive')));

  @override
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  ) => Future.value(Result.err(_unsupported('findInPage')));

  @override
  Future<Result<Object?, AppFailure>> findNext(String webViewId) =>
      Future.value(Result.err(_unsupported('findNext')));

  @override
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId) =>
      Future.value(Result.err(_unsupported('findPrevious')));

  @override
  Future<Result<Object?, AppFailure>> clearFind(String webViewId) =>
      Future.value(Result.err(_unsupported('clearFind')));

  @override
  Future<Result<Object?, AppFailure>> stopMediaCapture(String webViewId) =>
      Future.value(Result.err(_unsupported('stopMediaCapture')));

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

  AppFailure _unsupported(String operation) => AppFailure.unexpected(
    message: 'The Web host does not support $operation',
    code: 'webview.unsupported',
  );

  @override
  Future<Result<void, AppFailure>> reload(String webViewId) =>
      _guarded(webViewId, (window) => window.location.reload());

  @override
  Future<Result<void, AppFailure>> stop(String webViewId) =>
      _guarded(webViewId, (window) => window.stop());

  @override
  Future<Result<void, AppFailure>> goBack(String webViewId) =>
      _guarded(webViewId, (window) => window.history.back());

  @override
  Future<Result<void, AppFailure>> goForward(String webViewId) =>
      _guarded(webViewId, (window) => window.history.forward());

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    String webViewId,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    return _readState(view.iframe, webViewId);
  }

  @override
  Future<Result<Object?, AppFailure>> evaluateJavaScript(
    String webViewId,
    String script,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    final window = view.iframe.contentWindow;
    if (window == null) return Result.err(_crossOrigin());
    // Reading a property of a cross-origin window is what the browser answers
    // with a SecurityError; everything after this probe is the script's own.
    try {
      window.location.href;
    } on Object {
      return Result.err(_crossOrigin());
    }
    try {
      final value = (window as JSObject).callMethod<JSAny?>(
        'eval'.toJS,
        script.toJS,
      );
      return Result.ok(value.dartify());
    } on Object catch (error) {
      return Result.err(_scriptError(error));
    }
  }

  @override
  Future<Result<void, AppFailure>> setCookie(
    String webViewId,
    Map<String, Object?> cookie,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final document = view.iframe.contentDocument;
      if (document == null) return Result.err(_crossOrigin());
      final name = cookie['name'] as String? ?? '';
      final value = cookie['value'] as String? ?? '';
      final path = cookie['path'] as String? ?? '/';
      final domain = cookie['domain'] as String? ?? '';
      final secure = cookie['secure'] == true ? '; Secure' : '';
      final httpOnly = cookie['httpOnly'] == true ? '; HttpOnly' : '';
      final expiresAt = cookie['expiresAt'] as String?;
      final expires = expiresAt == null
          ? ''
          : '; Expires=${DateTime.parse(expiresAt).toUtc().toIso8601String()}';
      document.cookie =
          '$name=$value; Path=$path${domain.isEmpty ? '' : '; Domain=$domain'}$expires$secure$httpOnly';
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

  @override
  Future<Result<Object?, AppFailure>> readCookies(
    String webViewId,
    Uri url,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final document = view.iframe.contentDocument;
      if (document == null) return Result.err(_crossOrigin());
      final cookies = <Object?>[];
      for (final pair in document.cookie.split(';')) {
        final trimmed = pair.trim();
        if (trimmed.isEmpty) continue;
        final index = trimmed.indexOf('=');
        cookies.add({
          'name': index < 0 ? trimmed : trimmed.substring(0, index),
          'value': index < 0 ? '' : trimmed.substring(index + 1),
          'domain': url.host,
          'path': '/',
          'secure': false,
          'httpOnly': false,
          'sameSite': '',
        });
      }
      return Result.ok(cookies);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

  @override
  Future<Result<void, AppFailure>> writeStorage(
    String webViewId,
    String area,
    Map<String, String> entries,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final window = view.iframe.contentWindow;
      if (window == null) return Result.err(_crossOrigin());
      final storage = area == 'session'
          ? window.sessionStorage
          : window.localStorage;
      entries.forEach((key, value) => storage.setItem(key, value));
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

  @override
  Future<Result<Object?, AppFailure>> readStorage(
    String webViewId,
    String area,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final window = view.iframe.contentWindow;
      if (window == null) return Result.err(_crossOrigin());
      final storage = area == 'session'
          ? window.sessionStorage
          : window.localStorage;
      final entries = <String, String>{};
      for (var i = 0; i < storage.length; i++) {
        final key = storage.key(i);
        if (key == null) continue;
        entries[key] = storage.getItem(key) ?? '';
      }
      return Result.ok(entries);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

  @override
  Future<Result<void, AppFailure>> clearStorage(
    String webViewId,
    String area,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final window = view.iframe.contentWindow;
      if (window == null) return Result.err(_crossOrigin());
      final storage = area == 'session'
          ? window.sessionStorage
          : window.localStorage;
      storage.clear();
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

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
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final window = view.iframe.contentWindow;
      if (window == null) return Result.err(_crossOrigin());
      window.postMessage(
        {
          'type': 'zuraffaWebview.message',
          'handler': handler,
          'payloadJson': payloadJson,
        }.jsify(),
        '*'.toJS,
      );
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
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
  Future<Result<void, AppFailure>> deleteCookie(
    String webViewId,
    String name,
    String? domain,
    String? path,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final document = view.iframe.contentDocument;
      if (document == null) return Result.err(_crossOrigin());
      final scope =
          '${domain == null ? '' : '; Domain=$domain'}${path == null ? '' : '; Path=$path'}';
      document.cookie = '$name=; Expires=Thu, 01 Jan 1970 00:00:00 GMT$scope';
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final document = view.iframe.contentDocument;
      if (document == null) return Result.err(_crossOrigin());
      for (final entry in document.cookie.split(';')) {
        final name = entry.split('=').first.trim();
        if (name.isEmpty) continue;
        document.cookie =
            '$name=; Expires=Thu, 01 Jan 1970 00:00:00 GMT; Path=/';
      }
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
    }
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
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) async => Result.err(_unsupported('respondToJavaScriptDialog'));

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) async => Result.err(_unsupported('respondToPermission'));

  @override
  Future<Result<String?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) async => Result.err(_unsupported('respondToWindow'));

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) async => Result.err(_unsupported('respondToNavigation'));

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) async => Result.err(_unsupported('respondToFileChooser'));

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  ) async => Result.err(_unsupported('respondToDownload'));

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) async => Result.err(_unsupported('respondToContextMenu'));

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) async => Result.err(_unsupported('addContentBlockerRules'));

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) async => Result.err(_unsupported('removeContentBlockerRules'));

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _views[webViewId]?.events.stream ?? const Stream<WebViewEvent>.empty();

  Future<Result<void, AppFailure>> _guarded(
    String webViewId,
    void Function(web.Window window) action,
  ) async {
    final view = _views[webViewId];
    if (view == null) return Result.err(_gone());
    try {
      final window = view.iframe.contentWindow;
      if (window == null) return Result.err(_crossOrigin());
      action(window);
      return Result.ok(null);
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

  Result<NavigationState, AppFailure> _readState(
    web.HTMLIFrameElement iframe,
    String webViewId,
  ) {
    try {
      final window = iframe.contentWindow;
      if (window == null) return Result.err(_crossOrigin());
      final location = window.location;
      final href = location.href;
      String? title;
      try {
        title = iframe.contentDocument?.title;
      } on Object {
        title = null;
      }
      return Result.ok(
        NavigationState.fromTrusted(
          url: Uri.tryParse(href),
          title: title,
          isLoading: false,
          progress: 1,
          canGoBack: window.history.length > 1,
          canGoForward: false,
        ),
      );
    } on Object {
      return Result.err(_crossOrigin());
    }
  }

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

  AppFailure _crossOrigin() => AppFailure.policyDenied(
    message: 'The page is cross-origin: the browser sandbox denies this access',
    code: 'webview.crossOrigin',
  );

  AppFailure _scriptError(Object error) => AppFailure.unexpected(
    message: 'JavaScript evaluation failed: $error',
    code: 'webview.javascriptException',
  );

  AppFailure _gone() => AppFailure.conflict(
    message: 'The WebView has been disposed',
    code: 'webview.disposed',
  );
}

final class _DomView {
  _DomView({required this.iframe});

  final web.HTMLIFrameElement iframe;
  final StreamController<WebViewEvent> events =
      StreamController<WebViewEvent>.broadcast();
  JSFunction? onLoad;

  Future<void> dispose() async {
    final listener = onLoad;
    if (listener != null) iframe.removeEventListener('load', listener);
    iframe.remove();
    await events.close();
  }
}
