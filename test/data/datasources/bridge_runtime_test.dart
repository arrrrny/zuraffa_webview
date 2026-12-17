import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/bridge_protocol.dart';
import 'package:zuraffa_webview/src/data/datasources/bridge_runtime.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_message/bridge_message.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

import '../../helpers/fake_webview_content_host.dart';

BridgeMessageReceived pageCall({
  String handler = 'geo.lookup',
  String origin = 'https://a.test',
  String payload = '{"city":"Izmir"}',
  String messageId = 'm1',
}) => BridgeMessageReceived.fromTrusted(
  webViewId: 'w1',
  messageId: messageId,
  handler: handler,
  payloadJson: payload,
  origin: origin,
);

void main() {
  late FakeWebViewContentHost host;
  late BridgeProtocol protocol;
  late BridgeRuntime runtime;

  setUp(() {
    host = FakeWebViewContentHost();
    protocol = BridgeProtocol(
      allowedOrigins: const ['https://a.test'],
      maxPayloadBytes: 1024,
    );
    runtime = BridgeRuntime(host: host, webViewId: 'w1', protocol: protocol)
      ..attach();
  });

  tearDown(() async {
    await runtime.dispose();
    await host.close();
  });

  Future<void> flush() =>
      Future<void>.delayed(const Duration(milliseconds: 20));

  test('a page call runs the handler and posts its reply', () async {
    protocol.registerHandler('geo.lookup', (message) async => '{"found":true}');

    host.emit(pageCall());
    await flush();

    expect(host.bridgeMessages.single.$2, 'geo.lookup');
    final envelope =
        jsonDecode(host.bridgeMessages.single.$3) as Map<String, Object?>;
    expect(envelope['replyTo'], 'm1');
    expect(envelope['payloadJson'], '{"found":true}');
  });

  test('a page-controlled message id is escaped in the reply', () async {
    protocol.registerHandler('geo.lookup', (message) async => '{"found":true}');
    const id = 'm"};alert(1);//\\';

    host.emit(pageCall(messageId: id));
    await flush();

    final envelope =
        jsonDecode(host.bridgeMessages.single.$3) as Map<String, Object?>;
    expect(envelope['replyTo'], id);
    expect(envelope['payloadJson'], '{"found":true}');
  });

  test('an unknown handler gets an error reply and runs nothing', () async {
    host.emit(pageCall(handler: 'ghost'));
    await flush();

    expect(
      host.bridgeMessages.single.$3,
      contains('webview.bridgeHandlerGone'),
    );
  });

  test('a denied origin gets an error reply', () async {
    var ran = false;
    protocol.registerHandler('geo.lookup', (message) async {
      ran = true;
      return '{}';
    });

    host.emit(pageCall(origin: 'https://evil.test'));
    await flush();

    expect(ran, isFalse);
    expect(
      host.bridgeMessages.single.$3,
      contains('webview.bridgeOriginDenied'),
    );
  });

  test('non-bridge events are ignored', () async {
    host.emit(Created.fromTrusted(webViewId: 'w1'));
    await flush();

    expect(host.bridgeMessages, isEmpty);
  });

  test('attaching twice still forwards one reply', () async {
    protocol.registerHandler('geo.lookup', (message) async => '{"found":true}');

    runtime.attach();
    host.emit(pageCall());
    await flush();

    expect(host.bridgeMessages, hasLength(1));
  });

  test('events after dispose are ignored and dispose is idempotent', () async {
    await runtime.dispose();
    await runtime.dispose();

    host.emit(pageCall());
    await flush();

    expect(host.bridgeMessages, isEmpty);
  });

  test('the payload reaches the handler as a typed bridge message', () async {
    BridgeMessage? seen;
    protocol.registerHandler('geo.lookup', (message) async {
      seen = message;
      return '{}';
    });

    host.emit(pageCall(payload: '{"city":"Izmir"}'));
    await flush();

    expect(seen?.handler, 'geo.lookup');
    expect(seen?.origin, 'https://a.test');
    expect(seen?.payloadJson, '{"city":"Izmir"}');
  });
}
