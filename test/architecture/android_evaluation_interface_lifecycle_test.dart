import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#221.
///
/// `WebViewHost.evaluateJavaScriptOp` installed `window.zuraffaWebviewEval`
/// lazily, immediately before the first `evaluateJavascript` — after the page
/// document already existed. A JS interface added to a live WebView is not
/// visible to the already-created document, so the awaited wrapper's
/// `postResult` threw `TypeError: Cannot read properties of undefined` and
/// every evaluation ended in the 9 s native timeout on Android.
///
/// The Android host needs a device and an SDK this host does not have, so the
/// install site is pinned at the source level, the same way
/// `javascript_evaluation_await_test.dart` pins the evaluation wiring.
const String _hostSource =
    'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/WebViewHost.kt';
const String _channelSource =
    'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/AndroidBridgeAndChannels.kt';

/// [source] from [signature] up to [nextSignature].
///
/// Cutting on the next declaration instead of balancing braces is deliberate:
/// the bodies are full of lambdas and JS string templates, so a brace counter
/// would truncate on the first unbalanced brace inside a string.
String _between(String source, String signature, String nextSignature) {
  final start = source.indexOf(signature);
  if (start == -1) throw StateError('no "$signature"');
  final end = source.indexOf(nextSignature, start + signature.length);
  if (end == -1) throw StateError('no "$nextSignature" after "$signature"');
  return source.substring(start, end);
}

void main() {
  late String host;
  late String channels;

  setUpAll(() {
    host = File(_hostSource).readAsStringSync();
    channels = File(_channelSource).readAsStringSync();
  });

  test(
    'the Android view installs the evaluation endpoint when it is created',
    () {
      final createView = _between(
        host,
        'internal fun createView(',
        'internal fun disposeView(',
      );
      final install = createView.indexOf(
        'ensureEvaluationInterface(webView, id)',
      );
      final firstLoad = createView.indexOf('webView.loadUrl(');
      expect(
        install,
        isNot(-1),
        reason: 'a lazily installed interface is invisible to the loaded page',
      );
      expect(
        firstLoad,
        isNot(-1),
        reason: 'createView must load the initial URL',
      );
      expect(
        install,
        lessThan(firstLoad),
        reason: 'the page must see the endpoint before its first load',
      );
    },
  );

  test('the Android evaluation no longer installs the endpoint lazily', () {
    final evaluateOp = _between(
      channels,
      'internal fun WebViewHost.evaluateJavaScriptOp(',
      'internal fun WebViewHost.ensureEvaluationInterface(',
    );
    expect(
      evaluateOp,
      isNot(contains('ensureEvaluationInterface(')),
      reason: 'installing after the page exists is the reported failure',
    );
    expect(
      evaluateOp,
      isNot(contains('addJavascriptInterface(')),
      reason: 'the endpoint must live with the view, not with the call',
    );
  });
}
