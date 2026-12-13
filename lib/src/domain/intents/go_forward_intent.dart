import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'go_forward_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $GoForwardIntent {
  String get webViewId;
  String? get requestNonce;
}
