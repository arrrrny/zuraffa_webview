import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_view_request.zorphy.dart';

@ZorphyValue()
abstract class $WebViewRequest {
  String get loadType;
  Uri? get uri;
  String get method;
  Map<String, String> get headers;
  String? get body;
  String? get html;
  Uri? get baseUri;
}
