import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'open_web_archive_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $OpenWebArchiveIntent {
  String get webViewId;
  List<int> get data;
  String get mimeType;
  String? get requestNonce;
}
