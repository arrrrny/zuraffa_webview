import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_buffer.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_recorder.dart';
import 'package:zuraffa_webview/src/data/datasources/secret_redactor.dart';

final startedAt = DateTime.utc(2026, 12, 12);

CaptureRecorder recorder({int bodyByteLimit = 1024}) => CaptureRecorder(
  buffer: CaptureBuffer(capacity: 10, bodyByteLimit: bodyByteLimit),
);

void main() {
  group('CaptureRecorder (FR-039, FR-040)', () {
    test('redacts sensitive headers and query parameters, marking them', () {
      final r = recorder();

      final exchange = r.record(
        id: 'e1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://a.test/x?token=abc&q=1'),
        method: 'GET',
        requestHeaders: {'Authorization': 'Bearer abc', 'accept': 'text/html'},
        statusCode: 200,
        responseHeaders: {'set-cookie': 'sid=1'},
        contentType: 'text/html',
        sizeBytes: 10,
        startedAt: startedAt,
        durationMs: 5,
        body: '<h1>hi</h1>',
      );

      expect(exchange.requestHeaders['Authorization'], SecretRedactor.marker);
      expect(exchange.requestHeaders['accept'], 'text/html');
      expect(exchange.responseHeaders['set-cookie'], SecretRedactor.marker);
      expect(
        exchange.requestUri.queryParameters['token'],
        SecretRedactor.marker,
      );
      expect(exchange.requestUri.queryParameters['q'], '1');
      expect(
        exchange.redactedFields,
        containsAll(['authorization', 'set-cookie', 'token']),
      );
    });

    test('a clean exchange is stored unchanged with no redaction markers', () {
      final r = recorder();

      final exchange = r.record(
        id: 'e1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://a.test/x?q=1'),
        method: 'GET',
        requestHeaders: const {'accept': 'text/html'},
        statusCode: 200,
        sizeBytes: 4,
        startedAt: startedAt,
        durationMs: 1,
        body: 'body',
      );

      expect(exchange.requestHeaders['accept'], 'text/html');
      expect(exchange.redactedFields, isEmpty);
    });

    test('a body carrying a secret is redacted before storage', () {
      final r = recorder();

      final exchange = r.record(
        id: 'e1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://a.test/login'),
        method: 'POST',
        requestHeaders: const {
          'content-type': 'application/x-www-form-urlencoded',
        },
        contentType: 'application/x-www-form-urlencoded',
        sizeBytes: 20,
        startedAt: startedAt,
        durationMs: 1,
        body: 'user=ada&password=hunter2',
      );

      expect(exchange.body, isNot(contains('hunter2')));
      expect(exchange.body, contains('user=ada'));
      expect(exchange.redactedFields, contains('body'));
    });

    test('the recorder stores into the bounded buffer', () {
      final r = recorder();

      r.record(
        id: 'e1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://a.test/'),
        method: 'GET',
        requestHeaders: const {},
        startedAt: startedAt,
        durationMs: 1,
      );

      expect(r.read().single.id, 'e1');
    });

    test('an oversized body is dropped by the buffer while metadata stays', () {
      final r = recorder(bodyByteLimit: 4);

      final exchange = r.record(
        id: 'e1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://a.test/'),
        method: 'GET',
        requestHeaders: const {},
        contentType: 'text/html',
        sizeBytes: 10,
        startedAt: startedAt,
        durationMs: 1,
        body: 'too long',
      );

      expect(exchange.body, isNull);
      expect(exchange.sizeBytes, 10);
    });

    test('a negative duration is clamped to zero', () {
      final exchange = recorder().record(
        id: 'e1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://a.test/'),
        method: 'GET',
        requestHeaders: const {},
        startedAt: startedAt,
        durationMs: -5,
      );

      expect(exchange.durationMs, 0);
    });
  });
}
