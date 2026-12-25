// dart format width=80
part of 'set_cookie_intent.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [SetCookieIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SetCookieIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SetCookieIntentLenses {
  const SetCookieIntentLenses();

  ZorphyLens<SetCookieIntent, String> get webViewId =>
      const ZorphyLens<SetCookieIntent, String>(
        path: SetCookieIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(SetCookieIntent root) => root.webViewId;

  static SetCookieIntent _setWebViewId(SetCookieIntent root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<SetCookieIntent, String> get name =>
      const ZorphyLens<SetCookieIntent, String>(
        path: SetCookieIntent.namePointer,
        get: _getName,
        set: _setName,
      );

  static String _getName(SetCookieIntent root) => root.name;

  static SetCookieIntent _setName(SetCookieIntent root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<SetCookieIntent, String> get value =>
      const ZorphyLens<SetCookieIntent, String>(
        path: SetCookieIntent.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static String _getValue(SetCookieIntent root) => root.value;

  static SetCookieIntent _setValue(SetCookieIntent root, String value) =>
      root.copyWith(value: value);

  ZorphyLens<SetCookieIntent, String> get domain =>
      const ZorphyLens<SetCookieIntent, String>(
        path: SetCookieIntent.domainPointer,
        get: _getDomain,
        set: _setDomain,
      );

  static String _getDomain(SetCookieIntent root) => root.domain;

  static SetCookieIntent _setDomain(SetCookieIntent root, String value) =>
      root.copyWith(domain: value);

  ZorphyLens<SetCookieIntent, String> get path =>
      const ZorphyLens<SetCookieIntent, String>(
        path: SetCookieIntent.pathPointer,
        get: _getPath,
        set: _setPath,
      );

  static String _getPath(SetCookieIntent root) => root.path;

  static SetCookieIntent _setPath(SetCookieIntent root, String value) =>
      root.copyWith(path: value);

  ZorphyLens<SetCookieIntent, String?> get expiresAt =>
      const ZorphyLens<SetCookieIntent, String?>(
        path: SetCookieIntent.expiresAtPointer,
        get: _getExpiresAt,
        set: _setExpiresAt,
      );

  static String? _getExpiresAt(SetCookieIntent root) => root.expiresAt;

  static SetCookieIntent _setExpiresAt(SetCookieIntent root, String? value) =>
      root.copyWith(expiresAt: value);

  ZorphyLens<SetCookieIntent, bool> get secure =>
      const ZorphyLens<SetCookieIntent, bool>(
        path: SetCookieIntent.securePointer,
        get: _getSecure,
        set: _setSecure,
      );

  static bool _getSecure(SetCookieIntent root) => root.secure;

  static SetCookieIntent _setSecure(SetCookieIntent root, bool value) =>
      root.copyWith(secure: value);

  ZorphyLens<SetCookieIntent, bool> get httpOnly =>
      const ZorphyLens<SetCookieIntent, bool>(
        path: SetCookieIntent.httpOnlyPointer,
        get: _getHttpOnly,
        set: _setHttpOnly,
      );

  static bool _getHttpOnly(SetCookieIntent root) => root.httpOnly;

  static SetCookieIntent _setHttpOnly(SetCookieIntent root, bool value) =>
      root.copyWith(httpOnly: value);

  ZorphyLens<SetCookieIntent, String> get sameSite =>
      const ZorphyLens<SetCookieIntent, String>(
        path: SetCookieIntent.sameSitePointer,
        get: _getSameSite,
        set: _setSameSite,
      );

  static String _getSameSite(SetCookieIntent root) => root.sameSite;

  static SetCookieIntent _setSameSite(SetCookieIntent root, String value) =>
      root.copyWith(sameSite: value);
}

final class SetCookieIntent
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

  static const ZorphyIntentDescriptor<SetCookieIntent> descriptor =
      _SetCookieIntentDescriptor._();

  static const SetCookieIntentLenses lenses = SetCookieIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String namePointer = '/name';

  static const String valuePointer = '/value';

  static const String domainPointer = '/domain';

  static const String pathPointer = '/path';

  static const String expiresAtPointer = '/expiresAt';

  static const String securePointer = '/secure';

  static const String httpOnlyPointer = '/httpOnly';

  static const String sameSitePointer = '/sameSite';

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
    final Object? tag = rawMap['kind'];
    if (tag != 'set_cookie_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'set_cookie_intent',
          actual: _boundaryDescribe(tag),
        ),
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
  });

  SetCookieIntentCopyWith get copyWith => _SetCookieIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is SetCookieIntent &&
        this.webViewId == other.webViewId &&
        this.name == other.name &&
        this.value == other.value &&
        this.domain == other.domain &&
        this.path == other.path &&
        this.expiresAt == other.expiresAt &&
        this.secure == other.secure &&
        this.httpOnly == other.httpOnly &&
        this.sameSite == other.sameSite;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    name,
    value,
    domain,
    path,
    expiresAt,
    secure,
    httpOnly,
    sameSite,
  ]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SetCookieIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SetCookieIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<SetCookieIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      namePointer => ZorphyLens<SetCookieIntent, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      valuePointer => ZorphyLens<SetCookieIntent, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as String),
      ),
      domainPointer => ZorphyLens<SetCookieIntent, Object?>(
        path: domainPointer,
        get: (root) => root.domain,
        set: (root, value) => root.copyWith(domain: value as String),
      ),
      pathPointer => ZorphyLens<SetCookieIntent, Object?>(
        path: pathPointer,
        get: (root) => root.path,
        set: (root, value) => root.copyWith(path: value as String),
      ),
      expiresAtPointer => ZorphyLens<SetCookieIntent, Object?>(
        path: expiresAtPointer,
        get: (root) => root.expiresAt,
        set: (root, value) => root.copyWith(expiresAt: value as String?),
      ),
      securePointer => ZorphyLens<SetCookieIntent, Object?>(
        path: securePointer,
        get: (root) => root.secure,
        set: (root, value) => root.copyWith(secure: value as bool),
      ),
      httpOnlyPointer => ZorphyLens<SetCookieIntent, Object?>(
        path: httpOnlyPointer,
        get: (root) => root.httpOnly,
        set: (root, value) => root.copyWith(httpOnly: value as bool),
      ),
      sameSitePointer => ZorphyLens<SetCookieIntent, Object?>(
        path: sameSitePointer,
        get: (root) => root.sameSite,
        set: (root, value) => root.copyWith(sameSite: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class SetCookieIntentCopyWith {
  SetCookieIntent call({
    String? webViewId,
    String? name,
    String? value,
    String? domain,
    String? path,
    String? expiresAt,
    bool? secure,
    bool? httpOnly,
    String? sameSite,
  });
}

final class _SetCookieIntentCopyWith implements SetCookieIntentCopyWith {
  const _SetCookieIntentCopyWith(this._value);

  final SetCookieIntent _value;

  @override
  SetCookieIntent call({
    Object? webViewId,
    Object? name,
    Object? value,
    Object? domain,
    Object? path,
    Object? expiresAt = _sentinel,
    Object? secure,
    Object? httpOnly,
    Object? sameSite,
  }) {
    _value;
    return SetCookieIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      name: name == null ? _value.name : name as String,
      value: value == null ? _value.value : value as String,
      domain: domain == null ? _value.domain : domain as String,
      path: path == null ? _value.path : path as String,
      expiresAt: _zorphyCopyWithIdentical(expiresAt, _sentinel)
          ? _value.expiresAt
          : expiresAt as String?,
      secure: secure == null ? _value.secure : secure as bool,
      httpOnly: httpOnly == null ? _value.httpOnly : httpOnly as bool,
      sameSite: sameSite == null ? _value.sameSite : sameSite as String,
    );
  }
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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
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
    return maps;
  }
}

final class SetCookieIntentWireCodecs {
  SetCookieIntentWireCodecs._();

  static final ZorphyWireCodecTable<SetCookieIntent> table =
      ZorphyWireCodecTable<SetCookieIntent>(
        <ZorphyWireCodecEntry<SetCookieIntent>>[
          ZorphyWireCodecEntry<SetCookieIntent>(
            typeName: 'set_cookie_intent',
            matches: (Object? value) => value is SetCookieIntent,
            encode: (SetCookieIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SetCookieIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
