import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_buffer.dart';
import 'package:zuraffa_webview/src/domain/entities/captured_exchange/captured_exchange.dart';

CapturedExchange exchange(
  int i, {
  String? body,
  String contentType = 'text/plain',
}) => CapturedExchange.fromTrusted(
  id: 'e$i',
  webViewId: 'w1',
  requestUri: Uri.parse('https://a.test/$i'),
  method: 'GET',
  requestHeaders: const {},
  statusCode: 200,
  responseHeaders: const {},
  contentType: contentType,
  sizeBytes: body?.length ?? 0,
  startedAt: DateTime.utc(2026, 12, 12),
  durationMs: 1,
  body: body,
  redactedFields: const [],
);

void main() {
  group('CaptureBuffer (FR-039..FR-041)', () {
    test('keeps exactly the capacity and evicts the oldest', () {
      final buffer = CaptureBuffer(capacity: 3);

      for (var i = 0; i < 5; i++) {
        buffer.add(exchange(i));
      }

      expect(buffer.length, 3);
      expect(buffer.read().map((e) => e.id), ['e4', 'e3', 'e2']);
    });

    test('reads newest first and honors a limit', () {
      final buffer = CaptureBuffer(capacity: 5);
      for (var i = 0; i < 4; i++) {
        buffer.add(exchange(i));
      }

      expect(buffer.read().map((e) => e.id), ['e3', 'e2', 'e1', 'e0']);
      expect(buffer.read(limit: 2).map((e) => e.id), ['e3', 'e2']);
    });

    test(
      'stores a textual body exactly at the byte cap and drops one over it',
      () {
        final buffer = CaptureBuffer(capacity: 2, bodyByteLimit: 4);

        buffer.add(exchange(1, body: 'abcd'));
        buffer.add(exchange(2, body: 'abcde'));

        expect(buffer.body('e1').valueOrNull, 'abcd');
        expect(buffer.body('e2').valueOrNull, isNull);
      },
    );

    test('a binary response keeps metadata but stores no body', () {
      final buffer = CaptureBuffer(capacity: 1, bodyByteLimit: 1024);

      buffer.add(
        exchange(1, body: 'binary', contentType: 'application/octet-stream'),
      );

      expect(buffer.body('e1').valueOrNull, isNull);
      expect(buffer.read().single.sizeBytes, 6);
    });

    test('an unknown id fails typed', () {
      final buffer = CaptureBuffer(capacity: 1);

      final result = buffer.body('ghost');

      expect(result.isErr, isTrue);
      expect(result.errorOrNull?.code, 'webview.captureEntryNotFound');
    });

    test('rejects a non-positive capacity', () {
      expect(() => CaptureBuffer(capacity: 0), throwsArgumentError);
    });

    test('clear empties the buffer', () {
      final buffer = CaptureBuffer(capacity: 2)..add(exchange(1));

      buffer.clear();

      expect(buffer.length, 0);
      expect(buffer.read(), isEmpty);
    });

    test('a re-added id replaces the earlier entry', () {
      final buffer = CaptureBuffer(capacity: 5);

      buffer.add(exchange(1, body: 'first'));
      buffer.add(exchange(2));
      buffer.add(exchange(1, body: 'second'));

      expect(buffer.length, 2);
      expect(buffer.read().map((e) => e.id), ['e1', 'e2']);
      expect(buffer.body('e1').valueOrNull, 'second');
    });
  });

  test('rejects a non-positive body cap and reads zero entries', () {
    expect(
      () => CaptureBuffer(capacity: 1, bodyByteLimit: 0),
      throwsArgumentError,
    );
    expect(CaptureBuffer(capacity: 1).read(limit: 0), isEmpty);
  });
}
