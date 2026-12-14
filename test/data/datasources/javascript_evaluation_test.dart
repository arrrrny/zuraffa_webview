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
  });
}
