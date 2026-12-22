import 'dart:convert';

/// Escapes [value] for a double-quoted HTML attribute.
///
/// Covers the five characters that can end the attribute or start markup:
/// `&`, `"`, `'`, `<` and `>` ([HtmlEscapeMode.attribute] leaves `'` alone).
String escapeHtmlAttribute(String value) =>
    const HtmlEscape(HtmlEscapeMode.attribute)
        .convert(value)
        .replaceAll("'", '&#39;');

/// The `<base href="...">` tag for [baseUri], safe to inject into HTML.
String baseHrefTag(Uri baseUri) =>
    '<base href="${escapeHtmlAttribute(baseUri.toString())}">';

/// Inserts `<base href="...">` into [html] without displacing the doctype.
///
/// The base tag belongs in `<head>`; when the document has no head the tag
/// follows the doctype (or the `<html>` start tag), so the doctype stays the
/// leading declaration and the page renders in standards mode instead of
/// quirks mode.
///
/// A document that already carries a `<base>` element is returned unchanged:
/// a second base element does not override the first one, it is ignored by the
/// browser, so injecting it would only add noise.
///
/// Raw-text elements are not parsed: a `<head>` or `<base>` literal inside a
/// `<script>`/`<style>` block is still matched. HTML comments are skipped.
String withBaseHref(String html, Uri baseUri) {
  if (_hasBaseElement(html)) return html;
  final tag = baseHrefTag(baseUri);
  final headEnd = _startTagEnd(html, 'head');
  if (headEnd != null) {
    return html.replaceRange(headEnd, headEnd, tag);
  }
  final doctype = RegExp(
    r'^\s*<!doctype[^>]*>',
    caseSensitive: false,
  ).firstMatch(html);
  if (doctype != null) {
    return html.replaceRange(doctype.end, doctype.end, tag);
  }
  final htmlEnd = _startTagEnd(html, 'html');
  if (htmlEnd != null) {
    return html.replaceRange(htmlEnd, htmlEnd, tag);
  }
  return '$tag$html';
}

/// The end offset of the document's first real `<name ...>` start tag.
///
/// The pattern is quote-aware, so a `>` inside a quoted attribute does not end
/// the tag early, and a match that starts inside an HTML comment is skipped.
int? _startTagEnd(String html, String name) {
  final pattern = RegExp(
    '<$name\\b(?:[^>"\']|"[^"]*"|\'[^\']*\')*>',
    caseSensitive: false,
  );
  for (final match in pattern.allMatches(html)) {
    if (!_insideComment(html, match.start)) return match.end;
  }
  return null;
}

/// Whether [html] already carries a `<base>` element outside a comment.
bool _hasBaseElement(String html) {
  final pattern = RegExp(r'<base\b', caseSensitive: false);
  for (final match in pattern.allMatches(html)) {
    if (!_insideComment(html, match.start)) return true;
  }
  return false;
}

/// Whether [index] falls inside an `<!-- ... -->` comment.
bool _insideComment(String html, int index) {
  var from = 0;
  while (true) {
    final open = html.indexOf('<!--', from);
    if (open < 0 || open >= index) return false;
    final close = html.indexOf('-->', open + 4);
    if (close < 0 || close + 3 > index) return true;
    from = close + 3;
  }
}
