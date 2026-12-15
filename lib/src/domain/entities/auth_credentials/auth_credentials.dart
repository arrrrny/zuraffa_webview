import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'auth_credentials.zorphy.dart';

@ZorphyEntity(
  principalKey: [#host, #realm, #username],
  schemaVersion: 2,
  migrateWireName: #migrateAuthCredentialsWire,
)
abstract class $AuthCredentials {
  String get host;
  String get realm;
  @ZorphyRedacted()
  String get username;
  @ZorphyRedacted()
  String get password;
}

/// Upcasts persisted credentials written before schema v2.
///
/// v1 stored no `realm` (HTTP auth realms are optional on every host), so a
/// stored credential decodes with the empty realm instead of failing.
Map<String, Object?> migrateAuthCredentialsWire(
  Map<String, Object?> raw,
  int fromVersion,
) {
  final migrated = Map<String, Object?>.of(raw);
  if (fromVersion < 2) {
    migrated['realm'] ??= '';
  }
  return migrated;
}
