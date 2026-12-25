// dart format width=80
part of 'stop_media_capture_intent.dart';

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

/// Typed lenses over [StopMediaCaptureIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StopMediaCaptureIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StopMediaCaptureIntentLenses {
  const StopMediaCaptureIntentLenses();

  ZorphyLens<StopMediaCaptureIntent, String> get webViewId =>
      const ZorphyLens<StopMediaCaptureIntent, String>(
        path: StopMediaCaptureIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(StopMediaCaptureIntent root) => root.webViewId;

  static StopMediaCaptureIntent _setWebViewId(
    StopMediaCaptureIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class StopMediaCaptureIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StopMediaCaptureIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<StopMediaCaptureIntent> descriptor =
      _StopMediaCaptureIntentDescriptor._();

  static const StopMediaCaptureIntentLenses lenses =
      StopMediaCaptureIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<StopMediaCaptureIntent> fromWire(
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
      return BoundaryErr<StopMediaCaptureIntent>(
        targetType: 'StopMediaCaptureIntent',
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
    if (tag != 'stop_media_capture_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'stop_media_capture_intent',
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
      return BoundaryErr<StopMediaCaptureIntent>(
        targetType: 'StopMediaCaptureIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StopMediaCaptureIntent>(
      StopMediaCaptureIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'StopMediaCaptureIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'stop_media_capture_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  StopMediaCaptureIntentCopyWith get copyWith =>
      _StopMediaCaptureIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StopMediaCaptureIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StopMediaCaptureIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StopMediaCaptureIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<StopMediaCaptureIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class StopMediaCaptureIntentCopyWith {
  StopMediaCaptureIntent call({String? webViewId});
}

final class _StopMediaCaptureIntentCopyWith
    implements StopMediaCaptureIntentCopyWith {
  const _StopMediaCaptureIntentCopyWith(this._value);

  final StopMediaCaptureIntent _value;

  @override
  StopMediaCaptureIntent call({Object? webViewId}) {
    _value;
    return StopMediaCaptureIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _StopMediaCaptureIntentDescriptor
    implements ZorphyIntentDescriptor<StopMediaCaptureIntent> {
  const _StopMediaCaptureIntentDescriptor._();

  String get intentName => r'StopMediaCaptureIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StopMediaCaptureIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StopMediaCaptureIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StopMediaCaptureIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StopMediaCaptureIntentMockData {
  StopMediaCaptureIntentMockData._();

  static StopMediaCaptureIntent single({int seed = 0, int depth = 0}) {
    return StopMediaCaptureIntent(webViewId: 'webviewid-${seed}');
  }

  static StopMediaCaptureIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StopMediaCaptureIntent> list({int count = 10}) {
    return List<StopMediaCaptureIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StopMediaCaptureIntentWireFixtures {
  StopMediaCaptureIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StopMediaCaptureIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class StopMediaCaptureIntentWireCodecs {
  StopMediaCaptureIntentWireCodecs._();

  static final ZorphyWireCodecTable<StopMediaCaptureIntent> table =
      ZorphyWireCodecTable<StopMediaCaptureIntent>(
        <ZorphyWireCodecEntry<StopMediaCaptureIntent>>[
          ZorphyWireCodecEntry<StopMediaCaptureIntent>(
            typeName: 'stop_media_capture_intent',
            matches: (Object? value) => value is StopMediaCaptureIntent,
            encode: (StopMediaCaptureIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StopMediaCaptureIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
