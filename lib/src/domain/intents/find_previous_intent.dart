import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'find_previous_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $FindPreviousIntent {
  String get webViewId;
  String? get requestNonce;
}
