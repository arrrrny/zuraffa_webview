import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/javascript_evaluation.dart';

void main() {
  group('composeJavaScriptEvaluation (FR-001..FR-003)', () {
    test('embeds the script and the arguments as JSON literals', () {
      final source = composeJavaScriptEvaluation(
        'async (a, b) => a + b',
        argumentsJson: '[1,"two"]',
      );

      expect(source, contains(jsonEncode('async (a, b) => a + b')));
      expect(source, contains('const __zuraffaArgs = [1,"two"];'));
    });

    test('awaits the result and calls a function completion value', () {
      final source = composeJavaScriptEvaluation('1 + 1');

      expect(source, contains('await __zuraffaResult'));
      expect(source, contains("typeof __zuraffaValue === 'function'"));
      expect(source, contains('__zuraffaValue(...__zuraffaArgs)'));
      expect(source, contains('return __zuraffaAwaited === undefined ? null'));
    });

    test('reports a thrown error as the exception marker', () {
      final source = composeJavaScriptEvaluation('throw new Error("boom")');

      expect(source, contains('__zuraffaException: true'));
      expect(source, contains('__zuraffaError.message'));
      expect(source, contains('__zuraffaError.stack'));
    });

    test('defaults to an empty argument list', () {
      expect(composeJavaScriptEvaluation('1'), contains('= [];'));
    });
  });
}
