import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';

String describe(ScriptInjectionTime time) => switch (time) {
  DocumentStart() => 'start',
  DocumentEnd() => 'end',
};

void main() {
  group('ScriptInjectionTime (FR-015)', () {
    test('is a closed union of document start and end', () {
      expect(describe, isA<String Function(ScriptInjectionTime)>());
    });
  });
}
