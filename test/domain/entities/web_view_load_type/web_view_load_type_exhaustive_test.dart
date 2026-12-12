import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_load_type/web_view_load_type.dart';

String describe(WebViewLoadType loadType) => switch (loadType) {
  Remote() => 'remote',
  Asset() => 'asset',
  File() => 'file',
  HtmlString() => 'html',
};

void main() {
  group('WebViewLoadType (FR-002)', () {
    test('is a closed union of remote, asset, file and html', () {
      expect(describe, isA<String Function(WebViewLoadType)>());
    });
  });
}
