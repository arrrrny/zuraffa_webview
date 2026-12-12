/// Removes credentials from anything that may be logged or captured
/// (FR-040).
///
/// Two independent rules, both conservative: a sensitive key name is always
/// redacted, and a value that looks like a credential is redacted even under an
/// innocuous key. The marker never carries any part of the original value.
final class SecretRedactor {
  const SecretRedactor();

  /// The placeholder written in place of a secret.
  static const String marker = '[REDACTED]';

  /// Compared against names with `-`/`_` removed and lowercased, so
  /// `x-api-key`, `X_API_KEY` and `xapikey` are one name.
  static const Set<String> _sensitiveNames = {
    'authorization',
    'proxyauthorization',
    'cookie',
    'setcookie',
    'xapikey',
    'apikey',
    'token',
    'accesstoken',
    'refreshtoken',
    'idtoken',
    'password',
    'passwd',
    'secret',
    'clientsecret',
    'session',
    'sessionid',
    'sid',
  };

  static final List<RegExp> _tokenShapes = [
    // JWT: three dot-separated base64url segments starting with eyJ.
    RegExp(r'^eyJ[A-Za-z0-9_-]+\.eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+$'),
    // GitHub-style tokens and long random prefixes.
    RegExp(r'^(ghp|gho|ghu|ghs|ghr|github_pat)_[A-Za-z0-9_]{20,}$'),
    RegExp(r'^(sk|pk|rk)-[A-Za-z0-9]{16,}$'),
    RegExp(r'^Bearer\s+\S+$', caseSensitive: false),
    RegExp(r'^Basic\s+[A-Za-z0-9+/=]{8,}$', caseSensitive: false),
  ];

  /// Returns [headers] with every sensitive name or token-shaped value
  /// replaced by [marker].
  Map<String, String> redactHeaders(Map<String, String> headers) => {
    for (final entry in headers.entries)
      entry.key: _isSensitive(entry.key) || _looksLikeToken(entry.value)
          ? marker
          : entry.value,
  };

  /// Returns [url] with sensitive query parameter values replaced by [marker].
  ///
  /// A URL with nothing to redact is returned unchanged (identical instance).
  Uri redactUrl(Uri url) {
    if (url.queryParameters.isEmpty) return url;
    final sensitive = url.queryParameters.keys
        .where(_isSensitive)
        .toSet();
    if (sensitive.isEmpty) return url;
    final redacted = <String, String>{
      for (final entry in url.queryParameters.entries)
        entry.key: sensitive.contains(entry.key.toLowerCase())
            ? marker
            : entry.value,
    };
    return url.replace(queryParameters: redacted);
  }

  static bool _isSensitive(String name) => _sensitiveNames.contains(
    name.toLowerCase().replaceAll(RegExp(r'[-_]'), ''),
  );

  static bool _looksLikeToken(String value) =>
      _tokenShapes.any((shape) => shape.hasMatch(value));
}
