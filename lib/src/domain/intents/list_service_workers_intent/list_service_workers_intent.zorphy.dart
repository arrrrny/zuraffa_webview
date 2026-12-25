// dart format width=80
part of 'list_service_workers_intent.dart';

// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

final class ListServiceWorkersIntent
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
    final Object? tag = rawMap['kind'];
    if (tag != 'list_service_workers_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'list_service_workers_intent',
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
      return BoundaryErr<ListServiceWorkersIntent>(
        targetType: 'ListServiceWorkersIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ListServiceWorkersIntent>(ListServiceWorkersIntent());
  }

  String get intentName => r'ListServiceWorkersIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{'kind': 'list_service_workers_intent'};
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {});

  ListServiceWorkersIntentCopyWith get copyWith =>
      _ListServiceWorkersIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ListServiceWorkersIntent;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ListServiceWorkersIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ListServiceWorkersIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ListServiceWorkersIntentCopyWith {
  ListServiceWorkersIntent call();
}

final class _ListServiceWorkersIntentCopyWith
    implements ListServiceWorkersIntentCopyWith {
  const _ListServiceWorkersIntentCopyWith(this._value);

  final ListServiceWorkersIntent _value;

  @override
  ListServiceWorkersIntent call() {
    _value;
    return ListServiceWorkersIntent();
  }
}

class _ListServiceWorkersIntentDescriptor
    implements ZorphyIntentDescriptor<ListServiceWorkersIntent> {
  const _ListServiceWorkersIntentDescriptor._();

  String get intentName => r'ListServiceWorkersIntent';

  bool get replaySafe => true;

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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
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
    final maps = <Map<String, Object?>>[];
    return maps;
  }
}

final class ListServiceWorkersIntentWireCodecs {
  ListServiceWorkersIntentWireCodecs._();

  static final ZorphyWireCodecTable<ListServiceWorkersIntent> table =
      ZorphyWireCodecTable<ListServiceWorkersIntent>(
        <ZorphyWireCodecEntry<ListServiceWorkersIntent>>[
          ZorphyWireCodecEntry<ListServiceWorkersIntent>(
            typeName: 'list_service_workers_intent',
            matches: (Object? value) => value is ListServiceWorkersIntent,
            encode: (ListServiceWorkersIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ListServiceWorkersIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
