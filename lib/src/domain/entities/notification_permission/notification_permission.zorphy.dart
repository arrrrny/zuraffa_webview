// dart format width=80
part of 'notification_permission.dart';

// ignore_for_file: type=lint
sealed class NotificationPermission
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NotificationPermission();

  static ZorphyBoundaryResult<NotificationPermission> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'notification_granted':
          return NotificationGranted.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<NotificationPermission>>(
            (value) => BoundaryOk<NotificationPermission>(value),
            (error) => BoundaryErr<NotificationPermission>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'notification_denied':
          return NotificationDenied.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<NotificationPermission>>(
            (value) => BoundaryOk<NotificationPermission>(value),
            (error) => BoundaryErr<NotificationPermission>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'notification_default':
          return NotificationDefault.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<NotificationPermission>>(
            (value) => BoundaryOk<NotificationPermission>(value),
            (error) => BoundaryErr<NotificationPermission>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<NotificationPermission>(
      targetType: 'NotificationPermission',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: notification_granted, notification_denied, notification_default)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<NotificationPermission> fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationPermission.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NotificationPermission].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NotificationPermission, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      _ => null,
    };
  }
}

final class NotificationGranted extends NotificationPermission
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NotificationGranted.fromTrusted();

  const NotificationGranted();

  NotificationGrantedCopyWith get copyWith =>
      _NotificationGrantedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationGranted;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'NotificationGranted';

  static ZorphyBoundaryResult<NotificationGranted> fromWire(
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
      return BoundaryErr<NotificationGranted>(
        targetType: 'NotificationGranted',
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
      return BoundaryErr<NotificationGranted>(
        targetType: 'NotificationGranted',
        violations: violations,
      );
    }
    return BoundaryOk<NotificationGranted>(NotificationGranted.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NotificationGranted',
      );
    }
    final map = <String, Object?>{'kind': 'notification_granted'};
    return map;
  }

  static ZorphyBoundaryResult<NotificationGranted> fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationGranted.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NotificationGranted].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NotificationGranted, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class NotificationGrantedCopyWith {
  NotificationGranted call();
}

final class _NotificationGrantedCopyWith
    implements NotificationGrantedCopyWith {
  const _NotificationGrantedCopyWith(this._value);

  final NotificationGranted _value;

  @override
  NotificationGranted call() {
    _value;
    return NotificationGranted.fromTrusted();
  }
}

final class NotificationDenied extends NotificationPermission
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NotificationDenied.fromTrusted();

  const NotificationDenied();

  NotificationDeniedCopyWith get copyWith => _NotificationDeniedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationDenied;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'NotificationDenied';

  static ZorphyBoundaryResult<NotificationDenied> fromWire(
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
      return BoundaryErr<NotificationDenied>(
        targetType: 'NotificationDenied',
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
      return BoundaryErr<NotificationDenied>(
        targetType: 'NotificationDenied',
        violations: violations,
      );
    }
    return BoundaryOk<NotificationDenied>(NotificationDenied.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NotificationDenied',
      );
    }
    final map = <String, Object?>{'kind': 'notification_denied'};
    return map;
  }

  static ZorphyBoundaryResult<NotificationDenied> fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationDenied.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NotificationDenied].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NotificationDenied, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class NotificationDeniedCopyWith {
  NotificationDenied call();
}

final class _NotificationDeniedCopyWith implements NotificationDeniedCopyWith {
  const _NotificationDeniedCopyWith(this._value);

  final NotificationDenied _value;

  @override
  NotificationDenied call() {
    _value;
    return NotificationDenied.fromTrusted();
  }
}

final class NotificationDefault extends NotificationPermission
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const NotificationDefault.fromTrusted();

  const NotificationDefault();

  NotificationDefaultCopyWith get copyWith =>
      _NotificationDefaultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationDefault;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'NotificationDefault';

  static ZorphyBoundaryResult<NotificationDefault> fromWire(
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
      return BoundaryErr<NotificationDefault>(
        targetType: 'NotificationDefault',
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
      return BoundaryErr<NotificationDefault>(
        targetType: 'NotificationDefault',
        violations: violations,
      );
    }
    return BoundaryOk<NotificationDefault>(NotificationDefault.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NotificationDefault',
      );
    }
    final map = <String, Object?>{'kind': 'notification_default'};
    return map;
  }

  static ZorphyBoundaryResult<NotificationDefault> fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationDefault.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NotificationDefault].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NotificationDefault, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class NotificationDefaultCopyWith {
  NotificationDefault call();
}

final class _NotificationDefaultCopyWith
    implements NotificationDefaultCopyWith {
  const _NotificationDefaultCopyWith(this._value);

  final NotificationDefault _value;

  @override
  NotificationDefault call() {
    _value;
    return NotificationDefault.fromTrusted();
  }
}

class NotificationPermissionMockData {
  NotificationPermissionMockData._();

  static NotificationPermission single({int seed = 0, int depth = 0}) {
    return switch (seed % 3) {
      0 => NotificationGrantedMockData.single(seed: seed, depth: depth),
      1 => NotificationDeniedMockData.single(seed: seed, depth: depth),
      2 => NotificationDefaultMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static NotificationPermission? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NotificationPermission> list({int count = 10}) {
    return List<NotificationPermission>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NotificationGrantedMockData {
  NotificationGrantedMockData._();

  static NotificationGranted single({int seed = 0, int depth = 0}) {
    return const NotificationGranted();
  }

  static NotificationGranted? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NotificationGranted> list({int count = 10}) {
    return List<NotificationGranted>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NotificationDeniedMockData {
  NotificationDeniedMockData._();

  static NotificationDenied single({int seed = 0, int depth = 0}) {
    return const NotificationDenied();
  }

  static NotificationDenied? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NotificationDenied> list({int count = 10}) {
    return List<NotificationDenied>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class NotificationDefaultMockData {
  NotificationDefaultMockData._();

  static NotificationDefault single({int seed = 0, int depth = 0}) {
    return const NotificationDefault();
  }

  static NotificationDefault? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NotificationDefault> list({int count = 10}) {
    return List<NotificationDefault>.generate(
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

extension NotificationPermissionWhenE on NotificationPermission {
  T when<T>({
    required T Function(NotificationGranted) notificationGranted,
    required T Function(NotificationDenied) notificationDenied,
    required T Function(NotificationDefault) notificationDefault,
  }) {
    return switch (this) {
      NotificationGranted value => notificationGranted(value),
      NotificationDenied value => notificationDenied(value),
      NotificationDefault value => notificationDefault(value),
    };
  }

  T maybeWhen<T>({
    T Function(NotificationGranted)? notificationGranted,
    T Function(NotificationDenied)? notificationDenied,
    T Function(NotificationDefault)? notificationDefault,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is NotificationGranted) {
      final callback = notificationGranted;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NotificationDenied) {
      final callback = notificationDenied;
      return callback == null ? orElse() : callback(self);
    }
    if (self is NotificationDefault) {
      final callback = notificationDefault;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension NotificationGrantedMorphing on NotificationGranted {
  NotificationDenied changeToNotificationDenied() {
    return NotificationDenied.fromTrusted();
  }

  NotificationDefault changeToNotificationDefault() {
    return NotificationDefault.fromTrusted();
  }
}

extension NotificationDeniedMorphing on NotificationDenied {
  NotificationGranted changeToNotificationGranted() {
    return NotificationGranted.fromTrusted();
  }

  NotificationDefault changeToNotificationDefault() {
    return NotificationDefault.fromTrusted();
  }
}

extension NotificationDefaultMorphing on NotificationDefault {
  NotificationGranted changeToNotificationGranted() {
    return NotificationGranted.fromTrusted();
  }

  NotificationDenied changeToNotificationDenied() {
    return NotificationDenied.fromTrusted();
  }
}

final class NotificationPermissionWireCodecs {
  NotificationPermissionWireCodecs._();

  static final ZorphyWireCodecTable<NotificationPermission> table =
      ZorphyWireCodecTable<NotificationPermission>(
        <ZorphyWireCodecEntry<NotificationPermission>>[
          ZorphyWireCodecEntry<NotificationPermission>(
            typeName: 'notification_granted',
            matches: (Object? value) => value is NotificationGranted,
            encode: (NotificationPermission value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                NotificationGranted.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<NotificationPermission>(
            typeName: 'notification_denied',
            matches: (Object? value) => value is NotificationDenied,
            encode: (NotificationPermission value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                NotificationDenied.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<NotificationPermission>(
            typeName: 'notification_default',
            matches: (Object? value) => value is NotificationDefault,
            encode: (NotificationPermission value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                NotificationDefault.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
