import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_cookies_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReadCookiesIntent {
  String get webViewId;
  String get url;
  String? get requestNonce;
}
