import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_configuration_policy.dart';
import 'package:zuraffa_webview/src/domain/entities/mixed_content_mode/mixed_content_mode.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_configuration/web_view_configuration.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_http_method/web_view_http_method.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_load_type/web_view_load_type.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_request/web_view_request.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings/web_view_settings.dart';

WebViewSettings settings() => WebViewSettings.fromTrusted(
  javaScriptEnabled: true,
  domStorageEnabled: true,
  userAgent: null,
  mediaPlaybackRequiresUserGesture: true,
  mixedContentMode: const NeverAllow(),
  supportZoom: false,
  backgroundColor: 0,
  debuggingEnabled: false,
  bridgeEnabled: false,
  bridgeAllowedOrigins: const [],
  captureEnabled: false,
);

WebViewRequest request({
  WebViewLoadType? loadType,
  Uri? uri,
  WebViewHttpMethod? method,
  String? body,
  String? html,
}) => WebViewRequest.fromTrusted(
  loadType: loadType ?? const Remote(),
  uri: uri ?? Uri.parse('https://a.test/'),
  method: method ?? const Get(),
  headers: const {},
  body: body,
  html: html,
  baseUri: null,
);

WebViewConfiguration configuration(WebViewRequest? initialRequest) =>
    WebViewConfiguration.fromTrusted(
      settings: settings(),
      initialRequest: initialRequest,
      profileId: 'default',
    );

void main() {
  const policy = WebViewConfigurationPolicy();

  group('WebViewConfigurationPolicy (FR-001, FR-002)', () {
    test('a configuration is valid only when its request is', () {
      expect(policy.validate(configuration(null)).isOk, isTrue);
      expect(policy.validate(configuration(request())).isOk, isTrue);

      expect(
        policy
            .validate(configuration(request(uri: Uri.parse('/relative'))))
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .validate(configuration(request(method: const Post())))
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .validate(configuration(request(html: '<h1>x</h1>')))
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      WebViewRequest raw({
        WebViewLoadType loadType = const Remote(),
        Uri? uri,
        WebViewHttpMethod method = const Get(),
        String? body,
        String? html,
      }) => WebViewRequest.fromTrusted(
        loadType: loadType,
        uri: uri,
        method: method,
        headers: const {},
        body: body,
        html: html,
        baseUri: null,
      );

      expect(
        policy.validateRequest(raw()).errorOrNull?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .validateRequest(raw(uri: Uri.parse('https://a.test/'), body: 'x'))
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .validateRequest(
              raw(
                uri: Uri.parse('https://a.test/'),
                method: const Post(),
                body: 'a=1',
              ),
            )
            .isOk,
        isTrue,
      );
      expect(
        policy
            .validateRequest(
              raw(loadType: const File(), uri: Uri.parse('file:///tmp/x')),
            )
            .isOk,
        isTrue,
      );
      expect(
        policy
            .validateRequest(
              raw(loadType: const Remote(), uri: Uri.parse('http://a.test/')),
            )
            .isOk,
        isTrue,
      );
      expect(
        policy
            .validateRequest(
              raw(loadType: const Remote(), uri: Uri.parse('ftp://a.test/')),
            )
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .validateRequest(
              raw(loadType: const HtmlString(), html: '<h1>x</h1>'),
            )
            .isOk,
        isTrue,
      );
      expect(
        policy
            .validateRequest(
              raw(
                loadType: const HtmlString(),
                uri: Uri.parse('https://a.test/'),
                html: '<h1>x</h1>',
              ),
            )
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
      expect(
        policy
            .validateRequest(raw(loadType: const HtmlString()))
            .errorOrNull
            ?.code,
        'webview.invalidRequest',
      );
    });
  });
}
