// dart format width=80
part of 'swept_stores_result.dart';

// ignore_for_file: type=lint
final class SweptStoresResult
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  SweptStoresResult.fromTrusted({
    required this.sweptCount,
    required List<String> removedIdentifiers,
  }) : removedIdentifiers = List<String>.unmodifiable(removedIdentifiers);

  final int sweptCount;

  final List<String> removedIdentifiers;

  static const SweptStoresResultLenses lenses = SweptStoresResultLenses();

  static const ZorphyValueDescriptor<SweptStoresResult> descriptor =
      _SweptStoresResultDescriptor._();

  static const String sweptCountPointer = '/sweptCount';

  static const String removedIdentifiersPointer = '/removedIdentifiers';

  SweptStoresResultCopyWith get copyWith => _SweptStoresResultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SweptStoresResult &&
        this.sweptCount == other.sweptCount &&
        ZorphyCollections.equals(
          this.removedIdentifiers,
          other.removedIdentifiers,
        );
  }

  @override
  int get hashCode =>
      Object.hashAll([sweptCount, ZorphyCollections.hash(removedIdentifiers)]);

  @override
  String toString() =>
      'SweptStoresResult(sweptCount: ${sweptCount}, removedIdentifiers: ${removedIdentifiers})';

  static ZorphyBoundaryResult<SweptStoresResult> fromWire(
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
      return BoundaryErr<SweptStoresResult>(
        targetType: 'SweptStoresResult',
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
        if (!<String>{'sweptCount', 'removedIdentifiers'}.contains(key)) {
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
    final Object? raw_sweptCount = rawMap['sweptCount'];
    final int? _sweptCount = _boundaryAs<int>(
      raw_sweptCount,
      sweptCountPointer,
      violations,
    );
    final Object? raw_removedIdentifiers = rawMap['removedIdentifiers'];
    List<String>? _removedIdentifiers;
    final list_removedIdentifiers = _boundaryList(
      raw_removedIdentifiers,
      removedIdentifiersPointer,
      violations,
    );
    if (list_removedIdentifiers != null) {
      final decoded_removedIdentifiers = <String>[];
      for (var i = 0; i < list_removedIdentifiers.length; i++) {
        final path_removedIdentifiers = removedIdentifiersPointer + '[$i]';
        final element_removedIdentifiers = _boundaryAs<String>(
          list_removedIdentifiers[i],
          path_removedIdentifiers,
          violations,
        );
        if (element_removedIdentifiers != null) {
          decoded_removedIdentifiers.add(element_removedIdentifiers);
        }
      }
      _removedIdentifiers = decoded_removedIdentifiers;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SweptStoresResult>(
        targetType: 'SweptStoresResult',
        violations: violations,
      );
    }
    return BoundaryOk<SweptStoresResult>(
      SweptStoresResult.fromTrusted(
        sweptCount: _sweptCount!,
        removedIdentifiers: _removedIdentifiers!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SweptStoresResult',
      );
    }
    final map = <String, Object?>{};
    map['sweptCount'] = this.sweptCount;
    map['removedIdentifiers'] = this.removedIdentifiers;
    return map;
  }

  static ZorphyBoundaryResult<SweptStoresResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return SweptStoresResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SweptStoresResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SweptStoresResult, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      sweptCountPointer => ZorphyLens<SweptStoresResult, Object?>(
        path: sweptCountPointer,
        get: (root) => root.sweptCount,
        set: (root, value) => root.copyWith(sweptCount: value as int),
      ),
      removedIdentifiersPointer => ZorphyLens<SweptStoresResult, Object?>(
        path: removedIdentifiersPointer,
        get: (root) => root.removedIdentifiers,
        set: (root, value) =>
            root.copyWith(removedIdentifiers: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class SweptStoresResultCopyWith {
  SweptStoresResult call({int? sweptCount, List<String>? removedIdentifiers});
}

final class _SweptStoresResultCopyWith implements SweptStoresResultCopyWith {
  const _SweptStoresResultCopyWith(this._value);

  final SweptStoresResult _value;

  @override
  SweptStoresResult call({Object? sweptCount, Object? removedIdentifiers}) {
    _value;
    return SweptStoresResult.fromTrusted(
      sweptCount: sweptCount == null ? _value.sweptCount : sweptCount as int,
      removedIdentifiers: removedIdentifiers == null
          ? _value.removedIdentifiers
          : removedIdentifiers as List<String>,
    );
  }
}

class SweptStoresResultMockData {
  SweptStoresResultMockData._();

  static SweptStoresResult single({int seed = 0, int depth = 0}) {
    return SweptStoresResult.fromTrusted(
      sweptCount: seed % 97 + 314,
      removedIdentifiers: ['removedidentifiers-${seed}'],
    );
  }

  static SweptStoresResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SweptStoresResult> list({int count = 10}) {
    return List<SweptStoresResult>.generate(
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

/// Typed lenses over [SweptStoresResult] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SweptStoresResult.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SweptStoresResultLenses {
  const SweptStoresResultLenses();

  ZorphyLens<SweptStoresResult, int> get sweptCount =>
      const ZorphyLens<SweptStoresResult, int>(
        path: SweptStoresResult.sweptCountPointer,
        get: _getSweptCount,
        set: _setSweptCount,
      );

  static int _getSweptCount(SweptStoresResult root) => root.sweptCount;

  static SweptStoresResult _setSweptCount(SweptStoresResult root, int value) =>
      root.copyWith(sweptCount: value);

  ZorphyLens<SweptStoresResult, List<String>> get removedIdentifiers =>
      const ZorphyLens<SweptStoresResult, List<String>>(
        path: SweptStoresResult.removedIdentifiersPointer,
        get: _getRemovedIdentifiers,
        set: _setRemovedIdentifiers,
      );

  static List<String> _getRemovedIdentifiers(SweptStoresResult root) =>
      root.removedIdentifiers;

  static SweptStoresResult _setRemovedIdentifiers(
    SweptStoresResult root,
    List<String> value,
  ) => root.copyWith(removedIdentifiers: value);
}

/// Typed field descriptors over [SweptStoresResult] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SweptStoresResultFields.all`.
abstract final class SweptStoresResultFields {
  static const ZorphyField<SweptStoresResult, int> sweptCount =
      ZorphyField<SweptStoresResult, int>(
        name: 'sweptCount',
        jsonKey: 'sweptCount',
        pointer: SweptStoresResult.sweptCountPointer,
        get: _getSweptCount,
        set: _setSweptCount,
      );

  static const ZorphyField<SweptStoresResult, List<String>> removedIdentifiers =
      ZorphyField<SweptStoresResult, List<String>>(
        name: 'removedIdentifiers',
        jsonKey: 'removedIdentifiers',
        pointer: SweptStoresResult.removedIdentifiersPointer,
        get: _getRemovedIdentifiers,
        set: _setRemovedIdentifiers,
      );

  static final List<ZorphyField<SweptStoresResult, Object?>> all =
      List.unmodifiable([sweptCount.asObject, removedIdentifiers.asObject]);

  static int _getSweptCount(SweptStoresResult root) => root.sweptCount;

  static SweptStoresResult _setSweptCount(SweptStoresResult root, int value) =>
      root.copyWith(sweptCount: value);

  static List<String> _getRemovedIdentifiers(SweptStoresResult root) =>
      root.removedIdentifiers;

  static SweptStoresResult _setRemovedIdentifiers(
    SweptStoresResult root,
    List<String> value,
  ) => root.copyWith(removedIdentifiers: value);
}

/// The reflection-free value descriptor for [SweptStoresResult] (arrrrny/zorphy#1167).
final class _SweptStoresResultDescriptor
    implements ZorphyValueDescriptor<SweptStoresResult> {
  const _SweptStoresResultDescriptor._();

  String get typeName {
    return 'SweptStoresResult';
  }

  List<Field<SweptStoresResult, Object?>> get fields {
    return [
      Field<SweptStoresResult, Object?>(
        'sweptCount',
        (entity) => entity.sweptCount,
        (entity, value) => entity.copyWith(sweptCount: value as int),
      ),
      Field<SweptStoresResult, Object?>(
        'removedIdentifiers',
        (entity) => entity.removedIdentifiers,
        (entity, value) =>
            entity.copyWith(removedIdentifiers: value as List<String>),
      ),
    ];
  }

  Map<String, Object?> toWire(SweptStoresResult entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<SweptStoresResult> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return SweptStoresResult.fromWire(raw, mode: mode);
  }

  Field<SweptStoresResult, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
