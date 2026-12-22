import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/web/dom/cookie_header.dart';

void main() {
  group('cookie header', () {
    test('formats the expiry as an RFC 1123 cookie date', () {
      expect(
        cookieHeader({
          'name': 'n',
          'value': 'v',
          'path': '/',
          'expiresAt': '2026-12-23T00:00:00.000Z',
        }),
        'n=v; Path=/; Expires=Wed, 23 Dec 2026 00:00:00 GMT',
      );
    });

    test('a non-UTC expiry is converted to GMT', () {
      expect(
        cookieHeader({
          'name': 'n',
          'value': 'v',
          'expiresAt': '2026-12-23T03:00:00+03:00',
        }),
        'n=v; Path=/; Expires=Wed, 23 Dec 2026 00:00:00 GMT',
      );
    });

    test('a missing expiry stays a session cookie', () {
      expect(cookieHeader({'name': 'n', 'value': 'v'}), 'n=v; Path=/');
    });

    test('adds domain and secure, and never HttpOnly', () {
      expect(
        cookieHeader({
          'name': 'n',
          'value': 'v',
          'path': '/app',
          'domain': 'a.test',
          'secure': true,
          'httpOnly': true,
        }),
        'n=v; Path=/app; Domain=a.test; Secure',
      );
    });

    test('a malformed expiry is refused, not written', () {
      expect(
        cookieHeader({'name': 'n', 'value': 'v', 'expiresAt': 'tomorrow'}),
        isNull,
      );
    });
  });
}
