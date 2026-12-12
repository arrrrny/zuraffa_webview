import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'open_browser_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $OpenBrowserIntent {
  String get url;
  String? get chromeJson;
  String? get requestNonce;
}
