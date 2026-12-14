import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';

void main() {
  group('PasskeyResult (FR-002)', () {
    test('a credential carries the page credential JSON', () {
      final value = PasskeyCredential.fromTrusted(
        credentialJson: '{"id":"credential"}',
      );

      expect(value.credentialJson, '{"id":"credential"}');
    });

    test('a cancellation is typed and carries nothing', () {
      final value = PasskeyCancelled.fromTrusted();

      expect(value, isA<PasskeyResult>());
    });

    test('a failure carries its code and message', () {
      final value = PasskeyFailed.fromTrusted(
        code: 'webview.cancelled',
        message: 'The user cancelled',
      );

      expect(value.code, 'webview.cancelled');
      expect(value.message, 'The user cancelled');
    });

    test('wire round-trip preserves each variant', () {
      final variants = <PasskeyResult>[
        PasskeyCredential.fromTrusted(credentialJson: '{"id":"credential"}'),
        PasskeyCancelled.fromTrusted(),
        PasskeyFailed.fromTrusted(code: 'c', message: 'm'),
      ];

      for (final variant in variants) {
        expect(
          PasskeyResult.fromWire(variant.toWire()).valueOrNull,
          equals(variant),
        );
      }
    });
  });
}
