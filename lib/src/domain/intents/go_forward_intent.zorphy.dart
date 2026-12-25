// dart format width=80
part of 'go_forward_intent.dart';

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

/// Typed lenses over [GoForwardIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `GoForwardIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class GoForwardIntentLenses {
  const GoForwardIntentLenses();

  ZorphyLens<GoForwardIntent, String> get webViewId =>
      const ZorphyLens<GoForwardIntent, String>(
        path: GoForwardIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(GoForwardIntent root) => root.webViewId;

  static GoForwardIntent _setWebViewId(GoForwardIntent root, String value) =>
      root.copyWith(webViewId: value);
}

final class GoForwardIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  GoForwardIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<GoForwardIntent> descriptor =
      _GoForwardIntentDescriptor._();

  static const GoForwardIntentLenses lenses = GoForwardIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<GoForwardIntent> fromWire(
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
      return BoundaryErr<GoForwardIntent>(
        targetType: 'GoForwardIntent',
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
    if (tag != 'go_forward_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'go_forward_intent',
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
      return BoundaryErr<GoForwardIntent>(
        targetType: 'GoForwardIntent',
        violations: violations,
      );
    }
    return BoundaryOk<GoForwardIntent>(GoForwardIntent(webViewId: _webViewId!));
  }

  String get intentName => r'GoForwardIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'go_forward_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  GoForwardIntentCopyWith get copyWith => _GoForwardIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is GoForwardIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [GoForwardIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<GoForwardIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<GoForwardIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class GoForwardIntentCopyWith {
  GoForwardIntent call({String? webViewId});
}

final class _GoForwardIntentCopyWith implements GoForwardIntentCopyWith {
  const _GoForwardIntentCopyWith(this._value);

  final GoForwardIntent _value;

  @override
  GoForwardIntent call({Object? webViewId}) {
    _value;
    return GoForwardIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _GoForwardIntentDescriptor
    implements ZorphyIntentDescriptor<GoForwardIntent> {
  const _GoForwardIntentDescriptor._();

  String get intentName => r'GoForwardIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<GoForwardIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<GoForwardIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return GoForwardIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class GoForwardIntentMockData {
  GoForwardIntentMockData._();

  static GoForwardIntent single({int seed = 0, int depth = 0}) {
    return GoForwardIntent(webViewId: 'webviewid-${seed}');
  }

  static GoForwardIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<GoForwardIntent> list({int count = 10}) {
    return List<GoForwardIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class GoForwardIntentWireFixtures {
  GoForwardIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return GoForwardIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class GoForwardIntentWireCodecs {
  GoForwardIntentWireCodecs._();

  static final ZorphyWireCodecTable<GoForwardIntent> table =
      ZorphyWireCodecTable<GoForwardIntent>(
        <ZorphyWireCodecEntry<GoForwardIntent>>[
          ZorphyWireCodecEntry<GoForwardIntent>(
            typeName: 'go_forward_intent',
            matches: (Object? value) => value is GoForwardIntent,
            encode: (GoForwardIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                GoForwardIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
