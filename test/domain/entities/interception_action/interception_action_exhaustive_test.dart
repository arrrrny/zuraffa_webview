import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_action/interception_action.dart';

String describe(InterceptionAction action) => switch (action) {
  Allow() => 'allow',
  Block() => 'block',
  Redirect() => 'redirect:${action.uri}',
};

void main() {
  group('InterceptionAction (FR-042)', () {
    test('is a closed union of allow, block and redirect', () {
      expect(describe, isA<String Function(InterceptionAction)>());
      expect(
        describe(Redirect.fromTrusted(uri: 'https://b.test/')),
        'redirect:https://b.test/',
      );
    });
  });
}
