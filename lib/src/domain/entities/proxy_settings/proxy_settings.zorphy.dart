// dart format width=80
part of 'proxy_settings.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ProxySettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  ProxySettings.fromTrusted({
    this.host,
    this.port,
    this.username,
    this.password,
    required List<String> bypassList,
  }) : bypassList = List<String>.unmodifiable(bypassList);

  final String? host;

  final int? port;

  final String? username;

  final String? password;

  final List<String> bypassList;

  static const ProxySettingsLenses lenses = ProxySettingsLenses();

  static const ZorphyValueDescriptor<ProxySettings> descriptor =
      _ProxySettingsDescriptor._();

  static const String hostPointer = '/host';

  static const String portPointer = '/port';

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  static const String bypassListPointer = '/bypassList';

  ProxySettingsCopyWith get copyWith => _ProxySettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProxySettings &&
        this.host == other.host &&
        this.port == other.port &&
        this.username == other.username &&
        this.password == other.password &&
        ZorphyCollections.equals(this.bypassList, other.bypassList);
  }

  @override
  int get hashCode => Object.hashAll([
    host,
    port,
    username,
    password,
    ZorphyCollections.hash(bypassList),
  ]);

  @override
  String toString() =>
      'ProxySettings(host: ${host}, port: ${port}, username: <redacted>, password: <redacted>, bypassList: ${bypassList})';

  static ZorphyBoundaryResult<ProxySettings> fromWire(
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
      return BoundaryErr<ProxySettings>(
        targetType: 'ProxySettings',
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
          'port',
          'username',
          'password',
          'bypassList',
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
    String? _host;
    if (raw_host != null) {
      _host = _boundaryAs<String>(raw_host, hostPointer, violations);
    }
    final Object? raw_port = rawMap['port'];
    int? _port;
    if (raw_port != null) {
      _port = _boundaryAs<int>(raw_port, portPointer, violations);
    }
    final Object? raw_username = rawMap['username'];
    String? _username;
    if (raw_username != null) {
      _username = _boundaryAs<String>(
        raw_username,
        usernamePointer,
        violations,
      );
    }
    final Object? raw_password = rawMap['password'];
    String? _password;
    if (raw_password != null) {
      _password = _boundaryAs<String>(
        raw_password,
        passwordPointer,
        violations,
      );
    }
    final Object? raw_bypassList = rawMap['bypassList'];
    List<String>? _bypassList;
    final list_bypassList = _boundaryList(
      raw_bypassList,
      bypassListPointer,
      violations,
    );
    if (list_bypassList != null) {
      final decoded_bypassList = <String>[];
      for (var i = 0; i < list_bypassList.length; i++) {
        final path_bypassList = bypassListPointer + '[$i]';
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
      return BoundaryErr<ProxySettings>(
        targetType: 'ProxySettings',
        violations: violations,
      );
    }
    return BoundaryOk<ProxySettings>(
      ProxySettings.fromTrusted(
        host: _host,
        port: _port,
        username: _username,
        password: _password,
        bypassList: _bypassList!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProxySettings',
      );
    }
    final map = <String, Object?>{};
    final _host = this.host;
    if (_host != null) {
      map['host'] = _host;
    }
    final _port = this.port;
    if (_port != null) {
      map['port'] = _port;
    }
    final _username = this.username;
    if (_username != null) {
      map['username'] = _username;
    }
    final _password = this.password;
    if (_password != null) {
      map['password'] = _password;
    }
    map['bypassList'] = this.bypassList;
    return map;
  }

  static ZorphyBoundaryResult<ProxySettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProxySettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProxySettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProxySettings, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      hostPointer => ZorphyLens<ProxySettings, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String?),
      ),
      portPointer => ZorphyLens<ProxySettings, Object?>(
        path: portPointer,
        get: (root) => root.port,
        set: (root, value) => root.copyWith(port: value as int?),
      ),
      usernamePointer => ZorphyLens<ProxySettings, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String?),
      ),
      passwordPointer => ZorphyLens<ProxySettings, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String?),
      ),
      bypassListPointer => ZorphyLens<ProxySettings, Object?>(
        path: bypassListPointer,
        get: (root) => root.bypassList,
        set: (root, value) => root.copyWith(bypassList: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class ProxySettingsCopyWith {
  ProxySettings call({
    Object? host = _sentinel,
    Object? port = _sentinel,
    Object? username = _sentinel,
    Object? password = _sentinel,
    List<String>? bypassList,
  });
}

final class _ProxySettingsCopyWith implements ProxySettingsCopyWith {
  const _ProxySettingsCopyWith(this._value);

  final ProxySettings _value;

  @override
  ProxySettings call({
    Object? host = _sentinel,
    Object? port = _sentinel,
    Object? username = _sentinel,
    Object? password = _sentinel,
    Object? bypassList,
  }) {
    _value;
    return ProxySettings.fromTrusted(
      host: _zorphyCopyWithIdentical(host, _sentinel)
          ? _value.host
          : host as String?,
      port: _zorphyCopyWithIdentical(port, _sentinel)
          ? _value.port
          : port as int?,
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

class ProxySettingsMockData {
  ProxySettingsMockData._();

  static ProxySettings single({int seed = 0, int depth = 0}) {
    return ProxySettings.fromTrusted(
      host: 'host-${seed}',
      port: seed % 97 + 913,
      username: 'username-${seed}',
      password: 'password-${seed}',
      bypassList: ['bypasslist-${seed}'],
    );
  }

  static ProxySettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProxySettings> list({int count = 10}) {
    return List<ProxySettings>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [ProxySettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProxySettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProxySettingsLenses {
  const ProxySettingsLenses();

  ZorphyLens<ProxySettings, String?> get host =>
      const ZorphyLens<ProxySettings, String?>(
        path: ProxySettings.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String? _getHost(ProxySettings root) => root.host;

  static ProxySettings _setHost(ProxySettings root, String? value) =>
      root.copyWith(host: value);

  ZorphyLens<ProxySettings, int?> get port =>
      const ZorphyLens<ProxySettings, int?>(
        path: ProxySettings.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static int? _getPort(ProxySettings root) => root.port;

  static ProxySettings _setPort(ProxySettings root, int? value) =>
      root.copyWith(port: value);

  ZorphyLens<ProxySettings, String?> get username =>
      const ZorphyLens<ProxySettings, String?>(
        path: ProxySettings.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String? _getUsername(ProxySettings root) => root.username;

  static ProxySettings _setUsername(ProxySettings root, String? value) =>
      root.copyWith(username: value);

  ZorphyLens<ProxySettings, String?> get password =>
      const ZorphyLens<ProxySettings, String?>(
        path: ProxySettings.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String? _getPassword(ProxySettings root) => root.password;

  static ProxySettings _setPassword(ProxySettings root, String? value) =>
      root.copyWith(password: value);

  ZorphyLens<ProxySettings, List<String>> get bypassList =>
      const ZorphyLens<ProxySettings, List<String>>(
        path: ProxySettings.bypassListPointer,
        get: _getBypassList,
        set: _setBypassList,
      );

  static List<String> _getBypassList(ProxySettings root) => root.bypassList;

  static ProxySettings _setBypassList(ProxySettings root, List<String> value) =>
      root.copyWith(bypassList: value);
}

/// Typed field descriptors over [ProxySettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProxySettingsFields.all`.
abstract final class ProxySettingsFields {
  static const ZorphyField<ProxySettings, String?> host =
      ZorphyField<ProxySettings, String?>(
        name: 'host',
        jsonKey: 'host',
        pointer: ProxySettings.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static const ZorphyField<ProxySettings, int?> port =
      ZorphyField<ProxySettings, int?>(
        name: 'port',
        jsonKey: 'port',
        pointer: ProxySettings.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static const ZorphyField<ProxySettings, String?> username =
      ZorphyField<ProxySettings, String?>(
        name: 'username',
        jsonKey: 'username',
        pointer: ProxySettings.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static const ZorphyField<ProxySettings, String?> password =
      ZorphyField<ProxySettings, String?>(
        name: 'password',
        jsonKey: 'password',
        pointer: ProxySettings.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static const ZorphyField<ProxySettings, List<String>> bypassList =
      ZorphyField<ProxySettings, List<String>>(
        name: 'bypassList',
        jsonKey: 'bypassList',
        pointer: ProxySettings.bypassListPointer,
        get: _getBypassList,
        set: _setBypassList,
      );

  static final List<ZorphyField<ProxySettings, Object?>> all =
      List.unmodifiable([
        host.asObject,
        port.asObject,
        username.asObject,
        password.asObject,
        bypassList.asObject,
      ]);

  static String? _getHost(ProxySettings root) => root.host;

  static ProxySettings _setHost(ProxySettings root, String? value) =>
      root.copyWith(host: value);

  static int? _getPort(ProxySettings root) => root.port;

  static ProxySettings _setPort(ProxySettings root, int? value) =>
      root.copyWith(port: value);

  static String? _getUsername(ProxySettings root) => root.username;

  static ProxySettings _setUsername(ProxySettings root, String? value) =>
      root.copyWith(username: value);

  static String? _getPassword(ProxySettings root) => root.password;

  static ProxySettings _setPassword(ProxySettings root, String? value) =>
      root.copyWith(password: value);

  static List<String> _getBypassList(ProxySettings root) => root.bypassList;

  static ProxySettings _setBypassList(ProxySettings root, List<String> value) =>
      root.copyWith(bypassList: value);
}

/// The reflection-free value descriptor for [ProxySettings] (arrrrny/zorphy#1167).
final class _ProxySettingsDescriptor
    implements ZorphyValueDescriptor<ProxySettings> {
  const _ProxySettingsDescriptor._();

  String get typeName {
    return 'ProxySettings';
  }

  List<Field<ProxySettings, Object?>> get fields {
    return [
      Field<ProxySettings, Object?>(
        'host',
        (entity) => entity.host,
        (entity, value) => entity.copyWith(host: value as String?),
      ),
      Field<ProxySettings, Object?>(
        'port',
        (entity) => entity.port,
        (entity, value) => entity.copyWith(port: value as int?),
      ),
      Field<ProxySettings, Object?>(
        'username',
        (entity) => entity.username,
        (entity, value) => entity.copyWith(username: value as String?),
      ),
      Field<ProxySettings, Object?>(
        'password',
        (entity) => entity.password,
        (entity, value) => entity.copyWith(password: value as String?),
      ),
      Field<ProxySettings, Object?>(
        'bypassList',
        (entity) => entity.bypassList,
        (entity, value) => entity.copyWith(bypassList: value as List<String>),
      ),
    ];
  }

  Map<String, Object?> toWire(ProxySettings entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ProxySettings> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ProxySettings.fromWire(raw, mode: mode);
  }

  Field<ProxySettings, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
