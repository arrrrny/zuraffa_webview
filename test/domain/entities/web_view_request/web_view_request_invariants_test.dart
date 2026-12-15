import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_http_method/web_view_http_method.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_load_type/web_view_load_type.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_request/web_view_request.dart';

WebViewRequest request({WebViewHttpMethod method = const Get()}) =>
    WebViewRequest.fromTrusted(
      loadType: const Remote(),
      uri: Uri.parse('https://example.com/'),
      method: method,
      headers: const {'accept': 'text/html'},
      body: null,
      html: null,
      baseUri: null,
    );

void main() {
  group('WebViewRequest (FR-002)', () {
    test('copyWith changes only the named field', () {
      final base = request();

      final updated = base.copyWith(method: const Post());

      expect(updated.method, isA<Post>());
      expect(updated.uri, base.uri);
      expect(updated.headers, base.headers);
    });

    test('U16: the headers map cannot be mutated through the entity', () {
      final source = <String, String>{'accept': 'text/html'};
      final entity = WebViewRequest.fromTrusted(
        loadType: const Remote(),
        uri: Uri.parse('https://example.com/'),
        method: const Get(),
        headers: source,
        body: null,
        html: null,
        baseUri: null,
      );

      expect(() => entity.headers['x-injected'] = '1', throwsUnsupportedError);
      source['x-after'] = '1';
      expect(entity.headers, isNot(contains('x-after')));
      expect(entity.headers, {'accept': 'text/html'});
    });
  });
}
