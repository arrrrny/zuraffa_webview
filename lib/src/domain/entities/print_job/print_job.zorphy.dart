// dart format width=80
part of 'print_job.dart';

// ignore_for_file: type=lint
typedef PrintJobKey = ({String webViewId, String id});

final class PrintJob
    implements ZorphyEntityBase<PrintJobKey>, ZorphyBoundedWireEncodable {
  const PrintJob.fromTrusted({
    required this.webViewId,
    required this.id,
    required this.name,
    required this.state,
  });

  final String webViewId;

  final String id;

  final String name;

  final PrintJobState state;

  static const PrintJobLenses lenses = PrintJobLenses();

  static const ZorphyCompositeKeyDescriptor<PrintJob, PrintJobKey> descriptor =
      _PrintJobDescriptor._();

  static const String webViewIdPointer = '/webViewId';

  static const String idPointer = '/id';

  static const String namePointer = '/name';

  static const String statePointer = '/state';

  PrintJobCopyWith get copyWith => _PrintJobCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJob &&
        this.webViewId == other.webViewId &&
        this.id == other.id &&
        this.name == other.name &&
        this.state == other.state;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, id, name, state]);

  @override
  String toString() =>
      'PrintJob(webViewId: ${webViewId}, id: ${id}, name: ${name}, state: ${state})';

  PrintJobKey get principalKey => (webViewId: webViewId, id: id);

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
    } else if (persistedVersion > 2) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 2',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 2) {
      rawMap = migratePrintJobWire(rawMap, persistedVersion);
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
        if (!<String>{'webViewId', 'id', 'name', 'state'}.contains(key)) {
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
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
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
      PrintJob.fromTrusted(
        webViewId: _webViewId!,
        id: _id!,
        name: _name!,
        state: _state!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJob',
      );
    }
    final map = <String, Object?>{};
    map['schemaVersion'] = 2;
    map['webViewId'] = this.webViewId;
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
          set: (root, value) => root.copyWith(state: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<PrintJob, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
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
  PrintJob call({
    String? webViewId,
    String? id,
    String? name,
    PrintJobState? state,
  });
}

final class _PrintJobCopyWith implements PrintJobCopyWith {
  const _PrintJobCopyWith(this._value);

  final PrintJob _value;

  @override
  PrintJob call({Object? webViewId, Object? id, Object? name, Object? state}) {
    _value;
    return PrintJob.fromTrusted(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      id: id == null ? _value.id : id as String,
      name: name == null ? _value.name : name as String,
      state: state == null ? _value.state : state as PrintJobState,
    );
  }
}

final class PrintJobPatch implements ZorphyPatch<PrintJob> {
  PrintJobPatch({
    PatchValue<String> webViewId = const PatchValue.unchanged(),
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> name = const PatchValue.unchanged(),
    PatchValue<PrintJobState> state = const PatchValue.unchanged(),
  }) : webViewId = webViewId,
       id = id,
       name = name,
       state = state;

  final PatchValue<String> webViewId;

  final PatchValue<String> id;

  final PatchValue<String> name;

  final PatchValue<PrintJobState> state;

  PrintJobPatch withWebViewId(String value) {
    return PrintJobPatch(
      webViewId: PatchValue.set(value),
      id: this.id,
      name: this.name,
      state: this.state,
    );
  }

  PrintJobPatch withId(String value) {
    return PrintJobPatch(
      webViewId: this.webViewId,
      id: PatchValue.set(value),
      name: this.name,
      state: this.state,
    );
  }

  PrintJobPatch withName(String value) {
    return PrintJobPatch(
      webViewId: this.webViewId,
      id: this.id,
      name: PatchValue.set(value),
      state: this.state,
    );
  }

  PrintJobPatch withState(PrintJobState value) {
    return PrintJobPatch(
      webViewId: this.webViewId,
      id: this.id,
      name: this.name,
      state: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return webViewId.isUnchanged &&
        id.isUnchanged &&
        name.isUnchanged &&
        state.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.webViewId.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJob.webViewIdPointer
            : '${PrintJob.webViewIdPointer}$pointer',
      );
    }
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty ? PrintJob.idPointer : '${PrintJob.idPointer}$pointer',
      );
    }
    for (final pointer in this.name.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJob.namePointer
            : '${PrintJob.namePointer}$pointer',
      );
    }
    for (final pointer in this.state.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJob.statePointer
            : '${PrintJob.statePointer}$pointer',
      );
    }
    return paths;
  }

  @override
  PrintJob apply(covariant PrintJob target) {
    if (isEmpty) return target;
    return target.copyWith(
      webViewId: this.webViewId.isUnchanged
          ? target.webViewId
          : this.webViewId.valueOrNull,
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      name: this.name.isUnchanged ? target.name : this.name.valueOrNull,
      state: this.state.isUnchanged ? target.state : this.state.valueOrNull,
    );
  }

  @override
  PrintJobPatch compose(ZorphyPatch<PrintJob> next) {
    if (next.isEmpty) return this;
    if (next is! PrintJobPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'PrintJobPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return PrintJobPatch(
      webViewId: next.webViewId.isUnchanged ? this.webViewId : next.webViewId,
      id: next.id.isUnchanged ? this.id : next.id,
      name: next.name.isUnchanged ? this.name : next.name,
      state: next.state.isUnchanged ? this.state : next.state,
    );
  }

  @override
  PrintJobPatch invert(PrintJob before) {
    return PrintJobPatch(
      webViewId: this.webViewId.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.webViewId),
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      name: this.name.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.name),
      state: this.state.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.state),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.webViewId.isSet) wire['webViewId'] = this.webViewId.valueOrNull;
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.name.isSet) wire['name'] = this.name.valueOrNull;
    if (this.state.isSet) wire['state'] = this.state.valueOrNull?.toWire();
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'PrintJob',
      'patchKind': 'PrintJob',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static PrintJobPatch diff(PrintJob previous, PrintJob next) {
    if (identical(previous, next)) return PrintJobPatch();
    final patch_webViewId = previous.webViewId != next.webViewId
        ? PatchValue<String>.set(next.webViewId)
        : const PatchValue<String>.unchanged();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_name = previous.name != next.name
        ? PatchValue<String>.set(next.name)
        : const PatchValue<String>.unchanged();
    final patch_state = previous.state != next.state
        ? PatchValue<PrintJobState>.set(next.state)
        : const PatchValue<PrintJobState>.unchanged();
    return PrintJobPatch(
      webViewId: patch_webViewId,
      id: patch_id,
      name: patch_name,
      state: patch_state,
    );
  }

  static ZorphyBoundaryResult<PrintJobPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? webViewIdValue;
    if (ops != null && ops.containsKey('webViewId')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['webViewId'],
        '$prefix/webViewId',
        violations,
      );
      webViewIdValue = (() {
        final webViewIdDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/webViewId',
          violations,
        );
        return webViewIdDecoded == null
            ? null
            : PatchValue<String>.set(webViewIdDecoded);
      })();
    }
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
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
    PatchValue<PrintJobState>? stateValue;
    if (ops != null && ops.containsKey('state')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['state'],
        '$prefix/state',
        violations,
      );
      stateValue = (() {
        final stateDecoded = (() {
          final map = ZorphyPatchWire.asObject(
            rawValue,
            '$prefix/state',
            violations,
          );
          return map == null
              ? null
              : PrintJobState.fromWire(map).fold<PrintJobState?>(
                  (decoded) => decoded,
                  (error) {
                    violations.addAll(
                      ZorphyPatchWire.prefix(error.violations, '$prefix/state'),
                    );
                    return null;
                  },
                );
        })();
        return stateDecoded == null
            ? null
            : PatchValue<PrintJobState>.set(stateDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobPatch>(
        targetType: 'PrintJobPatch',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobPatch>(
      PrintJobPatch(
        webViewId: webViewIdValue ?? const PatchValue<String>.unchanged(),
        id: idValue ?? const PatchValue<String>.unchanged(),
        name: nameValue ?? const PatchValue<String>.unchanged(),
        state: stateValue ?? const PatchValue<PrintJobState>.unchanged(),
      ),
    );
  }
}

class PrintJobMockData {
  PrintJobMockData._();

  static PrintJob single({int seed = 0, int depth = 0, PrintJobKey? key}) {
    if (depth > 8) {
      throw UnsupportedError(
        'PrintJobMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return PrintJob.fromTrusted(
      webViewId: key != null ? key.webViewId : 'webviewid-${seed}',
      id: key != null ? key.id : '1f77ddc5-49df-4456-81f4-49df45651f77',
      name: 'name-${seed}',
      state: PrintJobStateMockData.single(seed: seed, depth: depth + 1),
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

  static PrintJobPatch samplePatch() {
    var patch = PrintJobPatch();
    patch = patch.withWebViewId('webviewid-${0}');
    patch = patch.withId('1f77ddc5-49df-4456-81f4-49df45651f77');
    patch = patch.withName('name-${0}');
    patch = patch.withState(PrintJobStateMockData.single(seed: 0, depth: 1));
    return patch;
  }
}

class PrintJobWireFixtures {
  PrintJobWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PrintJobMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('name'));
    maps.add(Map<String, Object?>.of(base)..['name'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('state'));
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

/// Typed lenses over [PrintJob] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJob.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobLenses {
  const PrintJobLenses();

  ZorphyLens<PrintJob, String> get webViewId =>
      const ZorphyLens<PrintJob, String>(
        path: PrintJob.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(PrintJob root) => root.webViewId;

  static PrintJob _setWebViewId(PrintJob root, String value) =>
      root.copyWith(webViewId: value);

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
  static const ZorphyField<PrintJob, String> webViewId =
      ZorphyField<PrintJob, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: PrintJob.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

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
    webViewId.asObject,
    id.asObject,
    name.asObject,
    state.asObject,
  ]);

  static const PrintJobKeyField key = PrintJobKeyField();

  static String _getWebViewId(PrintJob root) => root.webViewId;

  static PrintJob _setWebViewId(PrintJob root, String value) =>
      root.copyWith(webViewId: value);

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

/// The composite principal-key field of [PrintJob]
/// (zorphy#997).
final class PrintJobKeyField {
  const PrintJobKeyField();

  ZorphyFilter<PrintJob> equals({
    required String webViewId,
    required String id,
  }) {
    return ZorphyAnd<PrintJob>(<ZorphyFilter<PrintJob>>[
      PrintJobFields.webViewId.equals(webViewId),
      PrintJobFields.id.equals(id),
    ]);
  }

  ZorphyFilter<PrintJob> isIn(Iterable<PrintJobKey> keys) {
    return ZorphyOr<PrintJob>([
      for (final key in keys) equals(webViewId: key.webViewId, id: key.id),
    ]);
  }

  ZorphyKeySort<PrintJob> asc({bool nullsFirst = false}) {
    return ZorphyKeySort<PrintJob>(
      components: [
        PrintJobFields.webViewId.asObject,
        PrintJobFields.id.asObject,
      ],
      nullsFirst: nullsFirst,
    );
  }

  ZorphyKeySort<PrintJob> desc({bool nullsFirst = false}) {
    return ZorphyKeySort<PrintJob>(
      components: [
        PrintJobFields.webViewId.asObject,
        PrintJobFields.id.asObject,
      ],
      descending: true,
      nullsFirst: nullsFirst,
    );
  }
}

/// The reflection-free descriptor for [PrintJob] (issue #251).
final class _PrintJobDescriptor
    implements
        ZorphyCompositeKeyDescriptor<PrintJob, PrintJobKey>,
        ZorphyPatchWireDecodable<PrintJob>,
        ZorphyKeyMapDigestible<PrintJob>,
        ZorphyCompositeKeyDigestible<PrintJob, PrintJobKey> {
  const _PrintJobDescriptor._();

  String get typeName {
    return 'PrintJob';
  }

  int get schemaVersion {
    return 2;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return migratePrintJobWire;
  }

  List<Field<PrintJob, Object?>> get principalKeyFields {
    return [
      Field<PrintJob, Object?>(
        'webViewId',
        (entity) => entity.webViewId,
        (entity, value) => entity.copyWith(webViewId: value as String),
      ),
      Field<PrintJob, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Map<String, Object?> encodeKey(PrintJob entity) {
    return <String, Object?>{'webViewId': entity.webViewId, 'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(PrintJob entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'PrintJob',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(PrintJob entity) {
    return _keySegment('webViewId', entity.webViewId) +
        _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(PrintJobKey key) {
    return _keySegment('webViewId', key.webViewId) + _keySegment('id', key.id);
  }

  Object? keyComponent(PrintJob entity, String field) {
    switch (field) {
      case 'webViewId':
        return entity.webViewId;
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<PrintJobKey> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['webViewId'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: PrintJob.webViewIdPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c1 = key['id'];
    if (c1 is! String) {
      violations.add(
        FieldViolation(
          path: PrintJob.idPointer,
          expected: 'String',
          actual: c1 == null ? 'null' : c1.runtimeType.toString(),
          code: c1 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'PrintJob',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk((webViewId: c0 as String, id: c1 as String));
  }

  List<Field<PrintJob, Object?>> get fields {
    return [
      Field<PrintJob, Object?>(
        'webViewId',
        (entity) => entity.webViewId,
        (entity, value) => entity.copyWith(webViewId: value as String),
      ),
      Field<PrintJob, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<PrintJob, Object?>(
        'name',
        (entity) => entity.name,
        (entity, value) => entity.copyWith(name: value as String),
      ),
      Field<PrintJob, Object?>(
        'state',
        (entity) => entity.state,
        (entity, value) => entity.copyWith(state: value as PrintJobState),
      ),
    ];
  }

  List<ZorphyIndex<PrintJob>> get indexes {
    return const <ZorphyIndex<PrintJob>>[];
  }

  ZorphyPatch<PrintJob> diff(PrintJob previous, PrintJob next) {
    return PrintJobPatch.diff(previous, next);
  }

  PrintJob applyPatch(PrintJob entity, ZorphyPatch<PrintJob> patch) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(PrintJob entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrintJob> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrintJob.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<PrintJob>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return PrintJobPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<PrintJob>>>(
          (value) => BoundaryOk<ZorphyPatch<PrintJob>>(value),
          (error) => BoundaryErr<ZorphyPatch<PrintJob>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(
        _keySegment('webViewId', value.webViewId) + _keySegment('id', value.id),
      ),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Field<PrintJob, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<PrintJob> a,
    ZorphyPatch<PrintJob> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<PrintJob> composePatches(
    ZorphyPatch<PrintJob> base,
    ZorphyPatch<PrintJob> next,
  ) {
    return base.compose(next);
  }
}
