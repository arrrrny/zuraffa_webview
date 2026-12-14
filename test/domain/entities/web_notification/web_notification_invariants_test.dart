import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';

WebNotification notification({String id = 'n1'}) => WebNotification.fromTrusted(
  id: id,
  title: 'Build finished',
  body: 'The pipeline is green',
  dataJson: '{"pr":22}',
);

void main() {
  group('WebNotification (FR-005, FR-006)', () {
    test('carries the title, body and click payload', () {
      final value = notification();

      expect(value.id, 'n1');
      expect(value.title, 'Build finished');
      expect(value.body, 'The pipeline is green');
      expect(value.dataJson, '{"pr":22}');
    });

    test('equality is structural', () {
      expect(notification(), equals(notification()));
      expect(notification(), isNot(equals(notification(id: 'n2'))));
    });

    test('wire round-trip preserves every field', () {
      expect(
        WebNotification.fromWire(notification().toWire()).valueOrNull,
        equals(notification()),
      );
    });
  });
}
