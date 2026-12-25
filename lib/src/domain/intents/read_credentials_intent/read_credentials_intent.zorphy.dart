// dart format width=80
part of 'read_credentials_intent.dart';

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

/// Typed lenses over [ReadCredentialsIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadCredentialsIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadCredentialsIntentLenses {
  const ReadCredentialsIntentLenses();

  ZorphyLens<ReadCredentialsIntent, String> get host =>
      const ZorphyLens<ReadCredentialsIntent, String>(
        path: ReadCredentialsIntent.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(ReadCredentialsIntent root) => root.host;

  static ReadCredentialsIntent _setHost(
    ReadCredentialsIntent root,
    String value,
  ) => root.copyWith(host: value);

  ZorphyLens<ReadCredentialsIntent, String> get realm =>
      const ZorphyLens<ReadCredentialsIntent, String>(
        path: ReadCredentialsIntent.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String _getRealm(ReadCredentialsIntent root) => root.realm;

  static ReadCredentialsIntent _setRealm(
    ReadCredentialsIntent root,
    String value,
  ) => root.copyWith(realm: value);
}

final class ReadCredentialsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadCredentialsIntent({required this.host, required this.realm});

  final String host;

  final String realm;

  static const ZorphyIntentDescriptor<ReadCredentialsIntent> descriptor =
      _ReadCredentialsIntentDescriptor._();

  static const ReadCredentialsIntentLenses lenses =
      ReadCredentialsIntentLenses();

  static const String hostPointer = '/host';

  static const String realmPointer = '/realm';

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
    final Object? tag = rawMap['kind'];
    if (tag != 'read_credentials_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_credentials_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'host', 'realm', 'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<ReadCredentialsIntent>(
        targetType: 'ReadCredentialsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadCredentialsIntent>(
      ReadCredentialsIntent(host: _host!, realm: _realm!),
    );
  }

  String get intentName => r'ReadCredentialsIntent';

  bool get replaySafe => true;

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
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'host': this.host,
    'realm': this.realm,
  });

  ReadCredentialsIntentCopyWith get copyWith =>
      _ReadCredentialsIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadCredentialsIntent &&
        this.host == other.host &&
        this.realm == other.realm;
  }

  @override
  int get hashCode => Object.hashAll([host, realm]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadCredentialsIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadCredentialsIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      hostPointer => ZorphyLens<ReadCredentialsIntent, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      realmPointer => ZorphyLens<ReadCredentialsIntent, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadCredentialsIntentCopyWith {
  ReadCredentialsIntent call({String? host, String? realm});
}

final class _ReadCredentialsIntentCopyWith
    implements ReadCredentialsIntentCopyWith {
  const _ReadCredentialsIntentCopyWith(this._value);

  final ReadCredentialsIntent _value;

  @override
  ReadCredentialsIntent call({Object? host, Object? realm}) {
    _value;
    return ReadCredentialsIntent(
      host: host == null ? _value.host : host as String,
      realm: realm == null ? _value.realm : realm as String,
    );
  }
}

class _ReadCredentialsIntentDescriptor
    implements ZorphyIntentDescriptor<ReadCredentialsIntent> {
  const _ReadCredentialsIntentDescriptor._();

  String get intentName => r'ReadCredentialsIntent';

  bool get replaySafe => true;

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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadCredentialsIntentMockData {
  ReadCredentialsIntentMockData._();

  static ReadCredentialsIntent single({int seed = 0, int depth = 0}) {
    return ReadCredentialsIntent(host: 'host-${seed}', realm: 'realm-${seed}');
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
    return maps;
  }
}

final class ReadCredentialsIntentWireCodecs {
  ReadCredentialsIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadCredentialsIntent> table =
      ZorphyWireCodecTable<ReadCredentialsIntent>(
        <ZorphyWireCodecEntry<ReadCredentialsIntent>>[
          ZorphyWireCodecEntry<ReadCredentialsIntent>(
            typeName: 'read_credentials_intent',
            matches: (Object? value) => value is ReadCredentialsIntent,
            encode: (ReadCredentialsIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadCredentialsIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
