import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

Future<HostWebViewAdapter> live({
  required FakeWebViewContentHost host,
  required List<String> bridgeAllowedOrigins,
}) async {
  final adapter = HostWebViewAdapter(host);
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'https://site.test/',
      settingsJson: jsonEncode(<String, Object?>{
        'bridgeEnabled': true,
        'bridgeAllowedOrigins': bridgeAllowedOrigins,
        'captureEnabled': true,
      }),
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

void navigate(FakeWebViewContentHost host, String url) =>
    host.emit(PageUrlChanged.fromTrusted(webViewId: 'w1', url: Uri.parse(url)));

void pageCall(
  FakeWebViewContentHost host, {
  required String handler,
  required String payloadJson,
  required String origin,
  String id = 'm1',
}) => host.emit(
  BridgeMessageReceived.fromTrusted(
    webViewId: 'w1',
    messageId: id,
    handler: handler,
    payloadJson: payloadJson,
    origin: origin,
  ),
);

Map<String, Object?> exchange() => <String, Object?>{
  'id': 'x1',
  'url': 'https://idp.test/token',
  'method': 'POST',
  'startedAt': '2026-01-02T03:04:05.000Z',
  'durationMs': 5,
  'statusCode': 200,
  'sizeBytes': 2,
  'body': '{}',
};

void main() {
  group('HostWebViewAdapter bridge origin policy across navigations', () {
    test('a wildcard allowlist serves the bridge on a new origin', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host, bridgeAllowedOrigins: const ['*']);
      final handled = <String>[];
      final registered = await adapter.registerBridgeHandler(
        'w1',
        'geo.lookup',
        (payload) async {
          handled.add(payload);
          return '{"city":"Izmir"}';
        },
      );
      expect(registered.isOk, isTrue);

      navigate(host, 'https://idp.test/login');
      pageCall(
        host,
        handler: 'geo.lookup',
        payloadJson: '{"q":1}',
        origin: 'https://idp.test',
      );
      await Future<void>.delayed(Duration.zero);

      expect(handled, ['{"q":1}']);
      final reply =
          jsonDecode(host.bridgeMessages.single.$3) as Map<String, Object?>;
      expect(reply['replyTo'], 'm1');
      expect(jsonDecode(reply['payloadJson']! as String), {'city': 'Izmir'});
    });

    test('an exact allowlist still denies a new origin', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(
        host: host,
        bridgeAllowedOrigins: const ['https://site.test'],
      );
      var handled = 0;
      await adapter.registerBridgeHandler('w1', 'geo.lookup', (_) async {
        handled++;
        return '{}';
      });

      navigate(host, 'https://idp.test/login');
      pageCall(
        host,
        handler: 'geo.lookup',
        payloadJson: '{}',
        origin: 'https://idp.test',
      );
      await Future<void>.delayed(Duration.zero);

      expect(handled, 0);
      expect(
        host.bridgeMessages.single.$3,
        contains('webview.bridgeOriginDenied'),
      );
    });

    test('capture records a new origin when the policy allows it', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host, bridgeAllowedOrigins: const ['*']);
      final started = await adapter.startCapture(
        StartCaptureIntent(webViewId: 'w1'),
        requestId: 'capture',
        context: context,
      );
      expect(started.isOk, isTrue, reason: '${started.errorOrNull}');

      navigate(host, 'https://idp.test/login');
      pageCall(
        host,
        handler: 'zuraffa.capture',
        payloadJson: jsonEncode(exchange()),
        origin: 'https://idp.test',
      );
      await Future<void>.delayed(Duration.zero);

      final read = await adapter.readCapturedExchanges(
        ReadCapturedExchangesIntent(webViewId: 'w1'),
        requestId: 'read',
        context: context,
      );
      expect(read.valueOrNull?.exchanges, hasLength(1));
      expect(read.valueOrNull?.exchanges.single.requestUri.host, 'idp.test');
    });
  });
}
