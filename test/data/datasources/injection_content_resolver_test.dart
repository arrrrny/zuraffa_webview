import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/injection_content_resolver.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';

final class _FakeAssets extends AssetBundle {
  _FakeAssets({this.contents = const <String, String>{}});

  final Map<String, String> contents;

  @override
  Future<ByteData> load(String key) async {
    final value = contents[key];
    if (value == null) throw StateError('missing asset $key');
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(value)));
  }
}

void main() {
  group('InjectionContentResolver (FR-008..FR-010)', () {
    test('inline content is returned verbatim', () async {
      final resolved = await InjectionContentResolver().resolve(
        StringInjection.fromTrusted(content: 'body { margin: 0; }'),
      );

      expect(resolved.valueOrNull, 'body { margin: 0; }');
    });

    test('an oversized injection is a typed boundary failure', () async {
      final resolved = await InjectionContentResolver().resolve(
        StringInjection.fromTrusted(
          content: 'a' * (InjectionContentResolver.maxInjectionBytes + 1),
        ),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionTooLarge');
    });

    test('an asset is read through the injected bundle', () async {
      final resolver = InjectionContentResolver(
        assets: _FakeAssets(
          contents: const {'assets/a.css': 'p { color: red; }'},
        ),
      );

      final resolved = await resolver.resolve(
        AssetInjection.fromTrusted(assetPath: 'assets/a.css'),
      );

      expect(resolved.valueOrNull, 'p { color: red; }');
    });

    test('a missing asset is a typed failure', () async {
      final resolver = InjectionContentResolver(assets: _FakeAssets());

      final resolved = await resolver.resolve(
        AssetInjection.fromTrusted(assetPath: 'assets/missing.css'),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionAssetMissing');
      expect(resolved.errorOrNull?.message, contains('assets/missing.css'));
    });

    test('a URL is fetched by the injected fetcher', () async {
      final requested = <Uri>[];
      final resolver = InjectionContentResolver(
        fetch: (url) async {
          requested.add(url);
          return 'window.fromUrl = true;';
        },
      );

      final resolved = await resolver.resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js?v=1'),
      );

      expect(resolved.valueOrNull, 'window.fromUrl = true;');
      expect(requested.single.toString(), 'https://a.test/a.js?v=1');
    });

    test('a non-absolute or non-http URL is refused typed', () async {
      final resolver = InjectionContentResolver();

      for (final url in ['not a url', 'ftp://a.test/a.js', 'https:/no-host']) {
        final resolved = await resolver.resolve(
          UrlInjection.fromTrusted(url: url),
        );
        expect(
          resolved.errorOrNull?.code,
          'webview.invalidRequest',
          reason: url,
        );
      }
    });

    test('a URL without a configured fetcher is refused typed', () async {
      final resolved = await InjectionContentResolver().resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionFetchUnavailable');
    });

    test('a fetch timeout is a typed timeout', () async {
      final resolver = InjectionContentResolver(
        fetch: (url) async => throw TimeoutException('slow'),
      );

      final resolved = await resolver.resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionTimeout');
    });

    test('undecodable content is a typed parse failure', () async {
      final resolver = InjectionContentResolver(
        fetch: (url) async => throw const FormatException('bad utf-8'),
      );

      final resolved = await resolver.resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionParseFailed');
    });

    test('a parse failure names UTF-8 in its message', () async {
      final resolver = InjectionContentResolver(
        fetch: (url) async => throw const FormatException('bad bytes'),
      );

      final resolved = await resolver.resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(resolved.errorOrNull?.message, contains('UTF-8'));
    });

    test('any other fetch error is a typed fetch failure', () async {
      final resolver = InjectionContentResolver(
        fetch: (url) async => throw StateError('offline'),
      );

      final resolved = await resolver.resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionFetchFailed');
      expect(resolved.errorOrNull?.message, contains('offline'));
    });

    test('an oversized fetched body is a typed boundary failure', () async {
      final resolver = InjectionContentResolver(
        fetch: (url) async =>
            'a' * (InjectionContentResolver.maxInjectionBytes + 1),
      );

      final resolved = await resolver.resolve(
        UrlInjection.fromTrusted(url: 'https://a.test/a.js'),
      );

      expect(resolved.errorOrNull?.code, 'webview.injectionTooLarge');
    });
  });
}
