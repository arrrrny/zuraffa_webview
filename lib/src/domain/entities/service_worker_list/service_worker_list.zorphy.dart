// dart format width=80
part of 'service_worker_list.dart';

// ignore_for_file: type=lint
final class ServiceWorkerList
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  ServiceWorkerList.fromTrusted({required List<ServiceWorkerInfo> workers})
    : workers = List<ServiceWorkerInfo>.unmodifiable(workers);

  final List<ServiceWorkerInfo> workers;

  static const ServiceWorkerListLenses lenses = ServiceWorkerListLenses();

  static const ZorphyValueDescriptor<ServiceWorkerList> descriptor =
      _ServiceWorkerListDescriptor._();

  static const String workersPointer = '/workers';

  ServiceWorkerListCopyWith get copyWith => _ServiceWorkerListCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServiceWorkerList &&
        ZorphyCollections.equals(this.workers, other.workers);
  }

  @override
  int get hashCode => Object.hashAll([ZorphyCollections.hash(workers)]);

  @override
  String toString() => 'ServiceWorkerList(workers: ${workers})';

  static ZorphyBoundaryResult<ServiceWorkerList> fromWire(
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
      return BoundaryErr<ServiceWorkerList>(
        targetType: 'ServiceWorkerList',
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
        if (!<String>{'workers'}.contains(key)) {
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
    final Object? raw_workers = rawMap['workers'];
    List<ServiceWorkerInfo>? _workers;
    final list_workers = _boundaryList(raw_workers, workersPointer, violations);
    if (list_workers != null) {
      final decoded_workers = <ServiceWorkerInfo>[];
      for (var i = 0; i < list_workers.length; i++) {
        final path_workers = workersPointer + '[$i]';
        final element_workers = _boundaryObject(
          list_workers[i],
          path_workers,
          violations,
        );
        if (element_workers != null) {
          ServiceWorkerInfo.fromWire(
            element_workers,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_workers.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_workers),
            ),
          );
        }
      }
      _workers = decoded_workers;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ServiceWorkerList>(
        targetType: 'ServiceWorkerList',
        violations: violations,
      );
    }
    return BoundaryOk<ServiceWorkerList>(
      ServiceWorkerList.fromTrusted(workers: _workers!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ServiceWorkerList',
      );
    }
    final map = <String, Object?>{};
    map['workers'] = this.workers
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    return map;
  }

  static ZorphyBoundaryResult<ServiceWorkerList> fromJson(
    Map<String, dynamic> json,
  ) {
    return ServiceWorkerList.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ServiceWorkerList].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ServiceWorkerList, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      workersPointer => ZorphyLens<ServiceWorkerList, Object?>(
        path: workersPointer,
        get: (root) => root.workers,
        set: (root, value) =>
            root.copyWith(workers: value as List<ServiceWorkerInfo>),
      ),
      _ => null,
    };
  }
}

abstract interface class ServiceWorkerListCopyWith {
  ServiceWorkerList call({List<ServiceWorkerInfo>? workers});
}

final class _ServiceWorkerListCopyWith implements ServiceWorkerListCopyWith {
  const _ServiceWorkerListCopyWith(this._value);

  final ServiceWorkerList _value;

  @override
  ServiceWorkerList call({Object? workers}) {
    _value;
    return ServiceWorkerList.fromTrusted(
      workers: workers == null
          ? _value.workers
          : workers as List<ServiceWorkerInfo>,
    );
  }
}

class ServiceWorkerListMockData {
  ServiceWorkerListMockData._();

  static ServiceWorkerList single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'ServiceWorkerListMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return ServiceWorkerList.fromTrusted(
      workers: [
        ?ServiceWorkerInfoMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
    );
  }

  static ServiceWorkerList? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ServiceWorkerList> list({int count = 10}) {
    return List<ServiceWorkerList>.generate(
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

/// Typed lenses over [ServiceWorkerList] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ServiceWorkerList.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ServiceWorkerListLenses {
  const ServiceWorkerListLenses();

  ZorphyLens<ServiceWorkerList, List<ServiceWorkerInfo>> get workers =>
      const ZorphyLens<ServiceWorkerList, List<ServiceWorkerInfo>>(
        path: ServiceWorkerList.workersPointer,
        get: _getWorkers,
        set: _setWorkers,
      );

  static List<ServiceWorkerInfo> _getWorkers(ServiceWorkerList root) =>
      root.workers;

  static ServiceWorkerList _setWorkers(
    ServiceWorkerList root,
    List<ServiceWorkerInfo> value,
  ) => root.copyWith(workers: value);
}

/// Typed field descriptors over [ServiceWorkerList] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ServiceWorkerListFields.all`.
abstract final class ServiceWorkerListFields {
  static const ZorphyField<ServiceWorkerList, List<ServiceWorkerInfo>> workers =
      ZorphyField<ServiceWorkerList, List<ServiceWorkerInfo>>(
        name: 'workers',
        jsonKey: 'workers',
        pointer: ServiceWorkerList.workersPointer,
        get: _getWorkers,
        set: _setWorkers,
      );

  static final List<ZorphyField<ServiceWorkerList, Object?>> all =
      List.unmodifiable([workers.asObject]);

  static List<ServiceWorkerInfo> _getWorkers(ServiceWorkerList root) =>
      root.workers;

  static ServiceWorkerList _setWorkers(
    ServiceWorkerList root,
    List<ServiceWorkerInfo> value,
  ) => root.copyWith(workers: value);
}

/// The reflection-free value descriptor for [ServiceWorkerList] (arrrrny/zorphy#1167).
final class _ServiceWorkerListDescriptor
    implements ZorphyValueDescriptor<ServiceWorkerList> {
  const _ServiceWorkerListDescriptor._();

  String get typeName {
    return 'ServiceWorkerList';
  }

  List<Field<ServiceWorkerList, Object?>> get fields {
    return [
      Field<ServiceWorkerList, Object?>(
        'workers',
        (entity) => entity.workers,
        (entity, value) =>
            entity.copyWith(workers: value as List<ServiceWorkerInfo>),
      ),
    ];
  }

  Map<String, Object?> toWire(ServiceWorkerList entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ServiceWorkerList> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ServiceWorkerList.fromWire(raw, mode: mode);
  }

  Field<ServiceWorkerList, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
