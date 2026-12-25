// dart format width=80
part of 'print_job_state.dart';

// ignore_for_file: type=lint
sealed class PrintJobState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PrintJobState();

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  static ZorphyBoundaryResult<PrintJobState> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'print_job_queued':
          return PrintJobQueued.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PrintJobState>>(
            (value) => BoundaryOk<PrintJobState>(value),
            (error) => BoundaryErr<PrintJobState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'print_job_printing':
          return PrintJobPrinting.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PrintJobState>>(
            (value) => BoundaryOk<PrintJobState>(value),
            (error) => BoundaryErr<PrintJobState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'print_job_completed':
          return PrintJobCompleted.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PrintJobState>>(
            (value) => BoundaryOk<PrintJobState>(value),
            (error) => BoundaryErr<PrintJobState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'print_job_failed':
          return PrintJobFailed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PrintJobState>>(
            (value) => BoundaryOk<PrintJobState>(value),
            (error) => BoundaryErr<PrintJobState>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<PrintJobState>(
      targetType: 'PrintJobState',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: print_job_queued, print_job_printing, print_job_completed, print_job_failed)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<PrintJobState> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobState.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobState].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobState, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      codePointer => ZorphyLens<PrintJobState, Object?>(
        path: codePointer,
        get: (root) => switch (root) {
          PrintJobFailed _node => _node.code,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PrintJobFailed _node => _node.copyWith(code: value as String),
          _ => root,
        },
      ),
      messagePointer => ZorphyLens<PrintJobState, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          PrintJobFailed _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PrintJobFailed _node => _node.copyWith(message: value as String),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class PrintJobQueued extends PrintJobState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PrintJobQueued.fromTrusted();

  const PrintJobQueued();

  PrintJobQueuedCopyWith get copyWith => _PrintJobQueuedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobQueued;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'PrintJobQueued';

  static ZorphyBoundaryResult<PrintJobQueued> fromWire(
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
      return BoundaryErr<PrintJobQueued>(
        targetType: 'PrintJobQueued',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobQueued>(
        targetType: 'PrintJobQueued',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobQueued>(PrintJobQueued.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobQueued',
      );
    }
    final map = <String, Object?>{'kind': 'print_job_queued'};
    return map;
  }

  static ZorphyBoundaryResult<PrintJobQueued> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobQueued.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobQueued].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobQueued, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class PrintJobQueuedCopyWith {
  PrintJobQueued call();
}

final class _PrintJobQueuedCopyWith implements PrintJobQueuedCopyWith {
  const _PrintJobQueuedCopyWith(this._value);

  final PrintJobQueued _value;

  @override
  PrintJobQueued call() {
    _value;
    return PrintJobQueued.fromTrusted();
  }
}

final class PrintJobPrinting extends PrintJobState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PrintJobPrinting.fromTrusted();

  const PrintJobPrinting();

  PrintJobPrintingCopyWith get copyWith => _PrintJobPrintingCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobPrinting;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'PrintJobPrinting';

  static ZorphyBoundaryResult<PrintJobPrinting> fromWire(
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
      return BoundaryErr<PrintJobPrinting>(
        targetType: 'PrintJobPrinting',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobPrinting>(
        targetType: 'PrintJobPrinting',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobPrinting>(PrintJobPrinting.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobPrinting',
      );
    }
    final map = <String, Object?>{'kind': 'print_job_printing'};
    return map;
  }

  static ZorphyBoundaryResult<PrintJobPrinting> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobPrinting.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobPrinting].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobPrinting, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class PrintJobPrintingCopyWith {
  PrintJobPrinting call();
}

final class _PrintJobPrintingCopyWith implements PrintJobPrintingCopyWith {
  const _PrintJobPrintingCopyWith(this._value);

  final PrintJobPrinting _value;

  @override
  PrintJobPrinting call() {
    _value;
    return PrintJobPrinting.fromTrusted();
  }
}

final class PrintJobCompleted extends PrintJobState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PrintJobCompleted.fromTrusted();

  const PrintJobCompleted();

  PrintJobCompletedCopyWith get copyWith => _PrintJobCompletedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobCompleted;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'PrintJobCompleted';

  static ZorphyBoundaryResult<PrintJobCompleted> fromWire(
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
      return BoundaryErr<PrintJobCompleted>(
        targetType: 'PrintJobCompleted',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobCompleted>(
        targetType: 'PrintJobCompleted',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobCompleted>(PrintJobCompleted.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobCompleted',
      );
    }
    final map = <String, Object?>{'kind': 'print_job_completed'};
    return map;
  }

  static ZorphyBoundaryResult<PrintJobCompleted> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobCompleted.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobCompleted].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobCompleted, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class PrintJobCompletedCopyWith {
  PrintJobCompleted call();
}

final class _PrintJobCompletedCopyWith implements PrintJobCompletedCopyWith {
  const _PrintJobCompletedCopyWith(this._value);

  final PrintJobCompleted _value;

  @override
  PrintJobCompleted call() {
    _value;
    return PrintJobCompleted.fromTrusted();
  }
}

final class PrintJobFailed extends PrintJobState
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PrintJobFailed.fromTrusted({required this.code, required this.message});

  final String code;

  final String message;

  static const PrintJobFailedLenses lenses = PrintJobFailedLenses();

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  PrintJobFailedCopyWith get copyWith => _PrintJobFailedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobFailed &&
        this.code == other.code &&
        this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([code, message]);

  @override
  String toString() => 'PrintJobFailed(code: ${code}, message: ${message})';

  static ZorphyBoundaryResult<PrintJobFailed> fromWire(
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
      return BoundaryErr<PrintJobFailed>(
        targetType: 'PrintJobFailed',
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
        if (!<String>{'code', 'message', 'kind'}.contains(key)) {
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
    final Object? raw_code = rawMap['code'];
    final String? _code = _boundaryAs<String>(
      raw_code,
      codePointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobFailed>(
        targetType: 'PrintJobFailed',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobFailed>(
      PrintJobFailed.fromTrusted(code: _code!, message: _message!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobFailed',
      );
    }
    final map = <String, Object?>{'kind': 'print_job_failed'};
    map['code'] = this.code;
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<PrintJobFailed> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobFailed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobFailed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobFailed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      codePointer => ZorphyLens<PrintJobFailed, Object?>(
        path: codePointer,
        get: (root) => root.code,
        set: (root, value) => root.copyWith(code: value as String),
      ),
      messagePointer => ZorphyLens<PrintJobFailed, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobFailedCopyWith {
  PrintJobFailed call({String? code, String? message});
}

final class _PrintJobFailedCopyWith implements PrintJobFailedCopyWith {
  const _PrintJobFailedCopyWith(this._value);

  final PrintJobFailed _value;

  @override
  PrintJobFailed call({Object? code, Object? message}) {
    _value;
    return PrintJobFailed.fromTrusted(
      code: code == null ? _value.code : code as String,
      message: message == null ? _value.message : message as String,
    );
  }
}

class PrintJobStateMockData {
  PrintJobStateMockData._();

  static PrintJobState single({int seed = 0, int depth = 0}) {
    return switch (seed % 4) {
      0 => PrintJobQueuedMockData.single(seed: seed, depth: depth),
      1 => PrintJobPrintingMockData.single(seed: seed, depth: depth),
      2 => PrintJobCompletedMockData.single(seed: seed, depth: depth),
      3 => PrintJobFailedMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static PrintJobState? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobState> list({int count = 10}) {
    return List<PrintJobState>.generate(count, (index) => single(seed: index));
  }
}

class PrintJobQueuedMockData {
  PrintJobQueuedMockData._();

  static PrintJobQueued single({int seed = 0, int depth = 0}) {
    return const PrintJobQueued();
  }

  static PrintJobQueued? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobQueued> list({int count = 10}) {
    return List<PrintJobQueued>.generate(count, (index) => single(seed: index));
  }
}

class PrintJobPrintingMockData {
  PrintJobPrintingMockData._();

  static PrintJobPrinting single({int seed = 0, int depth = 0}) {
    return const PrintJobPrinting();
  }

  static PrintJobPrinting? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobPrinting> list({int count = 10}) {
    return List<PrintJobPrinting>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PrintJobCompletedMockData {
  PrintJobCompletedMockData._();

  static PrintJobCompleted single({int seed = 0, int depth = 0}) {
    return const PrintJobCompleted();
  }

  static PrintJobCompleted? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobCompleted> list({int count = 10}) {
    return List<PrintJobCompleted>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PrintJobFailedMockData {
  PrintJobFailedMockData._();

  static PrintJobFailed single({int seed = 0, int depth = 0}) {
    return PrintJobFailed.fromTrusted(
      code: 'code-${seed}',
      message: 'message-${seed}',
    );
  }

  static PrintJobFailed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobFailed> list({int count = 10}) {
    return List<PrintJobFailed>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PrintJobFailed] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobFailed.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobFailedLenses {
  const PrintJobFailedLenses();

  ZorphyLens<PrintJobFailed, String> get code =>
      const ZorphyLens<PrintJobFailed, String>(
        path: PrintJobFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static String _getCode(PrintJobFailed root) => root.code;

  static PrintJobFailed _setCode(PrintJobFailed root, String value) =>
      root.copyWith(code: value);

  ZorphyLens<PrintJobFailed, String> get message =>
      const ZorphyLens<PrintJobFailed, String>(
        path: PrintJobFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(PrintJobFailed root) => root.message;

  static PrintJobFailed _setMessage(PrintJobFailed root, String value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [PrintJobFailed] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobFailedFields.all`.
abstract final class PrintJobFailedFields {
  static const ZorphyField<PrintJobFailed, String> code =
      ZorphyField<PrintJobFailed, String>(
        name: 'code',
        jsonKey: 'code',
        pointer: PrintJobFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static const ZorphyField<PrintJobFailed, String> message =
      ZorphyField<PrintJobFailed, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: PrintJobFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<PrintJobFailed, Object?>> all =
      List.unmodifiable([code.asObject, message.asObject]);

  static String _getCode(PrintJobFailed root) => root.code;

  static PrintJobFailed _setCode(PrintJobFailed root, String value) =>
      root.copyWith(code: value);

  static String _getMessage(PrintJobFailed root) => root.message;

  static PrintJobFailed _setMessage(PrintJobFailed root, String value) =>
      root.copyWith(message: value);
}

extension PrintJobStateWhenE on PrintJobState {
  T when<T>({
    required T Function(PrintJobQueued) printJobQueued,
    required T Function(PrintJobPrinting) printJobPrinting,
    required T Function(PrintJobCompleted) printJobCompleted,
    required T Function(PrintJobFailed) printJobFailed,
  }) {
    return switch (this) {
      PrintJobQueued value => printJobQueued(value),
      PrintJobPrinting value => printJobPrinting(value),
      PrintJobCompleted value => printJobCompleted(value),
      PrintJobFailed value => printJobFailed(value),
    };
  }

  T maybeWhen<T>({
    T Function(PrintJobQueued)? printJobQueued,
    T Function(PrintJobPrinting)? printJobPrinting,
    T Function(PrintJobCompleted)? printJobCompleted,
    T Function(PrintJobFailed)? printJobFailed,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is PrintJobQueued) {
      final callback = printJobQueued;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PrintJobPrinting) {
      final callback = printJobPrinting;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PrintJobCompleted) {
      final callback = printJobCompleted;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PrintJobFailed) {
      final callback = printJobFailed;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension PrintJobQueuedMorphing on PrintJobQueued {
  PrintJobPrinting changeToPrintJobPrinting() {
    return PrintJobPrinting.fromTrusted();
  }

  PrintJobCompleted changeToPrintJobCompleted() {
    return PrintJobCompleted.fromTrusted();
  }

  PrintJobFailed changeToPrintJobFailed({
    required String code,
    required String message,
  }) {
    return PrintJobFailed.fromTrusted(code: code, message: message);
  }
}

extension PrintJobPrintingMorphing on PrintJobPrinting {
  PrintJobQueued changeToPrintJobQueued() {
    return PrintJobQueued.fromTrusted();
  }

  PrintJobCompleted changeToPrintJobCompleted() {
    return PrintJobCompleted.fromTrusted();
  }

  PrintJobFailed changeToPrintJobFailed({
    required String code,
    required String message,
  }) {
    return PrintJobFailed.fromTrusted(code: code, message: message);
  }
}

extension PrintJobCompletedMorphing on PrintJobCompleted {
  PrintJobQueued changeToPrintJobQueued() {
    return PrintJobQueued.fromTrusted();
  }

  PrintJobPrinting changeToPrintJobPrinting() {
    return PrintJobPrinting.fromTrusted();
  }

  PrintJobFailed changeToPrintJobFailed({
    required String code,
    required String message,
  }) {
    return PrintJobFailed.fromTrusted(code: code, message: message);
  }
}

extension PrintJobFailedMorphing on PrintJobFailed {
  PrintJobQueued changeToPrintJobQueued() {
    return PrintJobQueued.fromTrusted();
  }

  PrintJobPrinting changeToPrintJobPrinting() {
    return PrintJobPrinting.fromTrusted();
  }

  PrintJobCompleted changeToPrintJobCompleted() {
    return PrintJobCompleted.fromTrusted();
  }
}

final class PrintJobStateWireCodecs {
  PrintJobStateWireCodecs._();

  static final ZorphyWireCodecTable<PrintJobState> table =
      ZorphyWireCodecTable<PrintJobState>(<ZorphyWireCodecEntry<PrintJobState>>[
        ZorphyWireCodecEntry<PrintJobState>(
          typeName: 'print_job_queued',
          matches: (Object? value) => value is PrintJobQueued,
          encode: (PrintJobState value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PrintJobQueued.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<PrintJobState>(
          typeName: 'print_job_printing',
          matches: (Object? value) => value is PrintJobPrinting,
          encode: (PrintJobState value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PrintJobPrinting.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<PrintJobState>(
          typeName: 'print_job_completed',
          matches: (Object? value) => value is PrintJobCompleted,
          encode: (PrintJobState value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PrintJobCompleted.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<PrintJobState>(
          typeName: 'print_job_failed',
          matches: (Object? value) => value is PrintJobFailed,
          encode: (PrintJobState value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PrintJobFailed.fromWire(wire).valueOrNull,
        ),
      ]);
}
