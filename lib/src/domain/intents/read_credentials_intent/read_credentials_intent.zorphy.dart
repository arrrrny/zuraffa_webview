// dart format width=80
part of 'read_credentials_intent.dart';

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

class ReadCredentialsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadCredentialsIntent({
    required this.host,
    required this.realm,
    this.requestNonce,
  });

  final String host;

  final String realm;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<ReadCredentialsIntent> descriptor =
      _ReadCredentialsIntentDescriptor._();

  static ZorphyBoundaryResult<ReadCredentialsIntent> fromWire(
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
      return BoundaryErr<ReadCredentialsIntent>(
        targetType: 'ReadCredentialsIntent',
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
        if (!<String>{'host', 'realm', 'requestNonce', 'kind'}.contains(key)) {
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
    final Object? raw_host = rawMap['host'];
    final String? _host = _boundaryAs<String>(raw_host, '/host', violations);
    final Object? raw_realm = rawMap['realm'];
    final String? _realm = _boundaryAs<String>(raw_realm, '/realm', violations);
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
      return BoundaryErr<ReadCredentialsIntent>(
        targetType: 'ReadCredentialsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadCredentialsIntent>(
      ReadCredentialsIntent(
        host: _host!,
        realm: _realm!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'ReadCredentialsIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_credentials_intent',
      'host': this.host,
      'realm': this.realm,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'host': this.host,
    'realm': this.realm,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _ReadCredentialsIntentDescriptor
    implements ZorphyIntentDescriptor<ReadCredentialsIntent> {
  const _ReadCredentialsIntentDescriptor._();

  String get intentName => r'ReadCredentialsIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadCredentialsIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadCredentialsIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadCredentialsIntent.fromWire(raw);
  }
}

class ReadCredentialsIntentMockData {
  ReadCredentialsIntentMockData._();

  static ReadCredentialsIntent single({int seed = 0, int depth = 0}) {
    return ReadCredentialsIntent(
      host: 'host-${seed}',
      realm: 'realm-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static ReadCredentialsIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadCredentialsIntent> list({int count = 10}) {
    return List<ReadCredentialsIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadCredentialsIntentWireFixtures {
  ReadCredentialsIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadCredentialsIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('host'));
    maps.add(Map<String, Object?>.of(base)..['host'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('realm'));
    maps.add(Map<String, Object?>.of(base)..['realm'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
