// dart format width=80
part of 'keep_alive_config.dart';

// ignore_for_file: type=lint
final class KeepAliveConfig
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const KeepAliveConfig.fromTrusted({required this.limit});

  final int limit;

  static const KeepAliveConfigLenses lenses = KeepAliveConfigLenses();

  static const ZorphyValueDescriptor<KeepAliveConfig> descriptor =
      _KeepAliveConfigDescriptor._();

  static const String limitPointer = '/limit';

  KeepAliveConfigCopyWith get copyWith => _KeepAliveConfigCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is KeepAliveConfig && this.limit == other.limit;
  }

  @override
  int get hashCode => Object.hashAll([limit]);

  @override
  String toString() => 'KeepAliveConfig(limit: ${limit})';

  static ZorphyBoundaryResult<KeepAliveConfig> fromWire(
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
      return BoundaryErr<KeepAliveConfig>(
        targetType: 'KeepAliveConfig',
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
        if (!<String>{'limit'}.contains(key)) {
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
    final Object? raw_limit = rawMap['limit'];
    final int? _limit = _boundaryAs<int>(raw_limit, limitPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<KeepAliveConfig>(
        targetType: 'KeepAliveConfig',
        violations: violations,
      );
    }
    return BoundaryOk<KeepAliveConfig>(
      KeepAliveConfig.fromTrusted(limit: _limit!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding KeepAliveConfig',
      );
    }
    final map = <String, Object?>{};
    map['limit'] = this.limit;
    return map;
  }

  static ZorphyBoundaryResult<KeepAliveConfig> fromJson(
    Map<String, dynamic> json,
  ) {
    return KeepAliveConfig.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [KeepAliveConfig].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<KeepAliveConfig, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      limitPointer => ZorphyLens<KeepAliveConfig, Object?>(
        path: limitPointer,
        get: (root) => root.limit,
        set: (root, value) => root.copyWith(limit: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class KeepAliveConfigCopyWith {
  KeepAliveConfig call({int? limit});
}

final class _KeepAliveConfigCopyWith implements KeepAliveConfigCopyWith {
  const _KeepAliveConfigCopyWith(this._value);

  final KeepAliveConfig _value;

  @override
  KeepAliveConfig call({Object? limit}) {
    _value;
    return KeepAliveConfig.fromTrusted(
      limit: limit == null ? _value.limit : limit as int,
    );
  }
}

class KeepAliveConfigMockData {
  KeepAliveConfigMockData._();

  static KeepAliveConfig single({int seed = 0, int depth = 0}) {
    return KeepAliveConfig.fromTrusted(limit: seed % 97 + 443);
  }

  static KeepAliveConfig? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<KeepAliveConfig> list({int count = 10}) {
    return List<KeepAliveConfig>.generate(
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

/// Typed lenses over [KeepAliveConfig] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `KeepAliveConfig.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class KeepAliveConfigLenses {
  const KeepAliveConfigLenses();

  ZorphyLens<KeepAliveConfig, int> get limit =>
      const ZorphyLens<KeepAliveConfig, int>(
        path: KeepAliveConfig.limitPointer,
        get: _getLimit,
        set: _setLimit,
      );

  static int _getLimit(KeepAliveConfig root) => root.limit;

  static KeepAliveConfig _setLimit(KeepAliveConfig root, int value) =>
      root.copyWith(limit: value);
}

/// Typed field descriptors over [KeepAliveConfig] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `KeepAliveConfigFields.all`.
abstract final class KeepAliveConfigFields {
  static const ZorphyField<KeepAliveConfig, int> limit =
      ZorphyField<KeepAliveConfig, int>(
        name: 'limit',
        jsonKey: 'limit',
        pointer: KeepAliveConfig.limitPointer,
        get: _getLimit,
        set: _setLimit,
      );

  static final List<ZorphyField<KeepAliveConfig, Object?>> all =
      List.unmodifiable([limit.asObject]);

  static int _getLimit(KeepAliveConfig root) => root.limit;

  static KeepAliveConfig _setLimit(KeepAliveConfig root, int value) =>
      root.copyWith(limit: value);
}

/// The reflection-free value descriptor for [KeepAliveConfig] (arrrrny/zorphy#1167).
final class _KeepAliveConfigDescriptor
    implements ZorphyValueDescriptor<KeepAliveConfig> {
  const _KeepAliveConfigDescriptor._();

  String get typeName {
    return 'KeepAliveConfig';
  }

  List<Field<KeepAliveConfig, Object?>> get fields {
    return [
      Field<KeepAliveConfig, Object?>(
        'limit',
        (entity) => entity.limit,
        (entity, value) => entity.copyWith(limit: value as int),
      ),
    ];
  }

  Map<String, Object?> toWire(KeepAliveConfig entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<KeepAliveConfig> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return KeepAliveConfig.fromWire(raw, mode: mode);
  }

  Field<KeepAliveConfig, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
