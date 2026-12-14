import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_scroll_policy.dart';

void main() {
  group('WebViewScrollPolicy (US1 scenario 3)', () {
    test('pageFirst hands over at the page edge', () {
      expect(
        WebViewScrollPolicy.pageFirst.pageHandles(atPageEdge: false),
        isTrue,
      );
      expect(
        WebViewScrollPolicy.pageFirst.pageHandles(atPageEdge: true),
        isFalse,
      );
    });

    test('parentFirst takes over until the parent edge', () {
      expect(
        WebViewScrollPolicy.parentFirst.pageHandles(atPageEdge: false),
        isFalse,
      );
      expect(
        WebViewScrollPolicy.parentFirst.pageHandles(atPageEdge: true),
        isTrue,
      );
    });

    test('pageOnly always keeps the page', () {
      expect(
        WebViewScrollPolicy.pageOnly.pageHandles(atPageEdge: true),
        isTrue,
      );
      expect(
        WebViewScrollPolicy.pageOnly.pageHandles(atPageEdge: false),
        isTrue,
      );
    });

    test('parentOnly always gives the parent the scroll', () {
      expect(
        WebViewScrollPolicy.parentOnly.pageHandles(atPageEdge: true),
        isFalse,
      );
      expect(
        WebViewScrollPolicy.parentOnly.pageHandles(atPageEdge: false),
        isFalse,
      );
    });
  });
}
