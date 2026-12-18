import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/credential_challenge_registry.dart';
import 'package:zuraffa_webview/src/domain/entities/pending_credential/pending_credential.dart';

void main() {
  group('CredentialChallengeRegistry (FR-010, FR-008)', () {
    test('a tracked challenge is answerable under its kind', () {
      final registry = CredentialChallengeRegistry();

      expect(
        registry.track(
          'view-1',
          CredentialChallengeRegistry.authFamily,
          'challenge-1',
          'httpAuth',
        ),
        isTrue,
      );

      expect(
        registry.kindOf(
          'view-1',
          CredentialChallengeRegistry.authFamily,
          'challenge-1',
        ),
        'httpAuth',
      );
      expect(
        registry.contains(
          'view-1',
          CredentialChallengeRegistry.authFamily,
          'challenge-1',
        ),
        isTrue,
      );
    });

    test('a duplicate challenge id is refused', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'challenge-1', 'httpAuth');

      expect(
        registry.track('view-1', 'auth', 'challenge-1', 'serverTrust'),
        isFalse,
      );
      expect(registry.kindOf('view-1', 'auth', 'challenge-1'), 'httpAuth');
    });

    test('an empty challenge id is never tracked', () {
      final registry = CredentialChallengeRegistry();

      expect(registry.track('view-1', 'auth', '', 'httpAuth'), isFalse);
      expect(registry.kindOf('view-1', 'auth', ''), isNull);
    });

    test('an unknown challenge answers null', () {
      final registry = CredentialChallengeRegistry();

      expect(registry.kindOf('view-1', 'auth', 'missing'), isNull);
      expect(registry.contains('view-1', 'auth', 'missing'), isFalse);
    });

    test('the same id in two families is two pending challenges', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'shared', 'httpAuth');
      registry.track('view-1', 'passkey', 'shared', 'passkey');

      expect(registry.kindOf('view-1', 'auth', 'shared'), 'httpAuth');
      expect(registry.kindOf('view-1', 'passkey', 'shared'), 'passkey');
      expect(registry.kindOf('view-2', 'auth', 'shared'), isNull);
    });

    test('removing one challenge leaves its siblings pending', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'a', 'httpAuth');
      registry.track('view-1', 'auth', 'b', 'clientCert');

      expect(registry.remove('view-1', 'auth', 'a'), isTrue);
      expect(registry.remove('view-1', 'auth', 'a'), isFalse);
      expect(registry.kindOf('view-1', 'auth', 'a'), isNull);
      expect(registry.kindOf('view-1', 'auth', 'b'), 'clientCert');
    });

    test('the auth drain answers every row in arrival order and empties', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'a', 'httpAuth');
      registry.track('view-1', 'passkey', 'p', 'passkey');
      registry.track('view-1', 'auth', 'b', 'sslError');
      registry.track('view-2', 'auth', 'c', 'serverTrust');

      final drained = registry.drainAuth('view-1');

      expect(drained.map((row) => row.challengeId), ['a', 'b']);
      expect(drained.map((row) => row.kind), ['httpAuth', 'sslError']);
      expect(registry.drainAuth('view-1'), isEmpty);
      expect(registry.kindOf('view-1', 'passkey', 'p'), 'passkey');
      expect(registry.kindOf('view-2', 'auth', 'c'), 'serverTrust');
    });

    test('clearing a family drops only that family', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'a', 'httpAuth');
      registry.track('view-1', 'passkey', 'p', 'passkey');

      registry.clearFamily('view-1', 'passkey');

      expect(registry.kindOf('view-1', 'passkey', 'p'), isNull);
      expect(registry.kindOf('view-1', 'auth', 'a'), 'httpAuth');
    });

    test('the private store is seeded with the pending-credential type', () {
      final registry = CredentialChallengeRegistry();

      expect(
        registry.store.registry.typeNames,
        contains(PendingCredential.descriptor.typeName),
      );
    });

    test('an adopted store shares its rows with the registry', () {
      final registry = CredentialChallengeRegistry();
      final adopted = CredentialChallengeRegistry(store: registry.store);
      registry.track('view-1', 'auth', 'a', 'httpAuth');

      expect(adopted.kindOf('view-1', 'auth', 'a'), 'httpAuth');
    });

    test('an empty kind is never tracked', () {
      final registry = CredentialChallengeRegistry();

      expect(registry.track('view-1', 'auth', 'challenge-1', ''), isFalse);
      expect(registry.contains('view-1', 'auth', 'challenge-1'), isFalse);
    });

    test('clearing the auth family drops every auth challenge', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'a', 'httpAuth');
      registry.track('view-1', 'auth', 'b', 'sslError');
      registry.track('view-1', 'passkey', 'p', 'passkey');

      registry.clearFamily('view-1', CredentialChallengeRegistry.authFamily);

      expect(registry.pendingOf('view-1', 'auth'), isEmpty);
      expect(registry.kindOf('view-1', 'passkey', 'p'), 'passkey');
    });

    test('pendingOf keeps each family in arrival order', () {
      final registry = CredentialChallengeRegistry();
      registry.track('view-1', 'auth', 'a1', 'httpAuth');
      registry.track('view-1', 'passkey', 'p1', 'passkey');
      registry.track('view-1', 'auth', 'a2', 'clientCert');
      registry.track('view-1', 'passkey', 'p2', 'passkey');

      expect(
        registry.pendingOf('view-1', 'auth').map((row) => row.challengeId),
        ['a1', 'a2'],
      );
      expect(
        registry.pendingOf('view-1', 'passkey').map((row) => row.challengeId),
        ['p1', 'p2'],
      );
    });

    test(
      'the per-view family query plans on the [webViewId, family] index',
      () {
        final registry = CredentialChallengeRegistry();
        registry.track('view-1', 'auth', 'a', 'httpAuth');

        final plan = registry.store
            .query(PendingCredential.descriptor)
            .where(
              PendingCredentialFields.webViewId
                  .equals('view-1')
                  .and(
                    PendingCredentialFields.family.equals(
                      CredentialChallengeRegistry.authFamily,
                    ),
                  ),
            )
            .plan;

        expect(plan.isScan, isFalse);
        expect(plan.describe(), 'index webViewId, family (equality)');
      },
    );
  });
}
