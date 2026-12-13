import '../../domain/entities/interception_action/interception_action.dart';
import '../../domain/entities/interception_rule/interception_rule.dart';

/// Decides what happens to one outgoing request.
///
/// Rules are evaluated in ascending [InterceptionRule.position]; the first
/// match wins and no match allows. A disabled evaluator never inspects a rule,
/// so it can never modify traffic (FR-042, FR-043).
final class InterceptionEvaluator {
  InterceptionEvaluator({
    required List<InterceptionRule> rules,
    required this.enabled,
  }) : _rules = List<InterceptionRule>.of(rules)
         ..sort((a, b) => a.position.compareTo(b.position));

  final List<InterceptionRule> _rules;

  /// Whether rules may change a request's outcome.
  final bool enabled;

  /// The action for [uri]: the first matching rule, else allow.
  InterceptionAction evaluate(Uri uri) {
    if (!enabled) return const Allow();
    final target = uri.toString();
    for (final rule in _rules) {
      if (_globMatches(rule.urlPattern, target)) return rule.action;
    }
    return const Allow();
  }

  /// Full-match glob where `*` is the only wildcard.
  static bool _globMatches(String pattern, String value) {
    final buffer = StringBuffer('^');
    for (final rune in pattern.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(char == '*' ? '.*' : RegExp.escape(char));
    }
    buffer.write(r'$');
    return RegExp(buffer.toString()).hasMatch(value);
  }
}
