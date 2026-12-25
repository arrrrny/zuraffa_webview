// dart format width=80
part of 'interception_action.dart';

// ignore_for_file: type=lint
sealed class InterceptionAction
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const InterceptionAction();

  static const String uriPointer = '/uri';

  static ZorphyBoundaryResult<InterceptionAction> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'allow':
          return Allow.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<InterceptionAction>>(
            (value) => BoundaryOk<InterceptionAction>(value),
            (error) => BoundaryErr<InterceptionAction>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'block':
          return Block.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<InterceptionAction>>(
            (value) => BoundaryOk<InterceptionAction>(value),
            (error) => BoundaryErr<InterceptionAction>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'redirect':
          return Redirect.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<InterceptionAction>>(
            (value) => BoundaryOk<InterceptionAction>(value),
            (error) => BoundaryErr<InterceptionAction>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<InterceptionAction>(
      targetType: 'InterceptionAction',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: allow, block, redirect)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<InterceptionAction> fromJson(
    Map<String, dynamic> json,
  ) {
    return InterceptionAction.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InterceptionAction].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InterceptionAction, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      uriPointer => ZorphyLens<InterceptionAction, Object?>(
        path: uriPointer,
        get: (root) => switch (root) {
          Redirect _node => _node.uri,
          _ => null,
        },
        set: (root, value) => switch (root) {
          Redirect _node => _node.copyWith(uri: value as String),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class Allow extends InterceptionAction
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Allow.fromTrusted();

  const Allow();

  AllowCopyWith get copyWith => _AllowCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Allow;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Allow';

  static ZorphyBoundaryResult<Allow> fromWire(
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
      return BoundaryErr<Allow>(
        targetType: 'Allow',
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
      return BoundaryErr<Allow>(targetType: 'Allow', violations: violations);
    }
    return BoundaryOk<Allow>(Allow.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Allow',
      );
    }
    final map = <String, Object?>{'kind': 'allow'};
    return map;
  }

  static ZorphyBoundaryResult<Allow> fromJson(Map<String, dynamic> json) {
    return Allow.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Allow].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Allow, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class AllowCopyWith {
  Allow call();
}

final class _AllowCopyWith implements AllowCopyWith {
  const _AllowCopyWith(this._value);

  final Allow _value;

  @override
  Allow call() {
    _value;
    return Allow.fromTrusted();
  }
}

final class Block extends InterceptionAction
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Block.fromTrusted();

  const Block();

  BlockCopyWith get copyWith => _BlockCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Block;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'Block';

  static ZorphyBoundaryResult<Block> fromWire(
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
      return BoundaryErr<Block>(
        targetType: 'Block',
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
      return BoundaryErr<Block>(targetType: 'Block', violations: violations);
    }
    return BoundaryOk<Block>(Block.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Block',
      );
    }
    final map = <String, Object?>{'kind': 'block'};
    return map;
  }

  static ZorphyBoundaryResult<Block> fromJson(Map<String, dynamic> json) {
    return Block.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Block].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Block, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class BlockCopyWith {
  Block call();
}

final class _BlockCopyWith implements BlockCopyWith {
  const _BlockCopyWith(this._value);

  final Block _value;

  @override
  Block call() {
    _value;
    return Block.fromTrusted();
  }
}

final class Redirect extends InterceptionAction
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const Redirect.fromTrusted({required this.uri});

  final String uri;

  static const RedirectLenses lenses = RedirectLenses();

  static const String uriPointer = '/uri';

  RedirectCopyWith get copyWith => _RedirectCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Redirect && this.uri == other.uri;
  }

  @override
  int get hashCode => Object.hashAll([uri]);

  @override
  String toString() => 'Redirect(uri: ${uri})';

  static ZorphyBoundaryResult<Redirect> fromWire(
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
      return BoundaryErr<Redirect>(
        targetType: 'Redirect',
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
        if (!<String>{'uri', 'kind'}.contains(key)) {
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
    final Object? raw_uri = rawMap['uri'];
    final String? _uri = _boundaryAs<String>(raw_uri, uriPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<Redirect>(
        targetType: 'Redirect',
        violations: violations,
      );
    }
    return BoundaryOk<Redirect>(Redirect.fromTrusted(uri: _uri!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Redirect',
      );
    }
    final map = <String, Object?>{'kind': 'redirect'};
    map['uri'] = this.uri;
    return map;
  }

  static ZorphyBoundaryResult<Redirect> fromJson(Map<String, dynamic> json) {
    return Redirect.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Redirect].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Redirect, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      uriPointer => ZorphyLens<Redirect, Object?>(
        path: uriPointer,
        get: (root) => root.uri,
        set: (root, value) => root.copyWith(uri: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class RedirectCopyWith {
  Redirect call({String? uri});
}

final class _RedirectCopyWith implements RedirectCopyWith {
  const _RedirectCopyWith(this._value);

  final Redirect _value;

  @override
  Redirect call({Object? uri}) {
    _value;
    return Redirect.fromTrusted(uri: uri == null ? _value.uri : uri as String);
  }
}

class InterceptionActionMockData {
  InterceptionActionMockData._();

  static InterceptionAction single({int seed = 0, int depth = 0}) {
    return switch (seed % 3) {
      0 => AllowMockData.single(seed: seed, depth: depth),
      1 => BlockMockData.single(seed: seed, depth: depth),
      2 => RedirectMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static InterceptionAction? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InterceptionAction> list({int count = 10}) {
    return List<InterceptionAction>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class AllowMockData {
  AllowMockData._();

  static Allow single({int seed = 0, int depth = 0}) {
    return const Allow();
  }

  static Allow? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Allow> list({int count = 10}) {
    return List<Allow>.generate(count, (index) => single(seed: index));
  }
}

class BlockMockData {
  BlockMockData._();

  static Block single({int seed = 0, int depth = 0}) {
    return const Block();
  }

  static Block? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Block> list({int count = 10}) {
    return List<Block>.generate(count, (index) => single(seed: index));
  }
}

class RedirectMockData {
  RedirectMockData._();

  static Redirect single({int seed = 0, int depth = 0}) {
    return Redirect.fromTrusted(uri: 'uri-${seed}');
  }

  static Redirect? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Redirect> list({int count = 10}) {
    return List<Redirect>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [Redirect] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Redirect.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class RedirectLenses {
  const RedirectLenses();

  ZorphyLens<Redirect, String> get uri => const ZorphyLens<Redirect, String>(
    path: Redirect.uriPointer,
    get: _getUri,
    set: _setUri,
  );

  static String _getUri(Redirect root) => root.uri;

  static Redirect _setUri(Redirect root, String value) =>
      root.copyWith(uri: value);
}

/// Typed field descriptors over [Redirect] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `RedirectFields.all`.
abstract final class RedirectFields {
  static const ZorphyField<Redirect, String> uri =
      ZorphyField<Redirect, String>(
        name: 'uri',
        jsonKey: 'uri',
        pointer: Redirect.uriPointer,
        get: _getUri,
        set: _setUri,
      );

  static final List<ZorphyField<Redirect, Object?>> all = List.unmodifiable([
    uri.asObject,
  ]);

  static String _getUri(Redirect root) => root.uri;

  static Redirect _setUri(Redirect root, String value) =>
      root.copyWith(uri: value);
}

extension InterceptionActionWhenE on InterceptionAction {
  T when<T>({
    required T Function(Allow) allow,
    required T Function(Block) block,
    required T Function(Redirect) redirect,
  }) {
    return switch (this) {
      Allow value => allow(value),
      Block value => block(value),
      Redirect value => redirect(value),
    };
  }

  T maybeWhen<T>({
    T Function(Allow)? allow,
    T Function(Block)? block,
    T Function(Redirect)? redirect,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is Allow) {
      final callback = allow;
      return callback == null ? orElse() : callback(self);
    }
    if (self is Block) {
      final callback = block;
      return callback == null ? orElse() : callback(self);
    }
    if (self is Redirect) {
      final callback = redirect;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension AllowMorphing on Allow {
  Block changeToBlock() {
    return Block.fromTrusted();
  }

  Redirect changeToRedirect({required String uri}) {
    return Redirect.fromTrusted(uri: uri);
  }
}

extension BlockMorphing on Block {
  Allow changeToAllow() {
    return Allow.fromTrusted();
  }

  Redirect changeToRedirect({required String uri}) {
    return Redirect.fromTrusted(uri: uri);
  }
}

extension RedirectMorphing on Redirect {
  Allow changeToAllow() {
    return Allow.fromTrusted();
  }

  Block changeToBlock() {
    return Block.fromTrusted();
  }
}

final class InterceptionActionWireCodecs {
  InterceptionActionWireCodecs._();

  static final ZorphyWireCodecTable<InterceptionAction> table =
      ZorphyWireCodecTable<InterceptionAction>(
        <ZorphyWireCodecEntry<InterceptionAction>>[
          ZorphyWireCodecEntry<InterceptionAction>(
            typeName: 'allow',
            matches: (Object? value) => value is Allow,
            encode: (InterceptionAction value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Allow.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<InterceptionAction>(
            typeName: 'block',
            matches: (Object? value) => value is Block,
            encode: (InterceptionAction value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Block.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<InterceptionAction>(
            typeName: 'redirect',
            matches: (Object? value) => value is Redirect,
            encode: (InterceptionAction value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                Redirect.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
