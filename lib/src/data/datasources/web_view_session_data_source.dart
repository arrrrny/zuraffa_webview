import 'dart:convert';

import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/cookie/cookie.dart';
import '../../domain/entities/same_site_policy/same_site_policy.dart';
import '../../domain/intents/read_cookies_intent.dart';
import '../../domain/intents/read_storage_intent.dart';
import '../../domain/intents/set_cookie_intent.dart';
import '../../domain/intents/write_storage_intent.dart';
import '../../domain/ports/webview_platform_port.dart';

/// A session snapshot persisted through a [SessionService].
///
/// Cookies and DOM storage are stored as JSON under stable keys, so a host
/// that keeps [SessionService] across launches restores the same browsing
/// session. Reads are tolerant: a malformed entry is treated as absent.
final class PortableSession {
  PortableSession(this._session);

  /// The key holding the harvested cookies.
  static const String cookiesKey = 'zuraffa_webview.session.cookies';

  /// The key holding one storage area's entries.
  static String storageKey(String area) =>
      'zuraffa_webview.session.storage.$area';

  final SessionService _session;

  /// The stored cookies, or none when nothing valid is stored.
  List<Cookie> readCookies() {
    final raw = _readJson(cookiesKey);
    if (raw is! List) return const <Cookie>[];
    final cookies = <Cookie>[];
    for (final entry in raw) {
      if (entry is! Map) continue;
      final name = entry['name'];
      final value = entry['value'];
      final domain = entry['domain'];
      final path = entry['path'];
      if (name is! String ||
          value is! String ||
          domain is! String ||
          path is! String) {
        continue;
      }
      cookies.add(
        Cookie.fromTrusted(
          name: name,
          value: value,
          domain: domain,
          path: path,
          expiresAt: entry['expiresAt'] is String
              ? DateTime.tryParse(entry['expiresAt'] as String)
              : null,
          secure: entry['secure'] == true,
          httpOnly: entry['httpOnly'] == true,
          sameSite: _sameSite(entry['sameSite']),
        ),
      );
    }
    return cookies;
  }

  /// Stores [cookies], replacing the previous snapshot.
  void writeCookies(Iterable<Cookie> cookies) {
    _session.write(
      cookiesKey,
      jsonEncode([
        for (final cookie in cookies)
          <String, Object?>{
            'name': cookie.name,
            'value': cookie.value,
            'domain': cookie.domain,
            'path': cookie.path,
            'expiresAt': cookie.expiresAt?.toIso8601String(),
            'secure': cookie.secure,
            'httpOnly': cookie.httpOnly,
            'sameSite': _sameSiteName(cookie.sameSite),
          },
      ]),
    );
  }

  /// The stored entries of [area], or null when nothing valid is stored.
  Map<String, String>? readStorage(String area) {
    final raw = _readJson(storageKey(area));
    if (raw is! Map) return null;
    final entries = <String, String>{};
    for (final entry in raw.entries) {
      final key = entry.key;
      final value = entry.value;
      if (key is String && value is String) entries[key] = value;
    }
    return entries;
  }

  /// Stores the entries of [area], replacing the previous snapshot.
  void writeStorage(String area, Map<String, String> entries) {
    _session.write(storageKey(area), jsonEncode(entries));
  }

  /// Drops every entry this adapter stored.
  void clear() {
    _session
      ..write(cookiesKey, '[]')
      ..write(storageKey('local'), '{}')
      ..write(storageKey('session'), '{}');
  }

  Object? _readJson(String key) {
    final value = _session.read(key);
    if (value is! String) return null;
    try {
      return jsonDecode(value);
    } on FormatException {
      return null;
    }
  }

  static SameSitePolicy _sameSite(Object? raw) => switch (raw) {
    'none' => const NonePolicy(),
    'lax' => const LaxPolicy(),
    'strict' => const StrictPolicy(),
    _ => const UnspecifiedPolicy(),
  };

  static String _sameSiteName(SameSitePolicy policy) => switch (policy) {
    NonePolicy() => 'none',
    LaxPolicy() => 'lax',
    StrictPolicy() => 'strict',
    _ => 'unspecified',
  };
}

/// Harvests and restores a web view's session through [SessionService].
///
/// Harvest reads the cookies visible to [url] and the DOM storage of every
/// requested area from the platform port; restore sets the stored cookies and
/// writes the stored entries back. Both run on the platform's own port
/// implementation, so the same bridge serves iOS, Android, macOS and any other
/// adapter that declares the cookie and storage operations.
final class WebViewSessionDataSource {
  WebViewSessionDataSource({
    required this.port,
    required SessionService session,
    required this.webViewId,
    required this.url,
    this.origin,
    ZfaContext? context,
    this.areas = const <String>['local', 'session'],
  }) : _session = PortableSession(session),
       _context = context ?? ZfaContext.root(traceId: 'webview-session');

  /// The web view whose profile is harvested and restored.
  final String webViewId;

  /// The page whose cookies are harvested and restored.
  final Uri url;

  /// The storage origin; null asks the platform for the page's origin.
  final String? origin;

  /// The storage areas the bridge moves.
  final List<String> areas;

  /// The platform port the bridge harvests from and restores into.
  final WebViewPlatformPort port;
  final PortableSession _session;
  final ZfaContext _context;
  int _requestCounter = 0;

  /// The persisted snapshot this bridge reads and writes.
  PortableSession get portable => _session;

  /// Reads cookies and DOM storage into the [SessionService].
  Future<Result<void, AppFailure>> harvest() async {
    final cookies = await port.readCookies(
      ReadCookiesIntent(webViewId: webViewId, url: url.toString()),
      requestId: _nextRequestId('harvest-cookies'),
      context: _context,
    );
    if (cookies.isErr) return Result.err(cookies.errorOrNull!);
    _session.writeCookies(cookies.valueOrNull!.cookies);
    for (final area in areas) {
      final snapshot = await port.readStorage(
        ReadStorageIntent(webViewId: webViewId, area: area, origin: origin),
        requestId: _nextRequestId('harvest-$area'),
        context: _context,
      );
      if (snapshot.isErr) return Result.err(snapshot.errorOrNull!);
      _session.writeStorage(area, snapshot.valueOrNull!.entries);
    }
    return Result.ok(null);
  }

  /// Writes the stored cookies and DOM storage back into the web view.
  Future<Result<void, AppFailure>> restore() async {
    for (final cookie in _session.readCookies()) {
      final result = await port.setCookie(
        SetCookieIntent(
          webViewId: webViewId,
          name: cookie.name,
          value: cookie.value,
          domain: cookie.domain,
          path: cookie.path,
          expiresAt: cookie.expiresAt?.toIso8601String(),
          secure: cookie.secure,
          httpOnly: cookie.httpOnly,
          sameSite: _sameSiteName(cookie.sameSite),
        ),
        requestId: _nextRequestId('restore-cookie-${cookie.name}'),
        context: _context,
      );
      if (result.isErr) return Result.err(result.errorOrNull!);
    }
    for (final area in areas) {
      final entries = _session.readStorage(area);
      if (entries == null) continue;
      final result = await port.writeStorage(
        WriteStorageIntent(
          webViewId: webViewId,
          area: area,
          entriesJson: jsonEncode(entries),
          origin: origin,
        ),
        requestId: _nextRequestId('restore-$area'),
        context: _context,
      );
      if (result.isErr) return Result.err(result.errorOrNull!);
    }
    return Result.ok(null);
  }

  String _nextRequestId(String prefix) => '$prefix-${_requestCounter++}';

  static String _sameSiteName(SameSitePolicy policy) =>
      PortableSession._sameSiteName(policy);
}
