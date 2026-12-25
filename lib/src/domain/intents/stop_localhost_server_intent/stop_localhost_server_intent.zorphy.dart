// dart format width=80
part of 'stop_localhost_server_intent.dart';

// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

final class StopLocalhostServerIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StopLocalhostServerIntent();

  static const ZorphyIntentDescriptor<StopLocalhostServerIntent> descriptor =
      _StopLocalhostServerIntentDescriptor._();

  static ZorphyBoundaryResult<StopLocalhostServerIntent> fromWire(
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
      return BoundaryErr<StopLocalhostServerIntent>(
        targetType: 'StopLocalhostServerIntent',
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
    if (tag != 'stop_localhost_server_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'stop_localhost_server_intent',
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
      return BoundaryErr<StopLocalhostServerIntent>(
        targetType: 'StopLocalhostServerIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StopLocalhostServerIntent>(StopLocalhostServerIntent());
  }

  String get intentName => r'StopLocalhostServerIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'stop_localhost_server_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});

  StopLocalhostServerIntentCopyWith get copyWith =>
      _StopLocalhostServerIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StopLocalhostServerIntent;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StopLocalhostServerIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StopLocalhostServerIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class StopLocalhostServerIntentCopyWith {
  StopLocalhostServerIntent call();
}

final class _StopLocalhostServerIntentCopyWith
    implements StopLocalhostServerIntentCopyWith {
  const _StopLocalhostServerIntentCopyWith(this._value);

  final StopLocalhostServerIntent _value;

  @override
  StopLocalhostServerIntent call() {
    _value;
    return StopLocalhostServerIntent();
  }
}

class _StopLocalhostServerIntentDescriptor
    implements ZorphyIntentDescriptor<StopLocalhostServerIntent> {
  const _StopLocalhostServerIntentDescriptor._();

  String get intentName => r'StopLocalhostServerIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StopLocalhostServerIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StopLocalhostServerIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StopLocalhostServerIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StopLocalhostServerIntentMockData {
  StopLocalhostServerIntentMockData._();

  static StopLocalhostServerIntent single({int seed = 0, int depth = 0}) {
    return StopLocalhostServerIntent();
  }

  static StopLocalhostServerIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StopLocalhostServerIntent> list({int count = 10}) {
    return List<StopLocalhostServerIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StopLocalhostServerIntentWireFixtures {
  StopLocalhostServerIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StopLocalhostServerIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}

final class StopLocalhostServerIntentWireCodecs {
  StopLocalhostServerIntentWireCodecs._();

  static final ZorphyWireCodecTable<StopLocalhostServerIntent> table =
      ZorphyWireCodecTable<StopLocalhostServerIntent>(
        <ZorphyWireCodecEntry<StopLocalhostServerIntent>>[
          ZorphyWireCodecEntry<StopLocalhostServerIntent>(
            typeName: 'stop_localhost_server_intent',
            matches: (Object? value) => value is StopLocalhostServerIntent,
            encode: (StopLocalhostServerIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StopLocalhostServerIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
