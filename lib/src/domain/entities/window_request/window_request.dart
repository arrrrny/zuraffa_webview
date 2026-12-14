import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'window_request.zorphy.dart';

@ZorphyValue()
abstract class $WindowRequest {
  String get targetUrl;
  String get windowFeaturesJson;
}
