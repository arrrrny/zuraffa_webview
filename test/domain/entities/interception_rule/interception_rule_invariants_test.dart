import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_action/interception_action.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_rule/interception_rule.dart';

InterceptionRule rule({int position = 0}) => InterceptionRule.fromTrusted(
  id: 'r$position',
  position: position,
  urlPattern: 'https://*.example.com/*',
  action: const Block(),
);

void main() {
  group('InterceptionRule (FR-042)', () {
    test('carries its position, pattern and action', () {
      final r = rule(position: 3);

      expect(r.position, 3);
      expect(r.urlPattern, 'https://*.example.com/*');
      expect(r.action, isA<Block>());
    });

    test('a redirect action carries its target', () {
      final redirect = rule().copyWith(
        action: Redirect.fromTrusted(uri: 'https://b.test/'),
      );

      expect((redirect.action as Redirect).uri, 'https://b.test/');
    });

    test('equality is structural over position and action', () {
      expect(rule(), equals(rule()));
      expect(rule(), isNot(equals(rule(position: 1))));
      expect(
        rule(),
        isNot(equals(rule().copyWith(action: const Allow()))),
      );
    });

    test('wire round-trip preserves the nested action', () {
      final decoded = InterceptionRule.fromWire(rule().toWire());

      expect(decoded.valueOrNull, equals(rule()));
    });
  });
}
