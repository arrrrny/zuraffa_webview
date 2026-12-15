import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job/print_job.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';

/// A seedable baseline.
///
/// The generated mock cannot seed the [PrintJobState] union on the current
/// generator, so the entity is built explicitly instead of through
/// `PrintJobMockData`.
PrintJob baseline({int seed = 0}) => PrintJob.fromTrusted(
  webViewId: 'w$seed',
  id: 'id-$seed',
  name: 'name-$seed',
  state: PrintJobQueued(),
);

PrintJobPatch patchOf(PrintJob job) =>
    PrintJobPatch().withName('${job.name}-patched');

void main() {
  group('PrintJob', () {
    test('descriptor carries the principal key', () {
      final job = baseline();
      expect(
        PrintJob.descriptor.principalKeyFields.map((field) => field.name),
        <String>['webViewId', 'id'],
      );
      expect(job.principalKey, (webViewId: job.webViewId, id: job.id));
      expect(PrintJob.descriptor.encodeKey(job), <String, Object?>{
        'webViewId': job.webViewId,
        'id': job.id,
      });
      expect(PrintJob.descriptor.validateKey(job).isOk, isTrue);
      expect(
        PrintJob.descriptor.keyDigest(job),
        PrintJob.descriptor.keyDigest(baseline()),
      );
      expect(PrintJob.descriptor.keyComponent(job, 'id'), job.id);
      expect(PrintJob.descriptor.keyComponent(job, 'webViewId'), job.webViewId);
    });
    test('a patch applies field by field', () {
      final job = baseline();
      final patch = patchOf(job);
      final applied = patch.apply(job);
      expect(PrintJobPatch().isEmpty, isTrue);
      expect(PrintJobPatch.diff(job, applied).apply(job), applied);
      final decoded = PrintJobPatch.fromWire(
        patch.toEnvelope(principalKey: job.principalKey),
      );
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull!.apply(job), applied);
    });
    test('a lens gets and sets one field', () {
      final job = baseline();
      final other = baseline(seed: 1);
      final lens = PrintJob.lenses.state;
      expect(lens.path, '/state');
      expect(lens.get(job), job.state);
      final updated = lens.set(job, other.state);
      expect(updated, job.copyWith(state: other.state));
      expect(PrintJobFields.state.pointer, '/state');
      expect(PrintJob.resolvePath('/state'), isNotNull);
    });
    test('fromWire(toWire()) round-trips', () {
      final job = baseline();
      final wire = job.toWire();
      final decoded = PrintJob.fromWire(wire);
      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull, job);
      expect(PrintJob.descriptor.fromWire(wire).valueOrNull, job);
    });
    test('fromWire rejects a corrupt map', () {
      final wire = baseline().toWire();
      wire.remove('id');
      expect(PrintJob.fromWire(wire).isOk, isFalse);
    });
  });
}
