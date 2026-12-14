import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'reload_from_origin_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $ReloadFromOriginIntent {
  String get webViewId;
  String? get requestNonce;
}
