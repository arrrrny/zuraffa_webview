import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';

void main() {
  group('WebViewHandle (FR-001)', () {
    test('equal handles share the same id', () {
      final a = WebViewHandle.fromTrusted(id: 'w1');
      final b = WebViewHandle.fromTrusted(id: 'w1');

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(WebViewHandle.fromTrusted(id: 'w2'))));
    });

    test('wire round-trip preserves the id', () {
      final handle = WebViewHandle.fromTrusted(id: 'w1');

      final decoded = WebViewHandle.fromWire(handle.toWire());

      expect(decoded.isOk, isTrue);
      expect(decoded.valueOrNull, equals(handle));
    });
  });
}
