// dart format width=80
part of 'list_service_workers_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

class ListServiceWorkersIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ListServiceWorkersIntent();

  static const ZorphyIntentDescriptor<ListServiceWorkersIntent> descriptor =
      _ListServiceWorkersIntentDescriptor._();

  static ZorphyBoundaryResult<ListServiceWorkersIntent> fromWire(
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
      return BoundaryErr<ListServiceWorkersIntent>(
        targetType: 'ListServiceWorkersIntent',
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
      return BoundaryErr<ListServiceWorkersIntent>(
        targetType: 'ListServiceWorkersIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ListServiceWorkersIntent>(ListServiceWorkersIntent());
  }

  String get intentName => r'ListServiceWorkersIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'list_service_workers_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});
}

class _ListServiceWorkersIntentDescriptor
    implements ZorphyIntentDescriptor<ListServiceWorkersIntent> {
  const _ListServiceWorkersIntentDescriptor._();

  String get intentName => r'ListServiceWorkersIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ListServiceWorkersIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ListServiceWorkersIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ListServiceWorkersIntent.fromWire(raw);
  }
}

class ListServiceWorkersIntentMockData {
  ListServiceWorkersIntentMockData._();

  static ListServiceWorkersIntent single({int seed = 0, int depth = 0}) {
    return ListServiceWorkersIntent();
  }

  static ListServiceWorkersIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ListServiceWorkersIntent> list({int count = 10}) {
    return List<ListServiceWorkersIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ListServiceWorkersIntentWireFixtures {
  ListServiceWorkersIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ListServiceWorkersIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}
