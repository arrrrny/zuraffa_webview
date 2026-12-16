import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_settings_policy.dart';

void main() {
  const policy = WebViewSettingsPolicy();

  Map<String, Object?> decode(String json) =>
      (jsonDecode(json) as Map).cast<String, Object?>();

  group('WebViewSettingsPolicy (FR-011, FR-037)', () {
    test('a runtime instance resolves like the canonical one', () {
      // Construct at runtime on purpose: a const-only construction is folded
      // away by the compiler, so the constructor line has no stable coverage.
      final runtimePolicy = WebViewSettingsPolicy();

      expect(
        runtimePolicy.resolve('{}').valueOrNull,
        policy.resolve('{}').valueOrNull,
      );
    });

    test('an empty payload resolves to the documented defaults', () {
      final resolved = policy.resolve('{}');

      expect(resolved.isOk, isTrue);
      expect(decode(resolved.valueOrNull!), {
        'javaScriptEnabled': true,
        'domStorageEnabled': true,
        'bridgeEnabled': false,
        'captureEnabled': false,
        'debuggingEnabled': false,
        'mixedContentMode': 'neverAllow',
      });
    });

    test('supplied values override the defaults', () {
      final resolved = policy.resolve(
        '{"javaScriptEnabled":false,"mixedContentMode":"alwaysAllow"}',
      );

      final settings = decode(resolved.valueOrNull!);
      expect(settings['javaScriptEnabled'], isFalse);
      expect(settings['mixedContentMode'], 'alwaysAllow');
      expect(settings['domStorageEnabled'], isTrue);
    });

    test('the bridge needs at least one allowed origin', () {
      final none = policy.resolve('{"bridgeEnabled":true}');
      final empty = policy.resolve(
        '{"bridgeEnabled":true,"bridgeAllowedOrigins":[]}',
      );
      final one = policy.resolve(
        '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
      );

      expect(none.errorOrNull?.code, 'webview.invalidRequest');
      expect(empty.errorOrNull?.code, 'webview.invalidRequest');
      expect(one.isOk, isTrue);
    });

    test('the diff carries only the changed settings', () {
      expect(policy.diff('{}', '{"javaScriptEnabled":false}'), {
        'javaScriptEnabled': false,
      });
      expect(policy.diff('{}', '{"mixedContentMode":"neverAllow"}'), isEmpty);
      expect(
        policy.diff(
          '{"bridgeEnabled":false}',
          '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
        ),
        {
          'bridgeEnabled': true,
          'bridgeAllowedOrigins': ['https://a.test'],
        },
      );
      expect(policy.diff('not json', '{}'), isEmpty);
    });

    test('the diff reads every mixed-content variant by name', () {
      expect(
        policy.diff(
          '{"mixedContentMode":"neverAllow"}',
          '{"mixedContentMode":"alwaysAllow"}',
        ),
        {'mixedContentMode': 'alwaysAllow'},
      );
      expect(
        policy.diff(
          '{"mixedContentMode":"alwaysAllow"}',
          '{"mixedContentMode":"compatibilityMode"}',
        ),
        {'mixedContentMode': 'compatibilityMode'},
      );
      expect(
        policy.diff(
          '{"mixedContentMode":"compatibilityMode"}',
          '{"mixedContentMode":"neverAllow"}',
        ),
        {'mixedContentMode': 'neverAllow'},
      );
    });

    test('a non-object or non-boolean flag is refused', () {
      expect(
        policy.resolve('not json').errorOrNull?.code,
        'webview.invalidRequest',
      );
      expect(policy.resolve('[]').errorOrNull?.code, 'webview.invalidRequest');
      expect(
        policy.resolve('{"bridgeEnabled":"yes"}').errorOrNull?.code,
        'webview.invalidRequest',
      );
    });
  });
  group('WebViewSettingsPolicy legacy diff (FR-011)', () {
    test('every legacy field is reported when it changed', () {
      const changed = <String, String>{
        'javaScriptEnabled': '{"javaScriptEnabled":false}',
        'domStorageEnabled': '{"domStorageEnabled":false}',
        'userAgent': '{"userAgent":"ua"}',
        'mediaPlaybackRequiresUserGesture':
            '{"mediaPlaybackRequiresUserGesture":false}',
        'mixedContentMode': '{"mixedContentMode":"alwaysAllow"}',
        'supportZoom': '{"supportZoom":false}',
        'backgroundColor': '{"backgroundColor":1}',
        'debuggingEnabled': '{"debuggingEnabled":true}',
        'bridgeEnabled':
            '{"bridgeEnabled":true,"bridgeAllowedOrigins":["https://a.test"]}',
        'bridgeAllowedOrigins': '{"bridgeAllowedOrigins":["https://a.test"]}',
        'captureEnabled': '{"captureEnabled":true}',
      };

      for (final entry in changed.entries) {
        expect(
          policy.diff('{}', entry.value),
          contains(entry.key),
          reason: entry.key,
        );
      }
    });

    test('a list field compares by content, not identity', () {
      expect(
        policy.diff(
          '{"bridgeAllowedOrigins":["https://a.test"]}',
          '{"bridgeAllowedOrigins":["https://b.test"]}',
        ),
        contains('bridgeAllowedOrigins'),
      );
      expect(
        policy.diff(
          '{"bridgeAllowedOrigins":["https://a.test"]}',
          '{"bridgeAllowedOrigins":["https://a.test"]}',
        ),
        isEmpty,
      );
    });
  });
}
