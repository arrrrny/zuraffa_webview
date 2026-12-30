// dart format width=80
part of 'trace_event.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class TraceEvent implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const TraceEvent.fromTrusted({
    required this.name,
    required this.category,
    required this.timestampMicros,
    this.payloadJson,
  });

  final String name;

  final String category;

  final int timestampMicros;

  final String? payloadJson;

  static const TraceEventLenses lenses = TraceEventLenses();

  static const ZorphyValueDescriptor<TraceEvent> descriptor =
      _TraceEventDescriptor._();

  static const String namePointer = '/name';

  static const String categoryPointer = '/category';

  static const String timestampMicrosPointer = '/timestampMicros';

  static const String payloadJsonPointer = '/payloadJson';

  TraceEventCopyWith get copyWith => _TraceEventCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TraceEvent &&
        this.name == other.name &&
        this.category == other.category &&
        this.timestampMicros == other.timestampMicros &&
        this.payloadJson == other.payloadJson;
  }

  @override
  int get hashCode =>
      Object.hashAll([name, category, timestampMicros, payloadJson]);

  @override
  String toString() =>
      'TraceEvent(name: ${name}, category: ${category}, timestampMicros: ${timestampMicros}, payloadJson: ${payloadJson})';

  static ZorphyBoundaryResult<TraceEvent> fromWire(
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
      return BoundaryErr<TraceEvent>(
        targetType: 'TraceEvent',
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
          'category',
          'timestampMicros',
          'payloadJson',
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
    final Object? raw_category = rawMap['category'];
    final String? _category = _boundaryAs<String>(
      raw_category,
      categoryPointer,
      violations,
    );
    final Object? raw_timestampMicros = rawMap['timestampMicros'];
    final int? _timestampMicros = _boundaryAs<int>(
      raw_timestampMicros,
      timestampMicrosPointer,
      violations,
    );
    final Object? raw_payloadJson = rawMap['payloadJson'];
    String? _payloadJson;
    if (raw_payloadJson != null) {
      _payloadJson = _boundaryAs<String>(
        raw_payloadJson,
        payloadJsonPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<TraceEvent>(
        targetType: 'TraceEvent',
        violations: violations,
      );
    }
    return BoundaryOk<TraceEvent>(
      TraceEvent.fromTrusted(
        name: _name!,
        category: _category!,
        timestampMicros: _timestampMicros!,
        payloadJson: _payloadJson,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding TraceEvent',
      );
    }
    final map = <String, Object?>{};
    map['name'] = this.name;
    map['category'] = this.category;
    map['timestampMicros'] = this.timestampMicros;
    final _payloadJson = this.payloadJson;
    if (_payloadJson != null) {
      map['payloadJson'] = _payloadJson;
    }
    return map;
  }

  static ZorphyBoundaryResult<TraceEvent> fromJson(Map<String, dynamic> json) {
    return TraceEvent.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [TraceEvent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<TraceEvent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<TraceEvent, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      categoryPointer => ZorphyLens<TraceEvent, Object?>(
        path: categoryPointer,
        get: (root) => root.category,
        set: (root, value) => root.copyWith(category: value as String),
      ),
      timestampMicrosPointer => ZorphyLens<TraceEvent, Object?>(
        path: timestampMicrosPointer,
        get: (root) => root.timestampMicros,
        set: (root, value) => root.copyWith(timestampMicros: value as int),
      ),
      payloadJsonPointer => ZorphyLens<TraceEvent, Object?>(
        path: payloadJsonPointer,
        get: (root) => root.payloadJson,
        set: (root, value) => root.copyWith(payloadJson: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class TraceEventCopyWith {
  TraceEvent call({
    String? name,
    String? category,
    int? timestampMicros,
    Object? payloadJson = _sentinel,
  });
}

final class _TraceEventCopyWith implements TraceEventCopyWith {
  const _TraceEventCopyWith(this._value);

  final TraceEvent _value;

  @override
  TraceEvent call({
    Object? name,
    Object? category,
    Object? timestampMicros,
    Object? payloadJson = _sentinel,
  }) {
    _value;
    return TraceEvent.fromTrusted(
      name: name == null ? _value.name : name as String,
      category: category == null ? _value.category : category as String,
      timestampMicros: timestampMicros == null
          ? _value.timestampMicros
          : timestampMicros as int,
      payloadJson: _zorphyCopyWithIdentical(payloadJson, _sentinel)
          ? _value.payloadJson
          : payloadJson as String?,
    );
  }
}

class TraceEventMockData {
  TraceEventMockData._();

  static TraceEvent single({int seed = 0, int depth = 0}) {
    return TraceEvent.fromTrusted(
      name: 'name-${seed}',
      category: 'category-${seed}',
      timestampMicros: seed % 97 + 21,
      payloadJson: 'payloadjson-${seed}',
    );
  }

  static TraceEvent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<TraceEvent> list({int count = 10}) {
    return List<TraceEvent>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [TraceEvent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `TraceEvent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class TraceEventLenses {
  const TraceEventLenses();

  ZorphyLens<TraceEvent, String> get name =>
      const ZorphyLens<TraceEvent, String>(
        path: TraceEvent.namePointer,
        get: _getName,
        set: _setName,
      );

  static String _getName(TraceEvent root) => root.name;

  static TraceEvent _setName(TraceEvent root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<TraceEvent, String> get category =>
      const ZorphyLens<TraceEvent, String>(
        path: TraceEvent.categoryPointer,
        get: _getCategory,
        set: _setCategory,
      );

  static String _getCategory(TraceEvent root) => root.category;

  static TraceEvent _setCategory(TraceEvent root, String value) =>
      root.copyWith(category: value);

  ZorphyLens<TraceEvent, int> get timestampMicros =>
      const ZorphyLens<TraceEvent, int>(
        path: TraceEvent.timestampMicrosPointer,
        get: _getTimestampMicros,
        set: _setTimestampMicros,
      );

  static int _getTimestampMicros(TraceEvent root) => root.timestampMicros;

  static TraceEvent _setTimestampMicros(TraceEvent root, int value) =>
      root.copyWith(timestampMicros: value);

  ZorphyLens<TraceEvent, String?> get payloadJson =>
      const ZorphyLens<TraceEvent, String?>(
        path: TraceEvent.payloadJsonPointer,
        get: _getPayloadJson,
        set: _setPayloadJson,
      );

  static String? _getPayloadJson(TraceEvent root) => root.payloadJson;

  static TraceEvent _setPayloadJson(TraceEvent root, String? value) =>
      root.copyWith(payloadJson: value);
}

/// Typed field descriptors over [TraceEvent] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `TraceEventFields.all`.
abstract final class TraceEventFields {
  static const ZorphyField<TraceEvent, String> name =
      ZorphyField<TraceEvent, String>(
        name: 'name',
        jsonKey: 'name',
        pointer: TraceEvent.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<TraceEvent, String> category =
      ZorphyField<TraceEvent, String>(
        name: 'category',
        jsonKey: 'category',
        pointer: TraceEvent.categoryPointer,
        get: _getCategory,
        set: _setCategory,
      );

  static const ZorphyField<TraceEvent, int> timestampMicros =
      ZorphyField<TraceEvent, int>(
        name: 'timestampMicros',
        jsonKey: 'timestampMicros',
        pointer: TraceEvent.timestampMicrosPointer,
        get: _getTimestampMicros,
        set: _setTimestampMicros,
      );

  static const ZorphyField<TraceEvent, String?> payloadJson =
      ZorphyField<TraceEvent, String?>(
        name: 'payloadJson',
        jsonKey: 'payloadJson',
        pointer: TraceEvent.payloadJsonPointer,
        get: _getPayloadJson,
        set: _setPayloadJson,
      );

  static final List<ZorphyField<TraceEvent, Object?>> all = List.unmodifiable([
    name.asObject,
    category.asObject,
    timestampMicros.asObject,
    payloadJson.asObject,
  ]);

  static String _getName(TraceEvent root) => root.name;

  static TraceEvent _setName(TraceEvent root, String value) =>
      root.copyWith(name: value);

  static String _getCategory(TraceEvent root) => root.category;

  static TraceEvent _setCategory(TraceEvent root, String value) =>
      root.copyWith(category: value);

  static int _getTimestampMicros(TraceEvent root) => root.timestampMicros;

  static TraceEvent _setTimestampMicros(TraceEvent root, int value) =>
      root.copyWith(timestampMicros: value);

  static String? _getPayloadJson(TraceEvent root) => root.payloadJson;

  static TraceEvent _setPayloadJson(TraceEvent root, String? value) =>
      root.copyWith(payloadJson: value);
}

/// The reflection-free value descriptor for [TraceEvent] (arrrrny/zorphy#1167).
final class _TraceEventDescriptor implements ZorphyValueDescriptor<TraceEvent> {
  const _TraceEventDescriptor._();

  String get typeName {
    return 'TraceEvent';
  }

  List<Field<TraceEvent, Object?>> get fields {
    return [
      Field<TraceEvent, Object?>(
        'name',
        (entity) => entity.name,
        (entity, value) => entity.copyWith(name: value as String),
      ),
      Field<TraceEvent, Object?>(
        'category',
        (entity) => entity.category,
        (entity, value) => entity.copyWith(category: value as String),
      ),
      Field<TraceEvent, Object?>(
        'timestampMicros',
        (entity) => entity.timestampMicros,
        (entity, value) => entity.copyWith(timestampMicros: value as int),
      ),
      Field<TraceEvent, Object?>(
        'payloadJson',
        (entity) => entity.payloadJson,
        (entity, value) => entity.copyWith(payloadJson: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(TraceEvent entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<TraceEvent> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return TraceEvent.fromWire(raw, mode: mode);
  }

  Field<TraceEvent, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
