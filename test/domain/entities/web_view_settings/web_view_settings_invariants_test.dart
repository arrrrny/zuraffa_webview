import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/mixed_content_mode/mixed_content_mode.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings/web_view_settings.dart';

WebViewSettings settings({bool supportZoom = false}) =>
    WebViewSettings.fromTrusted(
      javaScriptEnabled: true,
      domStorageEnabled: true,
      userAgent: null,
      mediaPlaybackRequiresUserGesture: true,
      mixedContentMode: const NeverAllow(),
      supportZoom: supportZoom,
      backgroundColor: 0,
      debuggingEnabled: false,
      bridgeEnabled: false,
      bridgeAllowedOrigins: const [],
      captureEnabled: false,
    );

void main() {
  group('WebViewSettings (FR-010)', () {
    test('copyWith changes only the named field', () {
      final base = settings();

      final updated = base.copyWith(supportZoom: true);

      expect(updated.supportZoom, isTrue);
      expect(updated.javaScriptEnabled, base.javaScriptEnabled);
      expect(updated.domStorageEnabled, base.domStorageEnabled);
      expect(updated.mixedContentMode, base.mixedContentMode);
      expect(updated.bridgeEnabled, base.bridgeEnabled);
    });

    test('equality is structural, including the origin list', () {
      expect(settings(), equals(settings()));
      expect(settings(), isNot(equals(settings(supportZoom: true))));
      expect(
        settings().copyWith(bridgeAllowedOrigins: const ['https://a.test']),
        isNot(equals(settings())),
      );
    });
  });
}
