// dart format width=80
part of 'print_job_info.dart';

// ignore_for_file: type=lint
final class PrintJobInfo
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PrintJobInfo.fromTrusted({
    required this.id,
    required this.name,
    required this.state,
  });

  final String id;

  final String name;

  final String state;

  static const PrintJobInfoLenses lenses = PrintJobInfoLenses();

  static const ZorphyValueDescriptor<PrintJobInfo> descriptor =
      _PrintJobInfoDescriptor._();

  static const String idPointer = '/id';

  static const String namePointer = '/name';

  static const String statePointer = '/state';

  PrintJobInfoCopyWith get copyWith => _PrintJobInfoCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobInfo &&
        this.id == other.id &&
        this.name == other.name &&
        this.state == other.state;
  }

  @override
  int get hashCode => Object.hashAll([id, name, state]);

  @override
  String toString() =>
      'PrintJobInfo(id: ${id}, name: ${name}, state: ${state})';

  static ZorphyBoundaryResult<PrintJobInfo> fromWire(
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
      return BoundaryErr<PrintJobInfo>(
        targetType: 'PrintJobInfo',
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
        if (!<String>{'id', 'name', 'state'}.contains(key)) {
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(
      raw_name,
      namePointer,
      violations,
    );
    final Object? raw_state = rawMap['state'];
    final String? _state = _boundaryAs<String>(
      raw_state,
      statePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobInfo>(
        targetType: 'PrintJobInfo',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobInfo>(
      PrintJobInfo.fromTrusted(id: _id!, name: _name!, state: _state!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobInfo',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['name'] = this.name;
    map['state'] = this.state;
    return map;
  }

  static ZorphyBoundaryResult<PrintJobInfo> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobInfo.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobInfo].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobInfo, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      namePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      statePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobInfoCopyWith {
  PrintJobInfo call({String? id, String? name, String? state});
}

final class _PrintJobInfoCopyWith implements PrintJobInfoCopyWith {
  const _PrintJobInfoCopyWith(this._value);

  final PrintJobInfo _value;

  @override
  PrintJobInfo call({Object? id, Object? name, Object? state}) {
    _value;
    return PrintJobInfo.fromTrusted(
      id: id == null ? _value.id : id as String,
      name: name == null ? _value.name : name as String,
      state: state == null ? _value.state : state as String,
    );
  }
}

class PrintJobInfoMockData {
  PrintJobInfoMockData._();

  static PrintJobInfo single({int seed = 0, int depth = 0}) {
    return PrintJobInfo.fromTrusted(
      id: '1f77ddc5-49df-4456-81f4-49df45651f77',
      name: 'name-${seed}',
      state: 'state-${seed}',
    );
  }

  static PrintJobInfo? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobInfo> list({int count = 10}) {
    return List<PrintJobInfo>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PrintJobInfo] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobInfo.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobInfoLenses {
  const PrintJobInfoLenses();

  ZorphyLens<PrintJobInfo, String> get id =>
      const ZorphyLens<PrintJobInfo, String>(
        path: PrintJobInfo.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(PrintJobInfo root) => root.id;

  static PrintJobInfo _setId(PrintJobInfo root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<PrintJobInfo, String> get name =>
      const ZorphyLens<PrintJobInfo, String>(
        path: PrintJobInfo.namePointer,
        get: _getName,
        set: _setName,
      );

  static String _getName(PrintJobInfo root) => root.name;

  static PrintJobInfo _setName(PrintJobInfo root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<PrintJobInfo, String> get state =>
      const ZorphyLens<PrintJobInfo, String>(
        path: PrintJobInfo.statePointer,
        get: _getState,
        set: _setState,
      );

  static String _getState(PrintJobInfo root) => root.state;

  static PrintJobInfo _setState(PrintJobInfo root, String value) =>
      root.copyWith(state: value);
}

/// Typed field descriptors over [PrintJobInfo] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobInfoFields.all`.
abstract final class PrintJobInfoFields {
  static const ZorphyField<PrintJobInfo, String> id =
      ZorphyField<PrintJobInfo, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: PrintJobInfo.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<PrintJobInfo, String> name =
      ZorphyField<PrintJobInfo, String>(
        name: 'name',
        jsonKey: 'name',
        pointer: PrintJobInfo.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<PrintJobInfo, String> state =
      ZorphyField<PrintJobInfo, String>(
        name: 'state',
        jsonKey: 'state',
        pointer: PrintJobInfo.statePointer,
        get: _getState,
        set: _setState,
      );

  static final List<ZorphyField<PrintJobInfo, Object?>> all = List.unmodifiable(
    [id.asObject, name.asObject, state.asObject],
  );

  static String _getId(PrintJobInfo root) => root.id;

  static PrintJobInfo _setId(PrintJobInfo root, String value) =>
      root.copyWith(id: value);

  static String _getName(PrintJobInfo root) => root.name;

  static PrintJobInfo _setName(PrintJobInfo root, String value) =>
      root.copyWith(name: value);

  static String _getState(PrintJobInfo root) => root.state;

  static PrintJobInfo _setState(PrintJobInfo root, String value) =>
      root.copyWith(state: value);
}

/// The reflection-free value descriptor for [PrintJobInfo] (arrrrny/zorphy#1167).
final class _PrintJobInfoDescriptor
    implements ZorphyValueDescriptor<PrintJobInfo> {
  const _PrintJobInfoDescriptor._();

  String get typeName {
    return 'PrintJobInfo';
  }

  List<Field<PrintJobInfo, Object?>> get fields {
    return [
      Field<PrintJobInfo, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<PrintJobInfo, Object?>(
        'name',
        (entity) => entity.name,
        (entity, value) => entity.copyWith(name: value as String),
      ),
      Field<PrintJobInfo, Object?>(
        'state',
        (entity) => entity.state,
        (entity, value) => entity.copyWith(state: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(PrintJobInfo entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrintJobInfo> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrintJobInfo.fromWire(raw, mode: mode);
  }

  Field<PrintJobInfo, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
