import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_feed.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_session.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

import '../../helpers/fake_webview_content_host.dart';

void main() {
  late FakeWebViewContentHost host;
  late CaptureSession session;
  late CaptureFeed feed;

  setUp(() {
    host = FakeWebViewContentHost();
    session = CaptureSession(webViewId: 'w1')..start();
    feed = CaptureFeed(host: host, webViewId: 'w1', session: session)..start();
  });

  void emitCapture(String payloadJson, {String handler = captureHandlerName}) {
    host.emit(
      BridgeMessageReceived.fromTrusted(
        webViewId: 'w1',
        messageId: 'm1',
        handler: handler,
        payloadJson: payloadJson,
        origin: 'https://a.test',
      ),
    );
  }

  Map<String, Object?> exchange({
    String url = 'https://a.test/api?token=secret',
    String method = 'GET',
  }) => <String, Object?>{
    'id': 'x1',
    'url': url,
    'method': method,
    'requestHeaders': <String, Object?>{'authorization': 'Bearer t', 'n': 1},
    'startedAt': '2026-01-02T03:04:05.000Z',
    'durationMs': 12.7,
    'statusCode': 200,
    'responseHeaders': <String, Object?>{'content-type': 'application/json'},
    'contentType': 'application/json',
    'sizeBytes': 2,
    'body': '{"ok":true}',
  };

  test('records a valid exchange and redacts it', () async {
    emitCapture(jsonEncode(exchange()));
    await Future<void>.delayed(Duration.zero);

    final recorded = session.read().single;
    expect(recorded.id, 'x1');
    expect(recorded.method, 'GET');
    expect(recorded.statusCode, 200);
    expect(recorded.durationMs, 12);
    expect(recorded.sizeBytes, 2);
    expect(recorded.requestUri.queryParameters['token'], isNot('secret'));
    expect(recorded.requestHeaders['authorization'], isNot('Bearer t'));
    expect(recorded.requestHeaders.containsKey('n'), isFalse);
  });

  test('ignores other handlers and non-bridge events', () async {
    emitCapture(jsonEncode(exchange()), handler: 'other');
    host.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.5));
    await Future<void>.delayed(Duration.zero);
    expect(session.read(), isEmpty);
  });

  test('drops malformed payloads without failing the view', () async {
    for (final payload in <String>[
      'not json',
      '[]',
      '{"method":"GET","startedAt":"2026-01-02T03:04:05.000Z"}',
      '{"url":"https://a.test/","startedAt":"2026-01-02T03:04:05.000Z"}',
      '{"url":"https://a.test/","method":"GET"}',
      '{"url":"https://a.test/","method":"GET","startedAt":"not a date"}',
    ]) {
      emitCapture(payload);
    }
    await Future<void>.delayed(Duration.zero);
    expect(session.read(), isEmpty);
  });

  test('defaults the optional fields', () async {
    emitCapture(
      jsonEncode(<String, Object?>{
        'url': 'https://a.test/',
        'method': 'POST',
        'startedAt': '2026-01-02T03:04:05.000Z',
      }),
    );
    await Future<void>.delayed(Duration.zero);

    final recorded = session.read().single;
    expect(recorded.id, 'POST https://a.test/');
    expect(recorded.durationMs, 0);
    expect(recorded.statusCode, isNull);
    expect(recorded.sizeBytes, 0);
    expect(recorded.contentType, isNull);
    expect(recorded.body, isNull);
    expect(recorded.requestHeaders, isEmpty);
  });

  test('records nothing after stop', () async {
    await feed.stop();
    emitCapture(jsonEncode(exchange()));
    await Future<void>.delayed(Duration.zero);
    expect(session.read(), isEmpty);
  });

  test('start is idempotent', () async {
    feed.start();
    emitCapture(jsonEncode(exchange()));
    await Future<void>.delayed(Duration.zero);
    expect(session.read(), hasLength(1));
  });
}
