import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'stop_capture_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StopCaptureIntent {
  String get webViewId;
  String? get requestNonce;
}
