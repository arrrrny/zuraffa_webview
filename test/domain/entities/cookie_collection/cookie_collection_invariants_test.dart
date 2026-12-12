import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie_collection/cookie_collection.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

Cookie cookie({String name = 'session'}) => Cookie.fromTrusted(
  name: name,
  value: 'v1',
  domain: 'example.com',
  path: '/',
  expiresAt: null,
  secure: false,
  httpOnly: false,
  sameSite: const LaxPolicy(),
);

void main() {
  group('CookieCollection (FR-018)', () {
    test('wraps a list of cookies and compares structurally', () {
      final collection = CookieCollection.fromTrusted(cookies: [cookie()]);

      expect(collection.cookies.single.name, 'session');
      expect(
        collection,
        equals(CookieCollection.fromTrusted(cookies: [cookie()])),
      );
      expect(
        collection,
        isNot(equals(CookieCollection.fromTrusted(cookies: const []))),
      );
    });

    test('an empty collection is valid', () {
      expect(CookieCollection.fromTrusted(cookies: const []).cookies, isEmpty);
    });

    test('wire round-trip preserves the nested cookies', () {
      final collection = CookieCollection.fromTrusted(
        cookies: [
          cookie(),
          cookie(name: 'other'),
        ],
      );

      final decoded = CookieCollection.fromWire(collection.toWire());

      expect(decoded.valueOrNull, equals(collection));
    });
  });
}
