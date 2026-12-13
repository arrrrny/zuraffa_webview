import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'stop_loading_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StopLoadingIntent {
  String get webViewId;
  String? get requestNonce;
}
