import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'media_capture_state.zorphy.dart';

@ZorphyUnion()
abstract class $MediaCaptureState {}

@ZorphyUnion()
abstract class $MediaCaptureStarted implements $MediaCaptureState {
  bool get camera;
  bool get microphone;
}

@ZorphyUnion()
abstract class $MediaCaptureStopped implements $MediaCaptureState {
  bool get camera;
  bool get microphone;
}

@ZorphyUnion()
abstract class $MediaCaptureFailed implements $MediaCaptureState {
  String get code;
  String get message;
}
