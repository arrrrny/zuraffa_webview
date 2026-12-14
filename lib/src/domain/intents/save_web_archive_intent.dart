import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'save_web_archive_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $SaveWebArchiveIntent {
  String get webViewId;
  String? get requestNonce;
}
