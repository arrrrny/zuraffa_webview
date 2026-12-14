import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'find_next_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $FindNextIntent {
  String get webViewId;
  String? get requestNonce;
}
