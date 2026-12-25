// dart format width=80
part of 'clear_find_intent.dart';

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

/// Typed lenses over [ClearFindIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ClearFindIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ClearFindIntentLenses {
  const ClearFindIntentLenses();

  ZorphyLens<ClearFindIntent, String> get webViewId =>
      const ZorphyLens<ClearFindIntent, String>(
        path: ClearFindIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ClearFindIntent root) => root.webViewId;

  static ClearFindIntent _setWebViewId(ClearFindIntent root, String value) =>
      root.copyWith(webViewId: value);
}

final class ClearFindIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ClearFindIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<ClearFindIntent> descriptor =
      _ClearFindIntentDescriptor._();

  static const ClearFindIntentLenses lenses = ClearFindIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<ClearFindIntent> fromWire(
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
      return BoundaryErr<ClearFindIntent>(
        targetType: 'ClearFindIntent',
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
    if (tag != 'clear_find_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'clear_find_intent',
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
      return BoundaryErr<ClearFindIntent>(
        targetType: 'ClearFindIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ClearFindIntent>(ClearFindIntent(webViewId: _webViewId!));
  }

  String get intentName => r'ClearFindIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'clear_find_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  ClearFindIntentCopyWith get copyWith => _ClearFindIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ClearFindIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClearFindIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClearFindIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ClearFindIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ClearFindIntentCopyWith {
  ClearFindIntent call({String? webViewId});
}

final class _ClearFindIntentCopyWith implements ClearFindIntentCopyWith {
  const _ClearFindIntentCopyWith(this._value);

  final ClearFindIntent _value;

  @override
  ClearFindIntent call({Object? webViewId}) {
    _value;
    return ClearFindIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _ClearFindIntentDescriptor
    implements ZorphyIntentDescriptor<ClearFindIntent> {
  const _ClearFindIntentDescriptor._();

  String get intentName => r'ClearFindIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ClearFindIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ClearFindIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ClearFindIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ClearFindIntentMockData {
  ClearFindIntentMockData._();

  static ClearFindIntent single({int seed = 0, int depth = 0}) {
    return ClearFindIntent(webViewId: 'webviewid-${seed}');
  }

  static ClearFindIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClearFindIntent> list({int count = 10}) {
    return List<ClearFindIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClearFindIntentWireFixtures {
  ClearFindIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ClearFindIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class ClearFindIntentWireCodecs {
  ClearFindIntentWireCodecs._();

  static final ZorphyWireCodecTable<ClearFindIntent> table =
      ZorphyWireCodecTable<ClearFindIntent>(
        <ZorphyWireCodecEntry<ClearFindIntent>>[
          ZorphyWireCodecEntry<ClearFindIntent>(
            typeName: 'clear_find_intent',
            matches: (Object? value) => value is ClearFindIntent,
            encode: (ClearFindIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ClearFindIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
