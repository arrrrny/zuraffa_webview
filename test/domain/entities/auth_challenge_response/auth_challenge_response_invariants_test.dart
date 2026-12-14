import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_challenge_response/auth_challenge_response.dart';

void main() {
  group('AuthChallengeResponse (FR-002, FR-004..FR-007)', () {
    test('the ten answers are distinct leaves', () {
      final answers = <AuthChallengeResponse>[
        HttpAuthProvided.fromTrusted(username: 'u', password: 'p'),
        HttpAuthCancelled.fromTrusted(),
        ClientCertProvided.fromTrusted(certificateChainJson: '[]'),
        ClientCertCancelled.fromTrusted(),
        ServerTrustAccepted.fromTrusted(),
        ServerTrustRejected.fromTrusted(),
        SslErrorProceeded.fromTrusted(),
        SslErrorCancelled.fromTrusted(),
        SafeBrowsingAllowed.fromTrusted(),
        SafeBrowsingBlocked.fromTrusted(),
      ];

      expect(answers.toSet(), hasLength(10));
    });

    test('HTTP credentials carry the user and password', () {
      final provided = HttpAuthProvided.fromTrusted(
        username: 'user',
        password: 'secret',
      );

      expect(provided.username, 'user');
      expect(provided.password, 'secret');
    });

    test('a client certificate carries its chain and optional key', () {
      final provided = ClientCertProvided.fromTrusted(
        certificateChainJson: '["cert"]',
        keyJson: '{"pem":"key"}',
      );
      final withoutKey = ClientCertProvided.fromTrusted(
        certificateChainJson: '["cert"]',
      );

      expect(provided.certificateChainJson, '["cert"]');
      expect(provided.keyJson, '{"pem":"key"}');
      expect(withoutKey.keyJson, isNull);
    });

    test('wire round-trip preserves each answer', () {
      final answers = <AuthChallengeResponse>[
        HttpAuthProvided.fromTrusted(username: 'u', password: 'p'),
        HttpAuthCancelled.fromTrusted(),
        ClientCertProvided.fromTrusted(
          certificateChainJson: '["cert"]',
          keyJson: '{"pem":"key"}',
        ),
        ClientCertCancelled.fromTrusted(),
        ServerTrustAccepted.fromTrusted(),
        ServerTrustRejected.fromTrusted(),
        SslErrorProceeded.fromTrusted(),
        SslErrorCancelled.fromTrusted(),
        SafeBrowsingAllowed.fromTrusted(),
        SafeBrowsingBlocked.fromTrusted(),
      ];

      for (final answer in answers) {
        expect(
          AuthChallengeResponse.fromWire(answer.toWire()).valueOrNull,
          equals(answer),
        );
      }
    });
  });
}
