import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/testing.dart';

import 'package:zuraffa_webview/src/domain/entities/print_job/print_job.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/profile_store_entry/profile_store_entry.dart';

/// Proves one entity's generated wire boundary against the deterministic
/// 6-plane fuzz harness (ZFC-016).
///
/// The corpus is built from valid wire documents only, so every seed is a
/// document the boundary accepts by construction; every case the runner
/// derives from it (missing / null / wrong-type per field, plus the empty
/// document) must be refused with a typed [ZorphyBoundaryResult] error rather
/// than accepted, or thrown as a raw [TypeError].
///
/// Only entities whose every wire field is required are proved here: the
/// harness derives a missing/null case for every field and has no nullability
/// on [ZorphyEntityDescriptor.fields], so a nullable field's absent/null wire
/// (which is valid) would be reported as a leak. `WebViewHandle` (nullable
/// `settingsReport`) and `Cookie` (nullable `expiresAt`) are therefore not
/// covered until the harness learns nullability — reported upstream as
/// https://github.com/arrrrny/zuraffa_core/issues/372.
void _proveBoundary<T extends ZorphyEntityBase>({
  required String name,
  required ZorphyEntityDescriptor<T> descriptor,
  required List<Map<String, Object?>> Function() corpus,
}) {
  test('$name wire boundary refuses every malformed case', () {
    final seeds = corpus();
    expect(seeds, isNotEmpty);

    final report = ZfaBoundaryFuzzRunner<T>(
      descriptor: descriptor,
      corpus: seeds,
    ).run();

    expect(report.corpusSize, seeds.length);
    expect(report.rejected, isEmpty);
    expect(report.rows, isNotEmpty);
    expect(
      report.leakedCases,
      0,
      reason:
          'accepted malformed cases: '
          '${report.rows.where((row) => !row.refused).map((row) => '${row.probe.id} (${row.probe.category})').join(', ')}',
    );
    expect(report.passed, isTrue);
  });

  test('$name fuzz run is deterministic across runs', () {
    final seeds = corpus();

    final first = ZfaBoundaryFuzzRunner<T>(
      descriptor: descriptor,
      corpus: seeds,
    ).run();
    final second = ZfaBoundaryFuzzRunner<T>(
      descriptor: descriptor,
      corpus: seeds,
    ).run();

    expect(
      second.rows.map((row) => row.probe.id).toList(),
      first.rows.map((row) => row.probe.id).toList(),
    );
    expect(
      second.rows.map((row) => row.refused).toList(),
      first.rows.map((row) => row.refused).toList(),
    );
  });
}

void main() {
  group('ZfaBoundaryFuzzRunner (ZFC-016)', () {
    _proveBoundary<ProfileStoreEntry>(
      name: 'ProfileStoreEntry',
      descriptor: ProfileStoreEntry.descriptor,
      corpus: () => <Map<String, Object?>>[
        for (var seed = 0; seed < 5; seed++)
          ProfileStoreEntry.descriptor.toWire(
            ProfileStoreEntryMockData.single(seed: seed),
          ),
      ],
    );
    _proveBoundary<PrintJob>(
      name: 'PrintJob',
      descriptor: PrintJob.descriptor,
      corpus: () => <Map<String, Object?>>[
        for (var seed = 0; seed < 5; seed++)
          PrintJob.descriptor.toWire(
            PrintJob.fromTrusted(
              webViewId: 'webview-$seed',
              id: 'job-$seed',
              name: 'Print $seed',
              state: PrintJobStateMockData.single(seed: seed),
            ),
          ),
      ],
    );
  });
}
