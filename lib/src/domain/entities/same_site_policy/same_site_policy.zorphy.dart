// dart format width=80
part of 'same_site_policy.dart';

// ignore_for_file: type=lint
sealed class SameSitePolicy
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const SameSitePolicy();

  static ZorphyBoundaryResult<SameSitePolicy> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'none_policy':
          return NonePolicy.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<SameSitePolicy>>(
            (value) => BoundaryOk<SameSitePolicy>(value),
            (error) => BoundaryErr<SameSitePolicy>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'lax_policy':
          return LaxPolicy.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<SameSitePolicy>>(
            (value) => BoundaryOk<SameSitePolicy>(value),
            (error) => BoundaryErr<SameSitePolicy>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'strict_policy':
          return StrictPolicy.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<SameSitePolicy>>(
            (value) => BoundaryOk<SameSitePolicy>(value),
            (error) => BoundaryErr<SameSitePolicy>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'unspecified_policy':
          return UnspecifiedPolicy.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<SameSitePolicy>>(
            (value) => BoundaryOk<SameSitePolicy>(value),
            (error) => BoundaryErr<SameSitePolicy>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<SameSitePolicy>(
      targetType: 'SameSitePolicy',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: none_policy, lax_policy, strict_policy, unspecified_policy)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<SameSitePolicy> fromJson(
    Map<String, dynamic> json,
  ) {
    return SameSitePolicy.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SameSitePolicy].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SameSitePolicy, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class NonePolicy extends SameSitePolicy
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NonePolicy.fromTrusted();

  const NonePolicy();

  NonePolicyCopyWith get copyWith => _NonePolicyCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NonePolicy;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'NonePolicy';

  static ZorphyBoundaryResult<NonePolicy> fromWire(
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
      return BoundaryErr<NonePolicy>(
        targetType: 'NonePolicy',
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
      return BoundaryErr<NonePolicy>(
        targetType: 'NonePolicy',
        violations: violations,
      );
    }
    return BoundaryOk<NonePolicy>(NonePolicy.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NonePolicy',
      );
    }
    final map = <String, Object?>{'kind': 'none_policy'};
    return map;
  }

  static ZorphyBoundaryResult<NonePolicy> fromJson(Map<String, dynamic> json) {
    return NonePolicy.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NonePolicy].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NonePolicy, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class NonePolicyCopyWith {
  NonePolicy call();
}

final class _NonePolicyCopyWith implements NonePolicyCopyWith {
  const _NonePolicyCopyWith(this._value);

  final NonePolicy _value;

  @override
  NonePolicy call() {
    _value;
    return NonePolicy.fromTrusted();
  }
}

final class LaxPolicy extends SameSitePolicy
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const LaxPolicy.fromTrusted();

  const LaxPolicy();

  LaxPolicyCopyWith get copyWith => _LaxPolicyCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LaxPolicy;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'LaxPolicy';

  static ZorphyBoundaryResult<LaxPolicy> fromWire(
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
      return BoundaryErr<LaxPolicy>(
        targetType: 'LaxPolicy',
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
      return BoundaryErr<LaxPolicy>(
        targetType: 'LaxPolicy',
        violations: violations,
      );
    }
    return BoundaryOk<LaxPolicy>(LaxPolicy.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LaxPolicy',
      );
    }
    final map = <String, Object?>{'kind': 'lax_policy'};
    return map;
  }

  static ZorphyBoundaryResult<LaxPolicy> fromJson(Map<String, dynamic> json) {
    return LaxPolicy.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LaxPolicy].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LaxPolicy, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class LaxPolicyCopyWith {
  LaxPolicy call();
}

final class _LaxPolicyCopyWith implements LaxPolicyCopyWith {
  const _LaxPolicyCopyWith(this._value);

  final LaxPolicy _value;

  @override
  LaxPolicy call() {
    _value;
    return LaxPolicy.fromTrusted();
  }
}

final class StrictPolicy extends SameSitePolicy
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const StrictPolicy.fromTrusted();

  const StrictPolicy();

  StrictPolicyCopyWith get copyWith => _StrictPolicyCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StrictPolicy;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'StrictPolicy';

  static ZorphyBoundaryResult<StrictPolicy> fromWire(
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
      return BoundaryErr<StrictPolicy>(
        targetType: 'StrictPolicy',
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
      return BoundaryErr<StrictPolicy>(
        targetType: 'StrictPolicy',
        violations: violations,
      );
    }
    return BoundaryOk<StrictPolicy>(StrictPolicy.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding StrictPolicy',
      );
    }
    final map = <String, Object?>{'kind': 'strict_policy'};
    return map;
  }

  static ZorphyBoundaryResult<StrictPolicy> fromJson(
    Map<String, dynamic> json,
  ) {
    return StrictPolicy.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StrictPolicy].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StrictPolicy, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class StrictPolicyCopyWith {
  StrictPolicy call();
}

final class _StrictPolicyCopyWith implements StrictPolicyCopyWith {
  const _StrictPolicyCopyWith(this._value);

  final StrictPolicy _value;

  @override
  StrictPolicy call() {
    _value;
    return StrictPolicy.fromTrusted();
  }
}

final class UnspecifiedPolicy extends SameSitePolicy
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const UnspecifiedPolicy.fromTrusted();

  const UnspecifiedPolicy();

  UnspecifiedPolicyCopyWith get copyWith => _UnspecifiedPolicyCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UnspecifiedPolicy;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'UnspecifiedPolicy';

  static ZorphyBoundaryResult<UnspecifiedPolicy> fromWire(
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
      return BoundaryErr<UnspecifiedPolicy>(
        targetType: 'UnspecifiedPolicy',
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
      return BoundaryErr<UnspecifiedPolicy>(
        targetType: 'UnspecifiedPolicy',
        violations: violations,
      );
    }
    return BoundaryOk<UnspecifiedPolicy>(UnspecifiedPolicy.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UnspecifiedPolicy',
      );
    }
    final map = <String, Object?>{'kind': 'unspecified_policy'};
    return map;
  }

  static ZorphyBoundaryResult<UnspecifiedPolicy> fromJson(
    Map<String, dynamic> json,
  ) {
    return UnspecifiedPolicy.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UnspecifiedPolicy].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UnspecifiedPolicy, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class UnspecifiedPolicyCopyWith {
  UnspecifiedPolicy call();
}

final class _UnspecifiedPolicyCopyWith implements UnspecifiedPolicyCopyWith {
  const _UnspecifiedPolicyCopyWith(this._value);

  final UnspecifiedPolicy _value;

  @override
  UnspecifiedPolicy call() {
    _value;
    return UnspecifiedPolicy.fromTrusted();
  }
}

class SameSitePolicyMockData {
  SameSitePolicyMockData._();

  static SameSitePolicy single({int seed = 0, int depth = 0}) {
    return switch (seed % 4) {
      0 => NonePolicyMockData.single(seed: seed, depth: depth),
      1 => LaxPolicyMockData.single(seed: seed, depth: depth),
      2 => StrictPolicyMockData.single(seed: seed, depth: depth),
      3 => UnspecifiedPolicyMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static SameSitePolicy? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SameSitePolicy> list({int count = 10}) {
    return List<SameSitePolicy>.generate(count, (index) => single(seed: index));
  }
}

class NonePolicyMockData {
  NonePolicyMockData._();

  static NonePolicy single({int seed = 0, int depth = 0}) {
    return const NonePolicy();
  }

  static NonePolicy? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NonePolicy> list({int count = 10}) {
    return List<NonePolicy>.generate(count, (index) => single(seed: index));
  }
}

class LaxPolicyMockData {
  LaxPolicyMockData._();

  static LaxPolicy single({int seed = 0, int depth = 0}) {
    return const LaxPolicy();
  }

  static LaxPolicy? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LaxPolicy> list({int count = 10}) {
    return List<LaxPolicy>.generate(count, (index) => single(seed: index));
  }
}

class StrictPolicyMockData {
  StrictPolicyMockData._();

  static StrictPolicy single({int seed = 0, int depth = 0}) {
    return const StrictPolicy();
  }

  static StrictPolicy? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StrictPolicy> list({int count = 10}) {
    return List<StrictPolicy>.generate(count, (index) => single(seed: index));
  }
}

class UnspecifiedPolicyMockData {
  UnspecifiedPolicyMockData._();

  static UnspecifiedPolicy single({int seed = 0, int depth = 0}) {
    return const UnspecifiedPolicy();
  }

  static UnspecifiedPolicy? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UnspecifiedPolicy> list({int count = 10}) {
    return List<UnspecifiedPolicy>.generate(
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

extension SameSitePolicyWhenE on SameSitePolicy {
  T when<T>({
    required T Function(NonePolicy) nonePolicy,
    required T Function(LaxPolicy) laxPolicy,
    required T Function(StrictPolicy) strictPolicy,
    required T Function(UnspecifiedPolicy) unspecifiedPolicy,
  }) {
    return switch (this) {
      NonePolicy value => nonePolicy(value),
      LaxPolicy value => laxPolicy(value),
      StrictPolicy value => strictPolicy(value),
      UnspecifiedPolicy value => unspecifiedPolicy(value),
    };
  }

  T maybeWhen<T>({
    T Function(NonePolicy)? nonePolicy,
    T Function(LaxPolicy)? laxPolicy,
    T Function(StrictPolicy)? strictPolicy,
    T Function(UnspecifiedPolicy)? unspecifiedPolicy,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is NonePolicy) {
      final callback = nonePolicy;
      return callback == null ? orElse() : callback(self);
    }
    if (self is LaxPolicy) {
      final callback = laxPolicy;
      return callback == null ? orElse() : callback(self);
    }
    if (self is StrictPolicy) {
      final callback = strictPolicy;
      return callback == null ? orElse() : callback(self);
    }
    if (self is UnspecifiedPolicy) {
      final callback = unspecifiedPolicy;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension NonePolicyMorphing on NonePolicy {
  LaxPolicy changeToLaxPolicy() {
    return LaxPolicy.fromTrusted();
  }

  StrictPolicy changeToStrictPolicy() {
    return StrictPolicy.fromTrusted();
  }

  UnspecifiedPolicy changeToUnspecifiedPolicy() {
    return UnspecifiedPolicy.fromTrusted();
  }
}

extension LaxPolicyMorphing on LaxPolicy {
  NonePolicy changeToNonePolicy() {
    return NonePolicy.fromTrusted();
  }

  StrictPolicy changeToStrictPolicy() {
    return StrictPolicy.fromTrusted();
  }

  UnspecifiedPolicy changeToUnspecifiedPolicy() {
    return UnspecifiedPolicy.fromTrusted();
  }
}

extension StrictPolicyMorphing on StrictPolicy {
  NonePolicy changeToNonePolicy() {
    return NonePolicy.fromTrusted();
  }

  LaxPolicy changeToLaxPolicy() {
    return LaxPolicy.fromTrusted();
  }

  UnspecifiedPolicy changeToUnspecifiedPolicy() {
    return UnspecifiedPolicy.fromTrusted();
  }
}

extension UnspecifiedPolicyMorphing on UnspecifiedPolicy {
  NonePolicy changeToNonePolicy() {
    return NonePolicy.fromTrusted();
  }

  LaxPolicy changeToLaxPolicy() {
    return LaxPolicy.fromTrusted();
  }

  StrictPolicy changeToStrictPolicy() {
    return StrictPolicy.fromTrusted();
  }
}

final class SameSitePolicyWireCodecs {
  SameSitePolicyWireCodecs._();

  static final ZorphyWireCodecTable<SameSitePolicy> table =
      ZorphyWireCodecTable<SameSitePolicy>(
        <ZorphyWireCodecEntry<SameSitePolicy>>[
          ZorphyWireCodecEntry<SameSitePolicy>(
            typeName: 'none_policy',
            matches: (Object? value) => value is NonePolicy,
            encode: (SameSitePolicy value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                NonePolicy.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<SameSitePolicy>(
            typeName: 'lax_policy',
            matches: (Object? value) => value is LaxPolicy,
            encode: (SameSitePolicy value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                LaxPolicy.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<SameSitePolicy>(
            typeName: 'strict_policy',
            matches: (Object? value) => value is StrictPolicy,
            encode: (SameSitePolicy value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StrictPolicy.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<SameSitePolicy>(
            typeName: 'unspecified_policy',
            matches: (Object? value) => value is UnspecifiedPolicy,
            encode: (SameSitePolicy value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                UnspecifiedPolicy.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
