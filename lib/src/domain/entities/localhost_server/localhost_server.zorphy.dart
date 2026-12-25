// dart format width=80
part of 'localhost_server.dart';

// ignore_for_file: type=lint
final class LocalhostServer
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const LocalhostServer.fromTrusted({
    required this.root,
    required this.port,
    required this.running,
  });

  final String root;

  final int port;

  final bool running;

  static const LocalhostServerLenses lenses = LocalhostServerLenses();

  static const ZorphyValueDescriptor<LocalhostServer> descriptor =
      _LocalhostServerDescriptor._();

  static const String rootPointer = '/root';

  static const String portPointer = '/port';

  static const String runningPointer = '/running';

  LocalhostServerCopyWith get copyWith => _LocalhostServerCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LocalhostServer &&
        this.root == other.root &&
        this.port == other.port &&
        this.running == other.running;
  }

  @override
  int get hashCode => Object.hashAll([root, port, running]);

  @override
  String toString() =>
      'LocalhostServer(root: ${root}, port: ${port}, running: ${running})';

  static ZorphyBoundaryResult<LocalhostServer> fromWire(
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
      return BoundaryErr<LocalhostServer>(
        targetType: 'LocalhostServer',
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
        if (!<String>{'root', 'port', 'running'}.contains(key)) {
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
    final String? _root = _boundaryAs<String>(
      raw_root,
      rootPointer,
      violations,
    );
    final Object? raw_port = rawMap['port'];
    final int? _port = _boundaryAs<int>(raw_port, portPointer, violations);
    final Object? raw_running = rawMap['running'];
    final bool? _running = _boundaryAs<bool>(
      raw_running,
      runningPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<LocalhostServer>(
        targetType: 'LocalhostServer',
        violations: violations,
      );
    }
    return BoundaryOk<LocalhostServer>(
      LocalhostServer.fromTrusted(
        root: _root!,
        port: _port!,
        running: _running!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LocalhostServer',
      );
    }
    final map = <String, Object?>{};
    map['root'] = this.root;
    map['port'] = this.port;
    map['running'] = this.running;
    return map;
  }

  static ZorphyBoundaryResult<LocalhostServer> fromJson(
    Map<String, dynamic> json,
  ) {
    return LocalhostServer.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LocalhostServer].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LocalhostServer, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      rootPointer => ZorphyLens<LocalhostServer, Object?>(
        path: rootPointer,
        get: (root) => root.root,
        set: (root, value) => root.copyWith(root: value as String),
      ),
      portPointer => ZorphyLens<LocalhostServer, Object?>(
        path: portPointer,
        get: (root) => root.port,
        set: (root, value) => root.copyWith(port: value as int),
      ),
      runningPointer => ZorphyLens<LocalhostServer, Object?>(
        path: runningPointer,
        get: (root) => root.running,
        set: (root, value) => root.copyWith(running: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class LocalhostServerCopyWith {
  LocalhostServer call({String? root, int? port, bool? running});
}

final class _LocalhostServerCopyWith implements LocalhostServerCopyWith {
  const _LocalhostServerCopyWith(this._value);

  final LocalhostServer _value;

  @override
  LocalhostServer call({Object? root, Object? port, Object? running}) {
    _value;
    return LocalhostServer.fromTrusted(
      root: root == null ? _value.root : root as String,
      port: port == null ? _value.port : port as int,
      running: running == null ? _value.running : running as bool,
    );
  }
}

class LocalhostServerMockData {
  LocalhostServerMockData._();

  static LocalhostServer single({int seed = 0, int depth = 0}) {
    return LocalhostServer.fromTrusted(
      root: 'root-${seed}',
      port: seed % 97 + 913,
      running: (seed + 39) % 2 == 0,
    );
  }

  static LocalhostServer? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LocalhostServer> list({int count = 10}) {
    return List<LocalhostServer>.generate(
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

/// Typed lenses over [LocalhostServer] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LocalhostServer.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LocalhostServerLenses {
  const LocalhostServerLenses();

  ZorphyLens<LocalhostServer, String> get root =>
      const ZorphyLens<LocalhostServer, String>(
        path: LocalhostServer.rootPointer,
        get: _getRoot,
        set: _setRoot,
      );

  static String _getRoot(LocalhostServer root) => root.root;

  static LocalhostServer _setRoot(LocalhostServer root, String value) =>
      root.copyWith(root: value);

  ZorphyLens<LocalhostServer, int> get port =>
      const ZorphyLens<LocalhostServer, int>(
        path: LocalhostServer.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static int _getPort(LocalhostServer root) => root.port;

  static LocalhostServer _setPort(LocalhostServer root, int value) =>
      root.copyWith(port: value);

  ZorphyLens<LocalhostServer, bool> get running =>
      const ZorphyLens<LocalhostServer, bool>(
        path: LocalhostServer.runningPointer,
        get: _getRunning,
        set: _setRunning,
      );

  static bool _getRunning(LocalhostServer root) => root.running;

  static LocalhostServer _setRunning(LocalhostServer root, bool value) =>
      root.copyWith(running: value);
}

/// Typed field descriptors over [LocalhostServer] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `LocalhostServerFields.all`.
abstract final class LocalhostServerFields {
  static const ZorphyField<LocalhostServer, String> root =
      ZorphyField<LocalhostServer, String>(
        name: 'root',
        jsonKey: 'root',
        pointer: LocalhostServer.rootPointer,
        get: _getRoot,
        set: _setRoot,
      );

  static const ZorphyField<LocalhostServer, int> port =
      ZorphyField<LocalhostServer, int>(
        name: 'port',
        jsonKey: 'port',
        pointer: LocalhostServer.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static const ZorphyField<LocalhostServer, bool> running =
      ZorphyField<LocalhostServer, bool>(
        name: 'running',
        jsonKey: 'running',
        pointer: LocalhostServer.runningPointer,
        get: _getRunning,
        set: _setRunning,
      );

  static final List<ZorphyField<LocalhostServer, Object?>> all =
      List.unmodifiable([root.asObject, port.asObject, running.asObject]);

  static String _getRoot(LocalhostServer root) => root.root;

  static LocalhostServer _setRoot(LocalhostServer root, String value) =>
      root.copyWith(root: value);

  static int _getPort(LocalhostServer root) => root.port;

  static LocalhostServer _setPort(LocalhostServer root, int value) =>
      root.copyWith(port: value);

  static bool _getRunning(LocalhostServer root) => root.running;

  static LocalhostServer _setRunning(LocalhostServer root, bool value) =>
      root.copyWith(running: value);
}

/// The reflection-free value descriptor for [LocalhostServer] (arrrrny/zorphy#1167).
final class _LocalhostServerDescriptor
    implements ZorphyValueDescriptor<LocalhostServer> {
  const _LocalhostServerDescriptor._();

  String get typeName {
    return 'LocalhostServer';
  }

  List<Field<LocalhostServer, Object?>> get fields {
    return [
      Field<LocalhostServer, Object?>(
        'root',
        (entity) => entity.root,
        (entity, value) => entity.copyWith(root: value as String),
      ),
      Field<LocalhostServer, Object?>(
        'port',
        (entity) => entity.port,
        (entity, value) => entity.copyWith(port: value as int),
      ),
      Field<LocalhostServer, Object?>(
        'running',
        (entity) => entity.running,
        (entity, value) => entity.copyWith(running: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(LocalhostServer entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<LocalhostServer> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return LocalhostServer.fromWire(raw, mode: mode);
  }

  Field<LocalhostServer, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
