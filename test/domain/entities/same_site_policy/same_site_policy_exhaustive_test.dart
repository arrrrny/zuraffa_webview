import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

String describe(SameSitePolicy policy) => switch (policy) {
  NonePolicy() => 'none',
  LaxPolicy() => 'lax',
  StrictPolicy() => 'strict',
  UnspecifiedPolicy() => 'unspecified',
};

void main() {
  group('SameSitePolicy (FR-020)', () {
    test('is a closed union of the four documented policies', () {
      expect(describe, isA<String Function(SameSitePolicy)>());
    });
  });
}
