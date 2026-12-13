import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';

UserScript userScript({String id = 's1'}) => UserScript.fromTrusted(
  id: id,
  source: 'window.__probe = 1;',
  injectionTime: const DocumentStart(),
  allowList: const ['https://example.com'],
  blockList: const [],
);

void main() {
  group('UserScript (FR-015, FR-016)', () {
    test('carries its source, timing and URL filters', () {
      final script = userScript();

      expect(script.source, 'window.__probe = 1;');
      expect(script.injectionTime, isA<DocumentStart>());
      expect(script.allowList, ['https://example.com']);
      expect(script.blockList, isEmpty);
    });

    test('equality is structural and ids distinguish scripts', () {
      expect(userScript(), equals(userScript()));
      expect(userScript(), isNot(equals(userScript(id: 's2'))));
    });

    test('wire round-trip preserves the injection time', () {
      final decoded = UserScript.fromWire(userScript().toWire());

      expect(decoded.valueOrNull, equals(userScript()));
    });
  });
}
