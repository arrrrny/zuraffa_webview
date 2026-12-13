import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_request/web_view_request.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings/web_view_settings.dart';

part 'web_view_configuration.zorphy.dart';

@ZorphyValue()
abstract class $WebViewConfiguration {
  WebViewSettings get settings;
  WebViewRequest? get initialRequest;
  String get profileId;
}
