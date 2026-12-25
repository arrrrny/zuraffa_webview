// dart format width=80
part of 'delete_credentials_intent.dart';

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

/// Typed lenses over [DeleteCredentialsIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DeleteCredentialsIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DeleteCredentialsIntentLenses {
  const DeleteCredentialsIntentLenses();

  ZorphyLens<DeleteCredentialsIntent, String> get host =>
      const ZorphyLens<DeleteCredentialsIntent, String>(
        path: DeleteCredentialsIntent.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(DeleteCredentialsIntent root) => root.host;

  static DeleteCredentialsIntent _setHost(
    DeleteCredentialsIntent root,
    String value,
  ) => root.copyWith(host: value);

  ZorphyLens<DeleteCredentialsIntent, String> get realm =>
      const ZorphyLens<DeleteCredentialsIntent, String>(
        path: DeleteCredentialsIntent.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String _getRealm(DeleteCredentialsIntent root) => root.realm;

  static DeleteCredentialsIntent _setRealm(
    DeleteCredentialsIntent root,
    String value,
  ) => root.copyWith(realm: value);
}

final class DeleteCredentialsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  DeleteCredentialsIntent({required this.host, required this.realm});

  final String host;

  final String realm;

  static const ZorphyIntentDescriptor<DeleteCredentialsIntent> descriptor =
      _DeleteCredentialsIntentDescriptor._();

  static const DeleteCredentialsIntentLenses lenses =
      DeleteCredentialsIntentLenses();

  static const String hostPointer = '/host';

  static const String realmPointer = '/realm';

  static ZorphyBoundaryResult<DeleteCredentialsIntent> fromWire(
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
      return BoundaryErr<DeleteCredentialsIntent>(
        targetType: 'DeleteCredentialsIntent',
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
    if (tag != 'delete_credentials_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'delete_credentials_intent',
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
      return BoundaryErr<DeleteCredentialsIntent>(
        targetType: 'DeleteCredentialsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<DeleteCredentialsIntent>(
      DeleteCredentialsIntent(host: _host!, realm: _realm!),
    );
  }

  String get intentName => r'DeleteCredentialsIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'delete_credentials_intent',
      'host': this.host,
      'realm': this.realm,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'host': this.host,
    'realm': this.realm,
  });

  DeleteCredentialsIntentCopyWith get copyWith =>
      _DeleteCredentialsIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is DeleteCredentialsIntent &&
        this.host == other.host &&
        this.realm == other.realm;
  }

  @override
  int get hashCode => Object.hashAll([host, realm]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DeleteCredentialsIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DeleteCredentialsIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      hostPointer => ZorphyLens<DeleteCredentialsIntent, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      realmPointer => ZorphyLens<DeleteCredentialsIntent, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DeleteCredentialsIntentCopyWith {
  DeleteCredentialsIntent call({String? host, String? realm});
}

final class _DeleteCredentialsIntentCopyWith
    implements DeleteCredentialsIntentCopyWith {
  const _DeleteCredentialsIntentCopyWith(this._value);

  final DeleteCredentialsIntent _value;

  @override
  DeleteCredentialsIntent call({Object? host, Object? realm}) {
    _value;
    return DeleteCredentialsIntent(
      host: host == null ? _value.host : host as String,
      realm: realm == null ? _value.realm : realm as String,
    );
  }
}

class _DeleteCredentialsIntentDescriptor
    implements ZorphyIntentDescriptor<DeleteCredentialsIntent> {
  const _DeleteCredentialsIntentDescriptor._();

  String get intentName => r'DeleteCredentialsIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<DeleteCredentialsIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<DeleteCredentialsIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return DeleteCredentialsIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class DeleteCredentialsIntentMockData {
  DeleteCredentialsIntentMockData._();

  static DeleteCredentialsIntent single({int seed = 0, int depth = 0}) {
    return DeleteCredentialsIntent(
      host: 'host-${seed}',
      realm: 'realm-${seed}',
    );
  }

  static DeleteCredentialsIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DeleteCredentialsIntent> list({int count = 10}) {
    return List<DeleteCredentialsIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DeleteCredentialsIntentWireFixtures {
  DeleteCredentialsIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return DeleteCredentialsIntentMockData.single(seed: seed).toWire();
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

final class DeleteCredentialsIntentWireCodecs {
  DeleteCredentialsIntentWireCodecs._();

  static final ZorphyWireCodecTable<DeleteCredentialsIntent> table =
      ZorphyWireCodecTable<DeleteCredentialsIntent>(
        <ZorphyWireCodecEntry<DeleteCredentialsIntent>>[
          ZorphyWireCodecEntry<DeleteCredentialsIntent>(
            typeName: 'delete_credentials_intent',
            matches: (Object? value) => value is DeleteCredentialsIntent,
            encode: (DeleteCredentialsIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                DeleteCredentialsIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
