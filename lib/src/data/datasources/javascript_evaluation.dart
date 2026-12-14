import 'dart:convert';

/// Wraps [css] into a script that appends a style element to the document.
///
/// The element is appended to `document.head` when it exists (document end) and
/// otherwise queued for `DOMContentLoaded` (document start), so an early
/// injection is never lost.
String composeStyleInjection(String css) {
  final cssLiteral = jsonEncode(css);
  return '''
(function () {
  var __zuraffaApply = function () {
    var style = document.createElement('style');
    style.setAttribute('data-zuraffa-injected', '');
    style.textContent = $cssLiteral;
    (document.head || document.documentElement).appendChild(style);
  };
  if (document.head) {
    __zuraffaApply();
  } else {
    document.addEventListener('DOMContentLoaded', __zuraffaApply, {
      once: true
    });
  }
})();
''';
}
