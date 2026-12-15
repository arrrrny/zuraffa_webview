import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job/print_job.dart';

void main() {
  group('PrintJob', () {
    test('descriptor carries the principal key', () {
      final baseline = PrintJobMockData.single();
      expect(PrintJob.descriptor.principalKeyFields.single.name, 'id');
      expect(baseline.principalKey, baseline.id);
      expect(PrintJob.descriptor.encodeKey(baseline), {'id': baseline.id});
      expect(PrintJob.descriptor.validateKey(baseline).isOk, isTrue);
      expect(
        PrintJob.descriptor.keyDigest(baseline),
        PrintJob.descriptor.keyDigest(PrintJobMockData.single()),
      );
      expect(PrintJob.descriptor.keyComponent(baseline, 'id'), baseline.id);
    });
    test('a patch applies field by field', () {
      final baseline = PrintJobMockData.single();
      final patch = PrintJobMockData.samplePatch();
      final applied = patch.apply(baseline);
      expect(PrintJobPatch().isEmpty, isTrue);
      expect(PrintJobPatch.diff(baseline, applied).apply(baseline), applied);
      final decoded = PrintJobPatch.fromWire(
        patch.toEnvelope(principalKey: baseline.principalKey),
      );
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull!.apply(baseline), applied);
    });
    test('a lens gets and sets one field', () {
      final baseline = PrintJobMockData.single();
      final other = PrintJobMockData.single(seed: 1);
      final lens = PrintJob.lenses.state;
      expect(lens.path, '/state');
      expect(lens.get(baseline), baseline.state);
      final updated = lens.set(baseline, other.state);
      expect(updated, baseline.copyWith(state: other.state));
      expect(PrintJobFields.state.pointer, '/state');
      expect(PrintJob.resolvePath('/state'), isNotNull);
    });
    test('fromWire(toWire()) round-trips', () {
      final baseline = PrintJobMockData.single();
      final wire = baseline.toWire();
      final decoded = PrintJob.fromWire(wire);
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull, baseline);
      expect(PrintJob.descriptor.fromWire(wire).valueOrNull, baseline);
    });
    test('fromWire rejects a corrupt map', () {
      final wire = PrintJobMockData.single().toWire();
      wire.remove('id');
      expect(PrintJob.fromWire(wire).isOk, isFalse);
    });
  });
}
