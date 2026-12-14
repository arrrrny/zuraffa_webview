import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'stop_media_capture_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StopMediaCaptureIntent {
  String get webViewId;
  String? get requestNonce;
}
