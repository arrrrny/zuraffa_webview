import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/browser_chrome_options/browser_chrome_options.dart';

BrowserChromeOptions chrome({bool showToolbar = true}) =>
    BrowserChromeOptions.fromTrusted(
      title: 'Docs',
      showToolbar: showToolbar,
      backgroundColor: 0xFFFFFFFF,
      foregroundColor: 0xFF000000,
      showShareAction: false,
      showCopyAction: true,
    );

void main() {
  group('BrowserChromeOptions (FR-031)', () {
    test('carries every chrome option', () {
      final c = chrome();

      expect(c.title, 'Docs');
      expect(c.showToolbar, isTrue);
      expect(c.backgroundColor, 0xFFFFFFFF);
      expect(c.showShareAction, isFalse);
      expect(c.showCopyAction, isTrue);
    });

    test('equality is structural', () {
      expect(chrome(), equals(chrome()));
      expect(chrome(), isNot(equals(chrome(showToolbar: false))));
    });

    test('wire round-trip preserves the options', () {
      final decoded = BrowserChromeOptions.fromWire(chrome().toWire());

      expect(decoded.valueOrNull, equals(chrome()));
    });
  });
}
