// dart format width=80
part of 'set_cookie_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class SetCookieIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  SetCookieIntent({
    required this.webViewId,
    required this.name,
    required this.value,
    required this.domain,
    required this.path,
    this.expiresAt,
    required this.secure,
    required this.httpOnly,
    required this.sameSite,
    this.requestNonce,
  });

  final String webViewId;

  final String name;

  final String value;

  final String domain;

  final String path;

  final String? expiresAt;

  final bool secure;

  final bool httpOnly;

  final String sameSite;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<SetCookieIntent> descriptor =
      _SetCookieIntentDescriptor._();

  static ZorphyBoundaryResult<SetCookieIntent> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<SetCookieIntent>(
        targetType: 'SetCookieIntent',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'name',
          'value',
          'domain',
          'path',
          'expiresAt',
          'secure',
          'httpOnly',
          'sameSite',
          'requestNonce',
          'kind',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      '/webViewId',
      violations,
    );
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(raw_name, '/name', violations);
    final Object? raw_value = rawMap['value'];
    final String? _value = _boundaryAs<String>(raw_value, '/value', violations);
    final Object? raw_domain = rawMap['domain'];
    final String? _domain = _boundaryAs<String>(
      raw_domain,
      '/domain',
      violations,
    );
    final Object? raw_path = rawMap['path'];
    final String? _path = _boundaryAs<String>(raw_path, '/path', violations);
    final Object? raw_expiresAt = rawMap['expiresAt'];
    String? _expiresAt;
    if (raw_expiresAt != null) {
      _expiresAt = _boundaryAs<String>(raw_expiresAt, '/expiresAt', violations);
    }
    final Object? raw_secure = rawMap['secure'];
    final bool? _secure = _boundaryAs<bool>(raw_secure, '/secure', violations);
    final Object? raw_httpOnly = rawMap['httpOnly'];
    final bool? _httpOnly = _boundaryAs<bool>(
      raw_httpOnly,
      '/httpOnly',
      violations,
    );
    final Object? raw_sameSite = rawMap['sameSite'];
    final String? _sameSite = _boundaryAs<String>(
      raw_sameSite,
      '/sameSite',
      violations,
    );
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SetCookieIntent>(
        targetType: 'SetCookieIntent',
        violations: violations,
      );
    }
    return BoundaryOk<SetCookieIntent>(
      SetCookieIntent(
        webViewId: _webViewId!,
        name: _name!,
        value: _value!,
        domain: _domain!,
        path: _path!,
        expiresAt: _expiresAt,
        secure: _secure!,
        httpOnly: _httpOnly!,
        sameSite: _sameSite!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'SetCookieIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'set_cookie_intent',
      'webViewId': this.webViewId,
      'name': this.name,
      'value': this.value,
      'domain': this.domain,
      'path': this.path,
      'expiresAt': (() {
        final _expiresAt = this.expiresAt;
        return _expiresAt == null ? null : _expiresAt;
      })(),
      'secure': this.secure,
      'httpOnly': this.httpOnly,
      'sameSite': this.sameSite,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'name': this.name,
    'value': this.value,
    'domain': this.domain,
    'path': this.path,
    'expiresAt': (() {
      final _expiresAt = this.expiresAt;
      return _expiresAt == null ? null : _expiresAt;
    })(),
    'secure': this.secure,
    'httpOnly': this.httpOnly,
    'sameSite': this.sameSite,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _SetCookieIntentDescriptor
    implements ZorphyIntentDescriptor<SetCookieIntent> {
  const _SetCookieIntentDescriptor._();

  String get intentName => r'SetCookieIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<SetCookieIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<SetCookieIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return SetCookieIntent.fromWire(raw);
  }
}

class SetCookieIntentMockData {
  SetCookieIntentMockData._();

  static SetCookieIntent single({int seed = 0, int depth = 0}) {
    return SetCookieIntent(
      webViewId: 'webviewid-${seed}',
      name: 'name-${seed}',
      value: 'value-${seed}',
      domain: 'domain-${seed}',
      path: 'path-${seed}',
      expiresAt: 'expiresat-${seed}',
      secure: (seed + 367) % 2 == 0,
      httpOnly: seed.isEven,
      sameSite: 'samesite-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static SetCookieIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SetCookieIntent> list({int count = 10}) {
    return List<SetCookieIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SetCookieIntentWireFixtures {
  SetCookieIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return SetCookieIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('name'));
    maps.add(Map<String, Object?>.of(base)..['name'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('value'));
    maps.add(Map<String, Object?>.of(base)..['value'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('domain'));
    maps.add(Map<String, Object?>.of(base)..['domain'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('path'));
    maps.add(Map<String, Object?>.of(base)..['path'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['expiresAt'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('secure'));
    maps.add(Map<String, Object?>.of(base)..['secure'] = 'not-a-bool');
    maps.add(Map<String, Object?>.of(base)..remove('httpOnly'));
    maps.add(Map<String, Object?>.of(base)..['httpOnly'] = 'not-a-bool');
    maps.add(Map<String, Object?>.of(base)..remove('sameSite'));
    maps.add(Map<String, Object?>.of(base)..['sameSite'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
