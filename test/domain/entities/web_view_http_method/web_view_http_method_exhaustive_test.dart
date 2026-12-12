import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_http_method/web_view_http_method.dart';

String describe(WebViewHttpMethod method) => switch (method) {
  Get() => 'get',
  Post() => 'post',
};

void main() {
  group('WebViewHttpMethod (FR-002)', () {
    test('is a closed union of get and post', () {
      expect(describe, isA<String Function(WebViewHttpMethod)>());
    });
  });
}
