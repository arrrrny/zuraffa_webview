// dart format width=80
part of 'clear_proxy_intent.dart';

// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

final class ClearProxyIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ClearProxyIntent();

  static const ZorphyIntentDescriptor<ClearProxyIntent> descriptor =
      _ClearProxyIntentDescriptor._();

  static ZorphyBoundaryResult<ClearProxyIntent> fromWire(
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
      return BoundaryErr<ClearProxyIntent>(
        targetType: 'ClearProxyIntent',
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
    if (tag != 'clear_proxy_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'clear_proxy_intent',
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
      return BoundaryErr<ClearProxyIntent>(
        targetType: 'ClearProxyIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ClearProxyIntent>(ClearProxyIntent());
  }

  String get intentName => r'ClearProxyIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'clear_proxy_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});

  ClearProxyIntentCopyWith get copyWith => _ClearProxyIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ClearProxyIntent;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClearProxyIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClearProxyIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ClearProxyIntentCopyWith {
  ClearProxyIntent call();
}

final class _ClearProxyIntentCopyWith implements ClearProxyIntentCopyWith {
  const _ClearProxyIntentCopyWith(this._value);

  final ClearProxyIntent _value;

  @override
  ClearProxyIntent call() {
    _value;
    return ClearProxyIntent();
  }
}

class _ClearProxyIntentDescriptor
    implements ZorphyIntentDescriptor<ClearProxyIntent> {
  const _ClearProxyIntentDescriptor._();

  String get intentName => r'ClearProxyIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ClearProxyIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ClearProxyIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ClearProxyIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ClearProxyIntentMockData {
  ClearProxyIntentMockData._();

  static ClearProxyIntent single({int seed = 0, int depth = 0}) {
    return ClearProxyIntent();
  }

  static ClearProxyIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClearProxyIntent> list({int count = 10}) {
    return List<ClearProxyIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClearProxyIntentWireFixtures {
  ClearProxyIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ClearProxyIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}
