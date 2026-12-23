import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/base_href.dart';

void main() {
  group('base href escaping', () {
    test('escapes every character that can end the attribute', () {
      expect(escapeHtmlAttribute('"\'<>&'), '&quot;&#39;&lt;&gt;&amp;');
    });

    test('a base URI with quotes and markup cannot break out', () {
      final tag = baseHrefTag(Uri.parse("https://a.test/?q='&x=<1>"));

      expect(tag, startsWith('<base href="'));
      expect(tag, endsWith('">'));
      expect(tag, isNot(contains("'")));
      expect(tag, isNot(contains('<1')));
      expect(tag, contains('&amp;'));
    });

    test('a benign base URI is inserted verbatim', () {
      expect(
        baseHrefTag(Uri.parse('https://a.test/x')),
        '<base href="https://a.test/x">',
      );
    });
  });

  group('base href injection', () {
    final base = Uri.parse('https://a.test/base/');
    const tag = '<base href="https://a.test/base/">';

    test('injects into head and keeps the doctype leading', () {
      expect(
        withBaseHref(
          '<!DOCTYPE html><html><head><title>t</title></head></html>',
          base,
        ),
        '<!DOCTYPE html><html><head>$tag<title>t</title></head></html>',
      );
    });

    test('follows the doctype when there is no head', () {
      expect(
        withBaseHref('<!DOCTYPE html><html><body></body></html>', base),
        '<!DOCTYPE html>$tag<html><body></body></html>',
      );
    });

    test('follows the html tag when there is neither head nor doctype', () {
      expect(
        withBaseHref('<html><body></body></html>', base),
        '<html>$tag<body></body></html>',
      );
    });

    test('prepends when there is no head, doctype or html', () {
      expect(withBaseHref('<p>hi</p>', base), '$tag<p>hi</p>');
    });

    test('keeps an existing base element', () {
      const html =
          '<!DOCTYPE html><html><head>'
          '<base href="https://existing/"></head></html>';

      expect(withBaseHref(html, base), html);
    });

    test('an existing base is matched case-insensitively', () {
      const html = '<html><head><BASE href="https://existing/"></head></html>';

      expect(withBaseHref(html, base), html);
    });

    test('a commented-out base does not count as existing', () {
      const html =
          '<!DOCTYPE html><!-- <base href="x"> --><html><head></head></html>';

      expect(
        withBaseHref(html, base),
        '<!DOCTYPE html><!-- <base href="x"> --><html><head>$tag</head></html>',
      );
    });

    test('a head tag inside a comment is skipped', () {
      const html = '<!DOCTYPE html><!-- <head> --><html><head></head></html>';

      expect(
        withBaseHref(html, base),
        '<!DOCTYPE html><!-- <head> --><html><head>$tag</head></html>',
      );
    });

    test('a closed comment before the head does not hide it', () {
      const html = '<!-- x --><html><head></head></html>';

      expect(
        withBaseHref(html, base),
        '<!-- x --><html><head>$tag</head></html>',
      );
    });

    test('a head attribute quoting > is matched whole', () {
      expect(
        withBaseHref('<html><head data-x="a>b"></head></html>', base),
        '<html><head data-x="a>b">$tag</head></html>',
      );
    });

    test('an html tag inside a comment is skipped', () {
      const html = '<!-- <html> --><html><body></body></html>';

      expect(
        withBaseHref(html, base),
        '<!-- <html> --><html>$tag<body></body></html>',
      );
    });

    test('a head literal inside a script is not a head', () {
      const html =
          '<html><script>const t = "<head>";</script>'
          '<head><title>x</title></head></html>';

      expect(
        withBaseHref(html, base),
        '<html><script>const t = "<head>";</script>'
        '<head>$tag<title>x</title></head></html>',
      );
    });

    test('a base literal inside a script does not suppress injection', () {
      const html =
          '<html><head></head>'
          '<script>const s = "<base href=x>";</script></html>';

      expect(
        withBaseHref(html, base),
        '<html><head>$tag</head>'
        '<script>const s = "<base href=x>";</script></html>',
      );
    });

    test('a head literal inside a style is not a head', () {
      const html = '<html><style>/* <head> */</style><head></head></html>';

      expect(
        withBaseHref(html, base),
        '<html><style>/* <head> */</style><head>$tag</head></html>',
      );
    });

    test('a head literal inside an attribute value is not a head', () {
      const html = '<html><div title="<head>"></div><head></head></html>';

      expect(
        withBaseHref(html, base),
        '<html><div title="<head>"></div><head>$tag</head></html>',
      );
    });

    test('a stray < in text is not a tag', () {
      const html = '<html>1 < 2<head></head></html>';

      expect(withBaseHref(html, base), '<html>1 < 2<head>$tag</head></html>');
    });

    test('an unterminated tag ends at the document end', () {
      // A tag with no closing `>` runs to the document end; an open head
      // there still receives the base tag.
      expect(withBaseHref('<html><head', base), '<html><head$tag');
    });
  });
}
