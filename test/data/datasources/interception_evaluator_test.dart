import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/interception_evaluator.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_action/interception_action.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_rule/interception_rule.dart';

InterceptionRule rule(
  int position,
  String pattern,
  InterceptionAction action,
) => InterceptionRule.fromTrusted(
  id: 'r$position',
  position: position,
  urlPattern: pattern,
  action: action,
);

Uri url(String value) => Uri.parse(value);

void main() {
  group('InterceptionEvaluator (FR-042, FR-043)', () {
    // Targets matched against a wildcard pattern end with a literal '*':
    // the escaped-star mutant then fails fast instead of backtracking
    // exponentially, which no test timeout can interrupt.

    test('the first matching rule wins regardless of list order', () {
      final evaluator = InterceptionEvaluator(
        enabled: true,
        rules: [
          rule(2, 'https://a.test/*', const Block()),
          rule(
            1,
            'https://a.test/*',
            Redirect.fromTrusted(uri: 'https://b.test/'),
          ),
        ],
      );

      final action = evaluator.evaluate(url('https://a.test/page*'));

      expect(action, isA<Redirect>());
      expect((action as Redirect).uri, 'https://b.test/');
    });

    test('an unmatched request is allowed', () {
      final evaluator = InterceptionEvaluator(
        enabled: true,
        rules: [rule(1, 'https://a.test/*', const Block())],
      );

      expect(evaluator.evaluate(url('https://other.test/*')), isA<Allow>());
    });

    test('a glob matches only within its own host and scheme', () {
      final evaluator = InterceptionEvaluator(
        enabled: true,
        rules: [rule(1, 'https://a.test/*', const Block())],
      );

      expect(evaluator.evaluate(url('https://a.test/x*')), isA<Block>());
      expect(evaluator.evaluate(url('https://b.test/x*')), isA<Allow>());
      expect(evaluator.evaluate(url('http://a.test/x*')), isA<Allow>());
    });

    test('a pattern without a wildcard matches exactly', () {
      final evaluator = InterceptionEvaluator(
        enabled: true,
        rules: [rule(1, 'https://a.test/exact', const Block())],
      );

      expect(evaluator.evaluate(url('https://a.test/exact')), isA<Block>());
      expect(
        evaluator.evaluate(url('https://a.test/exact/more')),
        isA<Allow>(),
      );
    });

    test('when disabled no rule is evaluated and everything is allowed', () {
      final evaluator = InterceptionEvaluator(
        enabled: false,
        rules: [rule(1, '*', const Block())],
      );

      expect(evaluator.evaluate(url('https://a.test/x')), isA<Allow>());
    });

    test('a wildcard still matches a literal separator', () {
      // A short pattern keeps every mutant of the wildcard branch fast to
      // fail: both the escaped-star and the swapped-wildcard mutants drop the
      // match entirely instead of backtracking.
      final evaluator = InterceptionEvaluator(
        enabled: true,
        rules: [rule(1, 'a/*b', const Block())],
      );

      expect(evaluator.evaluate(url('a/x/b')), isA<Block>());
    });
  });
}
