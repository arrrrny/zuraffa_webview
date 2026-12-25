// dart format width=80
part of 'auth_credentials.dart';

// ignore_for_file: type=lint
typedef AuthCredentialsKey = ({String host, String realm, String username});

final class AuthCredentials
    implements
        ZorphyEntityBase<AuthCredentialsKey>,
        ZorphyBoundedWireEncodable {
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

  static const ZorphyCompositeKeyDescriptor<AuthCredentials, AuthCredentialsKey>
  descriptor = _AuthCredentialsDescriptor._();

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
      'AuthCredentials(host: ${host}, realm: ${realm}, username: <redacted>, password: <redacted>)';

  AuthCredentialsKey get principalKey =>
      (host: host, realm: realm, username: username);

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
    } else if (persistedVersion > 2) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 2',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 2) {
      rawMap = migrateAuthCredentialsWire(rawMap, persistedVersion);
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
    map['schemaVersion'] = 2;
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

final class AuthCredentialsPatch implements ZorphyPatch<AuthCredentials> {
  AuthCredentialsPatch({
    PatchValue<String> host = const PatchValue.unchanged(),
    PatchValue<String> realm = const PatchValue.unchanged(),
    PatchValue<String> username = const PatchValue.unchanged(),
    PatchValue<String> password = const PatchValue.unchanged(),
  }) : host = host,
       realm = realm,
       username = username,
       password = password;

  final PatchValue<String> host;

  final PatchValue<String> realm;

  final PatchValue<String> username;

  final PatchValue<String> password;

  AuthCredentialsPatch withHost(String value) {
    return AuthCredentialsPatch(
      host: PatchValue.set(value),
      realm: this.realm,
      username: this.username,
      password: this.password,
    );
  }

  AuthCredentialsPatch withRealm(String value) {
    return AuthCredentialsPatch(
      host: this.host,
      realm: PatchValue.set(value),
      username: this.username,
      password: this.password,
    );
  }

  AuthCredentialsPatch withUsername(String value) {
    return AuthCredentialsPatch(
      host: this.host,
      realm: this.realm,
      username: PatchValue.set(value),
      password: this.password,
    );
  }

  AuthCredentialsPatch withPassword(String value) {
    return AuthCredentialsPatch(
      host: this.host,
      realm: this.realm,
      username: this.username,
      password: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return host.isUnchanged &&
        realm.isUnchanged &&
        username.isUnchanged &&
        password.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.host.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? AuthCredentials.hostPointer
            : '${AuthCredentials.hostPointer}$pointer',
      );
    }
    for (final pointer in this.realm.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? AuthCredentials.realmPointer
            : '${AuthCredentials.realmPointer}$pointer',
      );
    }
    for (final pointer in this.username.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? AuthCredentials.usernamePointer
            : '${AuthCredentials.usernamePointer}$pointer',
      );
    }
    for (final pointer in this.password.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? AuthCredentials.passwordPointer
            : '${AuthCredentials.passwordPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  AuthCredentials apply(covariant AuthCredentials target) {
    if (isEmpty) return target;
    return target.copyWith(
      host: this.host.isUnchanged ? target.host : this.host.valueOrNull,
      realm: this.realm.isUnchanged ? target.realm : this.realm.valueOrNull,
      username: this.username.isUnchanged
          ? target.username
          : this.username.valueOrNull,
      password: this.password.isUnchanged
          ? target.password
          : this.password.valueOrNull,
    );
  }

  @override
  AuthCredentialsPatch compose(ZorphyPatch<AuthCredentials> next) {
    if (next.isEmpty) return this;
    if (next is! AuthCredentialsPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'AuthCredentialsPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return AuthCredentialsPatch(
      host: next.host.isUnchanged ? this.host : next.host,
      realm: next.realm.isUnchanged ? this.realm : next.realm,
      username: next.username.isUnchanged ? this.username : next.username,
      password: next.password.isUnchanged ? this.password : next.password,
    );
  }

  @override
  AuthCredentialsPatch invert(AuthCredentials before) {
    return AuthCredentialsPatch(
      host: this.host.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.host),
      realm: this.realm.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.realm),
      username: this.username.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.username),
      password: this.password.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.password),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.host.isSet) wire['host'] = this.host.valueOrNull;
    if (this.realm.isSet) wire['realm'] = this.realm.valueOrNull;
    if (this.username.isSet) wire['username'] = this.username.valueOrNull;
    if (this.password.isSet) wire['password'] = this.password.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'AuthCredentials',
      'patchKind': 'AuthCredentials',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static AuthCredentialsPatch diff(
    AuthCredentials previous,
    AuthCredentials next,
  ) {
    if (identical(previous, next)) return AuthCredentialsPatch();
    final patch_host = previous.host != next.host
        ? PatchValue<String>.set(next.host)
        : const PatchValue<String>.unchanged();
    final patch_realm = previous.realm != next.realm
        ? PatchValue<String>.set(next.realm)
        : const PatchValue<String>.unchanged();
    final patch_username = previous.username != next.username
        ? PatchValue<String>.set(next.username)
        : const PatchValue<String>.unchanged();
    final patch_password = previous.password != next.password
        ? PatchValue<String>.set(next.password)
        : const PatchValue<String>.unchanged();
    return AuthCredentialsPatch(
      host: patch_host,
      realm: patch_realm,
      username: patch_username,
      password: patch_password,
    );
  }

  static ZorphyBoundaryResult<AuthCredentialsPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? hostValue;
    if (ops != null && ops.containsKey('host')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['host'],
        '$prefix/host',
        violations,
      );
      hostValue = (() {
        final hostDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/host',
          violations,
        );
        return hostDecoded == null ? null : PatchValue<String>.set(hostDecoded);
      })();
    }
    PatchValue<String>? realmValue;
    if (ops != null && ops.containsKey('realm')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['realm'],
        '$prefix/realm',
        violations,
      );
      realmValue = (() {
        final realmDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/realm',
          violations,
        );
        return realmDecoded == null
            ? null
            : PatchValue<String>.set(realmDecoded);
      })();
    }
    PatchValue<String>? usernameValue;
    if (ops != null && ops.containsKey('username')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['username'],
        '$prefix/username',
        violations,
      );
      usernameValue = (() {
        final usernameDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/username',
          violations,
        );
        return usernameDecoded == null
            ? null
            : PatchValue<String>.set(usernameDecoded);
      })();
    }
    PatchValue<String>? passwordValue;
    if (ops != null && ops.containsKey('password')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['password'],
        '$prefix/password',
        violations,
      );
      passwordValue = (() {
        final passwordDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/password',
          violations,
        );
        return passwordDecoded == null
            ? null
            : PatchValue<String>.set(passwordDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<AuthCredentialsPatch>(
        targetType: 'AuthCredentialsPatch',
        violations: violations,
      );
    }
    return BoundaryOk<AuthCredentialsPatch>(
      AuthCredentialsPatch(
        host: hostValue ?? const PatchValue<String>.unchanged(),
        realm: realmValue ?? const PatchValue<String>.unchanged(),
        username: usernameValue ?? const PatchValue<String>.unchanged(),
        password: passwordValue ?? const PatchValue<String>.unchanged(),
      ),
    );
  }
}

class AuthCredentialsMockData {
  AuthCredentialsMockData._();

  static AuthCredentials single({
    int seed = 0,
    int depth = 0,
    AuthCredentialsKey? key,
  }) {
    return AuthCredentials.fromTrusted(
      host: key != null ? key.host : 'host-${seed}',
      realm: key != null ? key.realm : 'realm-${seed}',
      username: key != null ? key.username : 'username-${seed}',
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

  static AuthCredentialsPatch samplePatch() {
    var patch = AuthCredentialsPatch();
    patch = patch.withHost('host-${0}');
    patch = patch.withRealm('realm-${0}');
    patch = patch.withUsername('username-${0}');
    patch = patch.withPassword('password-${0}');
    return patch;
  }
}

class AuthCredentialsWireFixtures {
  AuthCredentialsWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return AuthCredentialsMockData.single(seed: seed).toWire();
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

  static const AuthCredentialsKeyField key = AuthCredentialsKeyField();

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

/// The composite principal-key field of [AuthCredentials]
/// (zorphy#997).
final class AuthCredentialsKeyField {
  const AuthCredentialsKeyField();

  ZorphyFilter<AuthCredentials> equals({
    required String host,
    required String realm,
    required String username,
  }) {
    return ZorphyAnd<AuthCredentials>(<ZorphyFilter<AuthCredentials>>[
      AuthCredentialsFields.host.equals(host),
      AuthCredentialsFields.realm.equals(realm),
      AuthCredentialsFields.username.equals(username),
    ]);
  }

  ZorphyFilter<AuthCredentials> isIn(Iterable<AuthCredentialsKey> keys) {
    return ZorphyOr<AuthCredentials>([
      for (final key in keys)
        equals(host: key.host, realm: key.realm, username: key.username),
    ]);
  }

  ZorphyKeySort<AuthCredentials> asc({bool nullsFirst = false}) {
    return ZorphyKeySort<AuthCredentials>(
      components: [
        AuthCredentialsFields.host.asObject,
        AuthCredentialsFields.realm.asObject,
        AuthCredentialsFields.username.asObject,
      ],
      nullsFirst: nullsFirst,
    );
  }

  ZorphyKeySort<AuthCredentials> desc({bool nullsFirst = false}) {
    return ZorphyKeySort<AuthCredentials>(
      components: [
        AuthCredentialsFields.host.asObject,
        AuthCredentialsFields.realm.asObject,
        AuthCredentialsFields.username.asObject,
      ],
      descending: true,
      nullsFirst: nullsFirst,
    );
  }
}

/// The reflection-free descriptor for [AuthCredentials] (issue #251).
final class _AuthCredentialsDescriptor
    implements
        ZorphyCompositeKeyDescriptor<AuthCredentials, AuthCredentialsKey>,
        ZorphyPatchWireDecodable<AuthCredentials>,
        ZorphyKeyMapDigestible<AuthCredentials>,
        ZorphyCompositeKeyDigestible<AuthCredentials, AuthCredentialsKey> {
  const _AuthCredentialsDescriptor._();

  String get typeName {
    return 'AuthCredentials';
  }

  int get schemaVersion {
    return 2;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return migrateAuthCredentialsWire;
  }

  List<Field<AuthCredentials, Object?>> get principalKeyFields {
    return [
      Field<AuthCredentials, Object?>(
        'host',
        (entity) => entity.host,
        (entity, value) => entity.copyWith(host: value as String),
      ),
      Field<AuthCredentials, Object?>(
        'realm',
        (entity) => entity.realm,
        (entity, value) => entity.copyWith(realm: value as String),
      ),
      Field<AuthCredentials, Object?>(
        'username',
        (entity) => entity.username,
        (entity, value) => entity.copyWith(username: value as String),
      ),
    ];
  }

  Map<String, Object?> encodeKey(AuthCredentials entity) {
    return <String, Object?>{
      'host': entity.host,
      'realm': entity.realm,
      'username': entity.username,
    };
  }

  ZorphyBoundaryResult<void> validateKey(AuthCredentials entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'AuthCredentials',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(AuthCredentials entity) {
    return _keySegment('host', entity.host) +
        _keySegment('realm', entity.realm) +
        _keySegment('username', entity.username);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  String keyDigestOf(AuthCredentialsKey key) {
    return _keySegment('host', key.host) +
        _keySegment('realm', key.realm) +
        _keySegment('username', key.username);
  }

  Object? keyComponent(AuthCredentials entity, String field) {
    switch (field) {
      case 'host':
        return entity.host;
      case 'realm':
        return entity.realm;
      case 'username':
        return entity.username;
    }
    return null;
  }

  ZorphyBoundaryResult<AuthCredentialsKey> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['host'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: AuthCredentials.hostPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c1 = key['realm'];
    if (c1 is! String) {
      violations.add(
        FieldViolation(
          path: AuthCredentials.realmPointer,
          expected: 'String',
          actual: c1 == null ? 'null' : c1.runtimeType.toString(),
          code: c1 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    final c2 = key['username'];
    if (c2 is! String) {
      violations.add(
        FieldViolation(
          path: AuthCredentials.usernamePointer,
          expected: 'String',
          actual: c2 == null ? 'null' : c2.runtimeType.toString(),
          code: c2 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'AuthCredentials',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk((
      host: c0 as String,
      realm: c1 as String,
      username: c2 as String,
    ));
  }

  List<Field<AuthCredentials, Object?>> get fields {
    return [
      Field<AuthCredentials, Object?>(
        'host',
        (entity) => entity.host,
        (entity, value) => entity.copyWith(host: value as String),
      ),
      Field<AuthCredentials, Object?>(
        'realm',
        (entity) => entity.realm,
        (entity, value) => entity.copyWith(realm: value as String),
      ),
      Field<AuthCredentials, Object?>(
        'username',
        (entity) => entity.username,
        (entity, value) => entity.copyWith(username: value as String),
      ),
      Field<AuthCredentials, Object?>(
        'password',
        (entity) => entity.password,
        (entity, value) => entity.copyWith(password: value as String),
      ),
    ];
  }

  List<ZorphyIndex<AuthCredentials>> get indexes {
    return const <ZorphyIndex<AuthCredentials>>[];
  }

  ZorphyPatch<AuthCredentials> diff(
    AuthCredentials previous,
    AuthCredentials next,
  ) {
    return AuthCredentialsPatch.diff(previous, next);
  }

  AuthCredentials applyPatch(
    AuthCredentials entity,
    ZorphyPatch<AuthCredentials> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(AuthCredentials entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<AuthCredentials> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return AuthCredentials.fromWire(raw, mode: mode);
  }

  ZorphyBoundaryResult<ZorphyPatch<AuthCredentials>> patchFromWire(
    Map<String, Object?> raw,
  ) {
    return AuthCredentialsPatch.fromWire(raw)
        .fold<ZorphyBoundaryResult<ZorphyPatch<AuthCredentials>>>(
          (value) => BoundaryOk<ZorphyPatch<AuthCredentials>>(value),
          (error) => BoundaryErr<ZorphyPatch<AuthCredentials>>(
            targetType: error.targetType,
            violations: error.violations,
          ),
        );
  }

  ZorphyBoundaryResult<String> keyDigestFromMap(Map<String, Object?> key) {
    final decoded = decodeKey(key);
    return decoded.fold<ZorphyBoundaryResult<String>>(
      (value) => BoundaryOk<String>(
        _keySegment('host', value.host) +
            _keySegment('realm', value.realm) +
            _keySegment('username', value.username),
      ),
      (error) => BoundaryErr<String>(
        targetType: error.targetType,
        violations: error.violations,
      ),
    );
  }

  Field<AuthCredentials, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<AuthCredentials> a,
    ZorphyPatch<AuthCredentials> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<AuthCredentials> composePatches(
    ZorphyPatch<AuthCredentials> base,
    ZorphyPatch<AuthCredentials> next,
  ) {
    return base.compose(next);
  }
}
