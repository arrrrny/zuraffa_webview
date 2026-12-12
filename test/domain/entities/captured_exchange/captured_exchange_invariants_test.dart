import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/captured_exchange/captured_exchange.dart';

CapturedExchange exchange({String id = 'e1'}) => CapturedExchange.fromTrusted(
  id: id,
  webViewId: 'w1',
  requestUri: Uri.parse('https://api.example.com/items?q=1'),
  method: 'GET',
  requestHeaders: const {'accept': 'application/json'},
  statusCode: 200,
  responseHeaders: const {'content-type': 'application/json'},
  contentType: 'application/json',
  sizeBytes: 128,
  startedAt: DateTime.utc(2026, 12, 12),
  durationMs: 42,
  body: '{"ok":true}',
  redactedFields: const ['authorization'],
);

void main() {
  group('CapturedExchange (FR-039)', () {
    test('carries request, response, timing and redaction metadata', () {
      final e = exchange();

      expect(e.requestUri, Uri.parse('https://api.example.com/items?q=1'));
      expect(e.method, 'GET');
      expect(e.statusCode, 200);
      expect(e.contentType, 'application/json');
      expect(e.sizeBytes, 128);
      expect(e.durationMs, 42);
      expect(e.redactedFields, ['authorization']);
    });

    test('a response without a body keeps its size', () {
      final e = exchange().copyWith(body: null);

      expect(e.body, isNull);
      expect(e.sizeBytes, 128);
    });

    test('equality is structural over ids and metadata', () {
      expect(exchange(), equals(exchange()));
      expect(exchange(), isNot(equals(exchange(id: 'e2'))));
    });

    test('wire round-trip preserves headers and the body', () {
      final decoded = CapturedExchange.fromWire(exchange().toWire());

      expect(decoded.valueOrNull, equals(exchange()));
    });
  });
}
