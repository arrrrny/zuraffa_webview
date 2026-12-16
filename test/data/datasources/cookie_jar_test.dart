import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/cookie_jar.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

final now = DateTime.utc(2026, 12, 12, 12);

Cookie cookie({
  String name = 'session',
  String domain = 'example.com',
  String path = '/',
  DateTime? expiresAt,
}) => Cookie.fromTrusted(
  name: name,
  value: 'v-$name-$path',
  domain: domain,
  path: path,
  expiresAt: expiresAt,
  secure: false,
  httpOnly: false,
  sameSite: const LaxPolicy(),
);

void main() {
  group('CookieJar (FR-018..FR-020)', () {
    test('identity is (name, domain, path): same triple upserts', () {
      final jar = CookieJar()
        ..store(cookie())
        ..store(cookie(path: '/other'));

      expect(jar.length, 2);
      jar.store(cookie().copyWith(value: 'replaced'));
      expect(jar.length, 2);
      expect(
        jar
            .cookiesFor(Uri.parse('https://example.com/'), now: now)
            .single
            .value,
        'replaced',
      );
    });

    test(
      'expiry boundary: past and now are excluded, future and session kept',
      () {
        final jar = CookieJar()
          ..store(
            cookie(
              name: 'past',
              expiresAt: now.subtract(const Duration(seconds: 1)),
            ),
          )
          ..store(cookie(name: 'now', expiresAt: now))
          ..store(
            cookie(
              name: 'future',
              expiresAt: now.add(const Duration(seconds: 1)),
            ),
          )
          ..store(cookie(name: 'session'));

        final names = jar
            .cookiesFor(Uri.parse('https://example.com/'), now: now)
            .map((c) => c.name)
            .toSet();

        expect(names, {'future', 'session'});
      },
    );

    test('domain matching includes subdomains but not lookalikes', () {
      final jar = CookieJar()..store(cookie(domain: 'example.com'));

      expect(
        jar.cookiesFor(Uri.parse('https://example.com/'), now: now),
        hasLength(1),
      );
      expect(
        jar.cookiesFor(Uri.parse('https://api.example.com/'), now: now),
        hasLength(1),
      );
      expect(
        jar.cookiesFor(Uri.parse('https://notexample.com/'), now: now),
        isEmpty,
      );
    });

    test('an empty request path is the root path', () {
      final jar = CookieJar()..store(cookie());

      expect(
        jar.cookiesFor(Uri.parse('https://example.com'), now: now),
        hasLength(1),
      );
    });

    test('path matching is segment-aware', () {
      final jar = CookieJar()..store(cookie(path: '/app'));

      expect(
        jar.cookiesFor(Uri.parse('https://example.com/app'), now: now),
        hasLength(1),
      );
      expect(
        jar.cookiesFor(Uri.parse('https://example.com/app/x'), now: now),
        hasLength(1),
      );
      expect(
        jar.cookiesFor(Uri.parse('https://example.com/application'), now: now),
        isEmpty,
      );
      expect(
        jar.cookiesFor(Uri.parse('https://example.com/'), now: now),
        isEmpty,
      );
    });

    test('remove deletes by name with optional domain and path', () {
      final jar = CookieJar()
        ..store(cookie())
        ..store(cookie(path: '/other'));

      expect(jar.remove(name: 'session'), isTrue);
      expect(jar.length, 0);

      jar
        ..store(cookie())
        ..store(cookie(path: '/other'));
      expect(jar.remove(name: 'session', path: '/other'), isTrue);
      expect(jar.length, 1);
    });

    test('an unknown removal reports false and clear empties', () {
      final jar = CookieJar()..store(cookie());

      expect(jar.remove(name: 'ghost'), isFalse);
      jar.clear();
      expect(jar.length, 0);
    });
  });

  test(
    'an empty domain never matches and a trailing-slash path spans its subtree',
    () {
      final jar = CookieJar()..store(cookie(domain: ''));
      expect(
        jar.cookiesFor(Uri.parse('https://example.com/'), now: now),
        isEmpty,
      );

      final scoped = CookieJar()..store(cookie(path: '/app/'));
      expect(
        scoped.cookiesFor(Uri.parse('https://example.com/app/x'), now: now),
        hasLength(1),
      );
    },
  );

  test('remove scoped by domain and path', () {
    final jar = CookieJar()..store(cookie());

    expect(
      jar.remove(name: 'session', domain: 'example.com', path: '/'),
      isTrue,
    );
  });
}
