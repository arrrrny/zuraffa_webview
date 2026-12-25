// dart format width=80
part of 'start_tracing_intent.dart';

// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

final class StartTracingIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartTracingIntent();

  static const ZorphyIntentDescriptor<StartTracingIntent> descriptor =
      _StartTracingIntentDescriptor._();

  static ZorphyBoundaryResult<StartTracingIntent> fromWire(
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
      return BoundaryErr<StartTracingIntent>(
        targetType: 'StartTracingIntent',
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
    if (tag != 'start_tracing_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'start_tracing_intent',
          actual: _boundaryDescribe(tag),
        ),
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
      return BoundaryErr<StartTracingIntent>(
        targetType: 'StartTracingIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartTracingIntent>(StartTracingIntent());
  }

  String get intentName => r'StartTracingIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'start_tracing_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});

  StartTracingIntentCopyWith get copyWith => _StartTracingIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StartTracingIntent;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StartTracingIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StartTracingIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class StartTracingIntentCopyWith {
  StartTracingIntent call();
}

final class _StartTracingIntentCopyWith implements StartTracingIntentCopyWith {
  const _StartTracingIntentCopyWith(this._value);

  final StartTracingIntent _value;

  @override
  StartTracingIntent call() {
    _value;
    return StartTracingIntent();
  }
}

class _StartTracingIntentDescriptor
    implements ZorphyIntentDescriptor<StartTracingIntent> {
  const _StartTracingIntentDescriptor._();

  String get intentName => r'StartTracingIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartTracingIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartTracingIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartTracingIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StartTracingIntentMockData {
  StartTracingIntentMockData._();

  static StartTracingIntent single({int seed = 0, int depth = 0}) {
    return StartTracingIntent();
  }

  static StartTracingIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartTracingIntent> list({int count = 10}) {
    return List<StartTracingIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartTracingIntentWireFixtures {
  StartTracingIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartTracingIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}

final class StartTracingIntentWireCodecs {
  StartTracingIntentWireCodecs._();

  static final ZorphyWireCodecTable<StartTracingIntent> table =
      ZorphyWireCodecTable<StartTracingIntent>(
        <ZorphyWireCodecEntry<StartTracingIntent>>[
          ZorphyWireCodecEntry<StartTracingIntent>(
            typeName: 'start_tracing_intent',
            matches: (Object? value) => value is StartTracingIntent,
            encode: (StartTracingIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StartTracingIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
