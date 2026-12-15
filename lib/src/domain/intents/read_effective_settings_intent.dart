import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'read_effective_settings_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReadEffectiveSettingsIntent {
  String get webViewId;
  String? get requestNonce;
}
