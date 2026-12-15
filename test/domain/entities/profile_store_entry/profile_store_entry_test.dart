import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/profile_store_entry/profile_store_entry.dart';

void main() {
  group('ProfileStoreEntry', () {
    test('descriptor carries the principal key', () {
      final baseline = ProfileStoreEntryMockData.single();
      expect(
        ProfileStoreEntry.descriptor.principalKeyFields.single.name,
        'profileId',
      );
      expect(baseline.principalKey, baseline.profileId);
      expect(ProfileStoreEntry.descriptor.encodeKey(baseline), {
        'profileId': baseline.profileId,
      });
      expect(ProfileStoreEntry.descriptor.validateKey(baseline).isOk, isTrue);
      expect(
        ProfileStoreEntry.descriptor.keyDigest(baseline),
        ProfileStoreEntry.descriptor.keyDigest(
          ProfileStoreEntryMockData.single(),
        ),
      );
      expect(
        ProfileStoreEntry.descriptor.keyComponent(baseline, 'profileId'),
        baseline.profileId,
      );
    });
    test('a patch applies field by field', () {
      final baseline = ProfileStoreEntryMockData.single();
      final patch = ProfileStoreEntryMockData.samplePatch();
      final applied = patch.apply(baseline);
      expect(ProfileStoreEntryPatch().isEmpty, isTrue);
      expect(
        ProfileStoreEntryPatch.diff(baseline, applied).apply(baseline),
        applied,
      );
      final decoded = ProfileStoreEntryPatch.fromWire(
        patch.toEnvelope(principalKey: baseline.principalKey),
      );
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull!.apply(baseline), applied);
    });
    test('a lens gets and sets one field', () {
      final baseline = ProfileStoreEntryMockData.single();
      final other = ProfileStoreEntryMockData.single(seed: 1);
      final lens = ProfileStoreEntry.lenses.storeKey;
      expect(lens.path, '/storeKey');
      expect(lens.get(baseline), baseline.storeKey);
      final updated = lens.set(baseline, other.storeKey);
      expect(updated, baseline.copyWith(storeKey: other.storeKey));
      expect(ProfileStoreEntryFields.storeKey.pointer, '/storeKey');
      expect(ProfileStoreEntry.resolvePath('/storeKey'), isNotNull);
    });
    test('fromWire(toWire()) round-trips', () {
      final baseline = ProfileStoreEntryMockData.single();
      final wire = baseline.toWire();
      final decoded = ProfileStoreEntry.fromWire(wire);
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull, baseline);
      expect(ProfileStoreEntry.descriptor.fromWire(wire).valueOrNull, baseline);
    });
    test('fromWire rejects a corrupt map', () {
      final wire = ProfileStoreEntryMockData.single().toWire();
      wire.remove('profileId');
      expect(ProfileStoreEntry.fromWire(wire).isOk, isFalse);
    });
  });
}
