// dart format width=80
part of 'cookie_collection.dart';

// ignore_for_file: type=lint
final class CookieCollection
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  CookieCollection.fromTrusted({required List<Cookie> cookies})
    : cookies = List<Cookie>.unmodifiable(cookies);

  final List<Cookie> cookies;

  static const CookieCollectionLenses lenses = CookieCollectionLenses();

  static const ZorphyValueDescriptor<CookieCollection> descriptor =
      _CookieCollectionDescriptor._();

  static const String cookiesPointer = '/cookies';

  CookieCollectionCopyWith get copyWith => _CookieCollectionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CookieCollection &&
        ZorphyCollections.equals(this.cookies, other.cookies);
  }

  @override
  int get hashCode => Object.hashAll([ZorphyCollections.hash(cookies)]);

  @override
  String toString() => 'CookieCollection(cookies: ${cookies})';

  static ZorphyBoundaryResult<CookieCollection> fromWire(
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
      return BoundaryErr<CookieCollection>(
        targetType: 'CookieCollection',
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
        if (!<String>{'cookies'}.contains(key)) {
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
    final Object? raw_cookies = rawMap['cookies'];
    List<Cookie>? _cookies;
    final list_cookies = _boundaryList(raw_cookies, cookiesPointer, violations);
    if (list_cookies != null) {
      final decoded_cookies = <Cookie>[];
      for (var i = 0; i < list_cookies.length; i++) {
        final path_cookies = cookiesPointer + '[$i]';
        final element_cookies = _boundaryObject(
          list_cookies[i],
          path_cookies,
          violations,
        );
        if (element_cookies != null) {
          Cookie.fromWire(
            element_cookies,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_cookies.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_cookies),
            ),
          );
        }
      }
      _cookies = decoded_cookies;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CookieCollection>(
        targetType: 'CookieCollection',
        violations: violations,
      );
    }
    return BoundaryOk<CookieCollection>(
      CookieCollection.fromTrusted(cookies: _cookies!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CookieCollection',
      );
    }
    final map = <String, Object?>{};
    map['cookies'] = this.cookies
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    return map;
  }

  static ZorphyBoundaryResult<CookieCollection> fromJson(
    Map<String, dynamic> json,
  ) {
    return CookieCollection.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CookieCollection].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CookieCollection, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      cookiesPointer => ZorphyLens<CookieCollection, Object?>(
        path: cookiesPointer,
        get: (root) => root.cookies,
        set: (root, value) => root.copyWith(cookies: value as List<Cookie>),
      ),
      _ => null,
    };
  }
}

abstract interface class CookieCollectionCopyWith {
  CookieCollection call({List<Cookie>? cookies});
}

final class _CookieCollectionCopyWith implements CookieCollectionCopyWith {
  const _CookieCollectionCopyWith(this._value);

  final CookieCollection _value;

  @override
  CookieCollection call({Object? cookies}) {
    _value;
    return CookieCollection.fromTrusted(
      cookies: cookies == null ? _value.cookies : cookies as List<Cookie>,
    );
  }
}

class CookieCollectionMockData {
  CookieCollectionMockData._();

  static CookieCollection single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'CookieCollectionMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return CookieCollection.fromTrusted(
      cookies: [?CookieMockData.maybeSingle(seed: seed, depth: depth + 1)],
    );
  }

  static CookieCollection? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CookieCollection> list({int count = 10}) {
    return List<CookieCollection>.generate(
      count,
      (index) => single(seed: index),
    );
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [CookieCollection] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CookieCollection.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CookieCollectionLenses {
  const CookieCollectionLenses();

  ZorphyLens<CookieCollection, List<Cookie>> get cookies =>
      const ZorphyLens<CookieCollection, List<Cookie>>(
        path: CookieCollection.cookiesPointer,
        get: _getCookies,
        set: _setCookies,
      );

  static List<Cookie> _getCookies(CookieCollection root) => root.cookies;

  static CookieCollection _setCookies(
    CookieCollection root,
    List<Cookie> value,
  ) => root.copyWith(cookies: value);
}

/// Typed field descriptors over [CookieCollection] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CookieCollectionFields.all`.
abstract final class CookieCollectionFields {
  static const ZorphyField<CookieCollection, List<Cookie>> cookies =
      ZorphyField<CookieCollection, List<Cookie>>(
        name: 'cookies',
        jsonKey: 'cookies',
        pointer: CookieCollection.cookiesPointer,
        get: _getCookies,
        set: _setCookies,
      );

  static final List<ZorphyField<CookieCollection, Object?>> all =
      List.unmodifiable([cookies.asObject]);

  static List<Cookie> _getCookies(CookieCollection root) => root.cookies;

  static CookieCollection _setCookies(
    CookieCollection root,
    List<Cookie> value,
  ) => root.copyWith(cookies: value);
}

/// The reflection-free value descriptor for [CookieCollection] (arrrrny/zorphy#1167).
final class _CookieCollectionDescriptor
    implements ZorphyValueDescriptor<CookieCollection> {
  const _CookieCollectionDescriptor._();

  String get typeName {
    return 'CookieCollection';
  }

  List<Field<CookieCollection, Object?>> get fields {
    return [
      Field<CookieCollection, Object?>(
        'cookies',
        (entity) => entity.cookies,
        (entity, value) => entity.copyWith(cookies: value as List<Cookie>),
      ),
    ];
  }

  Map<String, Object?> toWire(CookieCollection entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<CookieCollection> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return CookieCollection.fromWire(raw, mode: mode);
  }

  Field<CookieCollection, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
