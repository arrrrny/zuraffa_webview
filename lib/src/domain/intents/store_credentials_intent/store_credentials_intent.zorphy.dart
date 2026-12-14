// dart format width=80
part of 'store_credentials_intent.dart';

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

class StoreCredentialsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StoreCredentialsIntent({
    required this.host,
    required this.realm,
    required this.username,
    required this.password,
    this.requestNonce,
  });

  final String host;

  final String realm;

  final String username;

  final String password;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<StoreCredentialsIntent> descriptor =
      _StoreCredentialsIntentDescriptor._();

  static ZorphyBoundaryResult<StoreCredentialsIntent> fromWire(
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
      return BoundaryErr<StoreCredentialsIntent>(
        targetType: 'StoreCredentialsIntent',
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
          'host',
          'realm',
          'username',
          'password',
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
    final Object? raw_host = rawMap['host'];
    final String? _host = _boundaryAs<String>(raw_host, '/host', violations);
    final Object? raw_realm = rawMap['realm'];
    final String? _realm = _boundaryAs<String>(raw_realm, '/realm', violations);
    final Object? raw_username = rawMap['username'];
    final String? _username = _boundaryAs<String>(
      raw_username,
      '/username',
      violations,
    );
    final Object? raw_password = rawMap['password'];
    final String? _password = _boundaryAs<String>(
      raw_password,
      '/password',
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
      return BoundaryErr<StoreCredentialsIntent>(
        targetType: 'StoreCredentialsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StoreCredentialsIntent>(
      StoreCredentialsIntent(
        host: _host!,
        realm: _realm!,
        username: _username!,
        password: _password!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'StoreCredentialsIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'store_credentials_intent',
      'host': this.host,
      'realm': this.realm,
      'username': this.username,
      'password': this.password,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'host': this.host,
    'realm': this.realm,
    'username': this.username,
    'password': this.password,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _StoreCredentialsIntentDescriptor
    implements ZorphyIntentDescriptor<StoreCredentialsIntent> {
  const _StoreCredentialsIntentDescriptor._();

  String get intentName => r'StoreCredentialsIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StoreCredentialsIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StoreCredentialsIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StoreCredentialsIntent.fromWire(raw);
  }
}

class StoreCredentialsIntentMockData {
  StoreCredentialsIntentMockData._();

  static StoreCredentialsIntent single({int seed = 0, int depth = 0}) {
    return StoreCredentialsIntent(
      host: 'host-${seed}',
      realm: 'realm-${seed}',
      username: 'username-${seed}',
      password: 'password-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static StoreCredentialsIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StoreCredentialsIntent> list({int count = 10}) {
    return List<StoreCredentialsIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StoreCredentialsIntentWireFixtures {
  StoreCredentialsIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StoreCredentialsIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('host'));
    maps.add(Map<String, Object?>.of(base)..['host'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('realm'));
    maps.add(Map<String, Object?>.of(base)..['realm'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('username'));
    maps.add(Map<String, Object?>.of(base)..['username'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('password'));
    maps.add(Map<String, Object?>.of(base)..['password'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
