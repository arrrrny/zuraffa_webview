import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'platform_capabilities.zorphy.dart';

@ZorphyValue()
abstract class $PlatformCapabilities {
  String get platform;
  List<String> get supportedOperations;
  bool get supportsEmbedded;
  bool get supportsHeadless;
  bool get supportsBrowser;
  bool get supportsBridge;
  bool get supportsCapture;
  bool get supportsInterception;
  bool get supportsFileAccess;
  String? get notes;
}
