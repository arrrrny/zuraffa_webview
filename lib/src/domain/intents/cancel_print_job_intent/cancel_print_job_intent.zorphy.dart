// dart format width=80
part of 'cancel_print_job_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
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

class CancelPrintJobIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CancelPrintJobIntent({required this.jobId, this.requestNonce});

  final String jobId;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<CancelPrintJobIntent> descriptor =
      _CancelPrintJobIntentDescriptor._();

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
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'jobId', 'requestNonce', 'kind'}.contains(key)) {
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
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CancelPrintJobIntent>(
        targetType: 'CancelPrintJobIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CancelPrintJobIntent>(
      CancelPrintJobIntent(jobId: _jobId!, requestNonce: _requestNonce),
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'jobId': this.jobId,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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

class CancelPrintJobIntentMockData {
  CancelPrintJobIntentMockData._();

  static CancelPrintJobIntent single({int seed = 0, int depth = 0}) {
    return CancelPrintJobIntent(
      jobId: 'jobid-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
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
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
