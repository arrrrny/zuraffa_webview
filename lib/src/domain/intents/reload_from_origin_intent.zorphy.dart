// dart format width=80
part of 'reload_from_origin_intent.dart';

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

/// Typed lenses over [ReloadFromOriginIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReloadFromOriginIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReloadFromOriginIntentLenses {
  const ReloadFromOriginIntentLenses();

  ZorphyLens<ReloadFromOriginIntent, String> get webViewId =>
      const ZorphyLens<ReloadFromOriginIntent, String>(
        path: ReloadFromOriginIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReloadFromOriginIntent root) => root.webViewId;

  static ReloadFromOriginIntent _setWebViewId(
    ReloadFromOriginIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class ReloadFromOriginIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReloadFromOriginIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<ReloadFromOriginIntent> descriptor =
      _ReloadFromOriginIntentDescriptor._();

  static const ReloadFromOriginIntentLenses lenses =
      ReloadFromOriginIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<ReloadFromOriginIntent> fromWire(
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
      return BoundaryErr<ReloadFromOriginIntent>(
        targetType: 'ReloadFromOriginIntent',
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
    if (tag != 'reload_from_origin_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'reload_from_origin_intent',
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
      return BoundaryErr<ReloadFromOriginIntent>(
        targetType: 'ReloadFromOriginIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReloadFromOriginIntent>(
      ReloadFromOriginIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'ReloadFromOriginIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'reload_from_origin_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  ReloadFromOriginIntentCopyWith get copyWith =>
      _ReloadFromOriginIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReloadFromOriginIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReloadFromOriginIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReloadFromOriginIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReloadFromOriginIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ReloadFromOriginIntentCopyWith {
  ReloadFromOriginIntent call({String? webViewId});
}

final class _ReloadFromOriginIntentCopyWith
    implements ReloadFromOriginIntentCopyWith {
  const _ReloadFromOriginIntentCopyWith(this._value);

  final ReloadFromOriginIntent _value;

  @override
  ReloadFromOriginIntent call({Object? webViewId}) {
    _value;
    return ReloadFromOriginIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _ReloadFromOriginIntentDescriptor
    implements ZorphyIntentDescriptor<ReloadFromOriginIntent> {
  const _ReloadFromOriginIntentDescriptor._();

  String get intentName => r'ReloadFromOriginIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReloadFromOriginIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReloadFromOriginIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReloadFromOriginIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReloadFromOriginIntentMockData {
  ReloadFromOriginIntentMockData._();

  static ReloadFromOriginIntent single({int seed = 0, int depth = 0}) {
    return ReloadFromOriginIntent(webViewId: 'webviewid-${seed}');
  }

  static ReloadFromOriginIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReloadFromOriginIntent> list({int count = 10}) {
    return List<ReloadFromOriginIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReloadFromOriginIntentWireFixtures {
  ReloadFromOriginIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReloadFromOriginIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class ReloadFromOriginIntentWireCodecs {
  ReloadFromOriginIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReloadFromOriginIntent> table =
      ZorphyWireCodecTable<ReloadFromOriginIntent>(
        <ZorphyWireCodecEntry<ReloadFromOriginIntent>>[
          ZorphyWireCodecEntry<ReloadFromOriginIntent>(
            typeName: 'reload_from_origin_intent',
            matches: (Object? value) => value is ReloadFromOriginIntent,
            encode: (ReloadFromOriginIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReloadFromOriginIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
