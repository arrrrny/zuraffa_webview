import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const Map<String, String> _storageSources = {
  'macOS': 'macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+ProfilesAndStorageOps.swift',
  'iOS': 'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+ProfilesAndStorage.swift',
};

String _bracedBody(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final open = source.indexOf('{', start);
  if (open == -1) throw StateError('$marker has no body');
  var depth = 0;
  for (var index = open; index < source.length; index++) {
    final char = source[index];
    if (char == '{') depth++;
    if (char == '}') {
      depth--;
      if (depth == 0) return source.substring(start, index + 1);
    }
  }
  throw StateError('$marker is unterminated');
}

String _caseBlock(String source, String marker) {
  final start = source.indexOf(marker);
  if (start == -1) throw StateError('no "$marker"');
  final next = source.indexOf('\n    case "', start + marker.length);
  return source.substring(start, next == -1 ? source.length : next);
}

String _normalized(String text) => text.replaceAll(RegExp(r'\s+'), ' ').trim();

void main() {
  late Map<String, String> sources;
  late String iosHost;

  setUpAll(() {
    sources = {
      for (final entry in _storageSources.entries)
        entry.key: File(entry.value).readAsStringSync(),
    };
    iosHost = File(
      'ios/zuraffa_webview/Sources/zuraffa_webview/WebViewHost.swift',
    ).readAsStringSync();
  });

  test('both Darwin hosts define RFC 6265 domain and path helpers', () {
    for (final entry in sources.entries) {
      final source = entry.value;
      expect(
        source,
        contains(
          'static func cookieDomainMatches(host: String, cookieDomain: String) -> Bool',
        ),
        reason: '${entry.key} has no cookieDomainMatches helper',
      );
      expect(
        source,
        contains(
          'static func cookiePathMatches(requestPath: String, cookiePath: String) -> Bool',
        ),
        reason: '${entry.key} has no cookiePathMatches helper',
      );
      expect(
        source,
        contains('static func normalizedDomain(_ domain: String) -> String'),
        reason: '${entry.key} has no normalizedDomain helper',
      );

      final domain = _normalized(
        _bracedBody(source, 'static func cookieDomainMatches'),
      );
      expect(domain, contains('host.lowercased()'));
      expect(domain, contains('cookieDomain.lowercased()'));
      expect(domain, contains('raw.isEmpty'));
      expect(domain, contains('raw.hasPrefix(".")'));
      expect(domain, contains('String(raw.dropFirst())'));
      expect(domain, contains('h == bare'));
      expect(domain, contains('h.hasSuffix("." + bare)'));

      final path = _normalized(
        _bracedBody(source, 'static func cookiePathMatches'),
      );
      expect(path, contains('requestPath == cookiePath'));
      expect(path, contains('requestPath.hasPrefix(cookiePath)'));
      expect(path, contains('cookiePath.hasSuffix("/")'));
      expect(
        path,
        contains('requestPath.dropFirst(cookiePath.count).hasPrefix("/")'),
      );

      final normalized = _normalized(
        _bracedBody(source, 'static func normalizedDomain'),
      );
      expect(normalized, contains('domain.lowercased()'));
      expect(normalized, contains('lower.hasPrefix(".")'));
      expect(normalized, contains('String(lower.dropFirst())'));

      expect(
        source,
        isNot(contains('host.hasSuffix("." + cookie.domain)')),
        reason:
            '${entry.key} still constructs ..example.com from a leading dot',
      );
      expect(
        source,
        isNot(contains('path.hasPrefix(cookie.path)')),
        reason: '${entry.key} still accepts /app-other for /app',
      );
    }
  });

  test('readCookies filters by domain, path, scheme, and expiry', () {
    final macRead = _normalized(
      _bracedBody(sources['macOS']!, 'func opReadCookies'),
    );
    final iosRead = _normalized(
      _caseBlock(sources['iOS']!, 'case "readCookies":'),
    );

    for (final entry in {'macOS': macRead, 'iOS': iosRead}.entries) {
      expect(
        entry.value,
        contains('let host = url.host?.lowercased() ?? ""'),
        reason: '${entry.key} readCookies does not lowercase host',
      );
      expect(
        entry.value,
        contains('let scheme = url.scheme?.lowercased() ?? ""'),
        reason: '${entry.key} readCookies does not lowercase scheme',
      );
      expect(
        entry.value,
        contains(r'expiresDate.map({ $0 > now }) ?? true'),
        reason: '${entry.key} readCookies does not filter expired cookies',
      );
      expect(
        entry.value,
        contains('cookie.isSecure ? scheme == "https" : true'),
        reason:
            '${entry.key} readCookies does not reject secure cookies on http',
      );
      expect(
        entry.value,
        contains(
          'Self.cookieDomainMatches(host: host, cookieDomain: cookie.domain)',
        ),
        reason: '${entry.key} readCookies does not use the domain helper',
      );
      expect(
        entry.value,
        contains(
          'Self.cookiePathMatches(requestPath: path, cookiePath: cookie.path)',
        ),
        reason: '${entry.key} readCookies does not use the path helper',
      );
    }
  });

  test('deleteCookie normalizes leading-dot domains on both hosts', () {
    final macDelete = _normalized(
      _bracedBody(sources['macOS']!, 'func opDeleteCookie'),
    );
    final iosDelete = _normalized(
      _caseBlock(sources['iOS']!, 'case "deleteCookie":'),
    );

    for (final entry in {'macOS': macDelete, 'iOS': iosDelete}.entries) {
      expect(
        entry.value,
        contains(
          'Self.normalizedDomain(cookie.domain) == Self.normalizedDomain(domain)',
        ),
        reason: '${entry.key} deleteCookie does not normalize domains',
      );
      expect(
        entry.value,
        isNot(contains('cookie.domain == domain')),
        reason: '${entry.key} deleteCookie still compares raw domains',
      );
    }
  });

  test('clearCookies awaits every Darwin delete callback', () {
    final macClear = _normalized(
      _bracedBody(sources['macOS']!, 'func opClearCookies'),
    );
    final iosClear = _normalized(
      _bracedBody(sources['iOS']!, 'func clearCookies(payload:'),
    );

    for (final entry in {'macOS': macClear, 'iOS': iosClear}.entries) {
      expect(entry.value, contains('let group = DispatchGroup()'));
      expect(entry.value, contains('group.enter()'));
      expect(entry.value, contains('store.delete(cookie)'));
      expect(entry.value, contains('group.leave()'));
      expect(entry.value, contains('group.notify(queue: .main)'));
    }

    final iosDispatch = _normalized(
      _caseBlock(iosHost, 'case "clearCookies":'),
    );
    expect(
      iosDispatch,
      contains('clearCookies(payload: payload, result: result)'),
    );
  });

  test('iOS setCookie and readCookies match macOS cookie parity fields', () {
    final iosSet = _normalized(
      _caseBlock(sources['iOS']!, 'case "setCookie":'),
    );
    expect(iosSet, contains('HTTPCookiePropertyKey(rawValue: "HttpOnly")'));
    expect(iosSet, contains('properties[.sameSitePolicy]'));
    expect(iosSet, contains('HTTPCookieStringPolicy.sameSiteLax'));
    expect(iosSet, contains('HTTPCookieStringPolicy.sameSiteStrict'));
    expect(iosSet, contains('HTTPCookieStringPolicy(rawValue: "None")'));

    final iosRead = _normalized(
      _caseBlock(sources['iOS']!, 'case "readCookies":'),
    );
    expect(iosRead, contains(r'cookie.expiresDate.map({ $0 > now }) ?? true'));
    expect(iosRead, contains('cookie.sameSitePolicy'));
    expect(iosRead, contains('map["sameSite"] = "lax"'));
    expect(iosRead, contains('map["sameSite"] = "strict"'));
    expect(iosRead, contains('map["sameSite"] = "none"'));
    expect(iosRead, contains('map["sameSite"] = "unspecified"'));
  });
}
