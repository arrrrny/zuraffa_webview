import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'captured_exchange.zorphy.dart';

@ZorphyValue()
abstract class $CapturedExchange {
  @ZorphyMock(preset: ZorphyMockPresets.uuid)
  String get id;
  String get webViewId;
  Uri get requestUri;
  String get method;
  @ZorphyRedacted()
  Map<String, String> get requestHeaders;
  int? get statusCode;
  @ZorphyRedacted()
  Map<String, String> get responseHeaders;
  String? get contentType;
  int get sizeBytes;
  DateTime get startedAt;
  int get durationMs;
  @ZorphyRedacted()
  String? get body;
  List<String> get redactedFields;
}
