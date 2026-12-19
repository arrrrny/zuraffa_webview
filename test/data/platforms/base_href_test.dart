import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/base_href.dart';

void main() {
  group('base href escaping', () {
    test('escapes every character that can end the attribute', () {
      expect(escapeHtmlAttribute('"\'<>&'), '&quot;&#39;&lt;&gt;&amp;');
    });

    test('a base URI with quotes and markup cannot break out', () {
      final tag = baseHrefTag(Uri.parse("https://a.test/?q='&x=<1>"));

      expect(tag, startsWith('<base href="'));
      expect(tag, endsWith('">'));
      expect(tag, isNot(contains("'")));
      expect(tag, isNot(contains('<1')));
      expect(tag, contains('&amp;'));
    });

    test('a benign base URI is inserted verbatim', () {
      expect(
        baseHrefTag(Uri.parse('https://a.test/x')),
        '<base href="https://a.test/x">',
      );
    });
  });
}
