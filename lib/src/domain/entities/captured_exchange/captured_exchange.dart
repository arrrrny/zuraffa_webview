import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'captured_exchange.zorphy.dart';

@ZorphyValue()
abstract class $CapturedExchange {
  String get id;
  String get webViewId;
  Uri get requestUri;
  String get method;
  Map<String, String> get requestHeaders;
  int? get statusCode;
  Map<String, String> get responseHeaders;
  String? get contentType;
  int get sizeBytes;
  DateTime get startedAt;
  int get durationMs;
  String? get body;
  List<String> get redactedFields;
}
