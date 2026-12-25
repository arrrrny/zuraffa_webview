// dart format width=80
part of 'stop_capture_intent.dart';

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

/// Typed lenses over [StopCaptureIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StopCaptureIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StopCaptureIntentLenses {
  const StopCaptureIntentLenses();

  ZorphyLens<StopCaptureIntent, String> get webViewId =>
      const ZorphyLens<StopCaptureIntent, String>(
        path: StopCaptureIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(StopCaptureIntent root) => root.webViewId;

  static StopCaptureIntent _setWebViewId(
    StopCaptureIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class StopCaptureIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StopCaptureIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<StopCaptureIntent> descriptor =
      _StopCaptureIntentDescriptor._();

  static const StopCaptureIntentLenses lenses = StopCaptureIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<StopCaptureIntent> fromWire(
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
      return BoundaryErr<StopCaptureIntent>(
        targetType: 'StopCaptureIntent',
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
    if (tag != 'stop_capture_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'stop_capture_intent',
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
      return BoundaryErr<StopCaptureIntent>(
        targetType: 'StopCaptureIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StopCaptureIntent>(
      StopCaptureIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'StopCaptureIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'stop_capture_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  StopCaptureIntentCopyWith get copyWith => _StopCaptureIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StopCaptureIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StopCaptureIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StopCaptureIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<StopCaptureIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class StopCaptureIntentCopyWith {
  StopCaptureIntent call({String? webViewId});
}

final class _StopCaptureIntentCopyWith implements StopCaptureIntentCopyWith {
  const _StopCaptureIntentCopyWith(this._value);

  final StopCaptureIntent _value;

  @override
  StopCaptureIntent call({Object? webViewId}) {
    _value;
    return StopCaptureIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _StopCaptureIntentDescriptor
    implements ZorphyIntentDescriptor<StopCaptureIntent> {
  const _StopCaptureIntentDescriptor._();

  String get intentName => r'StopCaptureIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StopCaptureIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StopCaptureIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StopCaptureIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StopCaptureIntentMockData {
  StopCaptureIntentMockData._();

  static StopCaptureIntent single({int seed = 0, int depth = 0}) {
    return StopCaptureIntent(webViewId: 'webviewid-${seed}');
  }

  static StopCaptureIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StopCaptureIntent> list({int count = 10}) {
    return List<StopCaptureIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StopCaptureIntentWireFixtures {
  StopCaptureIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StopCaptureIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class StopCaptureIntentWireCodecs {
  StopCaptureIntentWireCodecs._();

  static final ZorphyWireCodecTable<StopCaptureIntent> table =
      ZorphyWireCodecTable<StopCaptureIntent>(
        <ZorphyWireCodecEntry<StopCaptureIntent>>[
          ZorphyWireCodecEntry<StopCaptureIntent>(
            typeName: 'stop_capture_intent',
            matches: (Object? value) => value is StopCaptureIntent,
            encode: (StopCaptureIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StopCaptureIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
