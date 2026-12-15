import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_navigation_state_intent.zorphy.dart';

@ZorphyIntent(replaySafe: true)
abstract class $ReadNavigationStateIntent {
  String get webViewId;
  String? get requestNonce;
}
