import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Contract for arrrrny/zuraffa_webview#302.
///
/// The Android host needs an Android device the test VM does not run, so the
/// five Android fixes are pinned at the Kotlin source level, the same way
/// `android_evaluation_interface_lifecycle_test.dart` pins the evaluation
/// endpoint install.
const String _kotlinDir = 'android/src/main/kotlin/dev/zuraffa/zuraffa_webview';
const String _cookieSource = '$_kotlinDir/AndroidCookieAndStorage.kt';
const String _hostSource = '$_kotlinDir/WebViewHost.kt';
const String _clientsSource = '$_kotlinDir/WebViewClients.kt';
const String _servicesSource = '$_kotlinDir/AndroidPlatformServices.kt';
const String _channelStorageSource =
    'lib/src/data/platforms/channel/channel_browsing_and_storage.dart';

/// The settings the Android host actually applies through
/// `applyAndroidSettings`.
///
/// `useShouldOverrideUrlLoading`, `bridgeAllowedOrigins`, and `captureEnabled`
/// are deliberately excluded: the Android host does not read them (the
/// navigation-override wiring is a separate PR per issue #302's scope
/// boundary, and the bridge/capture origins are Dart-enforced), so they must
/// stay out of `applied` and be reported as unsupported instead.
const List<String> _androidSettings = <String>[
  'javaScriptEnabled',
  'domStorageEnabled',
  'userAgent',
  'supportZoom',
  'useWideViewPort',
  'loadWithOverviewMode',
  'mediaPlaybackRequiresUserGesture',
  'mixedContentMode',
  'cacheMode',
  'allowFileAccess',
  'allowContentAccess',
  'builtInZoomControls',
  'displayZoomControls',
  'minimumFontSize',
  'thirdPartyCookiesEnabled',
  'safeBrowsingEnabled',
  'supportMultipleWindows',
  'debuggingEnabled',
  'bridgeEnabled',
];

/// Settings the Android host must NOT falsely report as applied.
const List<String> _androidUnsupportedSettings = <String>[
  'useShouldOverrideUrlLoading',
  'bridgeAllowedOrigins',
  'captureEnabled',
];

String _source(String path) => File(path).readAsStringSync();

/// [source] from [start] up to [end], both required.
String _between(String source, String start, String end) {
  final from = source.indexOf(start);
  if (from == -1) throw StateError('missing "$start"');
  final to = source.indexOf(end, from + start.length);
  if (to == -1) throw StateError('missing "$end" after "$start"');
  return source.substring(from, to);
}

/// The brace-balanced body of the first Kotlin declaration at [signature].
///
/// Strings (including raw triple-quoted strings), char literals and comments
/// are skipped so braces inside them never skew the balance.
String _kotlinBody(String source, String signature) {
  final start = source.indexOf(signature);
  if (start == -1) throw StateError('missing Kotlin declaration "$signature"');
  final open = source.indexOf('{', start);
  if (open == -1) throw StateError('"$signature" has no body');
  var depth = 0;
  var index = open;
  while (index < source.length) {
    if (source.startsWith('//', index)) {
      final end = source.indexOf('\n', index);
      index = end == -1 ? source.length : end;
      continue;
    }
    if (source.startsWith('/*', index)) {
      final end = source.indexOf('*/', index + 2);
      if (end == -1) throw StateError('unterminated comment in "$signature"');
      index = end + 2;
      continue;
    }
    if (source.startsWith('"""', index)) {
      final end = source.indexOf('"""', index + 3);
      if (end == -1) {
        throw StateError('unterminated raw string in "$signature"');
      }
      index = end + 3;
      continue;
    }
    final char = source[index];
    if (char == '"' || char == "'") {
      index = _skipQuoted(source, index, char);
      continue;
    }
    if (char == '{') {
      depth++;
    }
    if (char == '}') {
      depth--;
      if (depth == 0) return source.substring(open, index + 1);
    }
    index++;
  }
  throw StateError('unbalanced braces in "$signature"');
}

/// The index just past the quoted literal starting at [start].
int _skipQuoted(String source, int start, String quote) {
  var index = start + 1;
  while (index < source.length) {
    final char = source[index];
    if (char == '\\') {
      index += 2;
      continue;
    }
    if (char == quote) return index + 1;
    if (char == '\n') throw StateError('unterminated string literal');
    index++;
  }
  throw StateError('unterminated string literal');
}

void main() {
  group('writeStorage', () {
    test(
      'accepts the entries map the channel sends, with entriesJson fallback',
      () {
        final cookie = _source(_cookieSource);
        final writeStorage = _between(
          cookie,
          '"writeStorage" ->',
          '"readStorage" ->',
        );
        expect(writeStorage, contains('payload["entries"] as? Map<*, *>'));
        expect(writeStorage, contains('payload["entriesJson"] as? String'));
        expect(
          writeStorage.indexOf('payload["entries"]'),
          lessThan(writeStorage.indexOf('payload["entriesJson"]')),
          reason: 'the map the channel sends must be read first',
        );
        final channel = _source(_channelStorageSource);
        final send = _between(
          channel,
          'Future<Result<void, AppFailure>> writeStorage(',
          'Future<Result<Object?, AppFailure>> readStorage(',
        );
        expect(send, contains("'entries': entries"));
      },
    );
  });

  group('cookies', () {
    test('setCookie derives the scheme from secure and sends SameSite', () {
      final cookie = _source(_cookieSource);
      final setCookie = _between(cookie, '"setCookie" ->', '"readCookies" ->');
      expect(
        setCookie,
        isNot(contains(r'"https://$domain$path"')),
        reason: 'hardcoded https breaks http://localhost cookies',
      );
      expect(
        setCookie,
        contains('if (cookie["secure"] == true) "https" else "http"'),
      );
      expect(setCookie, contains(r'"$scheme://$domain$path"'));
      expect(setCookie, contains('cookie["sameSite"]'));
      expect(setCookie, contains('; SameSite=Lax'));
      expect(setCookie, contains('; SameSite=Strict'));
      expect(setCookie, contains('; SameSite=None'));
    });

    test('deleteCookie derives the scheme instead of hardcoding https', () {
      final cookie = _source(_cookieSource);
      final deleteCookie = _between(
        cookie,
        '"deleteCookie" ->',
        '"clearCookies" ->',
      );
      expect(
        deleteCookie,
        isNot(contains(r'"https://$domain$path"')),
        reason: 'hardcoded https breaks http://localhost cookies',
      );
      expect(
        deleteCookie,
        contains('if (payload["secure"] == true) "https" else "http"'),
      );
      expect(deleteCookie, contains(r'"$scheme://$domain$path"'));
    });
  });

  group('clearPendingRequests', () {
    test('invokes the terminal callback of every pending request it drops', () {
      final body = _kotlinBody(
        _source(_hostSource),
        'internal fun clearPendingRequests(',
      );
      expect(
        body,
        contains('pendingDialogs.remove(requestId)?.jsResult?.cancel()'),
      );
      expect(body, contains('pendingPermissions.remove(requestId)?.deny()'));
      expect(
        body,
        contains('pendingWindows.remove(requestId)?.temp?.destroy()'),
      );
      expect(
        body,
        contains('pendingFileChoosers.remove(requestId)?.onReceiveValue(null)'),
      );
      expect(body, contains('pendingAuth.remove(requestId)?.cancel()'));
      expect(body, contains('pendingDownloads.remove(requestId)'));
    });
  });

  group('WebViewClients events', () {
    late String clients;

    setUpAll(() {
      clients = _source(_clientsSource);
    });

    test('loadFailed carries isMainFrame', () {
      final body = _kotlinBody(clients, 'override fun onReceivedError(');
      expect(body, contains('emit(id, "loadFailed"'));
      expect(
        body,
        contains('"isMainFrame" to (request?.isForMainFrame == true)'),
      );
    });

    test('emits httpError with url and statusCode', () {
      final body = _kotlinBody(clients, 'override fun onReceivedHttpError(');
      expect(body, contains('emit(id, "httpError"'));
      expect(body, contains('"url" to'));
      expect(body, contains('"statusCode" to'));
    });

    test('emits pageTitleChanged', () {
      final body = _kotlinBody(clients, 'override fun onReceivedTitle(');
      expect(body, contains('emit(id, "pageTitleChanged"'));
      expect(body, contains('"title" to'));
    });

    test('emits pageUrlChanged and historyChanged', () {
      final body = _kotlinBody(clients, 'override fun doUpdateVisitedHistory(');
      expect(body, contains('emit(id, "pageUrlChanged"'));
      expect(body, contains('"url" to'));
      expect(body, contains('emit(id, "historyChanged"'));
      expect(body, contains('"canGoBack" to'));
      expect(body, contains('"canGoForward" to'));
    });

    test('emits consoleMessage with level, text and source', () {
      final body = _kotlinBody(clients, 'override fun onConsoleMessage(');
      expect(body, contains('emit(id, "consoleMessage"'));
      expect(body, contains('"level" to'));
      expect(body, contains('"text" to'));
      expect(body, contains('"source" to'));
    });

    test('emits fullscreenChanged on show and hide', () {
      final show = _kotlinBody(clients, 'override fun onShowCustomView(');
      expect(show, contains('emit(id, "fullscreenChanged"'));
      expect(show, contains('"isFullscreen" to true'));
      final hide = _kotlinBody(clients, 'override fun onHideCustomView(');
      expect(hide, contains('emit(id, "fullscreenChanged"'));
      expect(hide, contains('"isFullscreen" to false'));
    });

    test('emits processTerminated and handles the crash', () {
      final body = _kotlinBody(clients, 'override fun onRenderProcessGone(');
      expect(body, contains('emit(id, "processTerminated"'));
      expect(body, contains('"reason" to'));
      expect(body, contains('return true'));
    });
  });

  group('Android settings parity', () {
    late String services;

    setUpAll(() {
      services = _source(_servicesSource);
    });

    test('applyAndroidSettings covers every listed setting', () {
      const signature = 'internal fun WebViewHost.applyAndroidSettings(';
      final start = services.indexOf(signature);
      expect(start, isNot(-1));
      final header = services.substring(start, services.indexOf('{', start));
      expect(header, contains('webView: WebView'));
      expect(header, contains('id: String'));
      expect(header, contains('settings: Map<String, Any?>'));
      expect(header, contains('merge: Boolean'));
      final body = _kotlinBody(services, signature);
      for (final setting in _androidSettings) {
        expect(
          body,
          contains('settings["$setting"]'),
          reason: '$setting must be applied by applyAndroidSettings',
        );
      }
      expect(
        body,
        contains('recordSettings(id, settings, applied, merge = merge)'),
      );
    });

    test('applyAndroidSettings maps each setting to its Android API', () {
      final body = _kotlinBody(
        services,
        'internal fun WebViewHost.applyAndroidSettings(',
      );
      expect(body, contains('web.javaScriptEnabled = it'));
      expect(body, contains('web.domStorageEnabled = it'));
      expect(body, contains('web.userAgentString = it'));
      expect(body, contains('web.setSupportZoom(it)'));
      expect(body, contains('web.useWideViewPort = it'));
      expect(body, contains('web.loadWithOverviewMode = it'));
      expect(body, contains('web.mediaPlaybackRequiresUserGesture = it'));
      expect(body, contains('WebSettings.MIXED_CONTENT_NEVER_ALLOW'));
      expect(body, contains('WebSettings.MIXED_CONTENT_ALWAYS_ALLOW'));
      expect(body, contains('WebSettings.MIXED_CONTENT_COMPATIBILITY_MODE'));
      expect(body, contains('WebSettings.LOAD_DEFAULT'));
      expect(body, contains('WebSettings.LOAD_NO_CACHE'));
      expect(body, contains('WebSettings.LOAD_CACHE_ELSE_NETWORK'));
      expect(body, contains('WebSettings.LOAD_CACHE_ONLY'));
      expect(body, contains('web.allowFileAccess = it'));
      expect(body, contains('web.allowContentAccess = it'));
      expect(body, contains('web.builtInZoomControls = it'));
      expect(body, contains('web.displayZoomControls = it'));
      expect(body, contains('web.minimumFontSize = it.toInt()'));
      expect(body, contains('setAcceptThirdPartyCookies(webView, it)'));
      expect(body, contains('setSafeBrowsingEnabled(web, it)'));
      expect(body, contains('web.setSupportMultipleWindows(it)'));
      expect(body, contains('WebView.setWebContentsDebuggingEnabled(it)'));
      expect(body, contains('enableBridge(webView, id)'));
      expect(body, contains('disableBridge(webView, id)'));
    });

    test('does not falsely report unapplied settings as applied', () {
      final body = _kotlinBody(
        services,
        'internal fun WebViewHost.applyAndroidSettings(',
      );
      for (final setting in _androidUnsupportedSettings) {
        expect(
          body,
          isNot(contains('applied.add("$setting")')),
          reason:
              '$setting is not applied by the Android host; reporting it '
              'as applied contradicts the applyAndroidSettings KDoc and '
              'hides it from the unsupported report',
        );
      }
    });

    test('createView and applySettings share applyAndroidSettings', () {
      final createView = _kotlinBody(
        _source(_hostSource),
        'internal fun createView(',
      );
      expect(
        createView,
        contains(
          'applyAndroidSettings(webView, id, settingsMap, merge = false)',
        ),
      );
      expect(
        createView,
        isNot(contains('creationApplied')),
        reason: 'the old three-setting creation list must be replaced',
      );
      final applySettings = _between(
        services,
        '"applySettings" ->',
        '"readEffectiveSettings" ->',
      );
      expect(
        applySettings,
        contains('applyAndroidSettings(webView, id, settings, merge = true)'),
      );
    });
  });
}
