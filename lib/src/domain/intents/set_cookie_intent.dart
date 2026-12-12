import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'set_cookie_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $SetCookieIntent {
  String get webViewId;
  String get name;
  String get value;
  String get domain;
  String get path;
  String? get expiresAt;
  bool get secure;
  bool get httpOnly;
  String get sameSite;
  String? get requestNonce;
}
