import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Regression for arrrrny/zuraffa_webview#206: `composeJavaScriptEvaluation`
/// always answers a Promise (the async IIFE), but the iOS and Android hosts
/// evaluated it with APIs that cannot await one. WKWebView answers
/// `WKError.javaScriptResultTypeIsUnsupported` (code 5) for every script, and
/// Android serializes the pending promise as `{}`.
///
/// The native hosts need a device and an SDK this host does not have, so the
/// behavior is pinned at the source level, the same way the Darwin file
/// chooser (`darwin_file_chooser_accept_types_test.dart`) and the page-bridge
/// shims (`bridge_shim_parity_test.dart`) are pinned.
const Map<String, String> _hosts = {
  'iOS': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+NavigationAndDelegates.swift',
  'Android': 'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/AndroidBridgeAndChannels.kt',
};

/// The `evaluateJavaScript` arm of [source], up to the next case label.
///
/// Swift labels an arm `case "op":`, Kotlin `"op" ->`; [nextArm] is the
/// platform's own label shape so the arm is cut at the following one.
String _evaluateArm(
  String source,
  String platform, {
  required String marker,
  required RegExp nextArm,
}) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('$platform handles no evaluateJavaScript');
  final after = source.substring(start + marker.length);
  final next = nextArm.firstMatch(after);
  return after.substring(0, next?.start ?? after.length);
}

/// The body of the Kotlin function declared at [marker], brace-balanced.
String _kotlinFunction(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final open = source.indexOf('{', start);
  if (open == -1) throw StateError('$marker has no body');
  var depth = 0;
  for (var index = open; index < source.length; index++) {
    if (source[index] == '{') depth++;
    if (source[index] == '}') {
      depth--;
      if (depth == 0) return source.substring(open, index + 1);
    }
  }
  throw StateError('$marker is unterminated');
}

void main() {
  late Map<String, String> sources;

  setUpAll(() {
    sources = {
      for (final entry in _hosts.entries)
        entry.key: File(entry.value).readAsStringSync(),
    };
  });

  test('the iOS host awaits the composed script', () {
    final arm = _evaluateArm(
      sources['iOS']!,
      'iOS',
      marker: 'case "evaluateJavaScript":',
      nextArm: RegExp(r'\n\s*case "'),
    );
    expect(
      arm,
      contains('callAsyncJavaScript'),
      reason: 'a WKWebView must await the async-IIFE promise',
    );
    expect(
      arm,
      contains(r'return await \(script)'),
      reason: 'the body must await the script, not return the promise',
    );
    expect(
      arm,
      isNot(contains('evaluateJavaScript(script)')),
      reason: 'plain evaluateJavaScript cannot convert a promise (WKError 5)',
    );
  });

  test('the Android host settles the awaited script, never the promise', () {
    final arm = _evaluateArm(
      sources['Android']!,
      'Android',
      marker: '"evaluateJavaScript" ->',
      nextArm: RegExp(r'\n\s*"[A-Za-z]+" ->'),
    );
    expect(
      arm,
      isNot(contains('decodeJavascriptValue(value)')),
      reason:
          'the raw evaluateJavascript callback serializes the promise as {}',
    );
    expect(
      arm,
      contains('evaluateJavaScriptOp('),
      reason: 'the arm must route through the promise-awaiting helper',
    );
    final wrapper = _kotlinFunction(
      sources['Android']!,
      'internal fun awaitEvaluationScript(',
    );
    expect(
      wrapper,
      contains('Promise.resolve('),
      reason: 'the wrapper must await the composed promise',
    );
    expect(
      wrapper,
      contains('.postResult('),
      reason: 'the settled value must travel back through the JS endpoint',
    );
  });
}
