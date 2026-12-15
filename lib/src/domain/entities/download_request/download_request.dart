import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'download_request.zorphy.dart';

@ZorphyEntity(
  principalKey: [#url, #filename],
  schemaVersion: 2,
  migrateWireName: #migrateDownloadRequestWire,
)
abstract class $DownloadRequest {
  @ZorphyMock(preset: ZorphyMockPresets.url)
  String get url;
  String get mimeType;
  String get filename;
  String get disposition;
}

/// Upcasts a persisted download request written before schema v2.
///
/// v1 omitted the RFC 6266 `disposition`, whose default is `inline`.
Map<String, Object?> migrateDownloadRequestWire(
  Map<String, Object?> raw,
  int fromVersion,
) {
  final migrated = Map<String, Object?>.of(raw);
  if (fromVersion < 2) {
    migrated['disposition'] ??= 'inline';
  }
  return migrated;
}
