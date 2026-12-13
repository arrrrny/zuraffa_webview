import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'create_headless_webview_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $CreateHeadlessWebViewIntent {
  String get profileId;
  String? get initialUrl;
  String get settingsJson;
  int? get maxLiveInstances;
  String? get requestNonce;
}
