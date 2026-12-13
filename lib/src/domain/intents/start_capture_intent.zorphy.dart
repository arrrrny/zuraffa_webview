// dart format width=80
part of 'start_capture_intent.dart';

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

class StartCaptureIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartCaptureIntent({
    required this.webViewId,
    this.capacity,
    this.bodyByteLimit,
    this.requestNonce,
  });

  final String webViewId;

  final int? capacity;

  final int? bodyByteLimit;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<StartCaptureIntent> descriptor =
      _StartCaptureIntentDescriptor._();

  static ZorphyBoundaryResult<StartCaptureIntent> fromWire(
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
      return BoundaryErr<StartCaptureIntent>(
        targetType: 'StartCaptureIntent',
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
          'capacity',
          'bodyByteLimit',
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
    final Object? raw_capacity = rawMap['capacity'];
    int? _capacity;
    if (raw_capacity != null) {
      _capacity = _boundaryAs<int>(raw_capacity, '/capacity', violations);
    }
    final Object? raw_bodyByteLimit = rawMap['bodyByteLimit'];
    int? _bodyByteLimit;
    if (raw_bodyByteLimit != null) {
      _bodyByteLimit = _boundaryAs<int>(
        raw_bodyByteLimit,
        '/bodyByteLimit',
        violations,
      );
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
      return BoundaryErr<StartCaptureIntent>(
        targetType: 'StartCaptureIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartCaptureIntent>(
      StartCaptureIntent(
        webViewId: _webViewId!,
        capacity: _capacity,
        bodyByteLimit: _bodyByteLimit,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'StartCaptureIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'start_capture_intent',
      'webViewId': this.webViewId,
      'capacity': (() {
        final _capacity = this.capacity;
        return _capacity == null ? null : _capacity;
      })(),
      'bodyByteLimit': (() {
        final _bodyByteLimit = this.bodyByteLimit;
        return _bodyByteLimit == null ? null : _bodyByteLimit;
      })(),
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'capacity': (() {
      final _capacity = this.capacity;
      return _capacity == null ? null : _capacity;
    })(),
    'bodyByteLimit': (() {
      final _bodyByteLimit = this.bodyByteLimit;
      return _bodyByteLimit == null ? null : _bodyByteLimit;
    })(),
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _StartCaptureIntentDescriptor
    implements ZorphyIntentDescriptor<StartCaptureIntent> {
  const _StartCaptureIntentDescriptor._();

  String get intentName => r'StartCaptureIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartCaptureIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartCaptureIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartCaptureIntent.fromWire(raw);
  }
}

class StartCaptureIntentMockData {
  StartCaptureIntentMockData._();

  static StartCaptureIntent single({int seed = 0, int depth = 0}) {
    return StartCaptureIntent(
      webViewId: 'webviewid-${seed}',
      capacity: seed % 97 + 426,
      bodyByteLimit: seed % 97 + 665,
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static StartCaptureIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartCaptureIntent> list({int count = 10}) {
    return List<StartCaptureIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartCaptureIntentWireFixtures {
  StartCaptureIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartCaptureIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['capacity'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['bodyByteLimit'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
