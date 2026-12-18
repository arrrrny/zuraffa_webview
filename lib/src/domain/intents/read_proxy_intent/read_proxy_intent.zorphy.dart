// dart format width=80
part of 'read_proxy_intent.dart';

// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

final class ReadProxyIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadProxyIntent();

  static const ZorphyIntentDescriptor<ReadProxyIntent> descriptor =
      _ReadProxyIntentDescriptor._();

  static ZorphyBoundaryResult<ReadProxyIntent> fromWire(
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
      return BoundaryErr<ReadProxyIntent>(
        targetType: 'ReadProxyIntent',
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
    if (tag != 'read_proxy_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_proxy_intent',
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
      return BoundaryErr<ReadProxyIntent>(
        targetType: 'ReadProxyIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadProxyIntent>(ReadProxyIntent());
  }

  String get intentName => r'ReadProxyIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'read_proxy_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});

  ReadProxyIntentCopyWith get copyWith => _ReadProxyIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadProxyIntent;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadProxyIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadProxyIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ReadProxyIntentCopyWith {
  ReadProxyIntent call();
}

final class _ReadProxyIntentCopyWith implements ReadProxyIntentCopyWith {
  const _ReadProxyIntentCopyWith(this._value);

  final ReadProxyIntent _value;

  @override
  ReadProxyIntent call() {
    _value;
    return ReadProxyIntent();
  }
}

class _ReadProxyIntentDescriptor
    implements ZorphyIntentDescriptor<ReadProxyIntent> {
  const _ReadProxyIntentDescriptor._();

  String get intentName => r'ReadProxyIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadProxyIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadProxyIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadProxyIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadProxyIntentMockData {
  ReadProxyIntentMockData._();

  static ReadProxyIntent single({int seed = 0, int depth = 0}) {
    return ReadProxyIntent();
  }

  static ReadProxyIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadProxyIntent> list({int count = 10}) {
    return List<ReadProxyIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadProxyIntentWireFixtures {
  ReadProxyIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadProxyIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}
