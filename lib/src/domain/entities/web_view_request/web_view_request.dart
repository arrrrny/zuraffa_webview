import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_http_method/web_view_http_method.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_load_type/web_view_load_type.dart';

part 'web_view_request.zorphy.dart';

@ZorphyValue()
abstract class $WebViewRequest {
  WebViewLoadType get loadType;
  Uri? get uri;
  WebViewHttpMethod get method;
  @ZorphyRedacted()
  Map<String, String> get headers;
  @ZorphyRedacted()
  String? get body;
  String? get html;
  Uri? get baseUri;
}
