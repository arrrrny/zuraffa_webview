import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message_channel/web_message_channel.dart';

void main() {
  group('WebMessageChannel (FR-012)', () {
    test('pairs a channel id with its view', () {
      final value = WebMessageChannel.fromTrusted(
        id: 'channel-1',
        webViewId: 'w1',
      );

      expect(value.id, 'channel-1');
      expect(value.webViewId, 'w1');
    });

    test('equality is structural and the id distinguishes channels', () {
      final first = WebMessageChannel.fromTrusted(
        id: 'channel-1',
        webViewId: 'w1',
      );
      final second = WebMessageChannel.fromTrusted(
        id: 'channel-2',
        webViewId: 'w1',
      );

      expect(
        first,
        equals(WebMessageChannel.fromTrusted(id: 'channel-1', webViewId: 'w1')),
      );
      expect(first, isNot(equals(second)));
    });

    test('wire round-trip preserves the pair', () {
      final value = WebMessageChannel.fromTrusted(
        id: 'channel-1',
        webViewId: 'w1',
      );

      expect(
        WebMessageChannel.fromWire(value.toWire()).valueOrNull,
        equals(value),
      );
    });
  });
}
