import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'window_request.zorphy.dart';

@ZorphyValue()
abstract class $WindowRequest {
  @ZorphyMock(preset: ZorphyMockPresets.url)
  String get targetUrl;
  String get windowFeaturesJson;
}
