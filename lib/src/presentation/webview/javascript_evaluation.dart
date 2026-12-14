import 'dart:convert';

/// Ceiling for one evaluation's encoded arguments, in UTF-8 bytes.
const int maxEvaluationArgumentBytes = 1024 * 1024;

/// Composes [script] into one self-contained asynchronous expression
/// (FR-001..FR-003).
///
/// The returned source evaluates the script, invokes its completion value with
/// [argumentsJson] when that value is a function, awaits a returned promise, and
/// reports a thrown error as the `__zuraffaException` marker the JavaScript
/// result mapper turns into a typed exception carrying the JS message and
/// stack. It never throws across the platform boundary.
///
/// [argumentsJson] is the JSON array of the call's arguments; it is embedded
/// verbatim, so the caller must have encoded it already (a malformed array is
/// reported by the page as a typed exception, never as injected code).
String composeJavaScriptEvaluation(
  String script, {
  String argumentsJson = '[]',
}) {
  final scriptLiteral = jsonEncode(script);
  return '''
(async () => {
  try {
    const __zuraffaArgs = $argumentsJson;
    const __zuraffaValue = (0, eval)($scriptLiteral);
    const __zuraffaResult = typeof __zuraffaValue === 'function'
      ? __zuraffaValue(...__zuraffaArgs)
      : __zuraffaValue;
    const __zuraffaAwaited = await __zuraffaResult;
    return __zuraffaAwaited === undefined ? null : __zuraffaAwaited;
  } catch (__zuraffaError) {
    return {
      __zuraffaException: true,
      message: String(
        __zuraffaError && __zuraffaError.message !== undefined
          ? __zuraffaError.message
          : __zuraffaError
      ),
      stack: __zuraffaError && __zuraffaError.stack
        ? String(__zuraffaError.stack)
        : null
    };
  }
})()
''';
}
