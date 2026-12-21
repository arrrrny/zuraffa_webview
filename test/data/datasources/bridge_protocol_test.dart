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

    test(
      'the origin must match exactly, and a disabled bridge denies all',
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
      },
    );

    test('a parseable http origin is normalized before matching', () async {
      final p = protocol(origins: const ['http://a.test']);
      p.registerHandler('geo.lookup', (_) async => '{"ok":true}');

      final result = await p.handlePageRequest(
        request(origin: 'http://a.test/deep/path?q=1'),
      );

      expect(result.isOk, isTrue);
    });

    test('the payload cap is inclusive and non-JSON is refused', () async {
      final p = protocol(cap: 8);
      p.registerHandler('h', (_) async => 'ok');

      expect(
        (await p.handlePageRequest(
          request(id: 'q1', handler: 'h', payload: '12345678'),
        )).isOk,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(
          request(id: 'q2', handler: 'h', payload: '123456789'),
        )).isErr,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(
          request(id: 'q3', handler: 'h', payload: 'not json'),
        )).isErr,
        isTrue,
      );
    });

    test('an unknown handler gets a typed error and nothing runs', () async {
      final p = protocol();

      final result = await p.handlePageRequest(request(handler: 'ghost'));

      expect(result.isErr, isTrue);
      expect(result.errorOrNull?.code, 'webview.bridgeHandlerGone');
    });

    test(
      'unregistering settles an in-flight request with bridgeHandlerGone',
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
      },
    );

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

    test(
      'an app-to-page reply settles once and duplicates are ignored',
      () async {
        final p = protocol();

        final sent = p.sendToPage(
          handler: 'session.changed',
          payloadJson: '{}',
        );
        p.completePageReply(replyTo: sent.id, payloadJson: '{"a":1}');
        final first = await sent.reply;
        p.completePageReply(replyTo: sent.id, payloadJson: '{"a":2}');

        expect(first.valueOrNull, '{"a":1}');
      },
    );

    test('an expired request drops a late reply', () async {
      final p = protocol();

      final sent = p.sendToPage(handler: 'session.changed', payloadJson: '{}');
      p.expire(sent.id);
      final result = await sent.reply;
      p.completePageReply(replyTo: sent.id, payloadJson: '{"late":true}');

      expect(result.errorOrNull?.code, 'webview.timeout');
    });
  });

  test('a non-positive payload cap is rejected', () {
    expect(
      () => BridgeProtocol(allowedOrigins: const [], maxPayloadBytes: 0),
      throwsArgumentError,
    );
  });

  test('a negative payload cap is rejected and the error is named', () {
    expect(
      () => BridgeProtocol(allowedOrigins: const [], maxPayloadBytes: -1),
      throwsArgumentError,
    );
    try {
      BridgeProtocol(allowedOrigins: const [], maxPayloadBytes: 0);
      fail('expected an ArgumentError');
    } on ArgumentError catch (error) {
      expect(error.name, 'maxPayloadBytes');
      expect(error.message, 'must be positive');
    }
  });

  test('the default reply timeout is thirty seconds and is reported', () async {
    final p = BridgeProtocol(allowedOrigins: const ['https://a.test']);
    final sent = p.sendToPage(handler: 'h', payloadJson: '{}');

    p.expire(sent.id);

    expect(
      (await sent.reply).errorOrNull?.message,
      'The page did not reply within ${const Duration(seconds: 30)}',
    );
  });

  test('the handler-name grammar accepts every class member', () {
    final p = protocol();
    Future<String> ok(BridgeMessage _) async => 'ok';

    for (final name in <String>['Mb', 'mB', 'mb', 'm5', 'm-b', 'm_b', 'm.b']) {
      expect(p.registerHandler(name, ok).isOk, isTrue, reason: name);
    }
  });

  test('an app-to-page id carries the app prefix and a fresh counter', () {
    final p = protocol();

    final first = p.sendToPage(handler: 'h', payloadJson: '{}');
    final second = p.sendToPage(handler: 'h', payloadJson: '{}');

    expect(first.id, startsWith('app-'));
    expect(second.id, startsWith('app-'));
    expect(first.id, isNot(second.id));
  });

  test('isEnabled follows the allowlist and disposal', () {
    final enabled = BridgeProtocol(allowedOrigins: const ['https://a.test']);
    final disabled = BridgeProtocol(allowedOrigins: const []);
    expect(enabled.isEnabled, isTrue);
    expect(disabled.isEnabled, isFalse);
    enabled.dispose();
    expect(enabled.isEnabled, isFalse);
  });

  test('unregistering an unknown handler is typed notFound', () {
    final protocol = BridgeProtocol(allowedOrigins: const ['https://a.test']);

    final result = protocol.unregisterHandler('ghost');

    expect(result.errorOrNull?.code, 'webview.bridgeHandlerGone');
  });

  test('a throwing handler becomes a typed failure reply', () async {
    final protocol = BridgeProtocol(allowedOrigins: const ['https://a.test'])
      ..registerHandler('h', (_) => Future<String>.error(StateError('boom')));

    final result = await protocol.handlePageRequest(
      request(handler: 'h', origin: 'https://a.test'),
    );

    expect(result.isErr, isTrue);
    expect(result.errorOrNull, isNotNull);
  });

  test('sendToPage validates disposal, allowlist, cap and JSON', () async {
    final disposed = BridgeProtocol(allowedOrigins: const ['https://a.test'])
      ..dispose();
    final disabled = BridgeProtocol(allowedOrigins: const []);
    final capped = BridgeProtocol(
      allowedOrigins: const ['https://a.test'],
      maxPayloadBytes: 2,
    );
    final invalid = BridgeProtocol(allowedOrigins: const ['https://a.test']);

    expect(
      (await disposed.sendToPage(handler: 'h', payloadJson: '{}').reply)
          .errorOrNull
          ?.code,
      'webview.disposed',
    );
    expect(
      (await disabled.sendToPage(handler: 'h', payloadJson: '{}').reply)
          .errorOrNull
          ?.code,
      'webview.bridgeDisabled',
    );
    expect(
      (await capped.sendToPage(handler: 'h', payloadJson: '{"a":1}').reply)
          .errorOrNull
          ?.code,
      'webview.resultTooLarge',
    );
    expect(
      (await invalid.sendToPage(handler: 'h', payloadJson: 'nope').reply)
          .errorOrNull
          ?.code,
      'webview.invalidRequest',
    );
  });

  test('dispose settles an outstanding app-to-page reply', () async {
    final protocol = BridgeProtocol(allowedOrigins: const ['https://a.test']);
    final sent = protocol.sendToPage(handler: 'h', payloadJson: '{}');

    protocol.dispose();

    expect((await sent.reply).errorOrNull?.code, 'webview.disposed');
  });

  test('a handler that throws asynchronously is caught', () async {
    final protocol = BridgeProtocol(allowedOrigins: const ['https://a.test'])
      ..registerHandler('h', (_) async => throw StateError('boom'));

    final result = await protocol.handlePageRequest(
      request(handler: 'h', origin: 'https://a.test'),
    );

    expect(result.isErr, isTrue);
  });

  test('a handler error is normalized', () async {
    final protocol = BridgeProtocol(allowedOrigins: const ['https://a.test'])
      ..registerHandler(
        'h',
        (_) => Future<String>.error(StateError('distinct-boom')),
      );

    final result = await protocol.handlePageRequest(
      request(handler: 'h', origin: 'https://a.test'),
    );

    expect(result.isErr, isTrue);
  });

  group('BridgeProtocol wildcard origins (issue 185)', () {
    test(
      'a `*` entry serves every origin and the default denies all',
      () async {
        final wildcard = protocol(origins: const ['*'])
          ..registerHandler('geo.lookup', (_) async => 'ok');

        for (final origin in [
          'https://example.com',
          'https://idp.test',
          'http://legacy.test:8080',
          '',
        ]) {
          final result = await wildcard.handlePageRequest(
            request(origin: origin),
          );
          expect(result.isOk, origin.isNotEmpty, reason: origin);
        }

        final empty = protocol(origins: const [])
          ..registerHandler('geo.lookup', (_) async => 'ok');
        final denied = await empty.handlePageRequest(request());
        expect(denied.isErr, isTrue);
        expect(denied.errorOrNull?.code, 'webview.bridgeDisabled');
      },
    );

    test('a subdomain wildcard matches subdomains only', () async {
      final p = protocol(origins: const ['https://*.example.com'])
        ..registerHandler('geo.lookup', (_) async => 'ok');

      for (final (origin, allowed) in [
        ('https://idp.example.com', true),
        ('https://idp.example.com/login', true),
        ('https://a.b.example.com', true),
        ('https://example.com', false),
        ('https://example.com.evil.test', false),
        ('https://evil.test/x.example.com', false),
        ('http://idp.example.com', false),
        ('https://evil.test', false),
        ('', false),
      ]) {
        final result = await p.handlePageRequest(request(origin: origin));
        expect(result.isOk, allowed, reason: origin);
      }
    });

    test('an exact entry stays exact beside a wildcard entry', () async {
      final p = protocol(origins: const ['https://a.test', 'https://*.b.test'])
        ..registerHandler('geo.lookup', (_) async => 'ok');

      expect(
        (await p.handlePageRequest(request(origin: 'https://a.test'))).isOk,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(request(origin: 'https://a.test.evil')))
            .isErr,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(request(origin: 'https://x.b.test'))).isOk,
        isTrue,
      );
      expect(
        (await p.handlePageRequest(request(origin: 'https://b.test'))).isErr,
        isTrue,
      );
    });
  });
}
