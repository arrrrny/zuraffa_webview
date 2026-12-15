import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

part 'cookie.zorphy.dart';

@ZorphyEntity(
  principalKey: [#domain, #path, #name],
  schemaVersion: 2,
  migrateWireName: #migrateCookieWire,
)
abstract class $Cookie {
  String get name;
  @ZorphyRedacted()
  String get value;
  String get domain;
  String get path;
  DateTime? get expiresAt;
  bool get secure;
  bool get httpOnly;
  SameSitePolicy get sameSite;
}

/// Upcasts a persisted cookie written before schema v2.
///
/// v1 predates the persisted [SameSitePolicy], so a stored cookie without one
/// decodes as [LaxPolicy] - the browser default - instead of failing the
/// boundary.
Map<String, Object?> migrateCookieWire(
  Map<String, Object?> raw,
  int fromVersion,
) {
  final migrated = Map<String, Object?>.of(raw);
  if (fromVersion < 2) {
    migrated['sameSite'] ??= const LaxPolicy().toWire();
  }
  return migrated;
}
