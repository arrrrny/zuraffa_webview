import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'close_browser_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $CloseBrowserIntent {
  String get webViewId;
  String? get requestNonce;
}
