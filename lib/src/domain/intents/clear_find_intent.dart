import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'clear_find_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ClearFindIntent {
  String get webViewId;
  String? get requestNonce;
}
