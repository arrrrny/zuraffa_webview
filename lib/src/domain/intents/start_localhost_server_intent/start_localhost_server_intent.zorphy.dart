// dart format width=80
part of 'start_localhost_server_intent.dart';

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

class StartLocalhostServerIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartLocalhostServerIntent({
    required this.root,
    required this.port,
    this.requestNonce,
  });

  final String root;

  final int port;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<StartLocalhostServerIntent> descriptor =
      _StartLocalhostServerIntentDescriptor._();

  static ZorphyBoundaryResult<StartLocalhostServerIntent> fromWire(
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
      return BoundaryErr<StartLocalhostServerIntent>(
        targetType: 'StartLocalhostServerIntent',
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
        if (!<String>{'root', 'port', 'requestNonce', 'kind'}.contains(key)) {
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
    final Object? raw_root = rawMap['root'];
    final String? _root = _boundaryAs<String>(raw_root, '/root', violations);
    final Object? raw_port = rawMap['port'];
    final int? _port = _boundaryAs<int>(raw_port, '/port', violations);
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
      return BoundaryErr<StartLocalhostServerIntent>(
        targetType: 'StartLocalhostServerIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartLocalhostServerIntent>(
      StartLocalhostServerIntent(
        root: _root!,
        port: _port!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'StartLocalhostServerIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'start_localhost_server_intent',
      'root': this.root,
      'port': this.port,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'root': this.root,
    'port': this.port,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _StartLocalhostServerIntentDescriptor
    implements ZorphyIntentDescriptor<StartLocalhostServerIntent> {
  const _StartLocalhostServerIntentDescriptor._();

  String get intentName => r'StartLocalhostServerIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartLocalhostServerIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartLocalhostServerIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartLocalhostServerIntent.fromWire(raw);
  }
}

class StartLocalhostServerIntentMockData {
  StartLocalhostServerIntentMockData._();

  static StartLocalhostServerIntent single({int seed = 0, int depth = 0}) {
    return StartLocalhostServerIntent(
      root: 'root-${seed}',
      port: seed % 97 + 913,
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static StartLocalhostServerIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartLocalhostServerIntent> list({int count = 10}) {
    return List<StartLocalhostServerIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartLocalhostServerIntentWireFixtures {
  StartLocalhostServerIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartLocalhostServerIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('root'));
    maps.add(Map<String, Object?>.of(base)..['root'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('port'));
    maps.add(Map<String, Object?>.of(base)..['port'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
