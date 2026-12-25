// dart format width=80
part of 'sweep_orphaned_stores_intent.dart';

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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [SweepOrphanedStoresIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SweepOrphanedStoresIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SweepOrphanedStoresIntentLenses {
  const SweepOrphanedStoresIntentLenses();

  ZorphyLens<SweepOrphanedStoresIntent, List<String>> get activeProfileIds =>
      const ZorphyLens<SweepOrphanedStoresIntent, List<String>>(
        path: SweepOrphanedStoresIntent.activeProfileIdsPointer,
        get: _getActiveProfileIds,
        set: _setActiveProfileIds,
      );

  static List<String> _getActiveProfileIds(SweepOrphanedStoresIntent root) =>
      root.activeProfileIds;

  static SweepOrphanedStoresIntent _setActiveProfileIds(
    SweepOrphanedStoresIntent root,
    List<String> value,
  ) => root.copyWith(activeProfileIds: value);
}

final class SweepOrphanedStoresIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  SweepOrphanedStoresIntent({required List<String> activeProfileIds})
    : activeProfileIds = List<String>.unmodifiable(activeProfileIds);

  final List<String> activeProfileIds;

  static const ZorphyIntentDescriptor<SweepOrphanedStoresIntent> descriptor =
      _SweepOrphanedStoresIntentDescriptor._();

  static const SweepOrphanedStoresIntentLenses lenses =
      SweepOrphanedStoresIntentLenses();

  static const String activeProfileIdsPointer = '/activeProfileIds';

  static ZorphyBoundaryResult<SweepOrphanedStoresIntent> fromWire(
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
      return BoundaryErr<SweepOrphanedStoresIntent>(
        targetType: 'SweepOrphanedStoresIntent',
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
    if (tag != 'sweep_orphaned_stores_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'sweep_orphaned_stores_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'activeProfileIds', 'kind'}.contains(key)) {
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
    final Object? raw_activeProfileIds = rawMap['activeProfileIds'];
    List<String>? _activeProfileIds;
    final list_activeProfileIds = _boundaryList(
      raw_activeProfileIds,
      '/activeProfileIds',
      violations,
    );
    if (list_activeProfileIds != null) {
      final decoded_activeProfileIds = <String>[];
      for (var i = 0; i < list_activeProfileIds.length; i++) {
        final path_activeProfileIds = '/activeProfileIds' + '[$i]';
        final element_activeProfileIds = _boundaryAs<String>(
          list_activeProfileIds[i],
          path_activeProfileIds,
          violations,
        );
        if (element_activeProfileIds != null) {
          decoded_activeProfileIds.add(element_activeProfileIds);
        }
      }
      _activeProfileIds = decoded_activeProfileIds;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SweepOrphanedStoresIntent>(
        targetType: 'SweepOrphanedStoresIntent',
        violations: violations,
      );
    }
    return BoundaryOk<SweepOrphanedStoresIntent>(
      SweepOrphanedStoresIntent(activeProfileIds: _activeProfileIds!),
    );
  }

  String get intentName => r'SweepOrphanedStoresIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'sweep_orphaned_stores_intent',
      'activeProfileIds': this.activeProfileIds,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'activeProfileIds': this.activeProfileIds,
  });

  SweepOrphanedStoresIntentCopyWith get copyWith =>
      _SweepOrphanedStoresIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is SweepOrphanedStoresIntent &&
        ZorphyCollections.equals(this.activeProfileIds, other.activeProfileIds);
  }

  @override
  int get hashCode =>
      Object.hashAll([ZorphyCollections.hash(activeProfileIds)]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SweepOrphanedStoresIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SweepOrphanedStoresIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      activeProfileIdsPointer => ZorphyLens<SweepOrphanedStoresIntent, Object?>(
        path: activeProfileIdsPointer,
        get: (root) => root.activeProfileIds,
        set: (root, value) =>
            root.copyWith(activeProfileIds: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class SweepOrphanedStoresIntentCopyWith {
  SweepOrphanedStoresIntent call({List<String>? activeProfileIds});
}

final class _SweepOrphanedStoresIntentCopyWith
    implements SweepOrphanedStoresIntentCopyWith {
  const _SweepOrphanedStoresIntentCopyWith(this._value);

  final SweepOrphanedStoresIntent _value;

  @override
  SweepOrphanedStoresIntent call({Object? activeProfileIds}) {
    _value;
    return SweepOrphanedStoresIntent(
      activeProfileIds: activeProfileIds == null
          ? _value.activeProfileIds
          : activeProfileIds as List<String>,
    );
  }
}

class _SweepOrphanedStoresIntentDescriptor
    implements ZorphyIntentDescriptor<SweepOrphanedStoresIntent> {
  const _SweepOrphanedStoresIntentDescriptor._();

  String get intentName => r'SweepOrphanedStoresIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<SweepOrphanedStoresIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<SweepOrphanedStoresIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return SweepOrphanedStoresIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class SweepOrphanedStoresIntentMockData {
  SweepOrphanedStoresIntentMockData._();

  static SweepOrphanedStoresIntent single({int seed = 0, int depth = 0}) {
    return SweepOrphanedStoresIntent(
      activeProfileIds: ['activeprofileids-${seed}'],
    );
  }

  static SweepOrphanedStoresIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SweepOrphanedStoresIntent> list({int count = 10}) {
    return List<SweepOrphanedStoresIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SweepOrphanedStoresIntentWireFixtures {
  SweepOrphanedStoresIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return SweepOrphanedStoresIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('activeProfileIds'));
    maps.add(
      Map<String, Object?>.of(base)..['activeProfileIds'] = 'not-a-list',
    );
    return maps;
  }
}

final class SweepOrphanedStoresIntentWireCodecs {
  SweepOrphanedStoresIntentWireCodecs._();

  static final ZorphyWireCodecTable<SweepOrphanedStoresIntent> table =
      ZorphyWireCodecTable<SweepOrphanedStoresIntent>(
        <ZorphyWireCodecEntry<SweepOrphanedStoresIntent>>[
          ZorphyWireCodecEntry<SweepOrphanedStoresIntent>(
            typeName: 'sweep_orphaned_stores_intent',
            matches: (Object? value) => value is SweepOrphanedStoresIntent,
            encode: (SweepOrphanedStoresIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SweepOrphanedStoresIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
