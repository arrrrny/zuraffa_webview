import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

import 'fake_webview_content_host.dart';

/// The fixed clock the session tests build their adapters on.
///
/// Cookie fixtures carry absolute expiries, and `HostWebViewAdapter.readCookies`
/// drops every cookie its clock reports as expired. Pinning the clock keeps
/// those fixtures valid however late the suite runs.
final now = DateTime.utc(2026, 12, 15, 12);

final context = ZfaContext.root(traceId: 'session');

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

/// A live [HostWebViewAdapter] over [host], on the fixed [now] clock.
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

/// The native cookie shape the host reports after a login.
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
