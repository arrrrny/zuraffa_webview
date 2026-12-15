// dart format width=80
part of 'stop_tracing_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

class StopTracingIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StopTracingIntent();

  static const ZorphyIntentDescriptor<StopTracingIntent> descriptor =
      _StopTracingIntentDescriptor._();

  static ZorphyBoundaryResult<StopTracingIntent> fromWire(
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
      return BoundaryErr<StopTracingIntent>(
        targetType: 'StopTracingIntent',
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
      return BoundaryErr<StopTracingIntent>(
        targetType: 'StopTracingIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StopTracingIntent>(StopTracingIntent());
  }

  String get intentName => r'StopTracingIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'stop_tracing_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});
}

class _StopTracingIntentDescriptor
    implements ZorphyIntentDescriptor<StopTracingIntent> {
  const _StopTracingIntentDescriptor._();

  String get intentName => r'StopTracingIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StopTracingIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StopTracingIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StopTracingIntent.fromWire(raw);
  }
}

class StopTracingIntentMockData {
  StopTracingIntentMockData._();

  static StopTracingIntent single({int seed = 0, int depth = 0}) {
    return StopTracingIntent();
  }

  static StopTracingIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StopTracingIntent> list({int count = 10}) {
    return List<StopTracingIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StopTracingIntentWireFixtures {
  StopTracingIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StopTracingIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}
