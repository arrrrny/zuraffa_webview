// dart format width=80
part of 'script_injection_time.dart';

// ignore_for_file: type=lint
sealed class ScriptInjectionTime
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ScriptInjectionTime();

  static ZorphyBoundaryResult<ScriptInjectionTime> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'document_start':
          return DocumentStart.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<ScriptInjectionTime>>(
            (value) => BoundaryOk<ScriptInjectionTime>(value),
            (error) => BoundaryErr<ScriptInjectionTime>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'document_end':
          return DocumentEnd.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<ScriptInjectionTime>>(
            (value) => BoundaryOk<ScriptInjectionTime>(value),
            (error) => BoundaryErr<ScriptInjectionTime>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<ScriptInjectionTime>(
      targetType: 'ScriptInjectionTime',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: document_start, document_end)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<ScriptInjectionTime> fromJson(
    Map<String, dynamic> json,
  ) {
    return ScriptInjectionTime.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ScriptInjectionTime].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ScriptInjectionTime, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class DocumentStart extends ScriptInjectionTime
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const DocumentStart.fromTrusted();

  const DocumentStart();

  DocumentStartCopyWith get copyWith => _DocumentStartCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DocumentStart;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'DocumentStart';

  static ZorphyBoundaryResult<DocumentStart> fromWire(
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
      return BoundaryErr<DocumentStart>(
        targetType: 'DocumentStart',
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
      return BoundaryErr<DocumentStart>(
        targetType: 'DocumentStart',
        violations: violations,
      );
    }
    return BoundaryOk<DocumentStart>(DocumentStart.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DocumentStart',
      );
    }
    final map = <String, Object?>{'kind': 'document_start'};
    return map;
  }

  static ZorphyBoundaryResult<DocumentStart> fromJson(
    Map<String, dynamic> json,
  ) {
    return DocumentStart.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DocumentStart].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DocumentStart, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class DocumentStartCopyWith {
  DocumentStart call();
}

final class _DocumentStartCopyWith implements DocumentStartCopyWith {
  const _DocumentStartCopyWith(this._value);

  final DocumentStart _value;

  @override
  DocumentStart call() {
    _value;
    return DocumentStart.fromTrusted();
  }
}

final class DocumentEnd extends ScriptInjectionTime
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const DocumentEnd.fromTrusted();

  const DocumentEnd();

  DocumentEndCopyWith get copyWith => _DocumentEndCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DocumentEnd;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'DocumentEnd';

  static ZorphyBoundaryResult<DocumentEnd> fromWire(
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
      return BoundaryErr<DocumentEnd>(
        targetType: 'DocumentEnd',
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
      return BoundaryErr<DocumentEnd>(
        targetType: 'DocumentEnd',
        violations: violations,
      );
    }
    return BoundaryOk<DocumentEnd>(DocumentEnd.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DocumentEnd',
      );
    }
    final map = <String, Object?>{'kind': 'document_end'};
    return map;
  }

  static ZorphyBoundaryResult<DocumentEnd> fromJson(Map<String, dynamic> json) {
    return DocumentEnd.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DocumentEnd].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DocumentEnd, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class DocumentEndCopyWith {
  DocumentEnd call();
}

final class _DocumentEndCopyWith implements DocumentEndCopyWith {
  const _DocumentEndCopyWith(this._value);

  final DocumentEnd _value;

  @override
  DocumentEnd call() {
    _value;
    return DocumentEnd.fromTrusted();
  }
}

class ScriptInjectionTimeMockData {
  ScriptInjectionTimeMockData._();

  static ScriptInjectionTime single({int seed = 0, int depth = 0}) {
    return switch (seed % 2) {
      0 => DocumentStartMockData.single(seed: seed, depth: depth),
      1 => DocumentEndMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static ScriptInjectionTime? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ScriptInjectionTime> list({int count = 10}) {
    return List<ScriptInjectionTime>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DocumentStartMockData {
  DocumentStartMockData._();

  static DocumentStart single({int seed = 0, int depth = 0}) {
    return const DocumentStart();
  }

  static DocumentStart? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DocumentStart> list({int count = 10}) {
    return List<DocumentStart>.generate(count, (index) => single(seed: index));
  }
}

class DocumentEndMockData {
  DocumentEndMockData._();

  static DocumentEnd single({int seed = 0, int depth = 0}) {
    return const DocumentEnd();
  }

  static DocumentEnd? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DocumentEnd> list({int count = 10}) {
    return List<DocumentEnd>.generate(count, (index) => single(seed: index));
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

extension ScriptInjectionTimeWhenE on ScriptInjectionTime {
  T when<T>({
    required T Function(DocumentStart) documentStart,
    required T Function(DocumentEnd) documentEnd,
  }) {
    return switch (this) {
      DocumentStart value => documentStart(value),
      DocumentEnd value => documentEnd(value),
    };
  }

  T maybeWhen<T>({
    T Function(DocumentStart)? documentStart,
    T Function(DocumentEnd)? documentEnd,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is DocumentStart) {
      final callback = documentStart;
      return callback == null ? orElse() : callback(self);
    }
    if (self is DocumentEnd) {
      final callback = documentEnd;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension DocumentStartMorphing on DocumentStart {
  DocumentEnd changeToDocumentEnd() {
    return DocumentEnd.fromTrusted();
  }
}

extension DocumentEndMorphing on DocumentEnd {
  DocumentStart changeToDocumentStart() {
    return DocumentStart.fromTrusted();
  }
}

final class ScriptInjectionTimeWireCodecs {
  ScriptInjectionTimeWireCodecs._();

  static final ZorphyWireCodecTable<ScriptInjectionTime> table =
      ZorphyWireCodecTable<ScriptInjectionTime>(
        <ZorphyWireCodecEntry<ScriptInjectionTime>>[
          ZorphyWireCodecEntry<ScriptInjectionTime>(
            typeName: 'document_start',
            matches: (Object? value) => value is DocumentStart,
            encode: (ScriptInjectionTime value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                DocumentStart.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<ScriptInjectionTime>(
            typeName: 'document_end',
            matches: (Object? value) => value is DocumentEnd,
            encode: (ScriptInjectionTime value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                DocumentEnd.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
