import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';

/// Exhaustive, default-free switch over the injection-content union.
String describe(InjectionContent content) => switch (content) {
  StringInjection() => 'string',
  AssetInjection() => 'asset',
  UrlInjection() => 'url',
};

void main() {
  group('InjectionContent (FR-008, FR-009)', () {
    test('is a closed union with one leaf per source', () {
      expect(
        [
          describe(StringInjection.fromTrusted(content: 'a { color: red; }')),
          describe(AssetInjection.fromTrusted(assetPath: 'assets/a.css')),
          describe(UrlInjection.fromTrusted(url: 'https://a.test/a.css')),
        ],
        ['string', 'asset', 'url'],
      );
    });

    test('carries its source and compares structurally', () {
      expect(
        StringInjection.fromTrusted(content: 'x'),
        equals(StringInjection.fromTrusted(content: 'x')),
      );
      expect(
        StringInjection.fromTrusted(content: 'x'),
        isNot(equals(AssetInjection.fromTrusted(assetPath: 'x'))),
      );
    });

    test('wire round-trip preserves every leaf', () {
      final cases = <InjectionContent>[
        StringInjection.fromTrusted(content: 'body { margin: 0; }'),
        AssetInjection.fromTrusted(assetPath: 'assets/a.js'),
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      ];
      for (final content in cases) {
        expect(
          InjectionContent.fromWire(content.toWire()).valueOrNull,
          equals(content),
        );
      }
    });
  });
}
