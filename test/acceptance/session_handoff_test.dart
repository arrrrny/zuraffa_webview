import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/web_view_session_data_source.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

import '../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 'session-handoff');

/// A [SessionService] over a caller-held map.
///
/// Keeping the map outside the service is what a host's persisted store does:
/// a second service over the same map is a second launch reading the session
/// the first launch wrote.
final class MapSessionService implements SessionService {
  MapSessionService([Map<String, Object?>? entries]) : entries = entries ?? {};

  final Map<String, Object?> entries;

  @override
  Object? read(String key) => entries[key];

  @override
  void write(String key, Object? value) => entries[key] = value;

  @override
  void clear() => entries.clear();
}

Future<HostWebViewAdapter> liveAdapter(FakeWebViewContentHost host) async {
  final adapter = HostWebViewAdapter(host);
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

/// The native cookie shape the host reports after a login.
Map<String, Object?> nativeCookie({
  required String name,
  required String value,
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
