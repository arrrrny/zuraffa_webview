import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/javascript_evaluation.dart';

void main() {
  group('composeStyleInjection (FR-008)', () {
    const css = 'p::after { content: "\\""; }';

    test('embeds the CSS as a JSON string literal', () {
      final source = composeStyleInjection(css);

      expect(source, contains(jsonEncode(css)));
    });

    test('applies to the head now or on DOMContentLoaded', () {
      final source = composeStyleInjection(css);

      expect(source, contains("createElement('style')"));
      expect(source, contains('document.head'));
      expect(source, contains('DOMContentLoaded'));
    });

    test('the injected script keeps its exact contract lines', () {
      final source = composeStyleInjection('p{}');

      for (final line in <String>[
        "style.setAttribute('data-zuraffa-injected', '');",
        '(document.head || document.documentElement).appendChild(style);',
        'if (document.head) {',
        '__zuraffaApply();',
        "document.addEventListener('DOMContentLoaded', __zuraffaApply, {",
        'once: true',
      ]) {
        expect(source, contains(line), reason: line);
      }
    });
  });
}
