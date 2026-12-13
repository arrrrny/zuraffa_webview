// dart format width=80
part of 'cookie.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class Cookie implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const Cookie.fromTrusted({
    required this.name,
    required this.value,
    required this.domain,
    required this.path,
    this.expiresAt,
    required this.secure,
    required this.httpOnly,
    required this.sameSite,
  });

  final String name;

  final String value;

  final String domain;

  final String path;

  final DateTime? expiresAt;

  final bool secure;

  final bool httpOnly;

  final SameSitePolicy sameSite;

  static const CookieLenses lenses = CookieLenses();

  static const String namePointer = '/name';

  static const String valuePointer = '/value';

  static const String domainPointer = '/domain';

  static const String pathPointer = '/path';

  static const String expiresAtPointer = '/expiresAt';

  static const String securePointer = '/secure';

  static const String httpOnlyPointer = '/httpOnly';

  static const String sameSitePointer = '/sameSite';

  CookieCopyWith get copyWith => _CookieCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Cookie &&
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
    name,
    value,
    domain,
    path,
    expiresAt,
    secure,
    httpOnly,
    sameSite,
  ]);

  @override
  String toString() =>
      'Cookie(name: ${name}, value: ${value}, domain: ${domain}, path: ${path}, expiresAt: ${expiresAt}, secure: ${secure}, httpOnly: ${httpOnly}, sameSite: ${sameSite})';

  static ZorphyBoundaryResult<Cookie> fromWire(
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
      return BoundaryErr<Cookie>(
        targetType: 'Cookie',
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
          'name',
          'value',
          'domain',
          'path',
          'expiresAt',
          'secure',
          'httpOnly',
          'sameSite',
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
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(
      raw_name,
      namePointer,
      violations,
    );
    final Object? raw_value = rawMap['value'];
    final String? _value = _boundaryAs<String>(
      raw_value,
      valuePointer,
      violations,
    );
    final Object? raw_domain = rawMap['domain'];
    final String? _domain = _boundaryAs<String>(
      raw_domain,
      domainPointer,
      violations,
    );
    final Object? raw_path = rawMap['path'];
    final String? _path = _boundaryAs<String>(
      raw_path,
      pathPointer,
      violations,
    );
    final Object? raw_expiresAt = rawMap['expiresAt'];
    DateTime? _expiresAt;
    if (raw_expiresAt != null) {
      _expiresAt = _boundaryDateTime(
        raw_expiresAt,
        expiresAtPointer,
        violations,
      );
    }
    final Object? raw_secure = rawMap['secure'];
    final bool? _secure = _boundaryAs<bool>(
      raw_secure,
      securePointer,
      violations,
    );
    final Object? raw_httpOnly = rawMap['httpOnly'];
    final bool? _httpOnly = _boundaryAs<bool>(
      raw_httpOnly,
      httpOnlyPointer,
      violations,
    );
    final Object? raw_sameSite = rawMap['sameSite'];
    SameSitePolicy? _sameSite;
    final map_sameSite = _boundaryObject(
      raw_sameSite,
      sameSitePointer,
      violations,
    );
    if (map_sameSite != null) {
      SameSitePolicy.fromWire(
        map_sameSite,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _sameSite = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, sameSitePointer),
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<Cookie>(targetType: 'Cookie', violations: violations);
    }
    return BoundaryOk<Cookie>(
      Cookie.fromTrusted(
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

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Cookie',
      );
    }
    final map = <String, Object?>{};
    map['name'] = this.name;
    map['value'] = this.value;
    map['domain'] = this.domain;
    map['path'] = this.path;
    final _expiresAt = this.expiresAt;
    if (_expiresAt != null) {
      map['expiresAt'] = _expiresAt.toIso8601String();
    }
    map['secure'] = this.secure;
    map['httpOnly'] = this.httpOnly;
    map['sameSite'] = this.sameSite.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    return map;
  }

  static ZorphyBoundaryResult<Cookie> fromJson(Map<String, dynamic> json) {
    return Cookie.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Cookie].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Cookie, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/sameSite/')) {
        final nested = SameSitePolicy.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<Cookie, SameSitePolicy>(
          path: sameSitePointer,
          get: (root) => root.sameSite,
          set: (root, value) =>
              root.copyWith(sameSite: value as SameSitePolicy),
        ).then(nested);
      }
    }
    return switch (pointer) {
      namePointer => ZorphyLens<Cookie, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      valuePointer => ZorphyLens<Cookie, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as String),
      ),
      domainPointer => ZorphyLens<Cookie, Object?>(
        path: domainPointer,
        get: (root) => root.domain,
        set: (root, value) => root.copyWith(domain: value as String),
      ),
      pathPointer => ZorphyLens<Cookie, Object?>(
        path: pathPointer,
        get: (root) => root.path,
        set: (root, value) => root.copyWith(path: value as String),
      ),
      expiresAtPointer => ZorphyLens<Cookie, Object?>(
        path: expiresAtPointer,
        get: (root) => root.expiresAt,
        set: (root, value) => root.copyWith(expiresAt: value as DateTime?),
      ),
      securePointer => ZorphyLens<Cookie, Object?>(
        path: securePointer,
        get: (root) => root.secure,
        set: (root, value) => root.copyWith(secure: value as bool),
      ),
      httpOnlyPointer => ZorphyLens<Cookie, Object?>(
        path: httpOnlyPointer,
        get: (root) => root.httpOnly,
        set: (root, value) => root.copyWith(httpOnly: value as bool),
      ),
      sameSitePointer => ZorphyLens<Cookie, Object?>(
        path: sameSitePointer,
        get: (root) => root.sameSite,
        set: (root, value) => root.copyWith(sameSite: value as SameSitePolicy),
      ),
      _ => null,
    };
  }
}

abstract interface class CookieCopyWith {
  Cookie call({
    String? name,
    String? value,
    String? domain,
    String? path,
    DateTime? expiresAt,
    bool? secure,
    bool? httpOnly,
    SameSitePolicy? sameSite,
  });
}

final class _CookieCopyWith implements CookieCopyWith {
  const _CookieCopyWith(this._value);

  final Cookie _value;

  @override
  Cookie call({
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
    return Cookie.fromTrusted(
      name: name == null ? _value.name : name as String,
      value: value == null ? _value.value : value as String,
      domain: domain == null ? _value.domain : domain as String,
      path: path == null ? _value.path : path as String,
      expiresAt: _zorphyCopyWithIdentical(expiresAt, _sentinel)
          ? _value.expiresAt
          : expiresAt as DateTime?,
      secure: secure == null ? _value.secure : secure as bool,
      httpOnly: httpOnly == null ? _value.httpOnly : httpOnly as bool,
      sameSite: sameSite == null ? _value.sameSite : sameSite as SameSitePolicy,
    );
  }
}

class CookieMockData {
  CookieMockData._();

  static Cookie single({int seed = 0, int depth = 0}) {
    throw UnsupportedError(
      'CookieMockData has no seedable value: sameSite is SameSitePolicy, which this emitter cannot seed',
    );
  }

  static Cookie? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Cookie> list({int count = 10}) {
    return List<Cookie>.generate(count, (index) => single(seed: index));
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

DateTime? _boundaryDateTime(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is DateTime) return value;
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'DateTime (ISO-8601 String)',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [Cookie] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Cookie.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CookieLenses {
  const CookieLenses();

  ZorphyLens<Cookie, String> get name => const ZorphyLens<Cookie, String>(
    path: Cookie.namePointer,
    get: _getName,
    set: _setName,
  );

  static String _getName(Cookie root) => root.name;

  static Cookie _setName(Cookie root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<Cookie, String> get value => const ZorphyLens<Cookie, String>(
    path: Cookie.valuePointer,
    get: _getValue,
    set: _setValue,
  );

  static String _getValue(Cookie root) => root.value;

  static Cookie _setValue(Cookie root, String value) =>
      root.copyWith(value: value);

  ZorphyLens<Cookie, String> get domain => const ZorphyLens<Cookie, String>(
    path: Cookie.domainPointer,
    get: _getDomain,
    set: _setDomain,
  );

  static String _getDomain(Cookie root) => root.domain;

  static Cookie _setDomain(Cookie root, String value) =>
      root.copyWith(domain: value);

  ZorphyLens<Cookie, String> get path => const ZorphyLens<Cookie, String>(
    path: Cookie.pathPointer,
    get: _getPath,
    set: _setPath,
  );

  static String _getPath(Cookie root) => root.path;

  static Cookie _setPath(Cookie root, String value) =>
      root.copyWith(path: value);

  ZorphyLens<Cookie, DateTime?> get expiresAt =>
      const ZorphyLens<Cookie, DateTime?>(
        path: Cookie.expiresAtPointer,
        get: _getExpiresAt,
        set: _setExpiresAt,
      );

  static DateTime? _getExpiresAt(Cookie root) => root.expiresAt;

  static Cookie _setExpiresAt(Cookie root, DateTime? value) =>
      root.copyWith(expiresAt: value);

  ZorphyLens<Cookie, bool> get secure => const ZorphyLens<Cookie, bool>(
    path: Cookie.securePointer,
    get: _getSecure,
    set: _setSecure,
  );

  static bool _getSecure(Cookie root) => root.secure;

  static Cookie _setSecure(Cookie root, bool value) =>
      root.copyWith(secure: value);

  ZorphyLens<Cookie, bool> get httpOnly => const ZorphyLens<Cookie, bool>(
    path: Cookie.httpOnlyPointer,
    get: _getHttpOnly,
    set: _setHttpOnly,
  );

  static bool _getHttpOnly(Cookie root) => root.httpOnly;

  static Cookie _setHttpOnly(Cookie root, bool value) =>
      root.copyWith(httpOnly: value);

  ZorphyLens<Cookie, SameSitePolicy> get sameSite =>
      const ZorphyLens<Cookie, SameSitePolicy>(
        path: Cookie.sameSitePointer,
        get: _getSameSite,
        set: _setSameSite,
      );

  static SameSitePolicy _getSameSite(Cookie root) => root.sameSite;

  static Cookie _setSameSite(Cookie root, SameSitePolicy value) =>
      root.copyWith(sameSite: value);
}

/// Typed field descriptors over [Cookie] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CookieFields.all`.
abstract final class CookieFields {
  static const ZorphyField<Cookie, String> name = ZorphyField<Cookie, String>(
    name: 'name',
    jsonKey: 'name',
    pointer: Cookie.namePointer,
    get: _getName,
    set: _setName,
  );

  static const ZorphyField<Cookie, String> value = ZorphyField<Cookie, String>(
    name: 'value',
    jsonKey: 'value',
    pointer: Cookie.valuePointer,
    get: _getValue,
    set: _setValue,
  );

  static const ZorphyField<Cookie, String> domain = ZorphyField<Cookie, String>(
    name: 'domain',
    jsonKey: 'domain',
    pointer: Cookie.domainPointer,
    get: _getDomain,
    set: _setDomain,
  );

  static const ZorphyField<Cookie, String> path = ZorphyField<Cookie, String>(
    name: 'path',
    jsonKey: 'path',
    pointer: Cookie.pathPointer,
    get: _getPath,
    set: _setPath,
  );

  static const ZorphyField<Cookie, DateTime?> expiresAt =
      ZorphyField<Cookie, DateTime?>(
        name: 'expiresAt',
        jsonKey: 'expiresAt',
        pointer: Cookie.expiresAtPointer,
        get: _getExpiresAt,
        set: _setExpiresAt,
      );

  static const ZorphyField<Cookie, bool> secure = ZorphyField<Cookie, bool>(
    name: 'secure',
    jsonKey: 'secure',
    pointer: Cookie.securePointer,
    get: _getSecure,
    set: _setSecure,
  );

  static const ZorphyField<Cookie, bool> httpOnly = ZorphyField<Cookie, bool>(
    name: 'httpOnly',
    jsonKey: 'httpOnly',
    pointer: Cookie.httpOnlyPointer,
    get: _getHttpOnly,
    set: _setHttpOnly,
  );

  static const ZorphyField<Cookie, SameSitePolicy> sameSite =
      ZorphyField<Cookie, SameSitePolicy>(
        name: 'sameSite',
        jsonKey: 'sameSite',
        pointer: Cookie.sameSitePointer,
        get: _getSameSite,
        set: _setSameSite,
      );

  static final List<ZorphyField<Cookie, Object?>> all = List.unmodifiable([
    name.asObject,
    value.asObject,
    domain.asObject,
    path.asObject,
    expiresAt.asObject,
    secure.asObject,
    httpOnly.asObject,
    sameSite.asObject,
  ]);

  static String _getName(Cookie root) => root.name;

  static Cookie _setName(Cookie root, String value) =>
      root.copyWith(name: value);

  static String _getValue(Cookie root) => root.value;

  static Cookie _setValue(Cookie root, String value) =>
      root.copyWith(value: value);

  static String _getDomain(Cookie root) => root.domain;

  static Cookie _setDomain(Cookie root, String value) =>
      root.copyWith(domain: value);

  static String _getPath(Cookie root) => root.path;

  static Cookie _setPath(Cookie root, String value) =>
      root.copyWith(path: value);

  static DateTime? _getExpiresAt(Cookie root) => root.expiresAt;

  static Cookie _setExpiresAt(Cookie root, DateTime? value) =>
      root.copyWith(expiresAt: value);

  static bool _getSecure(Cookie root) => root.secure;

  static Cookie _setSecure(Cookie root, bool value) =>
      root.copyWith(secure: value);

  static bool _getHttpOnly(Cookie root) => root.httpOnly;

  static Cookie _setHttpOnly(Cookie root, bool value) =>
      root.copyWith(httpOnly: value);

  static SameSitePolicy _getSameSite(Cookie root) => root.sameSite;

  static Cookie _setSameSite(Cookie root, SameSitePolicy value) =>
      root.copyWith(sameSite: value);
}
