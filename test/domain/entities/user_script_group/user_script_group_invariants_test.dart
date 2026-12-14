import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script_group/user_script_group.dart';

UserScriptGroup sampleGroup({String id = 'g1', bool forMainFrameOnly = true}) =>
    UserScriptGroup.fromTrusted(
      id: id,
      injectionTime: const DocumentStart(),
      forMainFrameOnly: forMainFrameOnly,
      scripts: <InjectionContent>[
        StringInjection.fromTrusted(content: 'window.a = 1;'),
        AssetInjection.fromTrusted(assetPath: 'assets/b.js'),
      ],
      styles: <InjectionContent>[
        UrlInjection.fromTrusted(url: 'https://a.test/a.css'),
      ],
    );

void main() {
  group('UserScriptGroup (FR-007, FR-011)', () {
    test('carries its id, timing, frame scope and members', () {
      final value = sampleGroup();

      expect(value.id, 'g1');
      expect(value.injectionTime, isA<DocumentStart>());
      expect(value.forMainFrameOnly, isTrue);
      expect(value.scripts, hasLength(2));
      expect(value.styles.single, isA<UrlInjection>());
    });

    test('equality is structural', () {
      expect(sampleGroup(), equals(sampleGroup()));
      expect(sampleGroup(), isNot(equals(sampleGroup(id: 'g2'))));
      expect(
        sampleGroup(),
        isNot(equals(sampleGroup(forMainFrameOnly: false))),
      );
    });

    test('wire round-trip preserves the members', () {
      final decoded = UserScriptGroup.fromWire(sampleGroup().toWire());

      expect(decoded.valueOrNull, equals(sampleGroup()));
    });
  });
}
