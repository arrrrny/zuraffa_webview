import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/mixed_content_mode/mixed_content_mode.dart';

String describe(MixedContentMode mode) => switch (mode) {
  NeverAllow() => 'neverAllow',
  CompatibilityMode() => 'compatibility',
  AlwaysAllow() => 'alwaysAllow',
};

void main() {
  group('MixedContentMode (FR-010)', () {
    test('is a closed union of the three documented policies', () {
      expect(describe, isA<String Function(MixedContentMode)>());
    });
  });
}
