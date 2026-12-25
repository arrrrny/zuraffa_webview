// dart format width=80
part of 'capture_screenshot_intent.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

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

/// Typed lenses over [CaptureScreenshotIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CaptureScreenshotIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CaptureScreenshotIntentLenses {
  const CaptureScreenshotIntentLenses();

  ZorphyLens<CaptureScreenshotIntent, String> get webViewId =>
      const ZorphyLens<CaptureScreenshotIntent, String>(
        path: CaptureScreenshotIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(CaptureScreenshotIntent root) => root.webViewId;

  static CaptureScreenshotIntent _setWebViewId(
    CaptureScreenshotIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<CaptureScreenshotIntent, int?> get x =>
      const ZorphyLens<CaptureScreenshotIntent, int?>(
        path: CaptureScreenshotIntent.xPointer,
        get: _getX,
        set: _setX,
      );

  static int? _getX(CaptureScreenshotIntent root) => root.x;

  static CaptureScreenshotIntent _setX(
    CaptureScreenshotIntent root,
    int? value,
  ) => root.copyWith(x: value);

  ZorphyLens<CaptureScreenshotIntent, int?> get y =>
      const ZorphyLens<CaptureScreenshotIntent, int?>(
        path: CaptureScreenshotIntent.yPointer,
        get: _getY,
        set: _setY,
      );

  static int? _getY(CaptureScreenshotIntent root) => root.y;

  static CaptureScreenshotIntent _setY(
    CaptureScreenshotIntent root,
    int? value,
  ) => root.copyWith(y: value);

  ZorphyLens<CaptureScreenshotIntent, int?> get width =>
      const ZorphyLens<CaptureScreenshotIntent, int?>(
        path: CaptureScreenshotIntent.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static int? _getWidth(CaptureScreenshotIntent root) => root.width;

  static CaptureScreenshotIntent _setWidth(
    CaptureScreenshotIntent root,
    int? value,
  ) => root.copyWith(width: value);

  ZorphyLens<CaptureScreenshotIntent, int?> get height =>
      const ZorphyLens<CaptureScreenshotIntent, int?>(
        path: CaptureScreenshotIntent.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static int? _getHeight(CaptureScreenshotIntent root) => root.height;

  static CaptureScreenshotIntent _setHeight(
    CaptureScreenshotIntent root,
    int? value,
  ) => root.copyWith(height: value);
}

final class CaptureScreenshotIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CaptureScreenshotIntent({
    required this.webViewId,
    this.x,
    this.y,
    this.width,
    this.height,
  });

  final String webViewId;

  final int? x;

  final int? y;

  final int? width;

  final int? height;

  static const ZorphyIntentDescriptor<CaptureScreenshotIntent> descriptor =
      _CaptureScreenshotIntentDescriptor._();

  static const CaptureScreenshotIntentLenses lenses =
      CaptureScreenshotIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String xPointer = '/x';

  static const String yPointer = '/y';

  static const String widthPointer = '/width';

  static const String heightPointer = '/height';

  static ZorphyBoundaryResult<CaptureScreenshotIntent> fromWire(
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
      return BoundaryErr<CaptureScreenshotIntent>(
        targetType: 'CaptureScreenshotIntent',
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
    if (tag != 'capture_screenshot_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'capture_screenshot_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'x',
          'y',
          'width',
          'height',
          'kind',
        }.contains(key)) {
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
    final Object? raw_x = rawMap['x'];
    int? _x;
    if (raw_x != null) {
      _x = _boundaryAs<int>(raw_x, '/x', violations);
    }
    final Object? raw_y = rawMap['y'];
    int? _y;
    if (raw_y != null) {
      _y = _boundaryAs<int>(raw_y, '/y', violations);
    }
    final Object? raw_width = rawMap['width'];
    int? _width;
    if (raw_width != null) {
      _width = _boundaryAs<int>(raw_width, '/width', violations);
    }
    final Object? raw_height = rawMap['height'];
    int? _height;
    if (raw_height != null) {
      _height = _boundaryAs<int>(raw_height, '/height', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CaptureScreenshotIntent>(
        targetType: 'CaptureScreenshotIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CaptureScreenshotIntent>(
      CaptureScreenshotIntent(
        webViewId: _webViewId!,
        x: _x,
        y: _y,
        width: _width,
        height: _height,
      ),
    );
  }

  String get intentName => r'CaptureScreenshotIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'capture_screenshot_intent',
      'webViewId': this.webViewId,
      'x': (() {
        final _x = this.x;
        return _x == null ? null : _x;
      })(),
      'y': (() {
        final _y = this.y;
        return _y == null ? null : _y;
      })(),
      'width': (() {
        final _width = this.width;
        return _width == null ? null : _width;
      })(),
      'height': (() {
        final _height = this.height;
        return _height == null ? null : _height;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'x': (() {
      final _x = this.x;
      return _x == null ? null : _x;
    })(),
    'y': (() {
      final _y = this.y;
      return _y == null ? null : _y;
    })(),
    'width': (() {
      final _width = this.width;
      return _width == null ? null : _width;
    })(),
    'height': (() {
      final _height = this.height;
      return _height == null ? null : _height;
    })(),
  });

  CaptureScreenshotIntentCopyWith get copyWith =>
      _CaptureScreenshotIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is CaptureScreenshotIntent &&
        this.webViewId == other.webViewId &&
        this.x == other.x &&
        this.y == other.y &&
        this.width == other.width &&
        this.height == other.height;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, x, y, width, height]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CaptureScreenshotIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CaptureScreenshotIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<CaptureScreenshotIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      xPointer => ZorphyLens<CaptureScreenshotIntent, Object?>(
        path: xPointer,
        get: (root) => root.x,
        set: (root, value) => root.copyWith(x: value as int?),
      ),
      yPointer => ZorphyLens<CaptureScreenshotIntent, Object?>(
        path: yPointer,
        get: (root) => root.y,
        set: (root, value) => root.copyWith(y: value as int?),
      ),
      widthPointer => ZorphyLens<CaptureScreenshotIntent, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as int?),
      ),
      heightPointer => ZorphyLens<CaptureScreenshotIntent, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class CaptureScreenshotIntentCopyWith {
  CaptureScreenshotIntent call({
    String? webViewId,
    int? x,
    int? y,
    int? width,
    int? height,
  });
}

final class _CaptureScreenshotIntentCopyWith
    implements CaptureScreenshotIntentCopyWith {
  const _CaptureScreenshotIntentCopyWith(this._value);

  final CaptureScreenshotIntent _value;

  @override
  CaptureScreenshotIntent call({
    Object? webViewId,
    Object? x = _sentinel,
    Object? y = _sentinel,
    Object? width = _sentinel,
    Object? height = _sentinel,
  }) {
    _value;
    return CaptureScreenshotIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      x: _zorphyCopyWithIdentical(x, _sentinel) ? _value.x : x as int?,
      y: _zorphyCopyWithIdentical(y, _sentinel) ? _value.y : y as int?,
      width: _zorphyCopyWithIdentical(width, _sentinel)
          ? _value.width
          : width as int?,
      height: _zorphyCopyWithIdentical(height, _sentinel)
          ? _value.height
          : height as int?,
    );
  }
}

class _CaptureScreenshotIntentDescriptor
    implements ZorphyIntentDescriptor<CaptureScreenshotIntent> {
  const _CaptureScreenshotIntentDescriptor._();

  String get intentName => r'CaptureScreenshotIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CaptureScreenshotIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CaptureScreenshotIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CaptureScreenshotIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class CaptureScreenshotIntentMockData {
  CaptureScreenshotIntentMockData._();

  static CaptureScreenshotIntent single({int seed = 0, int depth = 0}) {
    return CaptureScreenshotIntent(
      webViewId: 'webviewid-${seed}',
      x: seed % 97 + 120,
      y: seed % 97 + 121,
      width: seed % 97 + 854,
      height: seed % 97 + 703,
    );
  }

  static CaptureScreenshotIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CaptureScreenshotIntent> list({int count = 10}) {
    return List<CaptureScreenshotIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CaptureScreenshotIntentWireFixtures {
  CaptureScreenshotIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CaptureScreenshotIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['x'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['y'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['width'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['height'] = 'not-an-int');
    return maps;
  }
}

final class CaptureScreenshotIntentWireCodecs {
  CaptureScreenshotIntentWireCodecs._();

  static final ZorphyWireCodecTable<CaptureScreenshotIntent> table =
      ZorphyWireCodecTable<CaptureScreenshotIntent>(
        <ZorphyWireCodecEntry<CaptureScreenshotIntent>>[
          ZorphyWireCodecEntry<CaptureScreenshotIntent>(
            typeName: 'capture_screenshot_intent',
            matches: (Object? value) => value is CaptureScreenshotIntent,
            encode: (CaptureScreenshotIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CaptureScreenshotIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
