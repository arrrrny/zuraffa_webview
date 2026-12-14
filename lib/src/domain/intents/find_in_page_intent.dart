import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'find_in_page_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $FindInPageIntent {
  String get webViewId;
  String get query;
  String? get requestNonce;
}
