import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/pending_credential/pending_credential.dart';

void main() {
  group('PendingCredential', () {
    test('descriptor carries the principal key', () {
      final baseline = PendingCredentialMockData.single();
      expect(PendingCredential.descriptor.principalKeyFields.length, 3);
      expect(
        PendingCredential.descriptor.principalKeyFields.first.name,
        'webViewId',
      );
      expect(
        PendingCredential.descriptor.principalKeyFields.last.name,
        'challengeId',
      );
      expect(PendingCredential.descriptor.encodeKey(baseline), {
        'webViewId': baseline.webViewId,
        'family': baseline.family,
        'challengeId': baseline.challengeId,
      });
      expect(PendingCredential.descriptor.validateKey(baseline).isOk, isTrue);
      expect(
        PendingCredential.descriptor.keyDigest(baseline),
        PendingCredential.descriptor.keyDigest(
          PendingCredentialMockData.single(),
        ),
      );
      expect(
        PendingCredential.descriptor.keyComponent(baseline, 'webViewId'),
        baseline.webViewId,
      );
    });
    test('a patch applies field by field', () {
      final baseline = PendingCredentialMockData.single();
      final patch = PendingCredentialMockData.samplePatch();
      final applied = patch.apply(baseline);
      expect(PendingCredentialPatch().isEmpty, isTrue);
      expect(
        PendingCredentialPatch.diff(baseline, applied).apply(baseline),
        applied,
      );
      final decoded = PendingCredentialPatch.fromWire(
        patch.toEnvelope(principalKey: baseline.principalKey),
      );
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull!.apply(baseline), applied);
    });
    test('a lens gets and sets one field', () {
      final baseline = PendingCredentialMockData.single();
      final other = PendingCredentialMockData.single(seed: 1);
      final lens = PendingCredential.lenses.kind;
      expect(lens.path, '/kind');
      expect(lens.get(baseline), baseline.kind);
      final updated = lens.set(baseline, other.kind);
      expect(updated, baseline.copyWith(kind: other.kind));
      expect(PendingCredentialFields.kind.pointer, '/kind');
      expect(PendingCredential.resolvePath('/kind'), isNotNull);
    });
    test('fromWire(toWire()) round-trips', () {
      final baseline = PendingCredentialMockData.single();
      final wire = baseline.toWire();
      final decoded = PendingCredential.fromWire(wire);
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull, baseline);
      expect(PendingCredential.descriptor.fromWire(wire).valueOrNull, baseline);
    });
    test('fromWire rejects a corrupt map', () {
      final wire = PendingCredentialMockData.single().toWire();
      wire.remove('webViewId');
      expect(PendingCredential.fromWire(wire).isOk, isFalse);
    });
  });
}
