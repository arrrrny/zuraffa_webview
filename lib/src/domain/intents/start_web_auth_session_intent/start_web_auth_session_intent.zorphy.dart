// dart format width=80
part of 'start_web_auth_session_intent.dart';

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

class StartWebAuthSessionIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartWebAuthSessionIntent({
    required this.url,
    required this.callbackScheme,
    this.requestNonce,
  });

  final String url;

  final String callbackScheme;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<StartWebAuthSessionIntent> descriptor =
      _StartWebAuthSessionIntentDescriptor._();

  static ZorphyBoundaryResult<StartWebAuthSessionIntent> fromWire(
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
      return BoundaryErr<StartWebAuthSessionIntent>(
        targetType: 'StartWebAuthSessionIntent',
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
          'url',
          'callbackScheme',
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
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, '/url', violations);
    final Object? raw_callbackScheme = rawMap['callbackScheme'];
    final String? _callbackScheme = _boundaryAs<String>(
      raw_callbackScheme,
      '/callbackScheme',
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
      return BoundaryErr<StartWebAuthSessionIntent>(
        targetType: 'StartWebAuthSessionIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartWebAuthSessionIntent>(
      StartWebAuthSessionIntent(
        url: _url!,
        callbackScheme: _callbackScheme!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'StartWebAuthSessionIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'start_web_auth_session_intent',
      'url': this.url,
      'callbackScheme': this.callbackScheme,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'url': this.url,
    'callbackScheme': this.callbackScheme,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _StartWebAuthSessionIntentDescriptor
    implements ZorphyIntentDescriptor<StartWebAuthSessionIntent> {
  const _StartWebAuthSessionIntentDescriptor._();

  String get intentName => r'StartWebAuthSessionIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartWebAuthSessionIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartWebAuthSessionIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartWebAuthSessionIntent.fromWire(raw);
  }
}

class StartWebAuthSessionIntentMockData {
  StartWebAuthSessionIntentMockData._();

  static StartWebAuthSessionIntent single({int seed = 0, int depth = 0}) {
    return StartWebAuthSessionIntent(
      url: 'url-${seed}',
      callbackScheme: 'callbackscheme-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static StartWebAuthSessionIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartWebAuthSessionIntent> list({int count = 10}) {
    return List<StartWebAuthSessionIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartWebAuthSessionIntentWireFixtures {
  StartWebAuthSessionIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartWebAuthSessionIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('url'));
    maps.add(Map<String, Object?>.of(base)..['url'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('callbackScheme'));
    maps.add(Map<String, Object?>.of(base)..['callbackScheme'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
