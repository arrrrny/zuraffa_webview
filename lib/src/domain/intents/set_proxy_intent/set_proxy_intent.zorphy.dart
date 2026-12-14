// dart format width=80
part of 'set_proxy_intent.dart';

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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class SetProxyIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  SetProxyIntent({
    required this.host,
    required this.port,
    this.username,
    this.password,
    required this.bypassList,
    this.requestNonce,
  });

  final String host;

  final int port;

  final String? username;

  final String? password;

  final List<String> bypassList;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<SetProxyIntent> descriptor =
      _SetProxyIntentDescriptor._();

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
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'host',
          'port',
          'username',
          'password',
          'bypassList',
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
      return BoundaryErr<SetProxyIntent>(
        targetType: 'SetProxyIntent',
        violations: violations,
      );
    }
    return BoundaryOk<SetProxyIntent>(
      SetProxyIntent(
        host: _host!,
        port: _port!,
        username: _username,
        password: _password,
        bypassList: _bypassList!,
        requestNonce: _requestNonce,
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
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
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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

class SetProxyIntentMockData {
  SetProxyIntentMockData._();

  static SetProxyIntent single({int seed = 0, int depth = 0}) {
    return SetProxyIntent(
      host: 'host-${seed}',
      port: seed % 97 + 913,
      username: 'username-${seed}',
      password: 'password-${seed}',
      bypassList: ['bypasslist-${seed}'],
      requestNonce: 'requestnonce-${seed}',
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
    maps.add(Map<String, Object?>.of(base)..remove('host'));
    maps.add(Map<String, Object?>.of(base)..['host'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('port'));
    maps.add(Map<String, Object?>.of(base)..['port'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['username'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['password'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('bypassList'));
    maps.add(Map<String, Object?>.of(base)..['bypassList'] = 'not-a-list');
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
