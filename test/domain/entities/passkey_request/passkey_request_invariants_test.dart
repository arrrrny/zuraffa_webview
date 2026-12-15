import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_request/passkey_request.dart';

PasskeyRequest request({String requestId = 'p1', String kind = 'create'}) =>
    PasskeyRequest.fromTrusted(
      requestId: requestId,
      kind: kind,
      relyingParty: 'a.test',
      challenge: 'Y2hhbGxlbmdl',
      userJson: '{"id":"u1"}',
      optionsJson: '{"userVerification":"required"}',
    );

void main() {
  group('PasskeyRequest (FR-001)', () {
    test('carries the ceremony, relying party and options', () {
      final value = request();

      expect(value.requestId, 'p1');
      expect(value.kind, 'create');
      expect(value.relyingParty, 'a.test');
      expect(value.challenge, 'Y2hhbGxlbmdl');
      expect(value.userJson, '{"id":"u1"}');
      expect(value.optionsJson, '{"userVerification":"required"}');
    });

    test('the user is optional', () {
      final value = PasskeyRequest.fromTrusted(
        requestId: 'p2',
        kind: 'get',
        relyingParty: 'a.test',
        challenge: 'Y2hhbGxlbmdl',
        userJson: null,
        optionsJson: '{}',
      );

      expect(value.userJson, isNull);
    });

    test('equality is structural', () {
      expect(request(), equals(request()));
      expect(request(), isNot(equals(request(requestId: 'p2'))));
      expect(request(), isNot(equals(request(kind: 'get'))));
    });

    test('wire round-trip preserves every field', () {
      expect(
        PasskeyRequest.fromWire(request().toWire()).valueOrNull,
        equals(request()),
      );
    });
  });
}
