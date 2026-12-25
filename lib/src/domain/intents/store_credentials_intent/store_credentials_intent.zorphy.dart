// dart format width=80
part of 'store_credentials_intent.dart';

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

/// Typed lenses over [StoreCredentialsIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StoreCredentialsIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StoreCredentialsIntentLenses {
  const StoreCredentialsIntentLenses();

  ZorphyLens<StoreCredentialsIntent, String> get host =>
      const ZorphyLens<StoreCredentialsIntent, String>(
        path: StoreCredentialsIntent.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(StoreCredentialsIntent root) => root.host;

  static StoreCredentialsIntent _setHost(
    StoreCredentialsIntent root,
    String value,
  ) => root.copyWith(host: value);

  ZorphyLens<StoreCredentialsIntent, String> get realm =>
      const ZorphyLens<StoreCredentialsIntent, String>(
        path: StoreCredentialsIntent.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String _getRealm(StoreCredentialsIntent root) => root.realm;

  static StoreCredentialsIntent _setRealm(
    StoreCredentialsIntent root,
    String value,
  ) => root.copyWith(realm: value);

  ZorphyLens<StoreCredentialsIntent, String> get username =>
      const ZorphyLens<StoreCredentialsIntent, String>(
        path: StoreCredentialsIntent.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String _getUsername(StoreCredentialsIntent root) => root.username;

  static StoreCredentialsIntent _setUsername(
    StoreCredentialsIntent root,
    String value,
  ) => root.copyWith(username: value);

  ZorphyLens<StoreCredentialsIntent, String> get password =>
      const ZorphyLens<StoreCredentialsIntent, String>(
        path: StoreCredentialsIntent.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String _getPassword(StoreCredentialsIntent root) => root.password;

  static StoreCredentialsIntent _setPassword(
    StoreCredentialsIntent root,
    String value,
  ) => root.copyWith(password: value);
}

final class StoreCredentialsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StoreCredentialsIntent({
    required this.host,
    required this.realm,
    required this.username,
    required this.password,
  });

  final String host;

  final String realm;

  final String username;

  final String password;

  static const ZorphyIntentDescriptor<StoreCredentialsIntent> descriptor =
      _StoreCredentialsIntentDescriptor._();

  static const StoreCredentialsIntentLenses lenses =
      StoreCredentialsIntentLenses();

  static const String hostPointer = '/host';

  static const String realmPointer = '/realm';

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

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
    final Object? tag = rawMap['kind'];
    if (tag != 'store_credentials_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'store_credentials_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'host',
          'realm',
          'username',
          'password',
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
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'host': this.host,
    'realm': this.realm,
    'username': this.username,
    'password': this.password,
  });

  StoreCredentialsIntentCopyWith get copyWith =>
      _StoreCredentialsIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StoreCredentialsIntent &&
        this.host == other.host &&
        this.realm == other.realm &&
        this.username == other.username &&
        this.password == other.password;
  }

  @override
  int get hashCode => Object.hashAll([host, realm, username, password]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StoreCredentialsIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StoreCredentialsIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      hostPointer => ZorphyLens<StoreCredentialsIntent, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      realmPointer => ZorphyLens<StoreCredentialsIntent, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String),
      ),
      usernamePointer => ZorphyLens<StoreCredentialsIntent, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String),
      ),
      passwordPointer => ZorphyLens<StoreCredentialsIntent, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class StoreCredentialsIntentCopyWith {
  StoreCredentialsIntent call({
    String? host,
    String? realm,
    String? username,
    String? password,
  });
}

final class _StoreCredentialsIntentCopyWith
    implements StoreCredentialsIntentCopyWith {
  const _StoreCredentialsIntentCopyWith(this._value);

  final StoreCredentialsIntent _value;

  @override
  StoreCredentialsIntent call({
    Object? host,
    Object? realm,
    Object? username,
    Object? password,
  }) {
    _value;
    return StoreCredentialsIntent(
      host: host == null ? _value.host : host as String,
      realm: realm == null ? _value.realm : realm as String,
      username: username == null ? _value.username : username as String,
      password: password == null ? _value.password : password as String,
    );
  }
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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StoreCredentialsIntentMockData {
  StoreCredentialsIntentMockData._();

  static StoreCredentialsIntent single({int seed = 0, int depth = 0}) {
    return StoreCredentialsIntent(
      host: 'host-${seed}',
      realm: 'realm-${seed}',
      username: 'username-${seed}',
      password: 'password-${seed}',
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
    return maps;
  }
}

final class StoreCredentialsIntentWireCodecs {
  StoreCredentialsIntentWireCodecs._();

  static final ZorphyWireCodecTable<StoreCredentialsIntent> table =
      ZorphyWireCodecTable<StoreCredentialsIntent>(
        <ZorphyWireCodecEntry<StoreCredentialsIntent>>[
          ZorphyWireCodecEntry<StoreCredentialsIntent>(
            typeName: 'store_credentials_intent',
            matches: (Object? value) => value is StoreCredentialsIntent,
            encode: (StoreCredentialsIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StoreCredentialsIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
