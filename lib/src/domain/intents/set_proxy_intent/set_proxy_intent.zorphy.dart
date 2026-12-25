// dart format width=80
part of 'set_proxy_intent.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [SetProxyIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SetProxyIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SetProxyIntentLenses {
  const SetProxyIntentLenses();

  ZorphyLens<SetProxyIntent, String?> get profileId =>
      const ZorphyLens<SetProxyIntent, String?>(
        path: SetProxyIntent.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static String? _getProfileId(SetProxyIntent root) => root.profileId;

  static SetProxyIntent _setProfileId(SetProxyIntent root, String? value) =>
      root.copyWith(profileId: value);

  ZorphyLens<SetProxyIntent, String> get host =>
      const ZorphyLens<SetProxyIntent, String>(
        path: SetProxyIntent.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(SetProxyIntent root) => root.host;

  static SetProxyIntent _setHost(SetProxyIntent root, String value) =>
      root.copyWith(host: value);

  ZorphyLens<SetProxyIntent, int> get port =>
      const ZorphyLens<SetProxyIntent, int>(
        path: SetProxyIntent.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static int _getPort(SetProxyIntent root) => root.port;

  static SetProxyIntent _setPort(SetProxyIntent root, int value) =>
      root.copyWith(port: value);

  ZorphyLens<SetProxyIntent, String?> get username =>
      const ZorphyLens<SetProxyIntent, String?>(
        path: SetProxyIntent.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String? _getUsername(SetProxyIntent root) => root.username;

  static SetProxyIntent _setUsername(SetProxyIntent root, String? value) =>
      root.copyWith(username: value);

  ZorphyLens<SetProxyIntent, String?> get password =>
      const ZorphyLens<SetProxyIntent, String?>(
        path: SetProxyIntent.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String? _getPassword(SetProxyIntent root) => root.password;

  static SetProxyIntent _setPassword(SetProxyIntent root, String? value) =>
      root.copyWith(password: value);

  ZorphyLens<SetProxyIntent, List<String>> get bypassList =>
      const ZorphyLens<SetProxyIntent, List<String>>(
        path: SetProxyIntent.bypassListPointer,
        get: _getBypassList,
        set: _setBypassList,
      );

  static List<String> _getBypassList(SetProxyIntent root) => root.bypassList;

  static SetProxyIntent _setBypassList(
    SetProxyIntent root,
    List<String> value,
  ) => root.copyWith(bypassList: value);
}

final class SetProxyIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  SetProxyIntent({
    this.profileId,
    required this.host,
    required this.port,
    this.username,
    this.password,
    required List<String> bypassList,
  }) : bypassList = List<String>.unmodifiable(bypassList);

  final String? profileId;

  final String host;

  final int port;

  final String? username;

  final String? password;

  final List<String> bypassList;

  static const ZorphyIntentDescriptor<SetProxyIntent> descriptor =
      _SetProxyIntentDescriptor._();

  static const SetProxyIntentLenses lenses = SetProxyIntentLenses();

  static const String profileIdPointer = '/profileId';

  static const String hostPointer = '/host';

  static const String portPointer = '/port';

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  static const String bypassListPointer = '/bypassList';

  static ZorphyBoundaryResult<SetProxyIntent> fromWire(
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
      return BoundaryErr<SetProxyIntent>(
        targetType: 'SetProxyIntent',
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
    if (tag != 'set_proxy_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'set_proxy_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'profileId',
          'host',
          'port',
          'username',
          'password',
          'bypassList',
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
    final Object? raw_profileId = rawMap['profileId'];
    String? _profileId;
    if (raw_profileId != null) {
      _profileId = _boundaryAs<String>(raw_profileId, '/profileId', violations);
    }
    final Object? raw_host = rawMap['host'];
    final String? _host = _boundaryAs<String>(raw_host, '/host', violations);
    final Object? raw_port = rawMap['port'];
    final int? _port = _boundaryAs<int>(raw_port, '/port', violations);
    final Object? raw_username = rawMap['username'];
    String? _username;
    if (raw_username != null) {
      _username = _boundaryAs<String>(raw_username, '/username', violations);
    }
    final Object? raw_password = rawMap['password'];
    String? _password;
    if (raw_password != null) {
      _password = _boundaryAs<String>(raw_password, '/password', violations);
    }
    final Object? raw_bypassList = rawMap['bypassList'];
    List<String>? _bypassList;
    final list_bypassList = _boundaryList(
      raw_bypassList,
      '/bypassList',
      violations,
    );
    if (list_bypassList != null) {
      final decoded_bypassList = <String>[];
      for (var i = 0; i < list_bypassList.length; i++) {
        final path_bypassList = '/bypassList' + '[$i]';
        final element_bypassList = _boundaryAs<String>(
          list_bypassList[i],
          path_bypassList,
          violations,
        );
        if (element_bypassList != null) {
          decoded_bypassList.add(element_bypassList);
        }
      }
      _bypassList = decoded_bypassList;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SetProxyIntent>(
        targetType: 'SetProxyIntent',
        violations: violations,
      );
    }
    return BoundaryOk<SetProxyIntent>(
      SetProxyIntent(
        profileId: _profileId,
        host: _host!,
        port: _port!,
        username: _username,
        password: _password,
        bypassList: _bypassList!,
      ),
    );
  }

  String get intentName => r'SetProxyIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'set_proxy_intent',
      'profileId': (() {
        final _profileId = this.profileId;
        return _profileId == null ? null : _profileId;
      })(),
      'host': this.host,
      'port': this.port,
      'username': (() {
        final _username = this.username;
        return _username == null ? null : _username;
      })(),
      'password': (() {
        final _password = this.password;
        return _password == null ? null : _password;
      })(),
      'bypassList': this.bypassList,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'profileId': (() {
      final _profileId = this.profileId;
      return _profileId == null ? null : _profileId;
    })(),
    'host': this.host,
    'port': this.port,
    'username': (() {
      final _username = this.username;
      return _username == null ? null : _username;
    })(),
    'password': (() {
      final _password = this.password;
      return _password == null ? null : _password;
    })(),
    'bypassList': this.bypassList,
  });

  SetProxyIntentCopyWith get copyWith => _SetProxyIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is SetProxyIntent &&
        this.profileId == other.profileId &&
        this.host == other.host &&
        this.port == other.port &&
        this.username == other.username &&
        this.password == other.password &&
        ZorphyCollections.equals(this.bypassList, other.bypassList);
  }

  @override
  int get hashCode => Object.hashAll([
    profileId,
    host,
    port,
    username,
    password,
    ZorphyCollections.hash(bypassList),
  ]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SetProxyIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SetProxyIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      profileIdPointer => ZorphyLens<SetProxyIntent, Object?>(
        path: profileIdPointer,
        get: (root) => root.profileId,
        set: (root, value) => root.copyWith(profileId: value as String?),
      ),
      hostPointer => ZorphyLens<SetProxyIntent, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      portPointer => ZorphyLens<SetProxyIntent, Object?>(
        path: portPointer,
        get: (root) => root.port,
        set: (root, value) => root.copyWith(port: value as int),
      ),
      usernamePointer => ZorphyLens<SetProxyIntent, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String?),
      ),
      passwordPointer => ZorphyLens<SetProxyIntent, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String?),
      ),
      bypassListPointer => ZorphyLens<SetProxyIntent, Object?>(
        path: bypassListPointer,
        get: (root) => root.bypassList,
        set: (root, value) => root.copyWith(bypassList: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class SetProxyIntentCopyWith {
  SetProxyIntent call({
    String? profileId,
    String? host,
    int? port,
    String? username,
    String? password,
    List<String>? bypassList,
  });
}

final class _SetProxyIntentCopyWith implements SetProxyIntentCopyWith {
  const _SetProxyIntentCopyWith(this._value);

  final SetProxyIntent _value;

  @override
  SetProxyIntent call({
    Object? profileId = _sentinel,
    Object? host,
    Object? port,
    Object? username = _sentinel,
    Object? password = _sentinel,
    Object? bypassList,
  }) {
    _value;
    return SetProxyIntent(
      profileId: _zorphyCopyWithIdentical(profileId, _sentinel)
          ? _value.profileId
          : profileId as String?,
      host: host == null ? _value.host : host as String,
      port: port == null ? _value.port : port as int,
      username: _zorphyCopyWithIdentical(username, _sentinel)
          ? _value.username
          : username as String?,
      password: _zorphyCopyWithIdentical(password, _sentinel)
          ? _value.password
          : password as String?,
      bypassList: bypassList == null
          ? _value.bypassList
          : bypassList as List<String>,
    );
  }
}

class _SetProxyIntentDescriptor
    implements ZorphyIntentDescriptor<SetProxyIntent> {
  const _SetProxyIntentDescriptor._();

  String get intentName => r'SetProxyIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<SetProxyIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<SetProxyIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return SetProxyIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class SetProxyIntentMockData {
  SetProxyIntentMockData._();

  static SetProxyIntent single({int seed = 0, int depth = 0}) {
    return SetProxyIntent(
      profileId: 'profileid-${seed}',
      host: 'host-${seed}',
      port: seed % 97 + 913,
      username: 'username-${seed}',
      password: 'password-${seed}',
      bypassList: ['bypasslist-${seed}'],
    );
  }

  static SetProxyIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SetProxyIntent> list({int count = 10}) {
    return List<SetProxyIntent>.generate(count, (index) => single(seed: index));
  }
}

class SetProxyIntentWireFixtures {
  SetProxyIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return SetProxyIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..['profileId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('host'));
    maps.add(Map<String, Object?>.of(base)..['host'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('port'));
    maps.add(Map<String, Object?>.of(base)..['port'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['username'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['password'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('bypassList'));
    maps.add(Map<String, Object?>.of(base)..['bypassList'] = 'not-a-list');
    return maps;
  }
}

final class SetProxyIntentWireCodecs {
  SetProxyIntentWireCodecs._();

  static final ZorphyWireCodecTable<SetProxyIntent> table =
      ZorphyWireCodecTable<SetProxyIntent>(
        <ZorphyWireCodecEntry<SetProxyIntent>>[
          ZorphyWireCodecEntry<SetProxyIntent>(
            typeName: 'set_proxy_intent',
            matches: (Object? value) => value is SetProxyIntent,
            encode: (SetProxyIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SetProxyIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
