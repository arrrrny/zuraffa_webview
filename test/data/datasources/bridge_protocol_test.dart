import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/bridge_protocol.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_direction/bridge_direction.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_message/bridge_message.dart';

BridgeMessage request({
  String id = 'q1',
  String handler = 'geo.lookup',
  String origin = 'https://example.com',
  String payload = '{"city":"Izmir"}',
}) => BridgeMessage.fromTrusted(
  id: id,
  handler: handler,
  origin: origin,
  payloadJson: payload,
  direction: const PageToApp(),
  replyTo: null,
  errorCode: null,
);

BridgeProtocol protocol({
  List<String> origins = const ['https://example.com'],
  int cap = 1024,
}) => BridgeProtocol(allowedOrigins: origins, maxPayloadBytes: cap);

void main() {
  group('BridgeProtocol (FR-034..FR-038)', () {
    test('the handler-name grammar is bounded on both sides', () {
      final p = protocol();
      Future<String> ok(BridgeMessage _) async => 'ok';

      expect(p.registerHandler('a', ok).isOk, isTrue);
      expect(p.registerHandler('A${'b' * 63}', ok).isOk, isTrue); // 64 chars
      expect(p.registerHandler('A${'b' * 64}', ok).isErr, isTrue); // 65 chars
      expect(p.registerHandler('1bad', ok).isErr, isTrue);
      expect(p.registerHandler('bad name', ok).isErr, isTrue);
      expect(p.registerHandler('', ok).isErr, isTrue);
    });

    test('a duplicate handler registration is refused', () {
      final p = protocol();
      Future<String> ok(BridgeMessage _) async => 'ok';

      expect(p.registerHandler('h', ok).isOk, isTrue);
      expect(p.registerHandler('h', ok).isErr, isTrue);
    });

    test('the origin must match exactly, and a disabled bridge denies all',
        () async {
      final p = protocol();
      p.registerHandler('geo.lookup', (_) async => '{"ok":true}');

      expect((await p.handlePageRequest(request(id: 'q1'))).isOk, isTrue);
      for (final (id, origin) in [
        ('q2', 'https://evil.test'),
        ('q3', 'http://example.com'),
        ('q4', 'https://example.com:444'),
      ]) {
        final result = await p.handlePageRequest(
          request(id: id, origin: origin),
        );
        expect(result.isErr, isTrue, reason: origin);
        expect(result.errorOrNull?.code, 'webview.bridgeOriginDenied');
      }

      final disabled = protocol(origins: const []);
      disabled.registerHandler('geo.lookup', (_) async => 'ok');
      expect((await disabled.handlePageRequest(request())).isErr, isTrue);
    });

    test('the payload cap is inclusive and non-JSON is refused', () async {
      final p = protocol(cap: 8);
      p.registerHandler('h', (_) async => 'ok');

      expect(
        (await p.handlePageRequest(request(id: 'q1', handler: 'h', payload: '12345678'))).isOk,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(request(id: 'q2', handler: 'h', payload: '123456789'))).isErr,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(request(id: 'q3', handler: 'h', payload: 'not json'))).isErr,
        isTrue,
      );
    });

    test('an unknown handler gets a typed error and nothing runs', () async {
      final p = protocol();

      final result = await p.handlePageRequest(request(handler: 'ghost'));

      expect(result.isErr, isTrue);
      expect(result.errorOrNull?.code, 'webview.bridgeHandlerGone');
    });

    test('unregistering settles an in-flight request with bridgeHandlerGone',
        () async {
      final gate = Completer<String>();
      final p = protocol();
      p.registerHandler('slow', (_) => gate.future);

      final pending = p.handlePageRequest(request(id: 'q9', handler: 'slow'));
      await Future<void>.delayed(Duration.zero);
      p.unregisterHandler('slow');
      final result = await pending;

      expect(result.errorOrNull?.code, 'webview.bridgeHandlerGone');
      gate.complete('late');
      await Future<void>.delayed(Duration.zero);
    });

    test('dispose settles in-flight requests with webview.disposed', () async {
      final gate = Completer<String>();
      final p = protocol();
      p.registerHandler('slow', (_) => gate.future);

      final pending = p.handlePageRequest(request(id: 'q9', handler: 'slow'));
      await Future<void>.delayed(Duration.zero);
      p.dispose();
      final result = await pending;

      expect(result.errorOrNull?.code, 'webview.disposed');
      gate.complete('late');
      await Future<void>.delayed(Duration.zero);
    });

    test('an app-to-page reply settles once and duplicates are ignored',
        () async {
      final p = protocol();

      final sent = p.sendToPage(handler: 'session.changed', payloadJson: '{}');
      p.completePageReply(replyTo: sent.id, payloadJson: '{"a":1}');
      final first = await sent.reply;
      p.completePageReply(replyTo: sent.id, payloadJson: '{"a":2}');

      expect(first.valueOrNull, '{"a":1}');
    });

    test('an expired request drops a late reply', () async {
      final p = protocol();

      final sent = p.sendToPage(handler: 'session.changed', payloadJson: '{}');
      p.expire(sent.id);
      final result = await sent.reply;
      p.completePageReply(replyTo: sent.id, payloadJson: '{"late":true}');

      expect(result.errorOrNull?.code, 'webview.timeout');
    });
  });
}
