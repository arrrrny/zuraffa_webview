import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_session_data_source.dart';
import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';

import '../../helpers/fake_webview_content_host.dart';
import '../../helpers/session_test_support.dart';

void main() {
  group('PortableSession', () {
    test('round-trips every cookie attribute through the SessionService', () {
      final session = MapSessionService();
      final portable = PortableSession(session);
      final expiresAt = now.add(const Duration(days: 2));

      portable.writeCookies([
        Cookie.fromTrusted(
          name: 'cart',
          value: 'items=3',
          domain: '.example.com',
          path: '/shop',
          expiresAt: expiresAt,
          secure: true,
          httpOnly: true,
          sameSite: const StrictPolicy(),
        ),
        Cookie.fromTrusted(
          name: 'bare',
          value: '',
          domain: 'example.com',
          path: '/',
          secure: false,
          httpOnly: false,
          sameSite: const UnspecifiedPolicy(),
        ),
      ]);

      final restored = portable.readCookies();

      expect(restored, hasLength(2));
      expect(restored.first.name, 'cart');
      expect(restored.first.value, 'items=3');
      expect(restored.first.domain, '.example.com');
      expect(restored.first.path, '/shop');
      expect(restored.first.expiresAt, expiresAt);
      expect(restored.first.secure, isTrue);
      expect(restored.first.httpOnly, isTrue);
      expect(restored.first.sameSite, isA<StrictPolicy>());
      expect(restored.last.name, 'bare');
      expect(restored.last.expiresAt, isNull);
      expect(restored.last.sameSite, isA<UnspecifiedPolicy>());
    });

    test('round-trips DOM storage per area', () {
      final session = MapSessionService();
      final portable = PortableSession(session);

      portable.writeStorage('local', {'token': 'abc'});
      portable.writeStorage('session', {'tab': '1'});

      expect(portable.readStorage('local'), {'token': 'abc'});
      expect(portable.readStorage('session'), {'tab': '1'});
      expect(portable.readStorage('indexeddb'), isNull);
    });

    test('reads nothing when the stored entry is malformed', () {
      final session = MapSessionService()
        ..entries[PortableSession.cookiesKey] = 'not json'
        ..entries[PortableSession.storageKey('local')] = '[]';

      final portable = PortableSession(session);

      expect(portable.readCookies(), isEmpty);
      expect(portable.readStorage('local'), isNull);
    });

    test('a cookie entry missing any attribute is skipped', () {
      const full = <String, Object?>{
        'name': 'a',
        'value': 'b',
        'domain': 'c',
        'path': '/',
      };
      for (final missing in <String>['name', 'value', 'domain', 'path']) {
        final entry = Map<String, Object?>.of(full)..remove(missing);
        final session = MapSessionService()
          ..entries[PortableSession.cookiesKey] = jsonEncode([entry]);

        expect(
          PortableSession(session).readCookies(),
          isEmpty,
          reason: missing,
        );
      }
    });

    test('a storage entry with a non-string value is skipped', () {
      final session = MapSessionService()
        ..entries[PortableSession.storageKey('local')] = '{"k":1,"ok":"v"}';

      expect(PortableSession(session).readStorage('local'), {'ok': 'v'});
    });

    test('clear drops every stored entry', () {
      final session = MapSessionService();
      final portable = PortableSession(session)
        ..writeCookies(const [])
        ..writeStorage('local', {'k': 'v'});

      portable.clear();

      expect(portable.readCookies(), isEmpty);
      expect(portable.readStorage('local'), isEmpty);
      expect(portable.readStorage('session'), isEmpty);
    });
  });

  group('WebViewSessionDataSource', () {
    test('harvest stores cookies and both storage areas', () async {
      final host = FakeWebViewContentHost()
        ..cookiesResult = Result.ok([nativeCookie(name: 'sid', value: 'x')])
        ..storageReadResult = Result.ok('{"k":"v"}');
      final adapter = await liveAdapter(host);
      final session = MapSessionService();
      final service = WebViewSessionDataSource(
        port: adapter,
        session: session,
        webViewId: 'w1',
        url: Uri.parse('https://example.com/'),
      );

      final result = await service.harvest();

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      final portable = service.portable;
      expect(portable.readCookies().single.name, 'sid');
      expect(portable.readStorage('local'), {'k': 'v'});
      expect(portable.readStorage('session'), {'k': 'v'});
      expect(host.cookieReads.single.$2, Uri.parse('https://example.com/'));
      expect(host.storageReads.map((read) => read.$2), ['local', 'session']);
    });

    test('harvest stops on a cookie read failure and stores nothing', () async {
      final host = FakeWebViewContentHost()
        ..cookiesResult = Result.err(
          AppFailure.unexpected(message: 'cookie read failed'),
        );
      final adapter = await liveAdapter(host);
      final session = MapSessionService();
      final service = WebViewSessionDataSource(
        port: adapter,
        session: session,
        webViewId: 'w1',
        url: Uri.parse('https://example.com/'),
      );

      final result = await service.harvest();

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.message, contains('cookie read failed'));
      expect(session.entries, isEmpty);
      expect(host.storageReads, isEmpty);
    });

    test('harvest surfaces a storage read failure', () async {
      final host = FakeWebViewContentHost()
        ..storageReadResult = Result.err(
          AppFailure.unexpected(message: 'storage read failed'),
        );
      final adapter = await liveAdapter(host);
      final service = WebViewSessionDataSource(
        port: adapter,
        session: MapSessionService(),
        webViewId: 'w1',
        url: Uri.parse('https://example.com/'),
      );

      final result = await service.harvest();

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.message, contains('storage read failed'));
    });

    test('restore sets every cookie and writes both storage areas', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);
      final session = MapSessionService();
      final portable = PortableSession(session)
        ..writeCookies([
          Cookie.fromTrusted(
            name: 'sid',
            value: 'x',
            domain: 'example.com',
            path: '/',
            expiresAt: now.add(const Duration(hours: 1)),
            secure: true,
            httpOnly: true,
            sameSite: const LaxPolicy(),
          ),
        ])
        ..writeStorage('local', {'k': 'v'})
        ..writeStorage('session', {'s': '1'});
      final service = WebViewSessionDataSource(
        port: adapter,
        session: session,
        webViewId: 'w1',
        url: Uri.parse('https://example.com/'),
      );

      final result = await service.restore();

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      final stored = host.storedCookies.single.$2;
      expect(stored['name'], 'sid');
      expect(stored['sameSite'], 'lax');
      expect(stored['secure'], isTrue);
      expect(stored['httpOnly'], isTrue);
      expect(
        stored['expiresAt'],
        now.add(const Duration(hours: 1)).toIso8601String(),
      );
      expect(host.storageWrites.map((write) => write.$2), ['local', 'session']);
      expect(host.storageWrites.first.$3, {'k': 'v'});
      expect(host.storageWrites.last.$3, {'s': '1'});
      expect(portable.readStorage('local'), {'k': 'v'});
    });

    test('restore does nothing when the session is empty', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);
      final service = WebViewSessionDataSource(
        port: adapter,
        session: MapSessionService(),
        webViewId: 'w1',
        url: Uri.parse('https://example.com/'),
      );

      final result = await service.restore();

      expect(result.isOk, isTrue);
      expect(host.storedCookies, isEmpty);
      expect(host.storageWrites, isEmpty);
    });

    test('restore stops on a cookie write failure', () async {
      final host = FakeWebViewContentHost()
        ..voidResult = Result.err(
          AppFailure.unexpected(message: 'cookie write failed'),
        );
      final adapter = await liveAdapter(host);
      final session = MapSessionService();
      PortableSession(session)
        ..writeCookies([
          Cookie.fromTrusted(
            name: 'sid',
            value: 'x',
            domain: 'example.com',
            path: '/',
            secure: false,
            httpOnly: false,
            sameSite: const LaxPolicy(),
          ),
        ])
        ..writeStorage('local', {'k': 'v'});
      final service = WebViewSessionDataSource(
        port: adapter,
        session: session,
        webViewId: 'w1',
        url: Uri.parse('https://example.com/'),
      );

      final result = await service.restore();

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.message, contains('cookie write failed'));
      expect(host.storageWrites, isEmpty);
    });

    test('the platforms the bridge targets declare its port operations', () {
      for (final capabilities in [
        macosWebViewCapabilities(),
        iosWebViewCapabilities(),
        androidWebViewCapabilities(),
      ]) {
        expect(
          capabilities.supportedOperations,
          containsAll(<String>[
            'setCookie',
            'readCookies',
            'writeStorage',
            'readStorage',
          ]),
          reason: '${capabilities.platform} must serve the session bridge',
        );
      }
    });
  });
}
