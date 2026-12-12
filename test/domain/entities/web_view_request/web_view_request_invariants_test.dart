import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_request/web_view_request.dart';

WebViewRequest request({String method = 'get'}) => WebViewRequest.fromTrusted(
  loadType: 'remote',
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

      final updated = base.copyWith(method: 'post');

      expect(updated.method, 'post');
      expect(updated.uri, base.uri);
      expect(updated.headers, base.headers);
    });

  });
}
