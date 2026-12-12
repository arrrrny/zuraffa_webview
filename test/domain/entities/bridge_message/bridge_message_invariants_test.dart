import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_direction/bridge_direction.dart';
import 'package:zuraffa_webview/src/domain/entities/bridge_message/bridge_message.dart';

BridgeMessage message({String id = 'm1', String? replyTo}) =>
    BridgeMessage.fromTrusted(
      id: id,
      handler: 'geo.lookup',
      origin: 'https://example.com',
      payloadJson: '{"city":"Izmir"}',
      direction: const PageToApp(),
      replyTo: replyTo,
      errorCode: null,
    );

void main() {
  group('BridgeMessage (FR-035, FR-036)', () {
    test('carries handler, origin, payload and direction', () {
      final m = message();

      expect(m.handler, 'geo.lookup');
      expect(m.origin, 'https://example.com');
      expect(m.payloadJson, '{"city":"Izmir"}');
      expect(m.direction, isA<PageToApp>());
      expect(m.replyTo, isNull);
    });

    test('a reply correlates by replyTo and can carry an error code', () {
      final reply = message(replyTo: 'm1')
          .copyWith(errorCode: 'webview.timeout');

      expect(reply.replyTo, 'm1');
      expect(reply.errorCode, 'webview.timeout');
    });

    test('equality is structural over ids and payloads', () {
      expect(message(), equals(message()));
      expect(message(), isNot(equals(message(id: 'm2'))));
    });

    test('wire round-trip preserves the direction', () {
      final decoded = BridgeMessage.fromWire(message().toWire());

      expect(decoded.valueOrNull, equals(message()));
    });

    test('the direction union switches exhaustively', () {
      String describe(BridgeDirection direction) => switch (direction) {
        PageToApp() => 'page-to-app',
        AppToPage() => 'app-to-page',
      };

      expect(describe(const PageToApp()), 'page-to-app');
      expect(describe(const AppToPage()), 'app-to-page');
    });
  });
}
