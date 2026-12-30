// dart format width=80
part of 'cookie.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

typedef CookieKey = ({String domain, String path, String name});

final class Cookie
    implements ZorphyEntityBase<CookieKey>, ZorphyBoundedWireEncodable {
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

  static const ZorphyCompositeKeyDescriptor<Cookie, CookieKey> descriptor =
      _CookieDescriptor._();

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
      'Cookie(name: ${name}, value: <redacted>, domain: ${domain}, path: ${path}, expiresAt: ${expiresAt}, secure: ${secure}, httpOnly: ${httpOnly}, sameSite: ${sameSite})';

  CookieKey get principalKey => (domain: domain, path: path, name: name);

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
    } else if (persistedVersion > 2) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 2',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 2) {
      rawMap = migrateCookieWire(rawMap, persistedVersion);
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
    map['schemaVersion'] = 2;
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
          set: (root, value) => root.copyWith(sameSite: value),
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
    Object? expiresAt = _sentinel,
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

final class CookiePatch implements ZorphyPatch<Cookie> {
  CookiePatch({
    PatchValue<String> name = const PatchValue.unchanged(),
    PatchValue<String> value = const PatchValue.unchanged(),
    PatchValue<String> domain = const PatchValue.unchanged(),
    PatchValue<String> path = const PatchValue.unchanged(),
    PatchValue<DateTime?> expiresAt = const PatchValue.unchanged(),
    PatchValue<bool> secure = const PatchValue.unchanged(),
    PatchValue<bool> httpOnly = const PatchValue.unchanged(),
    PatchValue<SameSitePolicy> sameSite = const PatchValue.unchanged(),
  }) : name = name,
       value = value,
       domain = domain,
       path = path,
       expiresAt = expiresAt,
       secure = secure,
       httpOnly = httpOnly,
       sameSite = sameSite;

  final PatchValue<String> name;

  final PatchValue<String> value;

  final PatchValue<String> domain;

  final PatchValue<String> path;

  final PatchValue<DateTime?> expiresAt;

  final PatchValue<bool> secure;

  final PatchValue<bool> httpOnly;

  final PatchValue<SameSitePolicy> sameSite;

  CookiePatch withName(String value) {
    return CookiePatch(
      name: PatchValue.set(value),
      value: this.value,
      domain: this.domain,
      path: this.path,
      expiresAt: this.expiresAt,
      secure: this.secure,
      httpOnly: this.httpOnly,
      sameSite: this.sameSite,
    );
  }

  CookiePatch withValue(String value) {
    return CookiePatch(
      name: this.name,
      value: PatchValue.set(value),
      domain: this.domain,
      path: this.path,
      expiresAt: this.expiresAt,
      secure: this.secure,
      httpOnly: this.httpOnly,
      sameSite: this.sameSite,
    );
  }

  CookiePatch withDomain(String value) {
    return CookiePatch(
      name: this.name,
      value: this.value,
      domain: PatchValue.set(value),
      path: this.path,
      expiresAt: this.expiresAt,
      secure: this.secure,
      httpOnly: this.httpOnly,
      sameSite: this.sameSite,
    );
  }

  CookiePatch withPath(String value) {
    return CookiePatch(
      name: this.name,
      value: this.value,
      domain: this.domain,
      path: PatchValue.set(value),
      expiresAt: this.expiresAt,
      secure: this.secure,
      httpOnly: this.httpOnly,
      sameSite: this.sameSite,
    );
  }

  CookiePatch withExpiresAt(DateTime? value) {
    return CookiePatch(
      name: this.name,
      value: this.value,
      domain: this.domain,
      path: this.path,
      expiresAt: PatchValue.set(value),
      secure: this.secure,
      httpOnly: this.httpOnly,
      sameSite: this.sameSite,
    );
  }

  CookiePatch withSecure(bool value) {
    return CookiePatch(
      name: this.name,
      value: this.value,
      domain: this.domain,
      path: this.path,
      expiresAt: this.expiresAt,
      secure: PatchValue.set(value),
      httpOnly: this.httpOnly,
      sameSite: this.sameSite,
    );
  }

  CookiePatch withHttpOnly(bool value) {
    return CookiePatch(
      name: this.name,
      value: this.value,
      domain: this.domain,
      path: this.path,
      expiresAt: this.expiresAt,
      secure: this.secure,
      httpOnly: PatchValue.set(value),
      sameSite: this.sameSite,
    );
  }

  CookiePatch withSameSite(SameSitePolicy value) {
    return CookiePatch(
      name: this.name,
      value: this.value,
      domain: this.domain,
      path: this.path,
      expiresAt: this.expiresAt,
      secure: this.secure,
      httpOnly: this.httpOnly,
      sameSite: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return name.isUnchanged &&
        value.isUnchanged &&
        domain.isUnchanged &&
        path.isUnchanged &&
        expiresAt.isUnchanged &&
        secure.isUnchanged &&
        httpOnly.isUnchanged &&
        sameSite.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.name.changedPaths) {
      paths.add(
        pointer.isEmpty ? Cookie.namePointer : '${Cookie.namePointer}$pointer',
      );
    }
    for (final pointer in this.value.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Cookie.valuePointer
            : '${Cookie.valuePointer}$pointer',
      );
    }
    for (final pointer in this.domain.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Cookie.domainPointer
            : '${Cookie.domainPointer}$pointer',
      );
    }
    for (final pointer in this.path.changedPaths) {
      paths.add(
        pointer.isEmpty ? Cookie.pathPointer : '${Cookie.pathPointer}$pointer',
      );
    }
    for (final pointer in this.expiresAt.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Cookie.expiresAtPointer
            : '${Cookie.expiresAtPointer}$pointer',
      );
    }
    for (final pointer in this.secure.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Cookie.securePointer
            : '${Cookie.securePointer}$pointer',
      );
    }
    for (final pointer in this.httpOnly.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Cookie.httpOnlyPointer
            : '${Cookie.httpOnlyPointer}$pointer',
      );
    }
    for (final pointer in this.sameSite.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? Cookie.sameSitePointer
            : '${Cookie.sameSitePointer}$pointer',
      );
    }
    return paths;
  }

  @override
  Cookie apply(covariant Cookie target) {
    if (isEmpty) return target;
    return target.copyWith(
      name: this.name.isUnchanged ? target.name : this.name.valueOrNull,
      value: this.value.isUnchanged ? target.value : this.value.valueOrNull,
      domain: this.domain.isUnchanged ? target.domain : this.domain.valueOrNull,
      path: this.path.isUnchanged ? target.path : this.path.valueOrNull,
      expiresAt: this.expiresAt.isUnchanged
          ? target.expiresAt
          : this.expiresAt.valueOrNull,
      secure: this.secure.isUnchanged ? target.secure : this.secure.valueOrNull,
      httpOnly: this.httpOnly.isUnchanged
          ? target.httpOnly
          : this.httpOnly.valueOrNull,
      sameSite: this.sameSite.isUnchanged
          ? target.sameSite
          : this.sameSite.valueOrNull,
    );
  }

  @override
  CookiePatch compose(ZorphyPatch<Cookie> next) {
    if (next.isEmpty) return this;
    if (next is! CookiePatch) {
      throw ArgumentError.value(
        next,
        'next',
        'CookiePatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return CookiePatch(
      name: next.name.isUnchanged ? this.name : next.name,
      value: next.value.isUnchanged ? this.value : next.value,
      domain: next.domain.isUnchanged ? this.domain : next.domain,
      path: next.path.isUnchanged ? this.path : next.path,
      expiresAt: next.expiresAt.isUnchanged ? this.expiresAt : next.expiresAt,
      secure: next.secure.isUnchanged ? this.secure : next.secure,
      httpOnly: next.httpOnly.isUnchanged ? this.httpOnly : next.httpOnly,
      sameSite: next.sameSite.isUnchanged ? this.sameSite : next.sameSite,
    );
  }

  @override
  CookiePatch invert(Cookie before) {
    return CookiePatch(
      name: this.name.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.name),
      value: this.value.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.value),
      domain: this.domain.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.domain),
      path: this.path.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.path),
      expiresAt: this.expiresAt.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.expiresAt),
      secure: this.secure.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.secure),
      httpOnly: this.httpOnly.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.httpOnly),
      sameSite: this.sameSite.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.sameSite),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.name.isSet) wire['name'] = this.name.valueOrNull;
    if (this.value.isSet) wire['value'] = this.value.valueOrNull;
    if (this.domain.isSet) wire['domain'] = this.domain.valueOrNull;
    if (this.path.isSet) wire['path'] = this.path.valueOrNull;
    if (this.expiresAt.isSet)
      wire['expiresAt'] = this.expiresAt.valueOrNull?.toIso8601String();
    if (this.secure.isSet) wire['secure'] = this.secure.valueOrNull;
    if (this.httpOnly.isSet) wire['httpOnly'] = this.httpOnly.valueOrNull;
    if (this.sameSite.isSet)
      wire['sameSite'] = this.sameSite.valueOrNull?.toWire();
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'Cookie',
      'patchKind': 'Cookie',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static CookiePatch diff(Cookie previous, Cookie next) {
    if (identical(previous, next)) return CookiePatch();
    final patch_name = previous.name != next.name
        ? PatchValue<String>.set(next.name)
        : const PatchValue<String>.unchanged();
    final patch_value = previous.value != next.value
        ? PatchValue<String>.set(next.value)
        : const PatchValue<String>.unchanged();
    final patch_domain = previous.domain != next.domain
        ? PatchValue<String>.set(next.domain)
        : const PatchValue<String>.unchanged();
    final patch_path = previous.path != next.path
        ? PatchValue<String>.set(next.path)
        : const PatchValue<String>.unchanged();
    final patch_expiresAt = previous.expiresAt != next.expiresAt
        ? PatchValue<DateTime?>.set(next.expiresAt)
        : const PatchValue<DateTime?>.unchanged();
    final patch_secure = previous.secure != next.secure
        ? PatchValue<bool>.set(next.secure)
        : const PatchValue<bool>.unchanged();
    final patch_httpOnly = previous.httpOnly != next.httpOnly
        ? PatchValue<bool>.set(next.httpOnly)
        : const PatchValue<bool>.unchanged();
    final patch_sameSite = previous.sameSite != next.sameSite
        ? PatchValue<SameSitePolicy>.set(next.sameSite)
        : const PatchValue<SameSitePolicy>.unchanged();
    return CookiePatch(
      name: patch_name,
      value: patch_value,
      domain: patch_domain,
      path: patch_path,
      expiresAt: patch_expiresAt,
      secure: patch_secure,
      httpOnly: patch_httpOnly,
      sameSite: patch_sameSite,
    );
  }

  static ZorphyBoundaryResult<CookiePatch> fromWire(Map<String, Object?> raw) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? nameValue;
    if (ops != null && ops.containsKey('name')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['name'],
        '$prefix/name',
        violations,
      );
      nameValue = (() {
        final nameDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/name',
          violations,
        );
        return nameDecoded == null ? null : PatchValue<String>.set(nameDecoded);
      })();
    }
    PatchValue<String>? valueValue;
    if (ops != null && ops.containsKey('value')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['value'],
        '$prefix/value',
        violations,
      );
      valueValue = (() {
        final valueDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/value',
          violations,
        );
        return valueDecoded == null
            ? null
            : PatchValue<String>.set(valueDecoded);
      })();
    }
    PatchValue<String>? domainValue;
    if (ops != null && ops.containsKey('domain')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['domain'],
        '$prefix/domain',
        violations,
      );
      domainValue = (() {
        final domainDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/domain',
          violations,
        );
        return domainDecoded == null
            ? null
            : PatchValue<String>.set(domainDecoded);
      })();
    }
    PatchValue<String>? pathValue;
    if (ops != null && ops.containsKey('path')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['path'],
        '$prefix/path',
        violations,
      );
      pathValue = (() {
        final pathDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/path',
          violations,
        );
        return pathDecoded == null ? null : PatchValue<String>.set(pathDecoded);
      })();
    }
    PatchValue<DateTime?>? expiresAtValue;
    if (ops != null && ops.containsKey('expiresAt')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['expiresAt'],
        '$prefix/expiresAt',
        violations,
      );
      expiresAtValue = (() {
        if (rawValue == null) return PatchValue<DateTime?>.set(null);
        final expiresAtDecoded = ZorphyPatchWire.asDateTime(
          rawValue,
          '$prefix/expiresAt',
          violations,
        );
        return expiresAtDecoded == null
            ? null
            : PatchValue<DateTime?>.set(expiresAtDecoded);
      })();
    }
    PatchValue<bool>? secureValue;
    if (ops != null && ops.containsKey('secure')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['secure'],
        '$prefix/secure',
        violations,
      );
      secureValue = (() {
        final secureDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/secure',
          violations,
        );
        return secureDecoded == null
            ? null
            : PatchValue<bool>.set(secureDecoded);
      })();
    }
    PatchValue<bool>? httpOnlyValue;
    if (ops != null && ops.containsKey('httpOnly')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['httpOnly'],
        '$prefix/httpOnly',
        violations,
      );
      httpOnlyValue = (() {
        final httpOnlyDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/httpOnly',
          violations,
        );
        return httpOnlyDecoded == null
            ? null
            : PatchValue<bool>.set(httpOnlyDecoded);
      })();
    }
    PatchValue<SameSitePolicy>? sameSiteValue;
    if (ops != null && ops.containsKey('sameSite')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['sameSite'],
        '$prefix/sameSite',
        violations,
      );
      sameSiteValue = (() {
        final sameSiteDecoded = (() {
          final map = ZorphyPatchWire.asObject(
            rawValue,
            '$prefix/sameSite',
            violations,
          );
          return map == null
              ? null
              : SameSitePolicy.fromWire(map)
                    .fold<SameSitePolicy?>((decoded) => decoded, (error) {
                      violations.addAll(
                        ZorphyPatchWire.prefix(
                          error.violations,
                          '$prefix/sameSite',
                        ),
                      );
                      return null;
                    });
        })();
        return sameSiteDecoded == null
            ? null
            : PatchValue<SameSitePolicy>.set(sameSiteDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CookiePatch>(
        targetType: 'CookiePatch',
        violations: violations,
      );
    }
    return BoundaryOk<CookiePatch>(
      CookiePatch(
        name: nameValue ?? const PatchValue<String>.unchanged(),
        value: valueValue ?? const PatchValue<String>.unchanged(),
        domain: domainValue ?? const PatchValue<String>.unchanged(),
        path: pathValue ?? const PatchValue<String>.unchanged(),
        expiresAt: expiresAtValue ?? const PatchValue<DateTime?>.unchanged(),
        secure: secureValue ?? const PatchValue<bool>.unchanged(),
        httpOnly: httpOnlyValue ?? const PatchValue<bool>.unchanged(),
        sameSite: sameSiteValue ?? const PatchValue<SameSitePolicy>.unchanged(),
      ),
    );
  }
}

class CookieMockData {
  CookieMockData._();

  static Cookie single({int seed = 0, int depth = 0, CookieKey? key}) {
    if (depth > 8) {
      throw UnsupportedError(
        'CookieMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return Cookie.fromTrusted(
      name: key != null ? key.name : 'name-${seed}',
      value: 'value-${seed}',
      domain: key != null ? key.domain : 'domain-${seed}',
      path: key != null ? key.path : 'path-${seed}',
      expiresAt: DateTime.utc(2026, 1, 1).add(Duration(hours: seed + 919)),
      secure: (seed + 367) % 2 == 0,
      httpOnly: seed.isEven,
      sameSite: SameSitePolicyMockData.single(seed: seed, depth: depth + 1),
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

  static CookiePatch samplePatch() {
    var patch = CookiePatch();
    patch = patch.withName('name-${0}');
    patch = patch.withValue('value-${0}');
    patch = patch.withDomain('domain-${0}');
    patch = patch.withPath('path-${0}');
    patch = patch.withExpiresAt(
      DateTime.utc(2026, 1, 1).add(Duration(hours: 0 + 919)),
    );
    patch = patch.withSecure((0 + 367) % 2 == 0);
    patch = patch.withHttpOnly(0.isEven);
    patch = patch.withSameSite(
      SameSitePolicyMockData.single(seed: 0, depth: 1),
    );
    return patch;
  }
}

class CookieWireFixtures {
  CookieWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CookieMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('name'));
    maps.add(Map<String, Object?>.of(base)..['name'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('value'));
    maps.add(Map<String, Object?>.of(base)..['value'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('domain'));
    maps.add(Map<String, Object?>.of(base)..['domain'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('path'));
    maps.add(Map<String, Object?>.of(base)..['path'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['expiresAt'] = 'not-a-datetime');
    maps.add(Map<String, Object?>.of(base)..remove('secure'));
    maps.add(Map<String, Object?>.of(base)..['secure'] = 'not-a-bool');
    maps.add(Map<String, Object?>.of(base)..remove('httpOnly'));
    maps.add(Map<String, Object?>.of(base)..['httpOnly'] = 'not-a-bool');
    maps.add(Map<String, Object?>.of(base)..remove('sameSite'));
    return maps;
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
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
  if (value is DateTime) {
    return value;
  }
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) {
      return parsed;
    }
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

  static const CookieKeyField key = CookieKeyField();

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

/// The composite principal-key field of [Cookie]
/// (zorphy#997).
final class CookieKeyField {
  const CookieKeyField();

  ZorphyFilter<Cookie> equals({
    required String domain,
    required String path,
    required String name,
  }) {
    return ZorphyAnd<Cookie>(<ZorphyFilter<Cookie>>[
      CookieFields.domain.equals(domain),
      CookieFields.path.equals(path),
      CookieFields.name.equals(name),
    ]);
  }

  ZorphyFilter<Cookie> isIn(Iterable<CookieKey> keys) {
    return ZorphyOr<Cookie>([
      for (final key in keys)
        equals(domain: key.domain, path: key.path, name: key.name),
    ]);
  }

  ZorphyKeySort<Cookie> asc({bool nullsFirst = false}) {
    return ZorphyKeySort<Cookie>(
      components: [
        CookieFields.domain.asObject,
        CookieFields.path.asObject,
        CookieFields.name.asObject,
      ],
      nullsFirst: nullsFirst,
    );
  }

  ZorphyKeySort<Cookie> desc({bool nullsFirst = false}) {
    return ZorphyKeySort<Cookie>(
      components: [
        CookieFields.domain.asObject,
        CookieFields.path.asObject,
        CookieFields.name.asObject,
      ],
      descending: true,
      nullsFirst: nullsFirst,
    );
  }
}

/// The reflection-free descriptor for [Cookie] (issue #251).
final class _CookieDescriptor
    implements
        ZorphyCompositeKeyDescriptor<Cookie, CookieKey>,
        ZorphyPatchWireDecodable<Cookie>,
        ZorphyKeyMapDigestible<Cookie>,
        ZorphyCompositeKeyDigestible<Cookie, CookieKey> {
  const _CookieDescriptor._();

  String get typeName {
    return 'Cookie';
  }

  int get schemaVersion {
    return 2;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return migrateCookieWire;
  }

  List<Field<Cookie, Object?>> get principalKeyFields {
    return [
      Field<Cookie, Object?>(
        'domain',
        (entity) => entity.domain,
        (entity, value) => entity.copyWith(domain: value as String),
      ),
      Field<Cookie, Object?>(
        'path',
        (entity) => entity.path,
        (entity, value) => entity.copyWith(path: value as String),
      ),
      Field<Cookie, Object?>(
        'name',
        (entity) => entity.name,
        (entity, value) => entity.copyWith(name: value as String),
      ),
    ];
  }

  Map<String, Object?> encodeKey(Cookie entity) {
    return <String, Object?>{
      'domain': entity.domain,
      'path': entity.path,
      'name': entity.name,
    };
  }

  ZorphyBoundaryResult<void> validateKey(Cookie entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'Cookie',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(Cookie entity) {
    return _keySegment('domain', entity.domain) +
        _keySegment('path', entity.path) +
        _keySegment('name', entity.name);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(CookieKey key) {
    return _keySegment('domain', key.domain) +
        _keySegment('path', key.path) +
        _keySegment('name', key.name);
  }

  Object? keyComponent(Cookie entity, String field) {
    switch (field) {
      case 'domain':
        return entity.domain;
      case 'path':
        return entity.path;
      case 'name':
        return entity.name;
    }
    return null;
  }

  ZorphyBoundaryResult<CookieKey> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['domain'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: Cookie.domainPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c1 = key['path'];
    if (c1 is! String) {
      violations.add(
        FieldViolation(
          path: Cookie.pathPointer,
          expected: 'String',
          actual: c1 == null ? 'null' : c1.runtimeType.toString(),
          code: c1 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c2 = key['name'];
    if (c2 is! String) {
      violations.add(
        FieldViolation(
          path: Cookie.namePointer,
          expected: 'String',
          actual: c2 == null ? 'null' : c2.runtimeType.toString(),
          code: c2 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'Cookie',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk((
      domain: c0 as String,
      path: c1 as String,
      name: c2 as String,
    ));
  }

  List<Field<Cookie, Object?>> get fields {
    return [
      Field<Cookie, Object?>(
        'name',
        (entity) => entity.name,
        (entity, value) => entity.copyWith(name: value as String),
      ),
      Field<Cookie, Object?>(
        'value',
        (entity) => entity.value,
        (entity, value) => entity.copyWith(value: value as String),
      ),
      Field<Cookie, Object?>(
        'domain',
        (entity) => entity.domain,
        (entity, value) => entity.copyWith(domain: value as String),
      ),
      Field<Cookie, Object?>(
        'path',
        (entity) => entity.path,
        (entity, value) => entity.copyWith(path: value as String),
      ),
      Field<Cookie, Object?>(
        'expiresAt',
        (entity) => entity.expiresAt,
        (entity, value) => entity.copyWith(expiresAt: value as DateTime?),
      ),
      Field<Cookie, Object?>(
        'secure',
        (entity) => entity.secure,
        (entity, value) => entity.copyWith(secure: value as bool),
      ),
      Field<Cookie, Object?>(
        'httpOnly',
        (entity) => entity.httpOnly,
        (entity, value) => entity.copyWith(httpOnly: value as bool),
      ),
      Field<Cookie, Object?>(
        'sameSite',
        (entity) => entity.sameSite,
        (entity, value) => entity.copyWith(sameSite: value as SameSitePolicy),
      ),
    ];
  }

  List<ZorphyIndex<Cookie>> get indexes {
    return const <ZorphyIndex<Cookie>>[];
  }

  ZorphyPatch<Cookie> diff(Cookie previous, Cookie next) {
    return CookiePatch.diff(previous, next);
  }

  Cookie applyPatch(Cookie entity, ZorphyPatch<Cookie> patch) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(Cookie entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<Cookie> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return Cookie.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<Cookie>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return CookiePatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<Cookie>>>(
          (value) => BoundaryOk<ZorphyPatch<Cookie>>(value),
          (error) => BoundaryErr<ZorphyPatch<Cookie>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(
        _keySegment('domain', value.domain) +
            _keySegment('path', value.path) +
            _keySegment('name', value.name),
      ),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Field<Cookie, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(ZorphyPatch<Cookie> a, ZorphyPatch<Cookie> b) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<Cookie> composePatches(
    ZorphyPatch<Cookie> base,
    ZorphyPatch<Cookie> next,
  ) {
    return base.compose(next);
  }
}
