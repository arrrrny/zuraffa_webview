// dart format width=80
part of 'auth_challenge_response.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

sealed class AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const AuthChallengeResponse();

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  static const String certificateChainJsonPointer = '/certificateChainJson';

  static const String keyJsonPointer = '/keyJson';

  static ZorphyBoundaryResult<AuthChallengeResponse> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'http_auth_provided':
          return HttpAuthProvided.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'http_auth_cancelled':
          return HttpAuthCancelled.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'client_cert_provided':
          return ClientCertProvided.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'client_cert_cancelled':
          return ClientCertCancelled.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'server_trust_accepted':
          return ServerTrustAccepted.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'server_trust_rejected':
          return ServerTrustRejected.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'ssl_error_proceeded':
          return SslErrorProceeded.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'ssl_error_cancelled':
          return SslErrorCancelled.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'safe_browsing_allowed':
          return SafeBrowsingAllowed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'safe_browsing_blocked':
          return SafeBrowsingBlocked.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<AuthChallengeResponse>>(
            (value) => BoundaryOk<AuthChallengeResponse>(value),
            (error) => BoundaryErr<AuthChallengeResponse>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<AuthChallengeResponse>(
      targetType: 'AuthChallengeResponse',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: http_auth_provided, http_auth_cancelled, client_cert_provided, client_cert_cancelled, server_trust_accepted, server_trust_rejected, ssl_error_proceeded, ssl_error_cancelled, safe_browsing_allowed, safe_browsing_blocked)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<AuthChallengeResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return AuthChallengeResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AuthChallengeResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AuthChallengeResponse, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      usernamePointer => ZorphyLens<AuthChallengeResponse, Object?>(
        path: usernamePointer,
        get: (root) => switch (root) {
          HttpAuthProvided _node => _node.username,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthProvided _node => _node.copyWith(username: value as String),
          _ => root,
        },
      ),
      passwordPointer => ZorphyLens<AuthChallengeResponse, Object?>(
        path: passwordPointer,
        get: (root) => switch (root) {
          HttpAuthProvided _node => _node.password,
          _ => null,
        },
        set: (root, value) => switch (root) {
          HttpAuthProvided _node => _node.copyWith(password: value as String),
          _ => root,
        },
      ),
      certificateChainJsonPointer => ZorphyLens<AuthChallengeResponse, Object?>(
        path: certificateChainJsonPointer,
        get: (root) => switch (root) {
          ClientCertProvided _node => _node.certificateChainJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ClientCertProvided _node => _node.copyWith(
            certificateChainJson: value as String,
          ),
          _ => root,
        },
      ),
      keyJsonPointer => ZorphyLens<AuthChallengeResponse, Object?>(
        path: keyJsonPointer,
        get: (root) => switch (root) {
          ClientCertProvided _node => _node.keyJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          ClientCertProvided _node => _node.copyWith(keyJson: value as String?),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class HttpAuthProvided extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HttpAuthProvided.fromTrusted({
    required this.username,
    required this.password,
  });

  final String username;

  final String password;

  static const HttpAuthProvidedLenses lenses = HttpAuthProvidedLenses();

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  HttpAuthProvidedCopyWith get copyWith => _HttpAuthProvidedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HttpAuthProvided &&
        this.username == other.username &&
        this.password == other.password;
  }

  @override
  int get hashCode => Object.hashAll([username, password]);

  @override
  String toString() =>
      'HttpAuthProvided(username: <redacted>, password: <redacted>)';

  static ZorphyBoundaryResult<HttpAuthProvided> fromWire(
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
      return BoundaryErr<HttpAuthProvided>(
        targetType: 'HttpAuthProvided',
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
        if (!<String>{'username', 'password', 'kind'}.contains(key)) {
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
      return BoundaryErr<HttpAuthProvided>(
        targetType: 'HttpAuthProvided',
        violations: violations,
      );
    }
    return BoundaryOk<HttpAuthProvided>(
      HttpAuthProvided.fromTrusted(username: _username!, password: _password!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HttpAuthProvided',
      );
    }
    final map = <String, Object?>{'kind': 'http_auth_provided'};
    map['username'] = this.username;
    map['password'] = this.password;
    return map;
  }

  static ZorphyBoundaryResult<HttpAuthProvided> fromJson(
    Map<String, dynamic> json,
  ) {
    return HttpAuthProvided.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HttpAuthProvided].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HttpAuthProvided, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      usernamePointer => ZorphyLens<HttpAuthProvided, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String),
      ),
      passwordPointer => ZorphyLens<HttpAuthProvided, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class HttpAuthProvidedCopyWith {
  HttpAuthProvided call({String? username, String? password});
}

final class _HttpAuthProvidedCopyWith implements HttpAuthProvidedCopyWith {
  const _HttpAuthProvidedCopyWith(this._value);

  final HttpAuthProvided _value;

  @override
  HttpAuthProvided call({Object? username, Object? password}) {
    _value;
    return HttpAuthProvided.fromTrusted(
      username: username == null ? _value.username : username as String,
      password: password == null ? _value.password : password as String,
    );
  }
}

final class HttpAuthCancelled extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const HttpAuthCancelled.fromTrusted();

  const HttpAuthCancelled();

  HttpAuthCancelledCopyWith get copyWith => _HttpAuthCancelledCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HttpAuthCancelled;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'HttpAuthCancelled';

  static ZorphyBoundaryResult<HttpAuthCancelled> fromWire(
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
      return BoundaryErr<HttpAuthCancelled>(
        targetType: 'HttpAuthCancelled',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<HttpAuthCancelled>(
        targetType: 'HttpAuthCancelled',
        violations: violations,
      );
    }
    return BoundaryOk<HttpAuthCancelled>(HttpAuthCancelled.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HttpAuthCancelled',
      );
    }
    final map = <String, Object?>{'kind': 'http_auth_cancelled'};
    return map;
  }

  static ZorphyBoundaryResult<HttpAuthCancelled> fromJson(
    Map<String, dynamic> json,
  ) {
    return HttpAuthCancelled.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HttpAuthCancelled].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HttpAuthCancelled, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class HttpAuthCancelledCopyWith {
  HttpAuthCancelled call();
}

final class _HttpAuthCancelledCopyWith implements HttpAuthCancelledCopyWith {
  const _HttpAuthCancelledCopyWith(this._value);

  final HttpAuthCancelled _value;

  @override
  HttpAuthCancelled call() {
    _value;
    return HttpAuthCancelled.fromTrusted();
  }
}

final class ClientCertProvided extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ClientCertProvided.fromTrusted({
    required this.certificateChainJson,
    this.keyJson,
  });

  final String certificateChainJson;

  final String? keyJson;

  static const ClientCertProvidedLenses lenses = ClientCertProvidedLenses();

  static const String certificateChainJsonPointer = '/certificateChainJson';

  static const String keyJsonPointer = '/keyJson';

  ClientCertProvidedCopyWith get copyWith => _ClientCertProvidedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClientCertProvided &&
        this.certificateChainJson == other.certificateChainJson &&
        this.keyJson == other.keyJson;
  }

  @override
  int get hashCode => Object.hashAll([certificateChainJson, keyJson]);

  @override
  String toString() =>
      'ClientCertProvided(certificateChainJson: <redacted>, keyJson: <redacted>)';

  static ZorphyBoundaryResult<ClientCertProvided> fromWire(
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
      return BoundaryErr<ClientCertProvided>(
        targetType: 'ClientCertProvided',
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
          'certificateChainJson',
          'keyJson',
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
    final Object? raw_certificateChainJson = rawMap['certificateChainJson'];
    final String? _certificateChainJson = _boundaryAs<String>(
      raw_certificateChainJson,
      certificateChainJsonPointer,
      violations,
    );
    final Object? raw_keyJson = rawMap['keyJson'];
    String? _keyJson;
    if (raw_keyJson != null) {
      _keyJson = _boundaryAs<String>(raw_keyJson, keyJsonPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ClientCertProvided>(
        targetType: 'ClientCertProvided',
        violations: violations,
      );
    }
    return BoundaryOk<ClientCertProvided>(
      ClientCertProvided.fromTrusted(
        certificateChainJson: _certificateChainJson!,
        keyJson: _keyJson,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ClientCertProvided',
      );
    }
    final map = <String, Object?>{'kind': 'client_cert_provided'};
    map['certificateChainJson'] = this.certificateChainJson;
    final _keyJson = this.keyJson;
    if (_keyJson != null) {
      map['keyJson'] = _keyJson;
    }
    return map;
  }

  static ZorphyBoundaryResult<ClientCertProvided> fromJson(
    Map<String, dynamic> json,
  ) {
    return ClientCertProvided.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClientCertProvided].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClientCertProvided, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      certificateChainJsonPointer => ZorphyLens<ClientCertProvided, Object?>(
        path: certificateChainJsonPointer,
        get: (root) => root.certificateChainJson,
        set: (root, value) =>
            root.copyWith(certificateChainJson: value as String),
      ),
      keyJsonPointer => ZorphyLens<ClientCertProvided, Object?>(
        path: keyJsonPointer,
        get: (root) => root.keyJson,
        set: (root, value) => root.copyWith(keyJson: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class ClientCertProvidedCopyWith {
  ClientCertProvided call({
    String? certificateChainJson,
    Object? keyJson = _sentinel,
  });
}

final class _ClientCertProvidedCopyWith implements ClientCertProvidedCopyWith {
  const _ClientCertProvidedCopyWith(this._value);

  final ClientCertProvided _value;

  @override
  ClientCertProvided call({
    Object? certificateChainJson,
    Object? keyJson = _sentinel,
  }) {
    _value;
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson == null
          ? _value.certificateChainJson
          : certificateChainJson as String,
      keyJson: _zorphyCopyWithIdentical(keyJson, _sentinel)
          ? _value.keyJson
          : keyJson as String?,
    );
  }
}

final class ClientCertCancelled extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ClientCertCancelled.fromTrusted();

  const ClientCertCancelled();

  ClientCertCancelledCopyWith get copyWith =>
      _ClientCertCancelledCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClientCertCancelled;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'ClientCertCancelled';

  static ZorphyBoundaryResult<ClientCertCancelled> fromWire(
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
      return BoundaryErr<ClientCertCancelled>(
        targetType: 'ClientCertCancelled',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<ClientCertCancelled>(
        targetType: 'ClientCertCancelled',
        violations: violations,
      );
    }
    return BoundaryOk<ClientCertCancelled>(ClientCertCancelled.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ClientCertCancelled',
      );
    }
    final map = <String, Object?>{'kind': 'client_cert_cancelled'};
    return map;
  }

  static ZorphyBoundaryResult<ClientCertCancelled> fromJson(
    Map<String, dynamic> json,
  ) {
    return ClientCertCancelled.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClientCertCancelled].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClientCertCancelled, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ClientCertCancelledCopyWith {
  ClientCertCancelled call();
}

final class _ClientCertCancelledCopyWith
    implements ClientCertCancelledCopyWith {
  const _ClientCertCancelledCopyWith(this._value);

  final ClientCertCancelled _value;

  @override
  ClientCertCancelled call() {
    _value;
    return ClientCertCancelled.fromTrusted();
  }
}

final class ServerTrustAccepted extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ServerTrustAccepted.fromTrusted();

  const ServerTrustAccepted();

  ServerTrustAcceptedCopyWith get copyWith =>
      _ServerTrustAcceptedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServerTrustAccepted;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'ServerTrustAccepted';

  static ZorphyBoundaryResult<ServerTrustAccepted> fromWire(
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
      return BoundaryErr<ServerTrustAccepted>(
        targetType: 'ServerTrustAccepted',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<ServerTrustAccepted>(
        targetType: 'ServerTrustAccepted',
        violations: violations,
      );
    }
    return BoundaryOk<ServerTrustAccepted>(ServerTrustAccepted.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ServerTrustAccepted',
      );
    }
    final map = <String, Object?>{'kind': 'server_trust_accepted'};
    return map;
  }

  static ZorphyBoundaryResult<ServerTrustAccepted> fromJson(
    Map<String, dynamic> json,
  ) {
    return ServerTrustAccepted.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ServerTrustAccepted].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ServerTrustAccepted, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ServerTrustAcceptedCopyWith {
  ServerTrustAccepted call();
}

final class _ServerTrustAcceptedCopyWith
    implements ServerTrustAcceptedCopyWith {
  const _ServerTrustAcceptedCopyWith(this._value);

  final ServerTrustAccepted _value;

  @override
  ServerTrustAccepted call() {
    _value;
    return ServerTrustAccepted.fromTrusted();
  }
}

final class ServerTrustRejected extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const ServerTrustRejected.fromTrusted();

  const ServerTrustRejected();

  ServerTrustRejectedCopyWith get copyWith =>
      _ServerTrustRejectedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServerTrustRejected;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'ServerTrustRejected';

  static ZorphyBoundaryResult<ServerTrustRejected> fromWire(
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
      return BoundaryErr<ServerTrustRejected>(
        targetType: 'ServerTrustRejected',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<ServerTrustRejected>(
        targetType: 'ServerTrustRejected',
        violations: violations,
      );
    }
    return BoundaryOk<ServerTrustRejected>(ServerTrustRejected.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ServerTrustRejected',
      );
    }
    final map = <String, Object?>{'kind': 'server_trust_rejected'};
    return map;
  }

  static ZorphyBoundaryResult<ServerTrustRejected> fromJson(
    Map<String, dynamic> json,
  ) {
    return ServerTrustRejected.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ServerTrustRejected].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ServerTrustRejected, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class ServerTrustRejectedCopyWith {
  ServerTrustRejected call();
}

final class _ServerTrustRejectedCopyWith
    implements ServerTrustRejectedCopyWith {
  const _ServerTrustRejectedCopyWith(this._value);

  final ServerTrustRejected _value;

  @override
  ServerTrustRejected call() {
    _value;
    return ServerTrustRejected.fromTrusted();
  }
}

final class SslErrorProceeded extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SslErrorProceeded.fromTrusted();

  const SslErrorProceeded();

  SslErrorProceededCopyWith get copyWith => _SslErrorProceededCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SslErrorProceeded;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'SslErrorProceeded';

  static ZorphyBoundaryResult<SslErrorProceeded> fromWire(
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
      return BoundaryErr<SslErrorProceeded>(
        targetType: 'SslErrorProceeded',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<SslErrorProceeded>(
        targetType: 'SslErrorProceeded',
        violations: violations,
      );
    }
    return BoundaryOk<SslErrorProceeded>(SslErrorProceeded.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SslErrorProceeded',
      );
    }
    final map = <String, Object?>{'kind': 'ssl_error_proceeded'};
    return map;
  }

  static ZorphyBoundaryResult<SslErrorProceeded> fromJson(
    Map<String, dynamic> json,
  ) {
    return SslErrorProceeded.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SslErrorProceeded].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SslErrorProceeded, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class SslErrorProceededCopyWith {
  SslErrorProceeded call();
}

final class _SslErrorProceededCopyWith implements SslErrorProceededCopyWith {
  const _SslErrorProceededCopyWith(this._value);

  final SslErrorProceeded _value;

  @override
  SslErrorProceeded call() {
    _value;
    return SslErrorProceeded.fromTrusted();
  }
}

final class SslErrorCancelled extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SslErrorCancelled.fromTrusted();

  const SslErrorCancelled();

  SslErrorCancelledCopyWith get copyWith => _SslErrorCancelledCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SslErrorCancelled;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'SslErrorCancelled';

  static ZorphyBoundaryResult<SslErrorCancelled> fromWire(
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
      return BoundaryErr<SslErrorCancelled>(
        targetType: 'SslErrorCancelled',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<SslErrorCancelled>(
        targetType: 'SslErrorCancelled',
        violations: violations,
      );
    }
    return BoundaryOk<SslErrorCancelled>(SslErrorCancelled.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SslErrorCancelled',
      );
    }
    final map = <String, Object?>{'kind': 'ssl_error_cancelled'};
    return map;
  }

  static ZorphyBoundaryResult<SslErrorCancelled> fromJson(
    Map<String, dynamic> json,
  ) {
    return SslErrorCancelled.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SslErrorCancelled].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SslErrorCancelled, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class SslErrorCancelledCopyWith {
  SslErrorCancelled call();
}

final class _SslErrorCancelledCopyWith implements SslErrorCancelledCopyWith {
  const _SslErrorCancelledCopyWith(this._value);

  final SslErrorCancelled _value;

  @override
  SslErrorCancelled call() {
    _value;
    return SslErrorCancelled.fromTrusted();
  }
}

final class SafeBrowsingAllowed extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SafeBrowsingAllowed.fromTrusted();

  const SafeBrowsingAllowed();

  SafeBrowsingAllowedCopyWith get copyWith =>
      _SafeBrowsingAllowedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SafeBrowsingAllowed;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'SafeBrowsingAllowed';

  static ZorphyBoundaryResult<SafeBrowsingAllowed> fromWire(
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
      return BoundaryErr<SafeBrowsingAllowed>(
        targetType: 'SafeBrowsingAllowed',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<SafeBrowsingAllowed>(
        targetType: 'SafeBrowsingAllowed',
        violations: violations,
      );
    }
    return BoundaryOk<SafeBrowsingAllowed>(SafeBrowsingAllowed.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SafeBrowsingAllowed',
      );
    }
    final map = <String, Object?>{'kind': 'safe_browsing_allowed'};
    return map;
  }

  static ZorphyBoundaryResult<SafeBrowsingAllowed> fromJson(
    Map<String, dynamic> json,
  ) {
    return SafeBrowsingAllowed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SafeBrowsingAllowed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SafeBrowsingAllowed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class SafeBrowsingAllowedCopyWith {
  SafeBrowsingAllowed call();
}

final class _SafeBrowsingAllowedCopyWith
    implements SafeBrowsingAllowedCopyWith {
  const _SafeBrowsingAllowedCopyWith(this._value);

  final SafeBrowsingAllowed _value;

  @override
  SafeBrowsingAllowed call() {
    _value;
    return SafeBrowsingAllowed.fromTrusted();
  }
}

final class SafeBrowsingBlocked extends AuthChallengeResponse
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SafeBrowsingBlocked.fromTrusted();

  const SafeBrowsingBlocked();

  SafeBrowsingBlockedCopyWith get copyWith =>
      _SafeBrowsingBlockedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SafeBrowsingBlocked;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'SafeBrowsingBlocked';

  static ZorphyBoundaryResult<SafeBrowsingBlocked> fromWire(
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
      return BoundaryErr<SafeBrowsingBlocked>(
        targetType: 'SafeBrowsingBlocked',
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
        if (!<String>{'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<SafeBrowsingBlocked>(
        targetType: 'SafeBrowsingBlocked',
        violations: violations,
      );
    }
    return BoundaryOk<SafeBrowsingBlocked>(SafeBrowsingBlocked.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SafeBrowsingBlocked',
      );
    }
    final map = <String, Object?>{'kind': 'safe_browsing_blocked'};
    return map;
  }

  static ZorphyBoundaryResult<SafeBrowsingBlocked> fromJson(
    Map<String, dynamic> json,
  ) {
    return SafeBrowsingBlocked.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SafeBrowsingBlocked].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SafeBrowsingBlocked, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class SafeBrowsingBlockedCopyWith {
  SafeBrowsingBlocked call();
}

final class _SafeBrowsingBlockedCopyWith
    implements SafeBrowsingBlockedCopyWith {
  const _SafeBrowsingBlockedCopyWith(this._value);

  final SafeBrowsingBlocked _value;

  @override
  SafeBrowsingBlocked call() {
    _value;
    return SafeBrowsingBlocked.fromTrusted();
  }
}

class AuthChallengeResponseMockData {
  AuthChallengeResponseMockData._();

  static AuthChallengeResponse single({int seed = 0, int depth = 0}) {
    return switch (seed % 10) {
      0 => HttpAuthProvidedMockData.single(seed: seed, depth: depth),
      1 => HttpAuthCancelledMockData.single(seed: seed, depth: depth),
      2 => ClientCertProvidedMockData.single(seed: seed, depth: depth),
      3 => ClientCertCancelledMockData.single(seed: seed, depth: depth),
      4 => ServerTrustAcceptedMockData.single(seed: seed, depth: depth),
      5 => ServerTrustRejectedMockData.single(seed: seed, depth: depth),
      6 => SslErrorProceededMockData.single(seed: seed, depth: depth),
      7 => SslErrorCancelledMockData.single(seed: seed, depth: depth),
      8 => SafeBrowsingAllowedMockData.single(seed: seed, depth: depth),
      9 => SafeBrowsingBlockedMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static AuthChallengeResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AuthChallengeResponse> list({int count = 10}) {
    return List<AuthChallengeResponse>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class HttpAuthProvidedMockData {
  HttpAuthProvidedMockData._();

  static HttpAuthProvided single({int seed = 0, int depth = 0}) {
    return HttpAuthProvided.fromTrusted(
      username: 'username-${seed}',
      password: 'password-${seed}',
    );
  }

  static HttpAuthProvided? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HttpAuthProvided> list({int count = 10}) {
    return List<HttpAuthProvided>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class HttpAuthCancelledMockData {
  HttpAuthCancelledMockData._();

  static HttpAuthCancelled single({int seed = 0, int depth = 0}) {
    return const HttpAuthCancelled();
  }

  static HttpAuthCancelled? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HttpAuthCancelled> list({int count = 10}) {
    return List<HttpAuthCancelled>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClientCertProvidedMockData {
  ClientCertProvidedMockData._();

  static ClientCertProvided single({int seed = 0, int depth = 0}) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: 'certificatechainjson-${seed}',
      keyJson: 'keyjson-${seed}',
    );
  }

  static ClientCertProvided? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClientCertProvided> list({int count = 10}) {
    return List<ClientCertProvided>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClientCertCancelledMockData {
  ClientCertCancelledMockData._();

  static ClientCertCancelled single({int seed = 0, int depth = 0}) {
    return const ClientCertCancelled();
  }

  static ClientCertCancelled? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClientCertCancelled> list({int count = 10}) {
    return List<ClientCertCancelled>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ServerTrustAcceptedMockData {
  ServerTrustAcceptedMockData._();

  static ServerTrustAccepted single({int seed = 0, int depth = 0}) {
    return const ServerTrustAccepted();
  }

  static ServerTrustAccepted? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ServerTrustAccepted> list({int count = 10}) {
    return List<ServerTrustAccepted>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ServerTrustRejectedMockData {
  ServerTrustRejectedMockData._();

  static ServerTrustRejected single({int seed = 0, int depth = 0}) {
    return const ServerTrustRejected();
  }

  static ServerTrustRejected? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ServerTrustRejected> list({int count = 10}) {
    return List<ServerTrustRejected>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SslErrorProceededMockData {
  SslErrorProceededMockData._();

  static SslErrorProceeded single({int seed = 0, int depth = 0}) {
    return const SslErrorProceeded();
  }

  static SslErrorProceeded? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SslErrorProceeded> list({int count = 10}) {
    return List<SslErrorProceeded>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SslErrorCancelledMockData {
  SslErrorCancelledMockData._();

  static SslErrorCancelled single({int seed = 0, int depth = 0}) {
    return const SslErrorCancelled();
  }

  static SslErrorCancelled? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SslErrorCancelled> list({int count = 10}) {
    return List<SslErrorCancelled>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SafeBrowsingAllowedMockData {
  SafeBrowsingAllowedMockData._();

  static SafeBrowsingAllowed single({int seed = 0, int depth = 0}) {
    return const SafeBrowsingAllowed();
  }

  static SafeBrowsingAllowed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SafeBrowsingAllowed> list({int count = 10}) {
    return List<SafeBrowsingAllowed>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SafeBrowsingBlockedMockData {
  SafeBrowsingBlockedMockData._();

  static SafeBrowsingBlocked single({int seed = 0, int depth = 0}) {
    return const SafeBrowsingBlocked();
  }

  static SafeBrowsingBlocked? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SafeBrowsingBlocked> list({int count = 10}) {
    return List<SafeBrowsingBlocked>.generate(
      count,
      (index) => single(seed: index),
    );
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

/// Typed lenses over [HttpAuthProvided] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HttpAuthProvided.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HttpAuthProvidedLenses {
  const HttpAuthProvidedLenses();

  ZorphyLens<HttpAuthProvided, String> get username =>
      const ZorphyLens<HttpAuthProvided, String>(
        path: HttpAuthProvided.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String _getUsername(HttpAuthProvided root) => root.username;

  static HttpAuthProvided _setUsername(HttpAuthProvided root, String value) =>
      root.copyWith(username: value);

  ZorphyLens<HttpAuthProvided, String> get password =>
      const ZorphyLens<HttpAuthProvided, String>(
        path: HttpAuthProvided.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String _getPassword(HttpAuthProvided root) => root.password;

  static HttpAuthProvided _setPassword(HttpAuthProvided root, String value) =>
      root.copyWith(password: value);
}

/// Typed lenses over [ClientCertProvided] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ClientCertProvided.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ClientCertProvidedLenses {
  const ClientCertProvidedLenses();

  ZorphyLens<ClientCertProvided, String> get certificateChainJson =>
      const ZorphyLens<ClientCertProvided, String>(
        path: ClientCertProvided.certificateChainJsonPointer,
        get: _getCertificateChainJson,
        set: _setCertificateChainJson,
      );

  static String _getCertificateChainJson(ClientCertProvided root) =>
      root.certificateChainJson;

  static ClientCertProvided _setCertificateChainJson(
    ClientCertProvided root,
    String value,
  ) => root.copyWith(certificateChainJson: value);

  ZorphyLens<ClientCertProvided, String?> get keyJson =>
      const ZorphyLens<ClientCertProvided, String?>(
        path: ClientCertProvided.keyJsonPointer,
        get: _getKeyJson,
        set: _setKeyJson,
      );

  static String? _getKeyJson(ClientCertProvided root) => root.keyJson;

  static ClientCertProvided _setKeyJson(
    ClientCertProvided root,
    String? value,
  ) => root.copyWith(keyJson: value);
}

/// Typed field descriptors over [HttpAuthProvided] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HttpAuthProvidedFields.all`.
abstract final class HttpAuthProvidedFields {
  static const ZorphyField<HttpAuthProvided, String> username =
      ZorphyField<HttpAuthProvided, String>(
        name: 'username',
        jsonKey: 'username',
        pointer: HttpAuthProvided.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static const ZorphyField<HttpAuthProvided, String> password =
      ZorphyField<HttpAuthProvided, String>(
        name: 'password',
        jsonKey: 'password',
        pointer: HttpAuthProvided.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static final List<ZorphyField<HttpAuthProvided, Object?>> all =
      List.unmodifiable([username.asObject, password.asObject]);

  static String _getUsername(HttpAuthProvided root) => root.username;

  static HttpAuthProvided _setUsername(HttpAuthProvided root, String value) =>
      root.copyWith(username: value);

  static String _getPassword(HttpAuthProvided root) => root.password;

  static HttpAuthProvided _setPassword(HttpAuthProvided root, String value) =>
      root.copyWith(password: value);
}

/// Typed field descriptors over [ClientCertProvided] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ClientCertProvidedFields.all`.
abstract final class ClientCertProvidedFields {
  static const ZorphyField<ClientCertProvided, String> certificateChainJson =
      ZorphyField<ClientCertProvided, String>(
        name: 'certificateChainJson',
        jsonKey: 'certificateChainJson',
        pointer: ClientCertProvided.certificateChainJsonPointer,
        get: _getCertificateChainJson,
        set: _setCertificateChainJson,
      );

  static const ZorphyField<ClientCertProvided, String?> keyJson =
      ZorphyField<ClientCertProvided, String?>(
        name: 'keyJson',
        jsonKey: 'keyJson',
        pointer: ClientCertProvided.keyJsonPointer,
        get: _getKeyJson,
        set: _setKeyJson,
      );

  static final List<ZorphyField<ClientCertProvided, Object?>> all =
      List.unmodifiable([certificateChainJson.asObject, keyJson.asObject]);

  static String _getCertificateChainJson(ClientCertProvided root) =>
      root.certificateChainJson;

  static ClientCertProvided _setCertificateChainJson(
    ClientCertProvided root,
    String value,
  ) => root.copyWith(certificateChainJson: value);

  static String? _getKeyJson(ClientCertProvided root) => root.keyJson;

  static ClientCertProvided _setKeyJson(
    ClientCertProvided root,
    String? value,
  ) => root.copyWith(keyJson: value);
}

extension AuthChallengeResponseWhenE on AuthChallengeResponse {
  T when<T>({
    required T Function(HttpAuthProvided) httpAuthProvided,
    required T Function(HttpAuthCancelled) httpAuthCancelled,
    required T Function(ClientCertProvided) clientCertProvided,
    required T Function(ClientCertCancelled) clientCertCancelled,
    required T Function(ServerTrustAccepted) serverTrustAccepted,
    required T Function(ServerTrustRejected) serverTrustRejected,
    required T Function(SslErrorProceeded) sslErrorProceeded,
    required T Function(SslErrorCancelled) sslErrorCancelled,
    required T Function(SafeBrowsingAllowed) safeBrowsingAllowed,
    required T Function(SafeBrowsingBlocked) safeBrowsingBlocked,
  }) {
    return switch (this) {
      HttpAuthProvided value => httpAuthProvided(value),
      HttpAuthCancelled value => httpAuthCancelled(value),
      ClientCertProvided value => clientCertProvided(value),
      ClientCertCancelled value => clientCertCancelled(value),
      ServerTrustAccepted value => serverTrustAccepted(value),
      ServerTrustRejected value => serverTrustRejected(value),
      SslErrorProceeded value => sslErrorProceeded(value),
      SslErrorCancelled value => sslErrorCancelled(value),
      SafeBrowsingAllowed value => safeBrowsingAllowed(value),
      SafeBrowsingBlocked value => safeBrowsingBlocked(value),
    };
  }

  T maybeWhen<T>({
    T Function(HttpAuthProvided)? httpAuthProvided,
    T Function(HttpAuthCancelled)? httpAuthCancelled,
    T Function(ClientCertProvided)? clientCertProvided,
    T Function(ClientCertCancelled)? clientCertCancelled,
    T Function(ServerTrustAccepted)? serverTrustAccepted,
    T Function(ServerTrustRejected)? serverTrustRejected,
    T Function(SslErrorProceeded)? sslErrorProceeded,
    T Function(SslErrorCancelled)? sslErrorCancelled,
    T Function(SafeBrowsingAllowed)? safeBrowsingAllowed,
    T Function(SafeBrowsingBlocked)? safeBrowsingBlocked,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is HttpAuthProvided) {
      final callback = httpAuthProvided;
      return callback == null ? orElse() : callback(self);
    }
    if (self is HttpAuthCancelled) {
      final callback = httpAuthCancelled;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ClientCertProvided) {
      final callback = clientCertProvided;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ClientCertCancelled) {
      final callback = clientCertCancelled;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ServerTrustAccepted) {
      final callback = serverTrustAccepted;
      return callback == null ? orElse() : callback(self);
    }
    if (self is ServerTrustRejected) {
      final callback = serverTrustRejected;
      return callback == null ? orElse() : callback(self);
    }
    if (self is SslErrorProceeded) {
      final callback = sslErrorProceeded;
      return callback == null ? orElse() : callback(self);
    }
    if (self is SslErrorCancelled) {
      final callback = sslErrorCancelled;
      return callback == null ? orElse() : callback(self);
    }
    if (self is SafeBrowsingAllowed) {
      final callback = safeBrowsingAllowed;
      return callback == null ? orElse() : callback(self);
    }
    if (self is SafeBrowsingBlocked) {
      final callback = safeBrowsingBlocked;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension HttpAuthProvidedMorphing on HttpAuthProvided {
  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension HttpAuthCancelledMorphing on HttpAuthCancelled {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension ClientCertProvidedMorphing on ClientCertProvided {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension ClientCertCancelledMorphing on ClientCertCancelled {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension ServerTrustAcceptedMorphing on ServerTrustAccepted {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension ServerTrustRejectedMorphing on ServerTrustRejected {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension SslErrorProceededMorphing on SslErrorProceeded {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension SslErrorCancelledMorphing on SslErrorCancelled {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension SafeBrowsingAllowedMorphing on SafeBrowsingAllowed {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingBlocked changeToSafeBrowsingBlocked() {
    return SafeBrowsingBlocked.fromTrusted();
  }
}

extension SafeBrowsingBlockedMorphing on SafeBrowsingBlocked {
  HttpAuthProvided changeToHttpAuthProvided({
    required String username,
    required String password,
  }) {
    return HttpAuthProvided.fromTrusted(username: username, password: password);
  }

  HttpAuthCancelled changeToHttpAuthCancelled() {
    return HttpAuthCancelled.fromTrusted();
  }

  ClientCertProvided changeToClientCertProvided({
    required String certificateChainJson,
    String? keyJson,
  }) {
    return ClientCertProvided.fromTrusted(
      certificateChainJson: certificateChainJson,
      keyJson: keyJson,
    );
  }

  ClientCertCancelled changeToClientCertCancelled() {
    return ClientCertCancelled.fromTrusted();
  }

  ServerTrustAccepted changeToServerTrustAccepted() {
    return ServerTrustAccepted.fromTrusted();
  }

  ServerTrustRejected changeToServerTrustRejected() {
    return ServerTrustRejected.fromTrusted();
  }

  SslErrorProceeded changeToSslErrorProceeded() {
    return SslErrorProceeded.fromTrusted();
  }

  SslErrorCancelled changeToSslErrorCancelled() {
    return SslErrorCancelled.fromTrusted();
  }

  SafeBrowsingAllowed changeToSafeBrowsingAllowed() {
    return SafeBrowsingAllowed.fromTrusted();
  }
}

final class AuthChallengeResponseWireCodecs {
  AuthChallengeResponseWireCodecs._();

  static final ZorphyWireCodecTable<AuthChallengeResponse> table =
      ZorphyWireCodecTable<AuthChallengeResponse>(
        <ZorphyWireCodecEntry<AuthChallengeResponse>>[
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'http_auth_provided',
            matches: (Object? value) => value is HttpAuthProvided,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                HttpAuthProvided.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'http_auth_cancelled',
            matches: (Object? value) => value is HttpAuthCancelled,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                HttpAuthCancelled.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'client_cert_provided',
            matches: (Object? value) => value is ClientCertProvided,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ClientCertProvided.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'client_cert_cancelled',
            matches: (Object? value) => value is ClientCertCancelled,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ClientCertCancelled.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'server_trust_accepted',
            matches: (Object? value) => value is ServerTrustAccepted,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ServerTrustAccepted.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'server_trust_rejected',
            matches: (Object? value) => value is ServerTrustRejected,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ServerTrustRejected.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'ssl_error_proceeded',
            matches: (Object? value) => value is SslErrorProceeded,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SslErrorProceeded.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'ssl_error_cancelled',
            matches: (Object? value) => value is SslErrorCancelled,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SslErrorCancelled.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'safe_browsing_allowed',
            matches: (Object? value) => value is SafeBrowsingAllowed,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SafeBrowsingAllowed.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<AuthChallengeResponse>(
            typeName: 'safe_browsing_blocked',
            matches: (Object? value) => value is SafeBrowsingBlocked,
            encode: (AuthChallengeResponse value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SafeBrowsingBlocked.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
