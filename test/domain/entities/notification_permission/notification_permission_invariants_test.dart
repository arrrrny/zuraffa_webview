import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/notification_permission/notification_permission.dart';

void main() {
  group('NotificationPermission (FR-004)', () {
    test('the three decisions are distinct leaves', () {
      final decisions = <NotificationPermission>[
        NotificationGranted.fromTrusted(),
        NotificationDenied.fromTrusted(),
        NotificationDefault.fromTrusted(),
      ];

      expect(decisions.toSet(), hasLength(3));
      expect(decisions.first, isA<NotificationGranted>());
      expect(decisions[1], isA<NotificationDenied>());
      expect(decisions.last, isA<NotificationDefault>());
    });

    test('wire round-trip preserves each decision', () {
      for (final decision in <NotificationPermission>[
        NotificationGranted.fromTrusted(),
        NotificationDenied.fromTrusted(),
        NotificationDefault.fromTrusted(),
      ]) {
        expect(
          NotificationPermission.fromWire(decision.toWire()).valueOrNull,
          equals(decision),
        );
      }
    });
  });
}
