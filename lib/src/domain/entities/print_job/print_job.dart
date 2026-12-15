import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';

part 'print_job.zorphy.dart';

@ZorphyEntity(
  principalKey: [#webViewId, #id],
  schemaVersion: 2,
  migrateWireName: #migratePrintJobWire,
)
abstract class $PrintJob {
  String get webViewId;
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;
  String get name;
  PrintJobState get state;
}

/// Upcasts a persisted print job written before schema v2.
///
/// v1 had no owning view on the wire, so a stored job upcasts with an empty
/// [PrintJob.webViewId] rather than failing the boundary.
Map<String, Object?> migratePrintJobWire(
  Map<String, Object?> raw,
  int fromVersion,
) {
  final migrated = Map<String, Object?>.of(raw);
  if (fromVersion < 2) {
    migrated['webViewId'] ??= '';
  }
  return migrated;
}
