import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'go_back_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $GoBackIntent {
  String get webViewId;
  String? get requestNonce;
}
