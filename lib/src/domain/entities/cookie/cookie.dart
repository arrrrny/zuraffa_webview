import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

part 'cookie.zorphy.dart';

@ZorphyValue()
abstract class $Cookie {
  String get name;
  String get value;
  String get domain;
  String get path;
  DateTime? get expiresAt;
  bool get secure;
  bool get httpOnly;
  SameSitePolicy get sameSite;
}
