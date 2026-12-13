// dart format width=80
part of 'close_browser_intent.dart';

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

class CloseBrowserIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CloseBrowserIntent({required this.webViewId, this.requestNonce});

  final String webViewId;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<CloseBrowserIntent> descriptor =
      _CloseBrowserIntentDescriptor._();

  static ZorphyBoundaryResult<CloseBrowserIntent> fromWire(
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
      return BoundaryErr<CloseBrowserIntent>(
        targetType: 'CloseBrowserIntent',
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
        if (!<String>{'webViewId', 'requestNonce', 'kind'}.contains(key)) {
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
      return BoundaryErr<CloseBrowserIntent>(
        targetType: 'CloseBrowserIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CloseBrowserIntent>(
      CloseBrowserIntent(webViewId: _webViewId!, requestNonce: _requestNonce),
    );
  }

  String get intentName => r'CloseBrowserIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'close_browser_intent',
      'webViewId': this.webViewId,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _CloseBrowserIntentDescriptor
    implements ZorphyIntentDescriptor<CloseBrowserIntent> {
  const _CloseBrowserIntentDescriptor._();

  String get intentName => r'CloseBrowserIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CloseBrowserIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CloseBrowserIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CloseBrowserIntent.fromWire(raw);
  }
}

class CloseBrowserIntentMockData {
  CloseBrowserIntentMockData._();

  static CloseBrowserIntent single({int seed = 0, int depth = 0}) {
    return CloseBrowserIntent(
      webViewId: 'webviewid-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static CloseBrowserIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CloseBrowserIntent> list({int count = 10}) {
    return List<CloseBrowserIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CloseBrowserIntentWireFixtures {
  CloseBrowserIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CloseBrowserIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
