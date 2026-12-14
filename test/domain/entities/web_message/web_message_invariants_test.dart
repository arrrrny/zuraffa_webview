import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message/web_message.dart';

WebMessage message({String channelId = 'c1'}) => WebMessage.fromTrusted(
  channelId: channelId,
  dataJson: '{"a":1}',
  sourceOrigin: 'https://a.test',
  sourceFrameId: 'main',
);

void main() {
  group('WebMessage (FR-013)', () {
    test('carries the payload, origin and source frame', () {
      final value = message();

      expect(value.channelId, 'c1');
      expect(value.dataJson, '{"a":1}');
      expect(value.sourceOrigin, 'https://a.test');
      expect(value.sourceFrameId, 'main');
    });

    test('equality is structural', () {
      expect(message(), equals(message()));
      expect(message(), isNot(equals(message(channelId: 'c2'))));
    });

    test('wire round-trip preserves every field', () {
      expect(
        WebMessage.fromWire(message().toWire()).valueOrNull,
        equals(message()),
      );
    });
  });
}
