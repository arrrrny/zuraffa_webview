// dart format width=80
part of 'print_job.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class PrintJob implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PrintJob.fromTrusted({
    required this.id,
    required this.name,
    required this.state,
  });

  final String id;

  final String name;

  final PrintJobState state;

  static const PrintJobLenses lenses = PrintJobLenses();

  static const String idPointer = '/id';

  static const String namePointer = '/name';

  static const String statePointer = '/state';

  PrintJobCopyWith get copyWith => _PrintJobCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJob &&
        this.id == other.id &&
        this.name == other.name &&
        this.state == other.state;
  }

  @override
  int get hashCode => Object.hashAll([id, name, state]);

  @override
  String toString() => 'PrintJob(id: ${id}, name: ${name}, state: ${state})';

  static ZorphyBoundaryResult<PrintJob> fromWire(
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
      return BoundaryErr<PrintJob>(
        targetType: 'PrintJob',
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
    PrintJobState? _state;
    final map_state = _boundaryObject(raw_state, statePointer, violations);
    if (map_state != null) {
      PrintJobState.fromWire(
        map_state,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _state = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, statePointer)),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJob>(
        targetType: 'PrintJob',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJob>(
      PrintJob.fromTrusted(id: _id!, name: _name!, state: _state!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJob',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['name'] = this.name;
    map['state'] = this.state.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<PrintJob> fromJson(Map<String, dynamic> json) {
    return PrintJob.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJob].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJob, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/state/')) {
        final nested = PrintJobState.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<PrintJob, PrintJobState>(
          path: statePointer,
          get: (root) => root.state,
          set: (root, value) => root.copyWith(state: value as PrintJobState),
        ).then(nested);
      }
    }
    return switch (pointer) {
      idPointer => ZorphyLens<PrintJob, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      namePointer => ZorphyLens<PrintJob, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      statePointer => ZorphyLens<PrintJob, Object?>(
        path: statePointer,
        get: (root) => root.state,
        set: (root, value) => root.copyWith(state: value as PrintJobState),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobCopyWith {
  PrintJob call({String? id, String? name, PrintJobState? state});
}

final class _PrintJobCopyWith implements PrintJobCopyWith {
  const _PrintJobCopyWith(this._value);

  final PrintJob _value;

  @override
  PrintJob call({Object? id, Object? name, Object? state}) {
    _value;
    return PrintJob.fromTrusted(
      id: id == null ? _value.id : id as String,
      name: name == null ? _value.name : name as String,
      state: state == null ? _value.state : state as PrintJobState,
    );
  }
}

class PrintJobMockData {
  PrintJobMockData._();

  static PrintJob single({int seed = 0, int depth = 0}) {
    throw UnsupportedError(
      'PrintJobMockData has no seedable value: state is PrintJobState, which this emitter cannot seed',
    );
  }

  static PrintJob? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJob> list({int count = 10}) {
    return List<PrintJob>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PrintJob] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJob.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobLenses {
  const PrintJobLenses();

  ZorphyLens<PrintJob, String> get id => const ZorphyLens<PrintJob, String>(
    path: PrintJob.idPointer,
    get: _getId,
    set: _setId,
  );

  static String _getId(PrintJob root) => root.id;

  static PrintJob _setId(PrintJob root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<PrintJob, String> get name => const ZorphyLens<PrintJob, String>(
    path: PrintJob.namePointer,
    get: _getName,
    set: _setName,
  );

  static String _getName(PrintJob root) => root.name;

  static PrintJob _setName(PrintJob root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<PrintJob, PrintJobState> get state =>
      const ZorphyLens<PrintJob, PrintJobState>(
        path: PrintJob.statePointer,
        get: _getState,
        set: _setState,
      );

  static PrintJobState _getState(PrintJob root) => root.state;

  static PrintJob _setState(PrintJob root, PrintJobState value) =>
      root.copyWith(state: value);
}

/// Typed field descriptors over [PrintJob] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobFields.all`.
abstract final class PrintJobFields {
  static const ZorphyField<PrintJob, String> id = ZorphyField<PrintJob, String>(
    name: 'id',
    jsonKey: 'id',
    pointer: PrintJob.idPointer,
    get: _getId,
    set: _setId,
  );

  static const ZorphyField<PrintJob, String> name =
      ZorphyField<PrintJob, String>(
        name: 'name',
        jsonKey: 'name',
        pointer: PrintJob.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<PrintJob, PrintJobState> state =
      ZorphyField<PrintJob, PrintJobState>(
        name: 'state',
        jsonKey: 'state',
        pointer: PrintJob.statePointer,
        get: _getState,
        set: _setState,
      );

  static final List<ZorphyField<PrintJob, Object?>> all = List.unmodifiable([
    id.asObject,
    name.asObject,
    state.asObject,
  ]);

  static String _getId(PrintJob root) => root.id;

  static PrintJob _setId(PrintJob root, String value) =>
      root.copyWith(id: value);

  static String _getName(PrintJob root) => root.name;

  static PrintJob _setName(PrintJob root, String value) =>
      root.copyWith(name: value);

  static PrintJobState _getState(PrintJob root) => root.state;

  static PrintJob _setState(PrintJob root, PrintJobState value) =>
      root.copyWith(state: value);
}
