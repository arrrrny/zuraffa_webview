// dart format width=80
part of 'mixed_content_mode.dart';

// ignore_for_file: type=lint
sealed class MixedContentMode
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const MixedContentMode();

  static ZorphyBoundaryResult<MixedContentMode> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'never_allow':
          return NeverAllow.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<MixedContentMode>>(
            (value) => BoundaryOk<MixedContentMode>(value),
            (error) => BoundaryErr<MixedContentMode>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'compatibility_mode':
          return CompatibilityMode.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<MixedContentMode>>(
            (value) => BoundaryOk<MixedContentMode>(value),
            (error) => BoundaryErr<MixedContentMode>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'always_allow':
          return AlwaysAllow.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<MixedContentMode>>(
            (value) => BoundaryOk<MixedContentMode>(value),
            (error) => BoundaryErr<MixedContentMode>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<MixedContentMode>(
      targetType: 'MixedContentMode',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected:
              'String (one of: never_allow, compatibility_mode, always_allow)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<MixedContentMode> fromJson(
    Map<String, dynamic> json,
  ) {
    return MixedContentMode.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MixedContentMode].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MixedContentMode, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class NeverAllow extends MixedContentMode
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NeverAllow.fromTrusted();

  const NeverAllow();

  NeverAllowCopyWith get copyWith => _NeverAllowCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NeverAllow;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'NeverAllow';

  static ZorphyBoundaryResult<NeverAllow> fromWire(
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
      return BoundaryErr<NeverAllow>(
        targetType: 'NeverAllow',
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
      return BoundaryErr<NeverAllow>(
        targetType: 'NeverAllow',
        violations: violations,
      );
    }
    return BoundaryOk<NeverAllow>(NeverAllow.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NeverAllow',
      );
    }
    final map = <String, Object?>{'kind': 'never_allow'};
    return map;
  }

  static ZorphyBoundaryResult<NeverAllow> fromJson(Map<String, dynamic> json) {
    return NeverAllow.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NeverAllow].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NeverAllow, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class NeverAllowCopyWith {
  NeverAllow call();
}

final class _NeverAllowCopyWith implements NeverAllowCopyWith {
  const _NeverAllowCopyWith(this._value);

  final NeverAllow _value;

  @override
  NeverAllow call() {
    _value;
    return NeverAllow.fromTrusted();
  }
}

final class CompatibilityMode extends MixedContentMode
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const CompatibilityMode.fromTrusted();

  const CompatibilityMode();

  CompatibilityModeCopyWith get copyWith => _CompatibilityModeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CompatibilityMode;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'CompatibilityMode';

  static ZorphyBoundaryResult<CompatibilityMode> fromWire(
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
      return BoundaryErr<CompatibilityMode>(
        targetType: 'CompatibilityMode',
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
      return BoundaryErr<CompatibilityMode>(
        targetType: 'CompatibilityMode',
        violations: violations,
      );
    }
    return BoundaryOk<CompatibilityMode>(CompatibilityMode.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CompatibilityMode',
      );
    }
    final map = <String, Object?>{'kind': 'compatibility_mode'};
    return map;
  }

  static ZorphyBoundaryResult<CompatibilityMode> fromJson(
    Map<String, dynamic> json,
  ) {
    return CompatibilityMode.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CompatibilityMode].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CompatibilityMode, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class CompatibilityModeCopyWith {
  CompatibilityMode call();
}

final class _CompatibilityModeCopyWith implements CompatibilityModeCopyWith {
  const _CompatibilityModeCopyWith(this._value);

  final CompatibilityMode _value;

  @override
  CompatibilityMode call() {
    _value;
    return CompatibilityMode.fromTrusted();
  }
}

final class AlwaysAllow extends MixedContentMode
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const AlwaysAllow.fromTrusted();

  const AlwaysAllow();

  AlwaysAllowCopyWith get copyWith => _AlwaysAllowCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AlwaysAllow;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'AlwaysAllow';

  static ZorphyBoundaryResult<AlwaysAllow> fromWire(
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
      return BoundaryErr<AlwaysAllow>(
        targetType: 'AlwaysAllow',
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
      return BoundaryErr<AlwaysAllow>(
        targetType: 'AlwaysAllow',
        violations: violations,
      );
    }
    return BoundaryOk<AlwaysAllow>(AlwaysAllow.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AlwaysAllow',
      );
    }
    final map = <String, Object?>{'kind': 'always_allow'};
    return map;
  }

  static ZorphyBoundaryResult<AlwaysAllow> fromJson(Map<String, dynamic> json) {
    return AlwaysAllow.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AlwaysAllow].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AlwaysAllow, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class AlwaysAllowCopyWith {
  AlwaysAllow call();
}

final class _AlwaysAllowCopyWith implements AlwaysAllowCopyWith {
  const _AlwaysAllowCopyWith(this._value);

  final AlwaysAllow _value;

  @override
  AlwaysAllow call() {
    _value;
    return AlwaysAllow.fromTrusted();
  }
}

class MixedContentModeMockData {
  MixedContentModeMockData._();

  static MixedContentMode single({int seed = 0, int depth = 0}) {
    return switch (seed % 3) {
      0 => NeverAllowMockData.single(seed: seed, depth: depth),
      1 => CompatibilityModeMockData.single(seed: seed, depth: depth),
      2 => AlwaysAllowMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static MixedContentMode? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MixedContentMode> list({int count = 10}) {
    return List<MixedContentMode>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NeverAllowMockData {
  NeverAllowMockData._();

  static NeverAllow single({int seed = 0, int depth = 0}) {
    return const NeverAllow();
  }

  static NeverAllow? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NeverAllow> list({int count = 10}) {
    return List<NeverAllow>.generate(count, (index) => single(seed: index));
  }
}

class CompatibilityModeMockData {
  CompatibilityModeMockData._();

  static CompatibilityMode single({int seed = 0, int depth = 0}) {
    return const CompatibilityMode();
  }

  static CompatibilityMode? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CompatibilityMode> list({int count = 10}) {
    return List<CompatibilityMode>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class AlwaysAllowMockData {
  AlwaysAllowMockData._();

  static AlwaysAllow single({int seed = 0, int depth = 0}) {
    return const AlwaysAllow();
  }

  static AlwaysAllow? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AlwaysAllow> list({int count = 10}) {
    return List<AlwaysAllow>.generate(count, (index) => single(seed: index));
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

extension MixedContentModeWhenE on MixedContentMode {
  T when<T>({
    required T Function(NeverAllow) neverAllow,
    required T Function(CompatibilityMode) compatibilityMode,
    required T Function(AlwaysAllow) alwaysAllow,
  }) {
    return switch (this) {
      NeverAllow value => neverAllow(value),
      CompatibilityMode value => compatibilityMode(value),
      AlwaysAllow value => alwaysAllow(value),
    };
  }

  T maybeWhen<T>({
    T Function(NeverAllow)? neverAllow,
    T Function(CompatibilityMode)? compatibilityMode,
    T Function(AlwaysAllow)? alwaysAllow,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is NeverAllow) {
      final callback = neverAllow;
      return callback == null ? orElse() : callback(self);
    }
    if (self is CompatibilityMode) {
      final callback = compatibilityMode;
      return callback == null ? orElse() : callback(self);
    }
    if (self is AlwaysAllow) {
      final callback = alwaysAllow;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension NeverAllowMorphing on NeverAllow {
  CompatibilityMode changeToCompatibilityMode() {
    return CompatibilityMode.fromTrusted();
  }

  AlwaysAllow changeToAlwaysAllow() {
    return AlwaysAllow.fromTrusted();
  }
}

extension CompatibilityModeMorphing on CompatibilityMode {
  NeverAllow changeToNeverAllow() {
    return NeverAllow.fromTrusted();
  }

  AlwaysAllow changeToAlwaysAllow() {
    return AlwaysAllow.fromTrusted();
  }
}

extension AlwaysAllowMorphing on AlwaysAllow {
  NeverAllow changeToNeverAllow() {
    return NeverAllow.fromTrusted();
  }

  CompatibilityMode changeToCompatibilityMode() {
    return CompatibilityMode.fromTrusted();
  }
}

final class MixedContentModeWireCodecs {
  MixedContentModeWireCodecs._();

  static final ZorphyWireCodecTable<MixedContentMode> table =
      ZorphyWireCodecTable<MixedContentMode>(
        <ZorphyWireCodecEntry<MixedContentMode>>[
          ZorphyWireCodecEntry<MixedContentMode>(
            typeName: 'never_allow',
            matches: (Object? value) => value is NeverAllow,
            encode: (MixedContentMode value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                NeverAllow.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<MixedContentMode>(
            typeName: 'compatibility_mode',
            matches: (Object? value) => value is CompatibilityMode,
            encode: (MixedContentMode value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CompatibilityMode.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<MixedContentMode>(
            typeName: 'always_allow',
            matches: (Object? value) => value is AlwaysAllow,
            encode: (MixedContentMode value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                AlwaysAllow.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
