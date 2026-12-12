import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_view_settings.zorphy.dart';

@ZorphyValue()
abstract class $WebViewSettings {
  bool get javaScriptEnabled;
  bool get domStorageEnabled;
  String? get userAgent;
  bool get mediaPlaybackRequiresUserGesture;
  String get mixedContentMode;
  bool get supportZoom;
  int get backgroundColor;
  bool get debuggingEnabled;
  bool get bridgeEnabled;
  List<String> get bridgeAllowedOrigins;
  bool get captureEnabled;
}
