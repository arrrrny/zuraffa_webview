// dart format width=80
part of 'print_job_list.dart';

// ignore_for_file: type=lint
final class PrintJobList
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  PrintJobList.fromTrusted({required List<PrintJobInfo> jobs})
    : jobs = List<PrintJobInfo>.unmodifiable(jobs);

  final List<PrintJobInfo> jobs;

  static const PrintJobListLenses lenses = PrintJobListLenses();

  static const ZorphyValueDescriptor<PrintJobList> descriptor =
      _PrintJobListDescriptor._();

  static const String jobsPointer = '/jobs';

  PrintJobListCopyWith get copyWith => _PrintJobListCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobList &&
        ZorphyCollections.equals(this.jobs, other.jobs);
  }

  @override
  int get hashCode => Object.hashAll([ZorphyCollections.hash(jobs)]);

  @override
  String toString() => 'PrintJobList(jobs: ${jobs})';

  static ZorphyBoundaryResult<PrintJobList> fromWire(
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
      return BoundaryErr<PrintJobList>(
        targetType: 'PrintJobList',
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
        if (!<String>{'jobs'}.contains(key)) {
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
    final Object? raw_jobs = rawMap['jobs'];
    List<PrintJobInfo>? _jobs;
    final list_jobs = _boundaryList(raw_jobs, jobsPointer, violations);
    if (list_jobs != null) {
      final decoded_jobs = <PrintJobInfo>[];
      for (var i = 0; i < list_jobs.length; i++) {
        final path_jobs = jobsPointer + '[$i]';
        final element_jobs = _boundaryObject(
          list_jobs[i],
          path_jobs,
          violations,
        );
        if (element_jobs != null) {
          PrintJobInfo.fromWire(
            element_jobs,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_jobs.add(value),
            (error) =>
                violations.addAll(_boundaryPrefix(error.violations, path_jobs)),
          );
        }
      }
      _jobs = decoded_jobs;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobList>(
        targetType: 'PrintJobList',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobList>(PrintJobList.fromTrusted(jobs: _jobs!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobList',
      );
    }
    final map = <String, Object?>{};
    map['jobs'] = this.jobs
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    return map;
  }

  static ZorphyBoundaryResult<PrintJobList> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobList.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobList].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobList, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      jobsPointer => ZorphyLens<PrintJobList, Object?>(
        path: jobsPointer,
        get: (root) => root.jobs,
        set: (root, value) => root.copyWith(jobs: value as List<PrintJobInfo>),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobListCopyWith {
  PrintJobList call({List<PrintJobInfo>? jobs});
}

final class _PrintJobListCopyWith implements PrintJobListCopyWith {
  const _PrintJobListCopyWith(this._value);

  final PrintJobList _value;

  @override
  PrintJobList call({Object? jobs}) {
    _value;
    return PrintJobList.fromTrusted(
      jobs: jobs == null ? _value.jobs : jobs as List<PrintJobInfo>,
    );
  }
}

class PrintJobListMockData {
  PrintJobListMockData._();

  static PrintJobList single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'PrintJobListMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return PrintJobList.fromTrusted(
      jobs: [?PrintJobInfoMockData.maybeSingle(seed: seed, depth: depth + 1)],
    );
  }

  static PrintJobList? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobList> list({int count = 10}) {
    return List<PrintJobList>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PrintJobList] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobList.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobListLenses {
  const PrintJobListLenses();

  ZorphyLens<PrintJobList, List<PrintJobInfo>> get jobs =>
      const ZorphyLens<PrintJobList, List<PrintJobInfo>>(
        path: PrintJobList.jobsPointer,
        get: _getJobs,
        set: _setJobs,
      );

  static List<PrintJobInfo> _getJobs(PrintJobList root) => root.jobs;

  static PrintJobList _setJobs(PrintJobList root, List<PrintJobInfo> value) =>
      root.copyWith(jobs: value);
}

/// Typed field descriptors over [PrintJobList] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobListFields.all`.
abstract final class PrintJobListFields {
  static const ZorphyField<PrintJobList, List<PrintJobInfo>> jobs =
      ZorphyField<PrintJobList, List<PrintJobInfo>>(
        name: 'jobs',
        jsonKey: 'jobs',
        pointer: PrintJobList.jobsPointer,
        get: _getJobs,
        set: _setJobs,
      );

  static final List<ZorphyField<PrintJobList, Object?>> all = List.unmodifiable(
    [jobs.asObject],
  );

  static List<PrintJobInfo> _getJobs(PrintJobList root) => root.jobs;

  static PrintJobList _setJobs(PrintJobList root, List<PrintJobInfo> value) =>
      root.copyWith(jobs: value);
}

/// The reflection-free value descriptor for [PrintJobList] (arrrrny/zorphy#1167).
final class _PrintJobListDescriptor
    implements ZorphyValueDescriptor<PrintJobList> {
  const _PrintJobListDescriptor._();

  String get typeName {
    return 'PrintJobList';
  }

  List<Field<PrintJobList, Object?>> get fields {
    return [
      Field<PrintJobList, Object?>(
        'jobs',
        (entity) => entity.jobs,
        (entity, value) => entity.copyWith(jobs: value as List<PrintJobInfo>),
      ),
    ];
  }

  Map<String, Object?> toWire(PrintJobList entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrintJobList> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrintJobList.fromWire(raw, mode: mode);
  }

  Field<PrintJobList, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
