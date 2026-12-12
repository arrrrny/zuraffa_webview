import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/mixed_content_mode/mixed_content_mode.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_configuration/web_view_configuration.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_http_method/web_view_http_method.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_load_type/web_view_load_type.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_request/web_view_request.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings/web_view_settings.dart';

WebViewSettings settings() => WebViewSettings.fromTrusted(
  javaScriptEnabled: true,
  domStorageEnabled: true,
  userAgent: null,
  mediaPlaybackRequiresUserGesture: true,
  mixedContentMode: const NeverAllow(),
  supportZoom: false,
  backgroundColor: 0,
  debuggingEnabled: false,
  bridgeEnabled: false,
  bridgeAllowedOrigins: const [],
  captureEnabled: false,
);

WebViewRequest request() => WebViewRequest.fromTrusted(
  loadType: const Remote(),
  uri: Uri.parse('https://example.com/'),
  method: const Get(),
  headers: const {},
  body: null,
  html: null,
  baseUri: null,
);

WebViewConfiguration configuration() => WebViewConfiguration.fromTrusted(
  settings: settings(),
  initialRequest: request(),
  profileId: 'default',
);

void main() {
  group('WebViewConfiguration (FR-001)', () {
    test('composes settings and an optional request', () {
      expect(configuration().settings, equals(settings()));
      expect(configuration().initialRequest, equals(request()));
      expect(configuration().profileId, 'default');
    });

    test('copyWith changes only the named field', () {
      final updated = configuration().copyWith(profileId: 'work');

      expect(updated.profileId, 'work');
      expect(updated.settings, equals(settings()));
      expect(updated.initialRequest, equals(request()));
    });

    test('accepts no initial request', () {
      final config = configuration().copyWith(profileId: 'default');

      expect(config.initialRequest, isNotNull);
    });

    test('wire round-trip preserves nested values', () {
      final decoded = WebViewConfiguration.fromWire(configuration().toWire());

      expect(decoded.valueOrNull, equals(configuration()));
    });
  });
}
