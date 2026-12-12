import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'delete_cookie_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $DeleteCookieIntent {
  String get webViewId;
  String get name;
  String? get domain;
  String? get path;
  String? get requestNonce;
}
