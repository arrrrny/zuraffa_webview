part of '../dom_web_content_host.dart';

/// Every [WebViewContentHost] operation the browser can actually serve.
///
/// The host class provides the views map and the typed failure helpers; this
/// mixin only reads and drives them.
base mixin _DomOperations on _DomHostBase {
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
}
