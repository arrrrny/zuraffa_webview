import 'dart:async';
import 'dart:convert';

import 'package:webview_cef/webview_cef.dart' as cef;
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../../domain/entities/navigation_state/navigation_state.dart';
import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/entities/user_script/user_script.dart';
import '../../../domain/entities/web_view_event/web_view_event.dart';
import '../webview_content_host.dart';

/// What the Linux CEF host serves.
PlatformCapabilities linuxWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'linux',
      supportedOperations: const [
        'createView',
        'disposeView',
        'loadRequest',
        'reload',
        'goBack',
        'goForward',
        'evaluateJavaScript',
        'readNavigationState',
        'writeStorage',
        'readStorage',
        'clearStorage',
      ],
      supportsEmbedded: true,
      supportsHeadless: false,
      supportsBrowser: true,
      supportsBridge: true,
      supportsCapture: false,
      supportsInterception: false,
      supportsFileAccess: false,
      notes:
          'The CEF wrapper has no stop, cookie or user-script API; storage is '
          'served through script evaluation.',
    );

/// The CEF-backed [WebViewContentHost] for Linux.
///
/// It owns one `webview_cef` controller per view, forwards its callbacks as the
/// typed event union, and answers anything the wrapper cannot do with a typed
/// unsupported failure.
final class WebviewCefContentHost implements WebViewContentHost {
  final Map<String, _CefView> _views = <String, _CefView>{};
  int _nextId = 0;

  static final Map<String, cef.WebViewController> _liveControllers =
      <String, cef.WebViewController>{};

  /// The controller rendering [webViewId], for the platform-view surface.
  static cef.WebViewController? controllerFor(String webViewId) =>
      _liveControllers[webViewId];

  @override
  PlatformCapabilities get capabilities => linuxWebViewCapabilities();

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
  }) async {
    try {
      final controller = cef.WebviewManager().createWebView();
      await controller.initialize(initialUrl);
      final id = 'linux-${_nextId++}';
      final view = _CefView(controller);
      _views[id] = view;
      _liveControllers[id] = controller;
      controller.setWebviewListener(
        cef.WebviewEventsListener(
          onUrlChanged: (url) {
            view.url = Uri.tryParse(url);
            _emit(
              view,
              LoadStarted.fromTrusted(webViewId: id, url: view.url ?? Uri()),
            );
          },
          onTitleChanged: (title) => view.title = title,
          onLoadStart: (_, url) => view.isLoading = true,
          onLoadEnd: (_, url) {
            view.isLoading = false;
            _emit(
              view,
              LoadStopped.fromTrusted(
                webViewId: id,
                url: Uri.tryParse(url),
                title: view.title,
              ),
            );
          },
        ),
      );
      _emit(view, Created.fromTrusted(webViewId: id));
      return Result.ok(id);
    } on Object catch (error, stackTrace) {
      return Result.err(AppFailure.from(error, stackTrace));
    }
  }

  void _emit(_CefView view, WebViewEvent event) {
    if (!view.events.isClosed) view.events.add(event);
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    final view = _views.remove(webViewId);
    if (view == null) return Result.ok(null);
    _liveControllers.remove(webViewId);
    await view.controller.dispose();
    await view.events.close();
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> navigate(String webViewId, Uri uri) =>
      _run(webViewId, (view) => view.controller.loadUrl(uri.toString()));

  @override
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  }) => _run(
    webViewId,
    (view) => view.controller.executeJavaScript(
      'document.open();document.write(${jsonEncode(html)});'
      'document.close();',
    ),
  );

  @override
  Future<Result<void, AppFailure>> reload(String webViewId) =>
      _run(webViewId, (view) => view.controller.reload());

  @override
  Future<Result<void, AppFailure>> stop(String webViewId) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('stopLoading'));
  }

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
      return Result.ok(await view.controller.evaluateJavascript(script));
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
  Future<Result<void, AppFailure>> clearCookies(String webViewId) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('clearCookies'));
  }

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
    return view.controller.executeJavaScript(script);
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
      final raw = await view.controller.evaluateJavascript(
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
    (view) => view.controller.executeJavaScript('${_store(area)}.clear();'),
  );

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('addUserScript'));
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    if (!_views.containsKey(webViewId)) return Result.err(_gone());
    return Result.err(_unsupported('removeUserScript'));
  }

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) => _run(
    webViewId,
    (view) => view.controller.executeJavaScript(
      'window.dispatchEvent(new CustomEvent("zuraffaWebview.message", '
      '{detail: {handler: ${jsonEncode(handler)}, '
      'payloadJson: ${jsonEncode(payloadJson)}}}));',
    ),
  );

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
        canGoBack: false,
        canGoForward: false,
      ),
    );
  }

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _views[webViewId]?.events.stream ?? const Stream<WebViewEvent>.empty();

  Future<Result<void, AppFailure>> _run(
    String webViewId,
    Future<void> Function(_CefView view) operation,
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

  static AppFailure _unsupported(String operation) => AppFailure.unexpected(
    message: 'The Linux host does not support $operation',
    code: 'webview.unsupported',
  );
}

final class _CefView {
  _CefView(this.controller);

  final cef.WebViewController controller;
  final StreamController<WebViewEvent> events =
      StreamController<WebViewEvent>.broadcast();
  Uri? url;
  String title = '';
  bool isLoading = false;
}
