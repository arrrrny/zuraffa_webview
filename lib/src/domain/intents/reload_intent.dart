import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'reload_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReloadIntent {
  String get webViewId;
  String? get requestNonce;
}
