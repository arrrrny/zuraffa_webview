// dart format width=80
part of 'auth_credentials.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class AuthCredentials
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const AuthCredentials.fromTrusted({
    required this.host,
    required this.realm,
    required this.username,
    required this.password,
  });

  final String host;

  final String realm;

  final String username;

  final String password;

  static const AuthCredentialsLenses lenses = AuthCredentialsLenses();

  static const String hostPointer = '/host';

  static const String realmPointer = '/realm';

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  AuthCredentialsCopyWith get copyWith => _AuthCredentialsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthCredentials &&
        this.host == other.host &&
        this.realm == other.realm &&
        this.username == other.username &&
        this.password == other.password;
  }

  @override
  int get hashCode => Object.hashAll([host, realm, username, password]);

  @override
  String toString() =>
      'AuthCredentials(host: ${host}, realm: ${realm}, username: ${username}, password: ${password})';

  static ZorphyBoundaryResult<AuthCredentials> fromWire(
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
      return BoundaryErr<AuthCredentials>(
        targetType: 'AuthCredentials',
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
        if (!<String>{'host', 'realm', 'username', 'password'}.contains(key)) {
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
    final String? _host = _boundaryAs<String>(
      raw_host,
      hostPointer,
      violations,
    );
    final Object? raw_realm = rawMap['realm'];
    final String? _realm = _boundaryAs<String>(
      raw_realm,
      realmPointer,
      violations,
    );
    final Object? raw_username = rawMap['username'];
    final String? _username = _boundaryAs<String>(
      raw_username,
      usernamePointer,
      violations,
    );
    final Object? raw_password = rawMap['password'];
    final String? _password = _boundaryAs<String>(
      raw_password,
      passwordPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<AuthCredentials>(
        targetType: 'AuthCredentials',
        violations: violations,
      );
    }
    return BoundaryOk<AuthCredentials>(
      AuthCredentials.fromTrusted(
        host: _host!,
        realm: _realm!,
        username: _username!,
        password: _password!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AuthCredentials',
      );
    }
    final map = <String, Object?>{};
    map['host'] = this.host;
    map['realm'] = this.realm;
    map['username'] = this.username;
    map['password'] = this.password;
    return map;
  }

  static ZorphyBoundaryResult<AuthCredentials> fromJson(
    Map<String, dynamic> json,
  ) {
    return AuthCredentials.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AuthCredentials].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AuthCredentials, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      hostPointer => ZorphyLens<AuthCredentials, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      realmPointer => ZorphyLens<AuthCredentials, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String),
      ),
      usernamePointer => ZorphyLens<AuthCredentials, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String),
      ),
      passwordPointer => ZorphyLens<AuthCredentials, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class AuthCredentialsCopyWith {
  AuthCredentials call({
    String? host,
    String? realm,
    String? username,
    String? password,
  });
}

final class _AuthCredentialsCopyWith implements AuthCredentialsCopyWith {
  const _AuthCredentialsCopyWith(this._value);

  final AuthCredentials _value;

  @override
  AuthCredentials call({
    Object? host,
    Object? realm,
    Object? username,
    Object? password,
  }) {
    _value;
    return AuthCredentials.fromTrusted(
      host: host == null ? _value.host : host as String,
      realm: realm == null ? _value.realm : realm as String,
      username: username == null ? _value.username : username as String,
      password: password == null ? _value.password : password as String,
    );
  }
}

class AuthCredentialsMockData {
  AuthCredentialsMockData._();

  static AuthCredentials single({int seed = 0, int depth = 0}) {
    return AuthCredentials.fromTrusted(
      host: 'host-${seed}',
      realm: 'realm-${seed}',
      username: 'username-${seed}',
      password: 'password-${seed}',
    );
  }

  static AuthCredentials? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AuthCredentials> list({int count = 10}) {
    return List<AuthCredentials>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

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

/// Typed lenses over [AuthCredentials] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AuthCredentials.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AuthCredentialsLenses {
  const AuthCredentialsLenses();

  ZorphyLens<AuthCredentials, String> get host =>
      const ZorphyLens<AuthCredentials, String>(
        path: AuthCredentials.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(AuthCredentials root) => root.host;

  static AuthCredentials _setHost(AuthCredentials root, String value) =>
      root.copyWith(host: value);

  ZorphyLens<AuthCredentials, String> get realm =>
      const ZorphyLens<AuthCredentials, String>(
        path: AuthCredentials.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String _getRealm(AuthCredentials root) => root.realm;

  static AuthCredentials _setRealm(AuthCredentials root, String value) =>
      root.copyWith(realm: value);

  ZorphyLens<AuthCredentials, String> get username =>
      const ZorphyLens<AuthCredentials, String>(
        path: AuthCredentials.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String _getUsername(AuthCredentials root) => root.username;

  static AuthCredentials _setUsername(AuthCredentials root, String value) =>
      root.copyWith(username: value);

  ZorphyLens<AuthCredentials, String> get password =>
      const ZorphyLens<AuthCredentials, String>(
        path: AuthCredentials.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String _getPassword(AuthCredentials root) => root.password;

  static AuthCredentials _setPassword(AuthCredentials root, String value) =>
      root.copyWith(password: value);
}

/// Typed field descriptors over [AuthCredentials] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AuthCredentialsFields.all`.
abstract final class AuthCredentialsFields {
  static const ZorphyField<AuthCredentials, String> host =
      ZorphyField<AuthCredentials, String>(
        name: 'host',
        jsonKey: 'host',
        pointer: AuthCredentials.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static const ZorphyField<AuthCredentials, String> realm =
      ZorphyField<AuthCredentials, String>(
        name: 'realm',
        jsonKey: 'realm',
        pointer: AuthCredentials.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static const ZorphyField<AuthCredentials, String> username =
      ZorphyField<AuthCredentials, String>(
        name: 'username',
        jsonKey: 'username',
        pointer: AuthCredentials.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static const ZorphyField<AuthCredentials, String> password =
      ZorphyField<AuthCredentials, String>(
        name: 'password',
        jsonKey: 'password',
        pointer: AuthCredentials.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static final List<ZorphyField<AuthCredentials, Object?>> all =
      List.unmodifiable([
        host.asObject,
        realm.asObject,
        username.asObject,
        password.asObject,
      ]);

  static String _getHost(AuthCredentials root) => root.host;

  static AuthCredentials _setHost(AuthCredentials root, String value) =>
      root.copyWith(host: value);

  static String _getRealm(AuthCredentials root) => root.realm;

  static AuthCredentials _setRealm(AuthCredentials root, String value) =>
      root.copyWith(realm: value);

  static String _getUsername(AuthCredentials root) => root.username;

  static AuthCredentials _setUsername(AuthCredentials root, String value) =>
      root.copyWith(username: value);

  static String _getPassword(AuthCredentials root) => root.password;

  static AuthCredentials _setPassword(AuthCredentials root, String value) =>
      root.copyWith(password: value);
}
