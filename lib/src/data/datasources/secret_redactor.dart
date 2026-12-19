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

  /// Returns [url] with sensitive query parameter values, credential-bearing
  /// user info, and sensitive or token-shaped `#fragment` pairs replaced by
  /// [marker].
  ///
  /// Repeated query keys keep every value, and a value that looks like a
  /// credential is redacted even under an innocuous key. A URL with nothing to
  /// redact is returned unchanged (identical instance).
  Uri redactUrl(Uri url) {
    var redacted = url;
    var changed = false;
    if (url.userInfo.isNotEmpty) {
      redacted = redacted.replace(userInfo: _encodedMarker);
      changed = true;
    }
    final query = _redactedQuery(url.queryParametersAll);
    if (query != null) {
      redacted = redacted.replace(query: query);
      changed = true;
    }
    final fragment = _redactedFragment(url.fragment);
    if (fragment != null) {
      redacted = redacted.replace(fragment: fragment);
      changed = true;
    }
    return changed ? redacted : url;
  }

  /// The marker as one URI component (`[`/`]` are not legal raw in any part).
  static final String _encodedMarker = Uri.encodeComponent(marker);

  /// The query rebuilt with every sensitive or token-shaped value redacted,
  /// or null when no value needed it.
  static String? _redactedQuery(Map<String, List<String>> parameters) {
    var changed = false;
    final pairs = <String>[];
    for (final entry in parameters.entries) {
      for (final value in entry.value) {
        final secret = _isSensitive(entry.key) || _looksLikeToken(value);
        changed = changed || secret;
        pairs.add(
          '${Uri.encodeQueryComponent(entry.key)}='
          '${Uri.encodeQueryComponent(secret ? marker : value)}',
        );
      }
    }
    return changed ? pairs.join('&') : null;
  }

  /// The fragment with every sensitive or token-shaped `name=value` pair (or a
  /// token-shaped whole fragment) redacted, or null when nothing matched.
  static String? _redactedFragment(String fragment) {
    if (fragment.isEmpty) return null;
    var changed = false;
    final pairs = <String>[];
    for (final pair in fragment.split('&')) {
      final index = pair.indexOf('=');
      if (index < 0) {
        if (_looksLikeToken(pair)) {
          pairs.add(_encodedMarker);
          changed = true;
        } else {
          pairs.add(pair);
        }
        continue;
      }
      final name = pair.substring(0, index);
      final value = pair.substring(index + 1);
      if (_isSensitive(name) || _looksLikeToken(value)) {
        pairs.add('$name=$_encodedMarker');
        changed = true;
      } else {
        pairs.add(pair);
      }
    }
    return changed ? pairs.join('&') : null;
  }

  /// A `name=value`, `name: value` or `"name": "value"` pair in free text.
  static final RegExp _assignment = RegExp(
    r'''([A-Za-z][A-Za-z0-9_.\-]*)(["']?\s*[:=]\s*)(["']?)([^&"'\s,;}]+)''',
  );

  /// Token shapes matched anywhere inside free text.
  static final List<RegExp> _embeddedTokenShapes = [
    RegExp(r'eyJ[A-Za-z0-9_-]+\.eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+'),
    RegExp(r'(?:ghp|gho|ghu|ghs|ghr|github_pat)_[A-Za-z0-9_]{20,}'),
    RegExp(r'(?:sk|pk|rk)-[A-Za-z0-9]{16,}'),
  ];

  /// An auth scheme followed by its credential.
  static final RegExp _authScheme = RegExp(
    r'(Bearer|Basic)\s+\S+',
    caseSensitive: false,
  );

  /// Returns [text] with sensitive assignments (`password=…`,
  /// `"token": "…"`), auth-scheme credentials and token-shaped runs replaced
  /// by [marker].
  ///
  /// Text with nothing to redact is returned unchanged (identical value).
  String redactText(String text) {
    var redacted = text.replaceAllMapped(
      _authScheme,
      (match) => '${match[1]} $marker',
    );
    redacted = redacted.replaceAllMapped(
      _assignment,
      (match) => _isSensitive(match[1]!)
          ? '${match[1]}${match[2]}${match[3]}$marker'
          : match[0]!,
    );
    for (final shape in _embeddedTokenShapes) {
      redacted = redacted.replaceAll(shape, marker);
    }
    return redacted;
  }

  /// Separators ignored when a name is compared with [_sensitiveNames].
  static final RegExp _nameSeparators = RegExp(r'[-_]');

  static bool _isSensitive(String name) => _sensitiveNames.contains(
    name.toLowerCase().replaceAll(_nameSeparators, ''),
  );

  static bool _looksLikeToken(String value) =>
      _tokenShapes.any((shape) => shape.hasMatch(value));
}
