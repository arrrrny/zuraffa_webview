import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_session_data_source.dart';

import '../helpers/fake_webview_content_host.dart';
import '../helpers/session_test_support.dart';

void main() {
  group('Session handoff acceptance (#96)', () {
    test('a login harvested in one launch restores into the next', () async {
      final persisted = <String, Object?>{};

      // Launch 1: the interactive login leaves cookies and DOM storage on the
      // web view; harvest exports them into the session store.
      final loginHost = FakeWebViewContentHost()
        ..cookiesResult = Result.ok([
          nativeCookie(name: 'sid', value: 'abc', domain: '.example.com'),
          nativeCookie(
            name: 'theme',
            value: 'dark',
            secure: true,
            httpOnly: true,
            expiresAt: '2026-12-20T00:00:00.000Z',
          ),
        ])
        ..storageReadResult = Result.ok('{"token":"t1"}');
      final login = WebViewSessionDataSource(
        port: await liveAdapter(loginHost),
        session: MapSessionService(persisted),
        webViewId: 'w1',
        url: Uri.parse('https://example.com/account'),
      );

      final harvested = await login.harvest();
      expect(harvested.isOk, isTrue, reason: '${harvested.errorOrNull}');

      // Launch 2: a fresh view and a fresh service over the same persisted
      // map restore the session before the page loads.
      final relaunchHost = FakeWebViewContentHost(viewId: 'w2');
      final relaunch = WebViewSessionDataSource(
        port: await liveAdapter(relaunchHost),
        session: MapSessionService(persisted),
        webViewId: 'w2',
        url: Uri.parse('https://example.com/account'),
      );

      final restored = await relaunch.restore();
      expect(restored.isOk, isTrue, reason: '${restored.errorOrNull}');

      final cookies = relaunchHost.storedCookies.map((write) => write.$2);
      expect(cookies.map((cookie) => cookie['name']), ['sid', 'theme']);
      expect(cookies.first['domain'], '.example.com');
      expect(cookies.first['sameSite'], 'lax');
      expect(cookies.last['secure'], isTrue);
      expect(cookies.last['httpOnly'], isTrue);
      expect(cookies.last['expiresAt'], '2026-12-20T00:00:00.000Z');
      expect(relaunchHost.storageWrites.map((write) => write.$2), [
        'local',
        'session',
      ]);
      expect(relaunchHost.storageWrites.first.$3, {'token': 't1'});
      expect(relaunchHost.storageWrites.last.$3, {'token': 't1'});
    });

    test('the exported session is readable without a web view', () async {
      // What a scrape transport (dart_web_scraper's HttpTransport or
      // dart_curl_flutter) reuses after the login: the persisted snapshot,
      // read with no platform port in sight.
      final persisted = <String, Object?>{};
      final host = FakeWebViewContentHost()
        ..cookiesResult = Result.ok([
          nativeCookie(name: 'sid', value: 'abc', httpOnly: true),
        ])
        ..storageReadResult = Result.ok('{"token":"t1"}');
      final login = WebViewSessionDataSource(
        port: await liveAdapter(host),
        session: MapSessionService(persisted),
        webViewId: 'w1',
        url: Uri.parse('https://example.com/account'),
      );
      expect((await login.harvest()).isOk, isTrue);

      final reused = PortableSession(MapSessionService(persisted));
      final cookie = reused.readCookies().single;
      expect(cookie.name, 'sid');
      expect(cookie.value, 'abc');
      expect(cookie.domain, 'example.com');
      expect(cookie.httpOnly, isTrue);
      expect(reused.readStorage('local'), {'token': 't1'});
    });
  });
}
