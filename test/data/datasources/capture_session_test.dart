import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_session.dart';
import 'package:zuraffa_webview/src/domain/entities/captured_exchange/captured_exchange.dart';
import 'package:zuraffa_webview/src/data/datasources/secret_redactor.dart';

final startedAt = DateTime.utc(2026, 12, 12);

void main() {
  group('CaptureSession (FR-039..FR-041)', () {
    late CaptureSession session;

    setUp(() => session = CaptureSession(webViewId: 'w1', capacity: 2));

    CapturedExchange? record(
      String id, {
      Map<String, String> headers = const {},
    }) => session.record(
      id: id,
      requestUri: Uri.parse('https://a.test/$id'),
      method: 'GET',
      requestHeaders: headers,
      startedAt: startedAt,
      durationMs: 1,
    );

    test('inactive by default: records are ignored and reads are empty', () {
      expect(session.isActive, isFalse);
      expect(record('e1'), isNull);
      expect(session.read(), isEmpty);
    });

    test('start begins recording through the redactor', () {
      session.start();

      final exchange = record('e1', headers: {'Authorization': 'Bearer x'});

      expect(session.isActive, isTrue);
      expect(exchange!.requestHeaders['Authorization'], SecretRedactor.marker);
      expect(session.read().single.id, 'e1');
    });

    test('read is newest-first, bounded and honors the limit', () {
      session.start();
      record('e1');
      record('e2');
      record('e3');

      expect(session.read().map((e) => e.id), ['e3', 'e2']);
      expect(session.read(limit: 1).map((e) => e.id), ['e3']);
    });

    test('stop clears the buffer and ignores later records', () {
      session.start();
      record('e1');

      session.stop();

      expect(session.isActive, isFalse);
      expect(session.read(), isEmpty);
      expect(record('e2'), isNull);
    });

    test('a second stop is a no-op and start after stop is fresh', () {
      session.start();
      record('e1');
      session.stop();
      session.stop();

      session.start();
      record('e2');

      expect(session.read().map((e) => e.id), ['e2']);
    });

    test('the default capacity is a working buffer', () {
      final defaulted = CaptureSession(webViewId: 'w1')..start();

      expect(defaulted.isActive, isTrue);
      expect(
        defaulted.record(
          id: 'e1',
          requestUri: Uri.parse('https://a.test/'),
          method: 'GET',
          requestHeaders: const {},
          startedAt: startedAt,
          durationMs: 1,
        ),
        isNotNull,
      );
    });

    test('a second start keeps the existing buffer', () {
      session.start();
      record('e1');
      session.start();

      expect(session.read().map((e) => e.id), ['e1']);
    });
  });
}
