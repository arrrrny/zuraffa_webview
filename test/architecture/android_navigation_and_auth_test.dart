import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';

/// Contract for arrrrny/zuraffa_webview#305.
///
/// Android parity with macOS and iOS for navigation decisions
/// (`shouldOverrideUrlLoading` / `respondToNavigation`, including custom
/// schemes), SSL / client-certificate / Safe Browsing challenges, guarded
/// `WebViewCompat.addDocumentStartJavaScript`, and popup child retention.
///
/// The Android host needs a device the test VM does not run, so the Kotlin
/// host changes are pinned at the source level, the same way
/// `android_host_parity_test.dart` pins issue #302 and
/// `android_evaluation_interface_lifecycle_test.dart` pins issue #221. The
/// Dart descriptor and the generated parity document run on the host.
const String _kotlinDir = 'android/src/main/kotlin/dev/zuraffa/zuraffa_webview';
const String _clientsSource = '$_kotlinDir/WebViewClients.kt';
const String _bridgeSource = '$_kotlinDir/AndroidBridgeAndChannels.kt';
const String _hostSource = '$_kotlinDir/WebViewHost.kt';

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
/// are skipped so braces inside them never skew the balance. Null when the
/// source carries no such declaration or it has no body.
String? _kotlinBody(String source, String signature) {
  final start = source.indexOf(signature);
  if (start == -1) return null;
  final open = source.indexOf('{', start);
  if (open == -1) return null;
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
      if (end == -1) {
        throw StateError('unterminated comment in "$signature"');
      }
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
    if (char == '{') depth++;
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
  late String clients;
  late String bridge;
  late String host;

  setUpAll(() {
    clients = _source(_clientsSource);
    bridge = _source(_bridgeSource);
    host = _source(_hostSource);
  });

  group('capabilities and parity document', () {
    test('the Android descriptor declares respondToNavigation', () {
      final capabilities = androidWebViewCapabilities();
      expect(capabilities.supportedOperations, contains('respondToNavigation'));
      expect(capabilities.notes, contains('respondToNavigation'));
    });

    test('doc/platform-parity.md reflects the Android navigation policy', () {
      final document = _source('doc/platform-parity.md');
      expect(
        document,
        contains('| `respondToNavigation` | yes | yes | yes | no | no | no |'),
      );
      final androidSection = _between(document, '### Android', '### Web');
      expect(
        androidSection,
        isNot(contains('`respondToNavigation`')),
        reason: 'the Android omissions list still names respondToNavigation',
      );
    });
  });

  group('navigation policy', () {
    late String webViewClient;

    setUpAll(() {
      webViewClient = _between(
        clients,
        'webView.webViewClient = object : WebViewClient() {',
        'webView.webChromeClient = object : WebChromeClient() {',
      );
    });

    test('shouldOverrideUrlLoading holds only the opted-in main frame', () {
      final body = _kotlinBody(
        webViewClient,
        'override fun shouldOverrideUrlLoading(',
      );
      expect(
        body,
        isNotNull,
        reason: 'the main WebViewClient has no shouldOverrideUrlLoading',
      );
      final text = body!;
      expect(text, contains('navigationPolicyViews.contains(id)'));
      expect(text, contains('request?.isForMainFrame != true'));
      expect(text, contains('emit(id, "navigationRequested"'));
      expect(text, contains('"requestId" to requestId'));
      expect(text, contains('"url" to url'));
      expect(text, contains('"isMainFrame" to true'));
      expect(text, contains('"navigationType" to'));
      expect(text, contains('"isResponse" to false'));
      expect(text, contains('"mimeType" to'));
      expect(text, contains('"canShowMIMEType" to false'));
      expect(text, contains('"shouldPerformDownload" to false'));
    });

    test('custom schemes are held like http(s), never filtered out', () {
      final text = _kotlinBody(
        webViewClient,
        'override fun shouldOverrideUrlLoading(',
      );
      expect(text, isNotNull);
      expect(text!, isNot(contains('"http://')));
      expect(text, isNot(contains('"https://')));
      expect(text, isNot(contains('startsWith(')));
      expect(text, isNot(contains('scheme ==')));
    });

    test('navigation is paused synchronously, never blocking the UI', () {
      final text = _kotlinBody(
        webViewClient,
        'override fun shouldOverrideUrlLoading(',
      );
      expect(text, isNotNull);
      for (final blocking in <String>[
        'runBlocking',
        'CountDownLatch',
        'Thread.sleep',
        '.wait()',
        'waitFor(',
      ]) {
        expect(
          text!,
          isNot(contains(blocking)),
          reason: '$blocking blocks the UI thread',
        );
      }
      expect(
        text,
        contains('return true'),
        reason: 'the synchronous callback must cancel now and resume later',
      );
    });

    test('respondToNavigation resumes an allowed URL and routes downloads', () {
      final arm = _between(
        clients,
        '"respondToNavigation" ->',
        '"respondToFileChooser" ->',
      );
      expect(arm, contains('takePending(pendingNavigations, it)'));
      expect(
        arm,
        contains('reject(result, "invalidRequest", "Unknown navigation")'),
      );
      expect(arm, contains('payload["allow"] as? Boolean'));
      expect(arm, contains('payload["download"] as? Boolean'));
      expect(
        arm,
        contains('allowedNavigations[pending.viewId] = pending.url'),
        reason: 'the resumed loadUrl re-enters shouldOverrideUrlLoading once',
      );
      expect(arm, contains('.loadUrl(pending.url)'));
      expect(arm, contains('requestDownload(pending.viewId, pending.url)'));
    });

    test('a navigation answered as download emits downloadRequested', () {
      final body = _kotlinBody(
        clients,
        'internal fun WebViewHost.requestDownload(',
      );
      expect(body, isNotNull, reason: 'no download hand-off helper exists');
      final text = body!;
      expect(text, contains('putPending('));
      expect(text, contains('pendingDownloads'));
      expect(text, contains('emit(viewId, "downloadRequested"'));
      expect(text, contains('"requestId" to requestId'));
      expect(text, contains('"url" to url'));
    });
  });

  group('auth challenges', () {
    late String webViewClient;

    setUpAll(() {
      webViewClient = _between(
        clients,
        'webView.webViewClient = object : WebViewClient() {',
        'webView.webChromeClient = object : WebChromeClient() {',
      );
    });

    test('onReceivedSslError holds the handler and emits sslErrorOccurred', () {
      final body = _kotlinBody(
        webViewClient,
        'override fun onReceivedSslError(',
      );
      expect(body, isNotNull, reason: 'onReceivedSslError is not overridden');
      final text = body!;
      expect(text, contains('putPending(pendingSslErrors, challengeId, id,'));
      expect(text, contains('emit(id, "sslErrorOccurred"'));
      expect(text, contains('"challengeId" to challengeId'));
      expect(text, contains('"url" to'));
      expect(text, contains('"certificateJson" to'));
    });

    test('onReceivedClientCertRequest emits clientCertRequested', () {
      final body = _kotlinBody(
        webViewClient,
        'override fun onReceivedClientCertRequest(',
      );
      expect(
        body,
        isNotNull,
        reason: 'onReceivedClientCertRequest is not overridden',
      );
      final text = body!;
      expect(text, contains('pendingClientCerts'));
      expect(text, contains('emit(id, "clientCertRequested"'));
      expect(text, contains('"challengeId" to challengeId'));
      expect(text, contains('"protectedSpace" to'));
      expect(text, contains('"certificateAuthoritiesJson" to'));
    });

    test('onSafeBrowsingHit emits safeBrowsingHitOccurred', () {
      final body = _kotlinBody(
        webViewClient,
        'override fun onSafeBrowsingHit(',
      );
      expect(body, isNotNull, reason: 'onSafeBrowsingHit is not overridden');
      final text = body!;
      expect(text, contains('pendingSafeBrowsing'));
      expect(text, contains('emit(id, "safeBrowsingHitOccurred"'));
      expect(text, contains('"challengeId" to challengeId'));
      expect(text, contains('"threatenedUrl" to'));
      expect(text, contains('"threatType" to'));
    });

    test('respondToAuthChallenge answers every held challenge kind', () {
      final body = _kotlinBody(
        clients,
        'internal fun WebViewHost.respondToAuthChallengeOp(',
      );
      expect(
        body,
        isNotNull,
        reason: 'respondToAuthChallenge must answer the held challenges',
      );
      final text = body!;
      expect(text, contains('takePending(pendingAuth, it)'));
      expect(text, contains('takePending(pendingSslErrors, it)'));
      expect(text, contains('sslError.handler.proceed()'));
      expect(text, contains('sslError.handler.cancel()'));
      expect(text, contains('takePending(pendingClientCerts, it)'));
      expect(text, contains('clientCert.request.proceed(key, chain)'));
      expect(text, contains('clientCert.request.cancel()'));
      expect(text, contains('takePending(pendingSafeBrowsing, it)'));
      expect(text, contains('safeBrowsing.callback.proceed(true)'));
      expect(text, contains('safeBrowsing.callback.backToSafety(true)'));
      expect(text, contains('"code" to "staleChallenge"'));
    });

    test('the respondToAuthChallenge arm delegates to the shared helper', () {
      final arm = _between(
        clients,
        '"respondToAuthChallenge" ->',
        '"setContextMenuEntries" ->',
      );
      expect(arm, contains('respondToAuthChallengeOp(payload, result)'));
    });
  });

  group('pending cancellation and host state', () {
    test('clearPendingRequests cancels every new pending request', () {
      final body = _kotlinBody(host, 'internal fun clearPendingRequests(');
      expect(body, isNotNull);
      final text = body!;
      expect(text, contains('pendingNavigations.remove(requestId)'));
      expect(
        text,
        contains('pendingSslErrors.remove(requestId)?.handler?.cancel()'),
      );
      expect(
        text,
        contains('pendingClientCerts.remove(requestId)?.request?.cancel()'),
      );
      expect(
        text,
        contains(
          'pendingSafeBrowsing.remove(requestId)?.callback?.backToSafety(true)',
        ),
      );
      expect(
        text,
        contains('pendingDialogs.remove(requestId)?.jsResult?.cancel()'),
      );
      expect(
        text,
        contains('pendingWindows.remove(requestId)?.temp?.destroy()'),
      );
      expect(text, contains('pendingAuth.remove(requestId)?.cancel()'));
    });

    test('WebViewHost tracks the pending maps and navigation policy', () {
      expect(host, contains('internal val navigationPolicyViews'));
      expect(host, contains('internal val allowedNavigations'));
      expect(host, contains('internal val pendingNavigations'));
      expect(host, contains('internal val pendingSslErrors'));
      expect(host, contains('internal val pendingClientCerts'));
      expect(host, contains('internal val pendingSafeBrowsing'));
      expect(host, contains('internal val documentStartHandlers'));
    });

    test('createView enables the navigation policy from the setting', () {
      final body = _kotlinBody(host, 'internal fun createView(');
      expect(body, isNotNull);
      expect(
        body,
        contains('settingsMap["useShouldOverrideUrlLoading"] == true'),
      );
      expect(body, contains('navigationPolicyViews.add(id)'));
      final policy = body!.indexOf('navigationPolicyViews.add(id)');
      final load = body.indexOf('.loadUrl(');
      expect(policy, isNonNegative);
      expect(
        policy,
        lessThan(load),
        reason: 'the policy must be active before the initial load',
      );
    });

    test('disposeView forgets the policy, allowance and script handlers', () {
      final body = _kotlinBody(host, 'internal fun disposeView(');
      expect(body, isNotNull);
      expect(body!, contains('navigationPolicyViews.remove(id)'));
      expect(body, contains('allowedNavigations.remove(id)'));
      expect(body, contains('documentStartHandlers.remove(id)'));
    });
  });

  group('document-start script injection', () {
    test('addDocumentStartJavaScript is feature-gated and guarded', () {
      final body = _kotlinBody(
        bridge,
        'internal fun WebViewHost.registerDocumentStartScript(',
      );
      expect(
        body,
        isNotNull,
        reason: 'document-start scripts must register through WebViewCompat',
      );
      final text = body!;
      expect(
        text,
        contains(
          'WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)',
        ),
      );
      expect(text, contains('WebViewCompat.addDocumentStartJavaScript('));
      expect(text, contains('setOf("*")'));
      final call = text.indexOf('WebViewCompat.addDocumentStartJavaScript(');
      final tryAt = text.indexOf('try {');
      final catchAt = text.indexOf('} catch (error: RuntimeException) {');
      expect(tryAt, isNonNegative, reason: 'the call must be inside try');
      expect(catchAt, greaterThan(call), reason: 'RuntimeException is caught');
      expect(tryAt, lessThan(call));
      expect(text, contains('documentStartHandlers'));
    });

    test('addUserScript registers document-start scripts', () {
      final arm = _between(
        bridge,
        '"addUserScript" ->',
        '"removeUserScript" ->',
      );
      expect(arm, contains('registerDocumentStartScript('));
      expect(arm, contains('webView, id, scriptId, source'));
    });

    test('removeUserScript removes the kept ScriptHandler', () {
      final arm = _between(
        bridge,
        '"removeUserScript" ->',
        '"evaluateJavaScript" ->',
      );
      expect(arm, contains('documentStartHandlers'));
      expect(arm, contains('handler?.remove()'));
    });

    test('injection falls back to evaluateJavascript without a handler', () {
      final body = _kotlinBody(
        bridge,
        'internal fun WebViewHost.injectUserScripts(',
      );
      expect(body, isNotNull);
      final text = body!;
      expect(text, contains('documentStartHandlers'));
      expect(text, contains('containsKey(scriptId)'));
      expect(text, contains('evaluateJavascript(script.first, null)'));
    });
  });

  group('popup child retention', () {
    test('respondToWindow retains an allowed child and returns its id', () {
      final arm = _between(
        clients,
        '"respondToWindow" ->',
        '"respondToFileChooser" ->',
      );
      final allowAt = arm.indexOf('payload["allow"] as? Boolean == true');
      expect(allowAt, isNonNegative, reason: 'respondToWindow must branch');
      final elseAt = arm.indexOf('} else {', allowAt);
      expect(
        elseAt,
        isNonNegative,
        reason: 'respondToWindow must have an else branch',
      );
      final allowBranch = arm.substring(allowAt, elseAt);
      final denyBranch = arm.substring(elseAt);
      expect(allowBranch, contains(r'val childId = "android-${nextId++}"'));
      expect(allowBranch, contains('views[childId] = pending.temp'));
      expect(
        allowBranch,
        contains('configureWebViewClients(pending.temp, childId)'),
      );
      expect(allowBranch, contains('result.success(ok(childId))'));
      expect(allowBranch, contains('pending.url?.let'));
      expect(allowBranch, contains('pending.temp.loadUrl('));
      expect(
        allowBranch,
        isNot(contains('pending.temp.destroy()')),
        reason: 'an allowed child WebView must stay alive for window.opener',
      );
      expect(
        allowBranch,
        isNot(contains('views[pending.viewId]')),
        reason: 'the opener must not be reloaded in place of the popup',
      );
      expect(denyBranch, contains('pending.temp.destroy()'));
    });
  });
}
