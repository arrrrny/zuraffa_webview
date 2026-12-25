// dart format width=80
part of 'unregister_service_worker_intent.dart';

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

/// Typed lenses over [UnregisterServiceWorkerIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UnregisterServiceWorkerIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UnregisterServiceWorkerIntentLenses {
  const UnregisterServiceWorkerIntentLenses();

  ZorphyLens<UnregisterServiceWorkerIntent, String> get scope =>
      const ZorphyLens<UnregisterServiceWorkerIntent, String>(
        path: UnregisterServiceWorkerIntent.scopePointer,
        get: _getScope,
        set: _setScope,
      );

  static String _getScope(UnregisterServiceWorkerIntent root) => root.scope;

  static UnregisterServiceWorkerIntent _setScope(
    UnregisterServiceWorkerIntent root,
    String value,
  ) => root.copyWith(scope: value);
}

final class UnregisterServiceWorkerIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  UnregisterServiceWorkerIntent({required this.scope});

  final String scope;

  static const ZorphyIntentDescriptor<UnregisterServiceWorkerIntent>
  descriptor = _UnregisterServiceWorkerIntentDescriptor._();

  static const UnregisterServiceWorkerIntentLenses lenses =
      UnregisterServiceWorkerIntentLenses();

  static const String scopePointer = '/scope';

  static ZorphyBoundaryResult<UnregisterServiceWorkerIntent> fromWire(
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
      return BoundaryErr<UnregisterServiceWorkerIntent>(
        targetType: 'UnregisterServiceWorkerIntent',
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
    if (tag != 'unregister_service_worker_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'unregister_service_worker_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'scope', 'kind'}.contains(key)) {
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
    final Object? raw_scope = rawMap['scope'];
    final String? _scope = _boundaryAs<String>(raw_scope, '/scope', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<UnregisterServiceWorkerIntent>(
        targetType: 'UnregisterServiceWorkerIntent',
        violations: violations,
      );
    }
    return BoundaryOk<UnregisterServiceWorkerIntent>(
      UnregisterServiceWorkerIntent(scope: _scope!),
    );
  }

  String get intentName => r'UnregisterServiceWorkerIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'unregister_service_worker_intent',
      'scope': this.scope,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'scope': this.scope});

  UnregisterServiceWorkerIntentCopyWith get copyWith =>
      _UnregisterServiceWorkerIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is UnregisterServiceWorkerIntent && this.scope == other.scope;
  }

  @override
  int get hashCode => Object.hashAll([scope]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UnregisterServiceWorkerIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UnregisterServiceWorkerIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      scopePointer => ZorphyLens<UnregisterServiceWorkerIntent, Object?>(
        path: scopePointer,
        get: (root) => root.scope,
        set: (root, value) => root.copyWith(scope: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class UnregisterServiceWorkerIntentCopyWith {
  UnregisterServiceWorkerIntent call({String? scope});
}

final class _UnregisterServiceWorkerIntentCopyWith
    implements UnregisterServiceWorkerIntentCopyWith {
  const _UnregisterServiceWorkerIntentCopyWith(this._value);

  final UnregisterServiceWorkerIntent _value;

  @override
  UnregisterServiceWorkerIntent call({Object? scope}) {
    _value;
    return UnregisterServiceWorkerIntent(
      scope: scope == null ? _value.scope : scope as String,
    );
  }
}

class _UnregisterServiceWorkerIntentDescriptor
    implements ZorphyIntentDescriptor<UnregisterServiceWorkerIntent> {
  const _UnregisterServiceWorkerIntentDescriptor._();

  String get intentName => r'UnregisterServiceWorkerIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<UnregisterServiceWorkerIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<UnregisterServiceWorkerIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return UnregisterServiceWorkerIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class UnregisterServiceWorkerIntentMockData {
  UnregisterServiceWorkerIntentMockData._();

  static UnregisterServiceWorkerIntent single({int seed = 0, int depth = 0}) {
    return UnregisterServiceWorkerIntent(scope: 'scope-${seed}');
  }

  static UnregisterServiceWorkerIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UnregisterServiceWorkerIntent> list({int count = 10}) {
    return List<UnregisterServiceWorkerIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class UnregisterServiceWorkerIntentWireFixtures {
  UnregisterServiceWorkerIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return UnregisterServiceWorkerIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('scope'));
    maps.add(Map<String, Object?>.of(base)..['scope'] = 12345);
    return maps;
  }
}

final class UnregisterServiceWorkerIntentWireCodecs {
  UnregisterServiceWorkerIntentWireCodecs._();

  static final ZorphyWireCodecTable<UnregisterServiceWorkerIntent> table =
      ZorphyWireCodecTable<UnregisterServiceWorkerIntent>(
        <ZorphyWireCodecEntry<UnregisterServiceWorkerIntent>>[
          ZorphyWireCodecEntry<UnregisterServiceWorkerIntent>(
            typeName: 'unregister_service_worker_intent',
            matches: (Object? value) => value is UnregisterServiceWorkerIntent,
            encode: (UnregisterServiceWorkerIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                UnregisterServiceWorkerIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
