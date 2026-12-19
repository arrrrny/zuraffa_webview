import 'dart:convert';

/// Escapes [value] for a double-quoted HTML attribute.
///
/// Covers the five characters that can end the attribute or start markup:
/// `&`, `"`, `'`, `<` and `>` ([HtmlEscapeMode.attribute] leaves `'` alone).
String escapeHtmlAttribute(String value) =>
    const HtmlEscape(HtmlEscapeMode.attribute)
        .convert(value)
        .replaceAll("'", '&#39;');

/// The `<base href="...">` tag for [baseUri], safe to prepend to HTML.
String baseHrefTag(Uri baseUri) =>
    '<base href="${escapeHtmlAttribute(baseUri.toString())}">';
