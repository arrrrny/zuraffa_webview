// dart format width=80
part of 'find_session.dart';

// ignore_for_file: type=lint
final class FindSession implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const FindSession.fromTrusted({
    required this.query,
    required this.matchCount,
    required this.activeIndex,
  });

  final String query;

  final int matchCount;

  final int activeIndex;

  static const FindSessionLenses lenses = FindSessionLenses();

  static const ZorphyValueDescriptor<FindSession> descriptor =
      _FindSessionDescriptor._();

  static const String queryPointer = '/query';

  static const String matchCountPointer = '/matchCount';

  static const String activeIndexPointer = '/activeIndex';

  FindSessionCopyWith get copyWith => _FindSessionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FindSession &&
        this.query == other.query &&
        this.matchCount == other.matchCount &&
        this.activeIndex == other.activeIndex;
  }

  @override
  int get hashCode => Object.hashAll([query, matchCount, activeIndex]);

  @override
  String toString() =>
      'FindSession(query: ${query}, matchCount: ${matchCount}, activeIndex: ${activeIndex})';

  static ZorphyBoundaryResult<FindSession> fromWire(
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
      return BoundaryErr<FindSession>(
        targetType: 'FindSession',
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
        if (!<String>{'query', 'matchCount', 'activeIndex'}.contains(key)) {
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
    final Object? raw_query = rawMap['query'];
    final String? _query = _boundaryAs<String>(
      raw_query,
      queryPointer,
      violations,
    );
    final Object? raw_matchCount = rawMap['matchCount'];
    final int? _matchCount = _boundaryAs<int>(
      raw_matchCount,
      matchCountPointer,
      violations,
    );
    final Object? raw_activeIndex = rawMap['activeIndex'];
    final int? _activeIndex = _boundaryAs<int>(
      raw_activeIndex,
      activeIndexPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<FindSession>(
        targetType: 'FindSession',
        violations: violations,
      );
    }
    return BoundaryOk<FindSession>(
      FindSession.fromTrusted(
        query: _query!,
        matchCount: _matchCount!,
        activeIndex: _activeIndex!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FindSession',
      );
    }
    final map = <String, Object?>{};
    map['query'] = this.query;
    map['matchCount'] = this.matchCount;
    map['activeIndex'] = this.activeIndex;
    return map;
  }

  static ZorphyBoundaryResult<FindSession> fromJson(Map<String, dynamic> json) {
    return FindSession.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FindSession].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FindSession, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      queryPointer => ZorphyLens<FindSession, Object?>(
        path: queryPointer,
        get: (root) => root.query,
        set: (root, value) => root.copyWith(query: value as String),
      ),
      matchCountPointer => ZorphyLens<FindSession, Object?>(
        path: matchCountPointer,
        get: (root) => root.matchCount,
        set: (root, value) => root.copyWith(matchCount: value as int),
      ),
      activeIndexPointer => ZorphyLens<FindSession, Object?>(
        path: activeIndexPointer,
        get: (root) => root.activeIndex,
        set: (root, value) => root.copyWith(activeIndex: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class FindSessionCopyWith {
  FindSession call({String? query, int? matchCount, int? activeIndex});
}

final class _FindSessionCopyWith implements FindSessionCopyWith {
  const _FindSessionCopyWith(this._value);

  final FindSession _value;

  @override
  FindSession call({Object? query, Object? matchCount, Object? activeIndex}) {
    _value;
    return FindSession.fromTrusted(
      query: query == null ? _value.query : query as String,
      matchCount: matchCount == null ? _value.matchCount : matchCount as int,
      activeIndex: activeIndex == null
          ? _value.activeIndex
          : activeIndex as int,
    );
  }
}

class FindSessionMockData {
  FindSessionMockData._();

  static FindSession single({int seed = 0, int depth = 0}) {
    return FindSession.fromTrusted(
      query: 'query-${seed}',
      matchCount: seed % 97 + 586,
      activeIndex: seed % 97 + 940,
    );
  }

  static FindSession? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FindSession> list({int count = 10}) {
    return List<FindSession>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [FindSession] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FindSession.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FindSessionLenses {
  const FindSessionLenses();

  ZorphyLens<FindSession, String> get query =>
      const ZorphyLens<FindSession, String>(
        path: FindSession.queryPointer,
        get: _getQuery,
        set: _setQuery,
      );

  static String _getQuery(FindSession root) => root.query;

  static FindSession _setQuery(FindSession root, String value) =>
      root.copyWith(query: value);

  ZorphyLens<FindSession, int> get matchCount =>
      const ZorphyLens<FindSession, int>(
        path: FindSession.matchCountPointer,
        get: _getMatchCount,
        set: _setMatchCount,
      );

  static int _getMatchCount(FindSession root) => root.matchCount;

  static FindSession _setMatchCount(FindSession root, int value) =>
      root.copyWith(matchCount: value);

  ZorphyLens<FindSession, int> get activeIndex =>
      const ZorphyLens<FindSession, int>(
        path: FindSession.activeIndexPointer,
        get: _getActiveIndex,
        set: _setActiveIndex,
      );

  static int _getActiveIndex(FindSession root) => root.activeIndex;

  static FindSession _setActiveIndex(FindSession root, int value) =>
      root.copyWith(activeIndex: value);
}

/// Typed field descriptors over [FindSession] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FindSessionFields.all`.
abstract final class FindSessionFields {
  static const ZorphyField<FindSession, String> query =
      ZorphyField<FindSession, String>(
        name: 'query',
        jsonKey: 'query',
        pointer: FindSession.queryPointer,
        get: _getQuery,
        set: _setQuery,
      );

  static const ZorphyField<FindSession, int> matchCount =
      ZorphyField<FindSession, int>(
        name: 'matchCount',
        jsonKey: 'matchCount',
        pointer: FindSession.matchCountPointer,
        get: _getMatchCount,
        set: _setMatchCount,
      );

  static const ZorphyField<FindSession, int> activeIndex =
      ZorphyField<FindSession, int>(
        name: 'activeIndex',
        jsonKey: 'activeIndex',
        pointer: FindSession.activeIndexPointer,
        get: _getActiveIndex,
        set: _setActiveIndex,
      );

  static final List<ZorphyField<FindSession, Object?>> all = List.unmodifiable([
    query.asObject,
    matchCount.asObject,
    activeIndex.asObject,
  ]);

  static String _getQuery(FindSession root) => root.query;

  static FindSession _setQuery(FindSession root, String value) =>
      root.copyWith(query: value);

  static int _getMatchCount(FindSession root) => root.matchCount;

  static FindSession _setMatchCount(FindSession root, int value) =>
      root.copyWith(matchCount: value);

  static int _getActiveIndex(FindSession root) => root.activeIndex;

  static FindSession _setActiveIndex(FindSession root, int value) =>
      root.copyWith(activeIndex: value);
}

/// The reflection-free value descriptor for [FindSession] (arrrrny/zorphy#1167).
final class _FindSessionDescriptor
    implements ZorphyValueDescriptor<FindSession> {
  const _FindSessionDescriptor._();

  String get typeName {
    return 'FindSession';
  }

  List<Field<FindSession, Object?>> get fields {
    return [
      Field<FindSession, Object?>(
        'query',
        (entity) => entity.query,
        (entity, value) => entity.copyWith(query: value as String),
      ),
      Field<FindSession, Object?>(
        'matchCount',
        (entity) => entity.matchCount,
        (entity, value) => entity.copyWith(matchCount: value as int),
      ),
      Field<FindSession, Object?>(
        'activeIndex',
        (entity) => entity.activeIndex,
        (entity, value) => entity.copyWith(activeIndex: value as int),
      ),
    ];
  }

  Map<String, Object?> toWire(FindSession entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<FindSession> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return FindSession.fromWire(raw, mode: mode);
  }

  Field<FindSession, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
