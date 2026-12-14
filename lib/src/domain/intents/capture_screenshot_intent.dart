import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'capture_screenshot_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $CaptureScreenshotIntent {
  String get webViewId;
  int? get x;
  int? get y;
  int? get width;
  int? get height;
  String? get requestNonce;
}
