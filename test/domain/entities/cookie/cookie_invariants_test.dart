import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

Cookie cookie({String name = 'session', String path = '/'}) =>
    Cookie.fromTrusted(
      name: name,
      value: 'v1',
      domain: 'example.com',
      path: path,
      expiresAt: DateTime.utc(2030),
      secure: true,
      httpOnly: true,
      sameSite: const LaxPolicy(),
    );

void main() {
  group('Cookie (FR-018..FR-020)', () {
    test('carries every attribute', () {
      final c = cookie();

      expect(c.name, 'session');
      expect(c.domain, 'example.com');
      expect(c.path, '/');
      expect(c.expiresAt, DateTime.utc(2030));
      expect(c.secure, isTrue);
      expect(c.httpOnly, isTrue);
      expect(c.sameSite, isA<LaxPolicy>());
    });

    test('equality is structural over the attribute set', () {
      expect(cookie(), equals(cookie()));
      expect(cookie(), isNot(equals(cookie(path: '/other'))));
      expect(cookie(), isNot(equals(cookie(name: 'other'))));
    });

    test('a session cookie has no expiry', () {
      final session = cookie().copyWith(expiresAt: null);

      expect(session.expiresAt, isNull);
    });

    test('wire round-trip preserves attributes and the policy', () {
      final decoded = Cookie.fromWire(cookie().toWire());

      expect(decoded.valueOrNull, equals(cookie()));
    });
  });
}
