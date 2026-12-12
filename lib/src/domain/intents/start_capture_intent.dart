import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'start_capture_intent.zorphy.dart';

@ZorphyIntent(replaySafe: false)
abstract class $StartCaptureIntent {
  String get webViewId;
  int? get capacity;
  int? get bodyByteLimit;
  String? get requestNonce;
}
