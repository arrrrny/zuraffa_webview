import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_cookies_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/write_storage_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');
final now = DateTime.utc(2026, 12, 14, 12);

Future<HostWebViewAdapter> liveAdapter(FakeWebViewContentHost host) async {
  final adapter = HostWebViewAdapter(host, clock: () => now);
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

Map<String, Object?> nativeCookie({
  String name = 'session',
  String value = 'v',
  String domain = 'example.com',
  String path = '/',
  String? expiresAt,
  bool secure = false,
  bool httpOnly = false,
  String sameSite = 'lax',
}) => <String, Object?>{
  'name': name,
  'value': value,
  'domain': domain,
  'path': path,
  'expiresAt': expiresAt,
  'secure': secure,
  'httpOnly': httpOnly,
  'sameSite': sameSite,
};

SetCookieIntent setCookie({
  String name = 'session',
  String value = 'v',
  String domain = 'example.com',
  String path = '/',
  String? expiresAt,
  bool secure = false,
  bool httpOnly = false,
  String sameSite = 'lax',
}) => SetCookieIntent(
  webViewId: 'w1',
  name: name,
  value: value,
  domain: domain,
  path: path,
  expiresAt: expiresAt,
  secure: secure,
  httpOnly: httpOnly,
  sameSite: sameSite,
  requestNonce: 'n',
);

void main() {
  group('Cookie manager (US1, FR-001..FR-005, FR-013, FR-014)', () {
    test(
      'readCookies drops expired cookies and keeps live ones [FR-004]',
      () async {
        final host = FakeWebViewContentHost()
          ..cookiesResult = Result.ok([
            nativeCookie(
              name: 'expired',
              expiresAt: now
                  .subtract(const Duration(seconds: 1))
                  .toIso8601String(),
            ),
            nativeCookie(name: 'boundary', expiresAt: now.toIso8601String()),
            nativeCookie(
              name: 'future',
              expiresAt: now.add(const Duration(hours: 1)).toIso8601String(),
            ),
            nativeCookie(name: 'session'),
          ]);
        final adapter = await liveAdapter(host);

        final result = await adapter.readCookies(
          ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
          requestId: 'r',
          context: context,
        );

        expect(
          result.valueOrNull!.cookies.map((cookie) => cookie.name).toSet(),
          {'future', 'session'},
        );
      },
    );

    test(
      'readCookies keeps every attribute of a cookie [FR-002, SC-001]',
      () async {
        final expiresAt = now.add(const Duration(days: 2));
        final host = FakeWebViewContentHost()
          ..cookiesResult = Result.ok([
            nativeCookie(
              name: 'cart',
              value: 'items=3',
              domain: '.example.com',
              path: '/shop',
              expiresAt: expiresAt.toIso8601String(),
              secure: true,
              httpOnly: true,
              sameSite: 'strict',
            ),
          ]);
        final adapter = await liveAdapter(host);

        final result = await adapter.readCookies(
          ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/shop'),
          requestId: 'r',
          context: context,
        );

        final cookie = result.valueOrNull!.cookies.single;
        expect(cookie.name, 'cart');
        expect(cookie.value, 'items=3');
        expect(cookie.domain, '.example.com');
        expect(cookie.path, '/shop');
        expect(cookie.expiresAt, expiresAt);
        expect(cookie.secure, isTrue);
        expect(cookie.httpOnly, isTrue);
        expect(cookie.sameSite, isA<StrictPolicy>());
      },
    );

    test('readCookies maps every same-site variant [FR-002]', () async {
      for (final (raw, matcher) in <(String, Matcher)>[
        ('none', isA<NonePolicy>()),
        ('lax', isA<LaxPolicy>()),
        ('strict', isA<StrictPolicy>()),
        ('unspecified', isA<UnspecifiedPolicy>()),
        ('weird', isA<UnspecifiedPolicy>()),
      ]) {
        final host = FakeWebViewContentHost()
          ..cookiesResult = Result.ok([nativeCookie(sameSite: raw)]);
        final adapter = await liveAdapter(host);

        final result = await adapter.readCookies(
          ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
          requestId: 'r',
          context: context,
        );

        expect(
          result.valueOrNull!.cookies.single.sameSite,
          matcher,
          reason: raw,
        );
      }
    });

    test('setCookie forwards every attribute to the host [FR-001]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);
      final expiresAt = now.add(const Duration(days: 1)).toIso8601String();

      final result = await adapter.setCookie(
        setCookie(
          name: 'cart',
          value: 'items=3',
          domain: '.example.com',
          path: '/shop',
          expiresAt: expiresAt,
          secure: true,
          httpOnly: true,
          sameSite: 'strict',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.isOk, isTrue);
      final forwarded = host.storedCookies.single.$2;
      expect(forwarded['name'], 'cart');
      expect(forwarded['value'], 'items=3');
      expect(forwarded['domain'], '.example.com');
      expect(forwarded['path'], '/shop');
      expect(forwarded['expiresAt'], expiresAt);
      expect(forwarded['secure'], isTrue);
      expect(forwarded['httpOnly'], isTrue);
      expect(forwarded['sameSite'], 'strict');
    });

    test('setCookie refuses an empty name before the host [FR-014]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.setCookie(
        setCookie(name: ''),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.storedCookies, isEmpty);
    });

    test(
      'setCookie refuses an empty domain before the host [FR-014]',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.setCookie(
          setCookie(domain: ''),
          requestId: 'r',
          context: context,
        );

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.storedCookies, isEmpty);
      },
    );

    test('setCookie refuses a path without a leading slash [FR-014]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.setCookie(
        setCookie(path: 'shop'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.storedCookies, isEmpty);
    });

    test('setCookie refuses an unparseable expiry [FR-014]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.setCookie(
        setCookie(expiresAt: 'not-a-date'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.storedCookies, isEmpty);
    });

    test('setCookie refuses same-site none without secure [FR-005]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.setCookie(
        setCookie(sameSite: 'none'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.storedCookies, isEmpty);
    });

    test(
      'deleteCookie refuses an empty name before the host [FR-014]',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.deleteCookie(
          DeleteCookieIntent(webViewId: 'w1', name: '', requestNonce: 'n'),
          requestId: 'r',
          context: context,
        );

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.deletedCookies, isEmpty);
      },
    );

    test(
      'readCookies refuses a malformed url before the host [FR-014]',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.readCookies(
          ReadCookiesIntent(webViewId: 'w1', url: 'not a url'),
          requestId: 'r',
          context: context,
        );

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.cookieReads, isEmpty);
      },
    );

    test(
      'cookie and storage operations refuse a disposed view [FR-013]',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);
        await adapter.disposeView(
          DisposeWebViewIntent(webViewId: 'w1'),
          requestId: 'dispose',
          context: context,
        );

        final results = <Result<Object?, AppFailure>>[
          await adapter.setCookie(
            setCookie(),
            requestId: 'r',
            context: context,
          ),
          await adapter.readCookies(
            ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
            requestId: 'r',
            context: context,
          ),
          await adapter.deleteCookie(
            DeleteCookieIntent(webViewId: 'w1', name: 'a', requestNonce: 'n'),
            requestId: 'r',
            context: context,
          ),
          await adapter.clearCookies('w1'),
          await adapter.readStorage(
            ReadStorageIntent(webViewId: 'w1', area: 'local'),
            requestId: 'r',
            context: context,
          ),
          await adapter.writeStorage(
            WriteStorageIntent(
              webViewId: 'w1',
              area: 'local',
              entriesJson: '{"k":"v"}',
              requestNonce: 'n',
            ),
            requestId: 'r',
            context: context,
          ),
        ];

        for (final result in results) {
          expect(result.errorOrNull?.code, 'webview.disposed');
        }
      },
    );
  });
}
