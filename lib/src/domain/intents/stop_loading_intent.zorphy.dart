// dart format width=80
part of 'stop_loading_intent.dart';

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

/// Typed lenses over [StopLoadingIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StopLoadingIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StopLoadingIntentLenses {
  const StopLoadingIntentLenses();

  ZorphyLens<StopLoadingIntent, String> get webViewId =>
      const ZorphyLens<StopLoadingIntent, String>(
        path: StopLoadingIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(StopLoadingIntent root) => root.webViewId;

  static StopLoadingIntent _setWebViewId(
    StopLoadingIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class StopLoadingIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StopLoadingIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<StopLoadingIntent> descriptor =
      _StopLoadingIntentDescriptor._();

  static const StopLoadingIntentLenses lenses = StopLoadingIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<StopLoadingIntent> fromWire(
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
      return BoundaryErr<StopLoadingIntent>(
        targetType: 'StopLoadingIntent',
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
    if (tag != 'stop_loading_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'stop_loading_intent',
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
      return BoundaryErr<StopLoadingIntent>(
        targetType: 'StopLoadingIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StopLoadingIntent>(
      StopLoadingIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'StopLoadingIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'stop_loading_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  StopLoadingIntentCopyWith get copyWith => _StopLoadingIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StopLoadingIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StopLoadingIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StopLoadingIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<StopLoadingIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class StopLoadingIntentCopyWith {
  StopLoadingIntent call({String? webViewId});
}

final class _StopLoadingIntentCopyWith implements StopLoadingIntentCopyWith {
  const _StopLoadingIntentCopyWith(this._value);

  final StopLoadingIntent _value;

  @override
  StopLoadingIntent call({Object? webViewId}) {
    _value;
    return StopLoadingIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _StopLoadingIntentDescriptor
    implements ZorphyIntentDescriptor<StopLoadingIntent> {
  const _StopLoadingIntentDescriptor._();

  String get intentName => r'StopLoadingIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StopLoadingIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StopLoadingIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StopLoadingIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StopLoadingIntentMockData {
  StopLoadingIntentMockData._();

  static StopLoadingIntent single({int seed = 0, int depth = 0}) {
    return StopLoadingIntent(webViewId: 'webviewid-${seed}');
  }

  static StopLoadingIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StopLoadingIntent> list({int count = 10}) {
    return List<StopLoadingIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StopLoadingIntentWireFixtures {
  StopLoadingIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StopLoadingIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class StopLoadingIntentWireCodecs {
  StopLoadingIntentWireCodecs._();

  static final ZorphyWireCodecTable<StopLoadingIntent> table =
      ZorphyWireCodecTable<StopLoadingIntent>(
        <ZorphyWireCodecEntry<StopLoadingIntent>>[
          ZorphyWireCodecEntry<StopLoadingIntent>(
            typeName: 'stop_loading_intent',
            matches: (Object? value) => value is StopLoadingIntent,
            encode: (StopLoadingIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StopLoadingIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
