import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_page_info_intent.zorphy.dart';

@ZorphyIntent(replaySafe: true)
abstract class $ReadPageInfoIntent {
  String get webViewId;
  String? get requestNonce;
}
