import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/javascript_evaluation.dart';

/// Regression for arrrrny/zuraffa_webview#206: `composeJavaScriptEvaluation`
/// always answers a Promise (the async IIFE), but the iOS and Android hosts
/// evaluated it with APIs that cannot await one. WKWebView answers
/// `WKError.javaScriptResultTypeIsUnsupported` (code 5) for every script, and
/// Android serializes the pending promise as `{}`.
///
/// The native hosts need a device and an SDK this host does not have, so the
/// host wiring is pinned at the source level, the same way the Darwin file
/// chooser (`darwin_file_chooser_accept_types_test.dart`) and the page-bridge
/// shims (`bridge_shim_parity_test.dart`) are pinned. The Android wrapper's
/// settled values are pinned by behavior instead, through
/// `tool/js_evaluation_harness.mjs`.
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

/// The Kotlin string-concatenation expression assigned by the function
/// declared at [marker].
///
/// `awaitEvaluationScript` is expression-bodied (`= "…" + "…"`), so there is no
/// Kotlin brace block to balance: counting braces in the raw source would walk
/// the braces embedded in the JS snippets and truncate on the first unbalanced
/// one. Walking the literal chain instead is immune to that.
String _kotlinExpression(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final equals = source.indexOf('=', start);
  if (equals == -1) throw StateError('$marker has no expression');
  var index = equals + 1;
  while (true) {
    while (index < source.length && source[index].trim().isEmpty) {
      index++;
    }
    if (index >= source.length || source[index] != '"') break;
    index++;
    while (index < source.length) {
      final char = source[index++];
      if (char == r'\') {
        index++;
      } else if (char == r'$' &&
          index < source.length &&
          source[index] == '{') {
        // A template expression can hold quotes of its own; skip it whole.
        var depth = 1;
        index++;
        while (index < source.length && depth > 0) {
          final nested = source[index++];
          if (nested == '{') depth++;
          if (nested == '}') depth--;
        }
      } else if (char == '"') {
        break;
      }
    }
    while (index < source.length && source[index].trim().isEmpty) {
      index++;
    }
    if (index < source.length && source[index] == '+') {
      index++;
      continue;
    }
    break;
  }
  return source.substring(equals + 1, index).trim();
}

bool _nodeAvailable() {
  try {
    return Process.runSync('node', ['--version']).exitCode == 0;
  } on ProcessException {
    return false;
  }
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
    final wrapper = _kotlinExpression(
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

  test('the Android endpoint is callable from the page', () {
    expect(
      sources['Android']!,
      matches(RegExp(r'@JavascriptInterface\s+fun postResult\(')),
      reason: 'without the annotation the wrapper can never post a result',
    );
  });

  test(
    'the Android host installs the evaluation endpoint before any document',
    () {
      // Regression for arrrrny/zuraffa_webview#220: addJavascriptInterface is
      // only visible to documents loaded AFTER the call, so an endpoint
      // installed at evaluation time can never serve the document that is
      // already there and every first evaluation answers `timeout`.
      final host = File(
        'android/src/main/kotlin/dev/zuraffa/zuraffa_webview/WebViewHost.kt',
      ).readAsStringSync();
      final create = host.substring(
        host.indexOf('internal fun createView('),
        host.indexOf('internal fun disposeView('),
      );
      final installed = create.indexOf(
        'ensureEvaluationInterface(webView, id)',
      );
      expect(
        installed,
        isNot(-1),
        reason: 'createView must install the evaluation endpoint eagerly',
      );
      final firstLoad = create.indexOf('loadUrl(');
      expect(firstLoad, isNot(-1), reason: 'createView loads the initial url');
      expect(
        installed,
        lessThan(firstLoad),
        reason: 'the endpoint must exist before the first document loads',
      );
    },
  );

  test('the Android wrapper settles values as JSON', () async {
    final wrapper = _kotlinExpression(
      sources['Android']!,
      'internal fun awaitEvaluationScript(',
    );
    final cases = <Map<String, Object?>>[
      {
        'name': 'number',
        'script': composeJavaScriptEvaluation('1 + 1'),
        'expected': 2,
      },
      {
        'name': 'string',
        'script': composeJavaScriptEvaluation('"<html><body>hi</body></html>"'),
        'expected': '<html><body>hi</body></html>',
      },
      {
        'name': 'undefined',
        // composeJavaScriptEvaluation already answers null for undefined,
        // so the wrapper's own undefined arm is exercised directly.
        'script': 'Promise.resolve(undefined)',
        'expected': null,
      },
      {
        'name': 'throw',
        'script': composeJavaScriptEvaluation('throw new Error("boom")'),
        'expectedException': 'boom',
      },
    ];
    final dir = Directory.systemTemp.createTempSync('zuraffa_js_harness');
    try {
      final input = File('${dir.path}/cases.json')
        ..writeAsStringSync(
          jsonEncode({
            'interfaceName': 'zuraffaWebviewEval',
            'wrapper': wrapper,
            'cases': cases,
          }),
        );
      final node = await Process.run('node', [
        'tool/js_evaluation_harness.mjs',
        input.path,
      ]);
      expect(node.exitCode, 0, reason: '${node.stdout}${node.stderr}');
    } finally {
      dir.deleteSync(recursive: true);
    }
  }, skip: _nodeAvailable() ? false : 'node is not on PATH');
}
