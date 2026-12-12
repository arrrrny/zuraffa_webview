import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'web',
  supportedOperations: const ['loadRequest', 'reload'],
  supportsEmbedded: true,
  supportsHeadless: false,
  supportsBrowser: true,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes: null,
);

void main() {
  group('PlatformCapabilities (FR-046)', () {
    test('carries the descriptor fields and compares structurally', () {
      expect(capabilities().platform, 'web');
      expect(capabilities().supportedOperations, ['loadRequest', 'reload']);
      expect(capabilities(), equals(capabilities()));
      expect(
        capabilities().copyWith(supportsBridge: true),
        isNot(equals(capabilities())),
      );
    });

    test('wire round-trip preserves the operation list', () {
      final decoded = PlatformCapabilities.fromWire(capabilities().toWire());

      expect(decoded.valueOrNull, equals(capabilities()));
    });
  });
}
