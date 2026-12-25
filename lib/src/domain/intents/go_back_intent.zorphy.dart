// dart format width=80
part of 'go_back_intent.dart';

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

/// Typed lenses over [GoBackIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `GoBackIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class GoBackIntentLenses {
  const GoBackIntentLenses();

  ZorphyLens<GoBackIntent, String> get webViewId =>
      const ZorphyLens<GoBackIntent, String>(
        path: GoBackIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(GoBackIntent root) => root.webViewId;

  static GoBackIntent _setWebViewId(GoBackIntent root, String value) =>
      root.copyWith(webViewId: value);
}

final class GoBackIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  GoBackIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<GoBackIntent> descriptor =
      _GoBackIntentDescriptor._();

  static const GoBackIntentLenses lenses = GoBackIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<GoBackIntent> fromWire(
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
      return BoundaryErr<GoBackIntent>(
        targetType: 'GoBackIntent',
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
    if (tag != 'go_back_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'go_back_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'kind'}.contains(key)) {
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
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      '/webViewId',
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<GoBackIntent>(
        targetType: 'GoBackIntent',
        violations: violations,
      );
    }
    return BoundaryOk<GoBackIntent>(GoBackIntent(webViewId: _webViewId!));
  }

  String get intentName => r'GoBackIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'go_back_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  GoBackIntentCopyWith get copyWith => _GoBackIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is GoBackIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [GoBackIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<GoBackIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<GoBackIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class GoBackIntentCopyWith {
  GoBackIntent call({String? webViewId});
}

final class _GoBackIntentCopyWith implements GoBackIntentCopyWith {
  const _GoBackIntentCopyWith(this._value);

  final GoBackIntent _value;

  @override
  GoBackIntent call({Object? webViewId}) {
    _value;
    return GoBackIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _GoBackIntentDescriptor implements ZorphyIntentDescriptor<GoBackIntent> {
  const _GoBackIntentDescriptor._();

  String get intentName => r'GoBackIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<GoBackIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<GoBackIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return GoBackIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class GoBackIntentMockData {
  GoBackIntentMockData._();

  static GoBackIntent single({int seed = 0, int depth = 0}) {
    return GoBackIntent(webViewId: 'webviewid-${seed}');
  }

  static GoBackIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<GoBackIntent> list({int count = 10}) {
    return List<GoBackIntent>.generate(count, (index) => single(seed: index));
  }
}

class GoBackIntentWireFixtures {
  GoBackIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return GoBackIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class GoBackIntentWireCodecs {
  GoBackIntentWireCodecs._();

  static final ZorphyWireCodecTable<GoBackIntent> table =
      ZorphyWireCodecTable<GoBackIntent>(<ZorphyWireCodecEntry<GoBackIntent>>[
        ZorphyWireCodecEntry<GoBackIntent>(
          typeName: 'go_back_intent',
          matches: (Object? value) => value is GoBackIntent,
          encode: (GoBackIntent value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              GoBackIntent.fromWire(wire).valueOrNull,
        ),
      ]);
}
