import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'go_to_history_entry_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $GoToHistoryEntryIntent {
  String get webViewId;
  int get index;
  String? get requestNonce;
}
