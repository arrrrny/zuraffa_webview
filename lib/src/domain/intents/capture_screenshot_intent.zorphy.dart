// dart format width=80
part of 'capture_screenshot_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class CaptureScreenshotIntent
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
    this.requestNonce,
  });

  final String webViewId;

  final int? x;

  final int? y;

  final int? width;

  final int? height;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<CaptureScreenshotIntent> descriptor =
      _CaptureScreenshotIntentDescriptor._();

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
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'x',
          'y',
          'width',
          'height',
          'requestNonce',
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
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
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
        requestNonce: _requestNonce,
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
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
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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

class CaptureScreenshotIntentMockData {
  CaptureScreenshotIntentMockData._();

  static CaptureScreenshotIntent single({int seed = 0, int depth = 0}) {
    return CaptureScreenshotIntent(
      webViewId: 'webviewid-${seed}',
      x: seed % 97 + 120,
      y: seed % 97 + 121,
      width: seed % 97 + 854,
      height: seed % 97 + 703,
      requestNonce: 'requestnonce-${seed}',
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
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
