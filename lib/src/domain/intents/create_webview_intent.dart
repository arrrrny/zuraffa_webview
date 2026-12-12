import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'create_webview_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $CreateWebViewIntent {
  String get profileId;
  String? get initialUrl;
  String get settingsJson;
  String? get instanceId;
}
