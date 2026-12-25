// dart format width=80
part of 'cancel_print_job_intent.dart';

// ignore_for_file: type=lint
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

/// Typed lenses over [CancelPrintJobIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CancelPrintJobIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CancelPrintJobIntentLenses {
  const CancelPrintJobIntentLenses();

  ZorphyLens<CancelPrintJobIntent, String> get jobId =>
      const ZorphyLens<CancelPrintJobIntent, String>(
        path: CancelPrintJobIntent.jobIdPointer,
        get: _getJobId,
        set: _setJobId,
      );

  static String _getJobId(CancelPrintJobIntent root) => root.jobId;

  static CancelPrintJobIntent _setJobId(
    CancelPrintJobIntent root,
    String value,
  ) => root.copyWith(jobId: value);
}

final class CancelPrintJobIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CancelPrintJobIntent({required this.jobId});

  final String jobId;

  static const ZorphyIntentDescriptor<CancelPrintJobIntent> descriptor =
      _CancelPrintJobIntentDescriptor._();

  static const CancelPrintJobIntentLenses lenses = CancelPrintJobIntentLenses();

  static const String jobIdPointer = '/jobId';

  static ZorphyBoundaryResult<CancelPrintJobIntent> fromWire(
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
      return BoundaryErr<CancelPrintJobIntent>(
        targetType: 'CancelPrintJobIntent',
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
    final Object? tag = rawMap['kind'];
    if (tag != 'cancel_print_job_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'cancel_print_job_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'jobId', 'kind'}.contains(key)) {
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
    final Object? raw_jobId = rawMap['jobId'];
    final String? _jobId = _boundaryAs<String>(raw_jobId, '/jobId', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<CancelPrintJobIntent>(
        targetType: 'CancelPrintJobIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CancelPrintJobIntent>(
      CancelPrintJobIntent(jobId: _jobId!),
    );
  }

  String get intentName => r'CancelPrintJobIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'cancel_print_job_intent',
      'jobId': this.jobId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'jobId': this.jobId});

  CancelPrintJobIntentCopyWith get copyWith =>
      _CancelPrintJobIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is CancelPrintJobIntent && this.jobId == other.jobId;
  }

  @override
  int get hashCode => Object.hashAll([jobId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CancelPrintJobIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CancelPrintJobIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      jobIdPointer => ZorphyLens<CancelPrintJobIntent, Object?>(
        path: jobIdPointer,
        get: (root) => root.jobId,
        set: (root, value) => root.copyWith(jobId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class CancelPrintJobIntentCopyWith {
  CancelPrintJobIntent call({String? jobId});
}

final class _CancelPrintJobIntentCopyWith
    implements CancelPrintJobIntentCopyWith {
  const _CancelPrintJobIntentCopyWith(this._value);

  final CancelPrintJobIntent _value;

  @override
  CancelPrintJobIntent call({Object? jobId}) {
    _value;
    return CancelPrintJobIntent(
      jobId: jobId == null ? _value.jobId : jobId as String,
    );
  }
}

class _CancelPrintJobIntentDescriptor
    implements ZorphyIntentDescriptor<CancelPrintJobIntent> {
  const _CancelPrintJobIntentDescriptor._();

  String get intentName => r'CancelPrintJobIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CancelPrintJobIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CancelPrintJobIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CancelPrintJobIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class CancelPrintJobIntentMockData {
  CancelPrintJobIntentMockData._();

  static CancelPrintJobIntent single({int seed = 0, int depth = 0}) {
    return CancelPrintJobIntent(jobId: 'jobid-${seed}');
  }

  static CancelPrintJobIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CancelPrintJobIntent> list({int count = 10}) {
    return List<CancelPrintJobIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CancelPrintJobIntentWireFixtures {
  CancelPrintJobIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CancelPrintJobIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('jobId'));
    maps.add(Map<String, Object?>.of(base)..['jobId'] = 12345);
    return maps;
  }
}

final class CancelPrintJobIntentWireCodecs {
  CancelPrintJobIntentWireCodecs._();

  static final ZorphyWireCodecTable<CancelPrintJobIntent> table =
      ZorphyWireCodecTable<CancelPrintJobIntent>(
        <ZorphyWireCodecEntry<CancelPrintJobIntent>>[
          ZorphyWireCodecEntry<CancelPrintJobIntent>(
            typeName: 'cancel_print_job_intent',
            matches: (Object? value) => value is CancelPrintJobIntent,
            encode: (CancelPrintJobIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CancelPrintJobIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
