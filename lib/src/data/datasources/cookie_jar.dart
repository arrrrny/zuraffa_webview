import '../../domain/entities/cookie/cookie.dart';

/// An in-memory cookie store with the RFC 6265 identity and matching rules.
///
/// Identity is `(name, domain, path)`, so the same name on two paths is two
/// cookies. Reads filter expired entries at the caller's [DateTime] and match
/// the request URL by domain suffix and path segment (FR-018..FR-020).
final class CookieJar {
  final Map<(String, String, String), Cookie> _entries =
      <(String, String, String), Cookie>{};

  /// Retained cookies, including expired ones not yet swept.
  int get length => _entries.length;

  /// Inserts or replaces [cookie] by its identity.
  void store(Cookie cookie) {
    _entries[(cookie.name, cookie.domain, cookie.path)] = cookie;
  }

  /// Cookies applicable to [url] that are not expired at [now], sorted by
  /// path length descending (the most specific first, RFC 6265 §5.4).
  List<Cookie> cookiesFor(Uri url, {required DateTime now}) {
    final host = url.host;
    final path = url.path.isEmpty ? '/' : url.path;
    final matched = _entries.values.where((cookie) {
      if (_isExpired(cookie, now)) return false;
      if (!_domainMatches(cookie.domain, host)) return false;
      return _pathMatches(cookie.path, path);
    }).toList()
      ..sort((a, b) => b.path.length.compareTo(a.path.length));
    return matched;
  }

  /// Removes entries matching [name] and, when given, [domain] and [path].
  ///
  /// Returns whether at least one entry was removed.
  bool remove({required String name, String? domain, String? path}) {
    final keys = _entries.keys
        .where(
          (key) =>
              key.$1 == name &&
              (domain == null || key.$2 == domain) &&
              (path == null || key.$3 == path),
        )
        .toList();
    for (final key in keys) {
      _entries.remove(key);
    }
    return keys.isNotEmpty;
  }

  /// Removes every cookie.
  void clear() => _entries.clear();

  static bool _isExpired(Cookie cookie, DateTime now) {
    final expiresAt = cookie.expiresAt;
    return expiresAt != null && !expiresAt.isAfter(now);
  }

  static bool _domainMatches(String cookieDomain, String host) {
    if (cookieDomain.isEmpty) return false;
    if (host == cookieDomain) return true;
    return host.endsWith('.$cookieDomain');
  }

  static bool _pathMatches(String cookiePath, String requestPath) {
    if (cookiePath == requestPath) return true;
    if (!requestPath.startsWith(cookiePath)) return false;
    if (cookiePath.endsWith('/')) return true;
    return requestPath[cookiePath.length] == '/';
  }
}
