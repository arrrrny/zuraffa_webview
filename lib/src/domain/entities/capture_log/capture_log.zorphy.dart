// dart format width=80
part of 'capture_log.dart';

// ignore_for_file: type=lint
final class CaptureLog implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  CaptureLog.fromTrusted({required List<CapturedExchange> exchanges})
    : exchanges = List<CapturedExchange>.unmodifiable(exchanges);

  final List<CapturedExchange> exchanges;

  static const CaptureLogLenses lenses = CaptureLogLenses();

  static const ZorphyValueDescriptor<CaptureLog> descriptor =
      _CaptureLogDescriptor._();

  static const String exchangesPointer = '/exchanges';

  CaptureLogCopyWith get copyWith => _CaptureLogCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CaptureLog &&
        ZorphyCollections.equals(this.exchanges, other.exchanges);
  }

  @override
  int get hashCode => Object.hashAll([ZorphyCollections.hash(exchanges)]);

  @override
  String toString() => 'CaptureLog(exchanges: ${exchanges})';

  static ZorphyBoundaryResult<CaptureLog> fromWire(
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
      return BoundaryErr<CaptureLog>(
        targetType: 'CaptureLog',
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
        if (!<String>{'exchanges'}.contains(key)) {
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
    final Object? raw_exchanges = rawMap['exchanges'];
    List<CapturedExchange>? _exchanges;
    final list_exchanges = _boundaryList(
      raw_exchanges,
      exchangesPointer,
      violations,
    );
    if (list_exchanges != null) {
      final decoded_exchanges = <CapturedExchange>[];
      for (var i = 0; i < list_exchanges.length; i++) {
        final path_exchanges = exchangesPointer + '[$i]';
        final element_exchanges = _boundaryObject(
          list_exchanges[i],
          path_exchanges,
          violations,
        );
        if (element_exchanges != null) {
          CapturedExchange.fromWire(
            element_exchanges,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_exchanges.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_exchanges),
            ),
          );
        }
      }
      _exchanges = decoded_exchanges;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CaptureLog>(
        targetType: 'CaptureLog',
        violations: violations,
      );
    }
    return BoundaryOk<CaptureLog>(
      CaptureLog.fromTrusted(exchanges: _exchanges!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CaptureLog',
      );
    }
    final map = <String, Object?>{};
    map['exchanges'] = this.exchanges
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    return map;
  }

  static ZorphyBoundaryResult<CaptureLog> fromJson(Map<String, dynamic> json) {
    return CaptureLog.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CaptureLog].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CaptureLog, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      exchangesPointer => ZorphyLens<CaptureLog, Object?>(
        path: exchangesPointer,
        get: (root) => root.exchanges,
        set: (root, value) =>
            root.copyWith(exchanges: value as List<CapturedExchange>),
      ),
      _ => null,
    };
  }
}

abstract interface class CaptureLogCopyWith {
  CaptureLog call({List<CapturedExchange>? exchanges});
}

final class _CaptureLogCopyWith implements CaptureLogCopyWith {
  const _CaptureLogCopyWith(this._value);

  final CaptureLog _value;

  @override
  CaptureLog call({Object? exchanges}) {
    _value;
    return CaptureLog.fromTrusted(
      exchanges: exchanges == null
          ? _value.exchanges
          : exchanges as List<CapturedExchange>,
    );
  }
}

class CaptureLogMockData {
  CaptureLogMockData._();

  static CaptureLog single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'CaptureLogMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return CaptureLog.fromTrusted(
      exchanges: [
        ?CapturedExchangeMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
    );
  }

  static CaptureLog? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CaptureLog> list({int count = 10}) {
    return List<CaptureLog>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [CaptureLog] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CaptureLog.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CaptureLogLenses {
  const CaptureLogLenses();

  ZorphyLens<CaptureLog, List<CapturedExchange>> get exchanges =>
      const ZorphyLens<CaptureLog, List<CapturedExchange>>(
        path: CaptureLog.exchangesPointer,
        get: _getExchanges,
        set: _setExchanges,
      );

  static List<CapturedExchange> _getExchanges(CaptureLog root) =>
      root.exchanges;

  static CaptureLog _setExchanges(
    CaptureLog root,
    List<CapturedExchange> value,
  ) => root.copyWith(exchanges: value);
}

/// Typed field descriptors over [CaptureLog] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CaptureLogFields.all`.
abstract final class CaptureLogFields {
  static const ZorphyField<CaptureLog, List<CapturedExchange>> exchanges =
      ZorphyField<CaptureLog, List<CapturedExchange>>(
        name: 'exchanges',
        jsonKey: 'exchanges',
        pointer: CaptureLog.exchangesPointer,
        get: _getExchanges,
        set: _setExchanges,
      );

  static final List<ZorphyField<CaptureLog, Object?>> all = List.unmodifiable([
    exchanges.asObject,
  ]);

  static List<CapturedExchange> _getExchanges(CaptureLog root) =>
      root.exchanges;

  static CaptureLog _setExchanges(
    CaptureLog root,
    List<CapturedExchange> value,
  ) => root.copyWith(exchanges: value);
}

/// The reflection-free value descriptor for [CaptureLog] (arrrrny/zorphy#1167).
final class _CaptureLogDescriptor implements ZorphyValueDescriptor<CaptureLog> {
  const _CaptureLogDescriptor._();

  String get typeName {
    return 'CaptureLog';
  }

  List<Field<CaptureLog, Object?>> get fields {
    return [
      Field<CaptureLog, Object?>(
        'exchanges',
        (entity) => entity.exchanges,
        (entity, value) =>
            entity.copyWith(exchanges: value as List<CapturedExchange>),
      ),
    ];
  }

  Map<String, Object?> toWire(CaptureLog entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<CaptureLog> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return CaptureLog.fromWire(raw, mode: mode);
  }

  Field<CaptureLog, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
