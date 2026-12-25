// dart format width=80
part of 'start_localhost_server_intent.dart';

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

/// Typed lenses over [StartLocalhostServerIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StartLocalhostServerIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StartLocalhostServerIntentLenses {
  const StartLocalhostServerIntentLenses();

  ZorphyLens<StartLocalhostServerIntent, String> get root =>
      const ZorphyLens<StartLocalhostServerIntent, String>(
        path: StartLocalhostServerIntent.rootPointer,
        get: _getRoot,
        set: _setRoot,
      );

  static String _getRoot(StartLocalhostServerIntent root) => root.root;

  static StartLocalhostServerIntent _setRoot(
    StartLocalhostServerIntent root,
    String value,
  ) => root.copyWith(root: value);

  ZorphyLens<StartLocalhostServerIntent, int> get port =>
      const ZorphyLens<StartLocalhostServerIntent, int>(
        path: StartLocalhostServerIntent.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static int _getPort(StartLocalhostServerIntent root) => root.port;

  static StartLocalhostServerIntent _setPort(
    StartLocalhostServerIntent root,
    int value,
  ) => root.copyWith(port: value);
}

final class StartLocalhostServerIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartLocalhostServerIntent({required this.root, required this.port});

  final String root;

  final int port;

  static const ZorphyIntentDescriptor<StartLocalhostServerIntent> descriptor =
      _StartLocalhostServerIntentDescriptor._();

  static const StartLocalhostServerIntentLenses lenses =
      StartLocalhostServerIntentLenses();

  static const String rootPointer = '/root';

  static const String portPointer = '/port';

  static ZorphyBoundaryResult<StartLocalhostServerIntent> fromWire(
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
      return BoundaryErr<StartLocalhostServerIntent>(
        targetType: 'StartLocalhostServerIntent',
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
    if (tag != 'start_localhost_server_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'start_localhost_server_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'root', 'port', 'kind'}.contains(key)) {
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
    final Object? raw_root = rawMap['root'];
    final String? _root = _boundaryAs<String>(raw_root, '/root', violations);
    final Object? raw_port = rawMap['port'];
    final int? _port = _boundaryAs<int>(raw_port, '/port', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<StartLocalhostServerIntent>(
        targetType: 'StartLocalhostServerIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartLocalhostServerIntent>(
      StartLocalhostServerIntent(root: _root!, port: _port!),
    );
  }

  String get intentName => r'StartLocalhostServerIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'start_localhost_server_intent',
      'root': this.root,
      'port': this.port,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'root': this.root,
    'port': this.port,
  });

  StartLocalhostServerIntentCopyWith get copyWith =>
      _StartLocalhostServerIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StartLocalhostServerIntent &&
        this.root == other.root &&
        this.port == other.port;
  }

  @override
  int get hashCode => Object.hashAll([root, port]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StartLocalhostServerIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StartLocalhostServerIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      rootPointer => ZorphyLens<StartLocalhostServerIntent, Object?>(
        path: rootPointer,
        get: (root) => root.root,
        set: (root, value) => root.copyWith(root: value as String),
      ),
      portPointer => ZorphyLens<StartLocalhostServerIntent, Object?>(
        path: portPointer,
        get: (root) => root.port,
        set: (root, value) => root.copyWith(port: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class StartLocalhostServerIntentCopyWith {
  StartLocalhostServerIntent call({String? root, int? port});
}

final class _StartLocalhostServerIntentCopyWith
    implements StartLocalhostServerIntentCopyWith {
  const _StartLocalhostServerIntentCopyWith(this._value);

  final StartLocalhostServerIntent _value;

  @override
  StartLocalhostServerIntent call({Object? root, Object? port}) {
    _value;
    return StartLocalhostServerIntent(
      root: root == null ? _value.root : root as String,
      port: port == null ? _value.port : port as int,
    );
  }
}

class _StartLocalhostServerIntentDescriptor
    implements ZorphyIntentDescriptor<StartLocalhostServerIntent> {
  const _StartLocalhostServerIntentDescriptor._();

  String get intentName => r'StartLocalhostServerIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartLocalhostServerIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartLocalhostServerIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartLocalhostServerIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StartLocalhostServerIntentMockData {
  StartLocalhostServerIntentMockData._();

  static StartLocalhostServerIntent single({int seed = 0, int depth = 0}) {
    return StartLocalhostServerIntent(
      root: 'root-${seed}',
      port: seed % 97 + 913,
    );
  }

  static StartLocalhostServerIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartLocalhostServerIntent> list({int count = 10}) {
    return List<StartLocalhostServerIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartLocalhostServerIntentWireFixtures {
  StartLocalhostServerIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartLocalhostServerIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('root'));
    maps.add(Map<String, Object?>.of(base)..['root'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('port'));
    maps.add(Map<String, Object?>.of(base)..['port'] = 'not-an-int');
    return maps;
  }
}

final class StartLocalhostServerIntentWireCodecs {
  StartLocalhostServerIntentWireCodecs._();

  static final ZorphyWireCodecTable<StartLocalhostServerIntent> table =
      ZorphyWireCodecTable<StartLocalhostServerIntent>(
        <ZorphyWireCodecEntry<StartLocalhostServerIntent>>[
          ZorphyWireCodecEntry<StartLocalhostServerIntent>(
            typeName: 'start_localhost_server_intent',
            matches: (Object? value) => value is StartLocalhostServerIntent,
            encode: (StartLocalhostServerIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StartLocalhostServerIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
