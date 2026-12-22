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
/// Only real markup is considered: a `<head>` or `<base>` literal inside an
/// HTML comment, a `<script>`/`<style>` block or an attribute value is text,
/// not an element, and is ignored.
String withBaseHref(String html, Uri baseUri) {
  final tags = _scanTags(html).toList();
  if (_hasStartTag(tags, 'base')) return html;
  final tag = baseHrefTag(baseUri);
  final head = _firstStartTag(tags, 'head');
  if (head != null) return html.replaceRange(head.end, head.end, tag);
  final doctype = RegExp(
    r'^\s*<!doctype[^>]*>',
    caseSensitive: false,
  ).firstMatch(html);
  if (doctype != null) {
    return html.replaceRange(doctype.end, doctype.end, tag);
  }
  final htmlTag = _firstStartTag(tags, 'html');
  if (htmlTag != null) return html.replaceRange(htmlTag.end, htmlTag.end, tag);
  return '$tag$html';
}

/// A start or end tag found by [_scanTags].
class _Tag {
  const _Tag(this.name, this.end, {required this.isClosing});

  /// The lower-case tag name, such as `head`.
  final String name;

  /// The offset just past the `>` that closes the tag.
  final int end;

  final bool isClosing;
}

/// Elements whose content is raw text, not markup.
const _rawTextElements = {'script', 'style'};

/// The first `<name ...>` start tag in [tags], or null.
_Tag? _firstStartTag(List<_Tag> tags, String name) {
  for (final tag in tags) {
    if (!tag.isClosing && tag.name == name) return tag;
  }
  return null;
}

/// Whether [tags] holds a `<name ...>` start tag.
bool _hasStartTag(List<_Tag> tags, String name) =>
    _firstStartTag(tags, name) != null;

/// The tags in [html], in document order.
///
/// A hand-rolled scan rather than a regex over the raw text: comments,
/// `<script>`/`<style>` content and attribute values are skipped, so a
/// `<head>` or `<base>` literal inside them is never mistaken for an element.
/// The tag end is quote-aware, so a `>` inside an attribute does not end the
/// tag early.
Iterable<_Tag> _scanTags(String html) sync* {
  var index = 0;
  while (index < html.length) {
    final open = html.indexOf('<', index);
    if (open < 0) return;
    if (html.startsWith('<!--', open)) {
      final close = html.indexOf('-->', open + 4);
      index = close < 0 ? html.length : close + 3;
      continue;
    }
    if (html.startsWith('<!', open) || html.startsWith('<?', open)) {
      final close = html.indexOf('>', open);
      index = close < 0 ? html.length : close + 1;
      continue;
    }
    final isClosing = html.startsWith('</', open);
    final nameStart = isClosing ? open + 2 : open + 1;
    var nameEnd = nameStart;
    while (nameEnd < html.length && _isTagNameChar(html.codeUnitAt(nameEnd))) {
      nameEnd++;
    }
    if (nameEnd == nameStart) {
      // A stray '<' in text, not the start of a tag.
      index = open + 1;
      continue;
    }
    final end = _tagEnd(html, nameEnd);
    final name = html.substring(nameStart, nameEnd).toLowerCase();
    yield _Tag(name, end, isClosing: isClosing);
    index = end;
    if (!isClosing && _rawTextElements.contains(name)) {
      final close = RegExp(
        '</$name\\b',
        caseSensitive: false,
      ).firstMatch(html.substring(index));
      index = close == null ? html.length : index + close.start;
    }
  }
}

/// The offset just past the `>` that ends the tag whose name ends at [from].
int _tagEnd(String html, int from) {
  var index = from;
  String? quote;
  while (index < html.length) {
    final char = html[index];
    if (quote != null) {
      if (char == quote) quote = null;
    } else if (char == '"' || char == "'") {
      quote = char;
    } else if (char == '>') {
      return index + 1;
    }
    index++;
  }
  return html.length;
}

/// Whether [codeUnit] can appear in a tag name (`head`, `my-tag`, `svg:path`).
bool _isTagNameChar(int codeUnit) =>
    (codeUnit >= 0x61 && codeUnit <= 0x7a) || // a-z
    (codeUnit >= 0x41 && codeUnit <= 0x5a) || // A-Z
    (codeUnit >= 0x30 && codeUnit <= 0x39) || // 0-9
    codeUnit == 0x2d || // -
    codeUnit == 0x3a; // :
