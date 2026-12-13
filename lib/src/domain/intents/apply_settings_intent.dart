import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'apply_settings_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ApplySettingsIntent {
  String get webViewId;
  String get settingsJson;
  String? get requestNonce;
}
