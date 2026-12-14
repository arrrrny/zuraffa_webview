import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_web_history_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReadWebHistoryIntent {
  String get webViewId;
  String? get requestNonce;
}
