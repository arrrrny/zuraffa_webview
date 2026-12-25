// dart format width=80
part of 'passkey_result.dart';

// ignore_for_file: type=lint
sealed class PasskeyResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PasskeyResult();

  static const String credentialJsonPointer = '/credentialJson';

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  static ZorphyBoundaryResult<PasskeyResult> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'passkey_credential':
          return PasskeyCredential.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PasskeyResult>>(
            (value) => BoundaryOk<PasskeyResult>(value),
            (error) => BoundaryErr<PasskeyResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'passkey_cancelled':
          return PasskeyCancelled.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PasskeyResult>>(
            (value) => BoundaryOk<PasskeyResult>(value),
            (error) => BoundaryErr<PasskeyResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'passkey_failed':
          return PasskeyFailed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<PasskeyResult>>(
            (value) => BoundaryOk<PasskeyResult>(value),
            (error) => BoundaryErr<PasskeyResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<PasskeyResult>(
      targetType: 'PasskeyResult',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: passkey_credential, passkey_cancelled, passkey_failed)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<PasskeyResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return PasskeyResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PasskeyResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PasskeyResult, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      credentialJsonPointer => ZorphyLens<PasskeyResult, Object?>(
        path: credentialJsonPointer,
        get: (root) => switch (root) {
          PasskeyCredential _node => _node.credentialJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyCredential _node => _node.copyWith(
            credentialJson: value as String,
          ),
          _ => root,
        },
      ),
      codePointer => ZorphyLens<PasskeyResult, Object?>(
        path: codePointer,
        get: (root) => switch (root) {
          PasskeyFailed _node => _node.code,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyFailed _node => _node.copyWith(code: value as String),
          _ => root,
        },
      ),
      messagePointer => ZorphyLens<PasskeyResult, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          PasskeyFailed _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          PasskeyFailed _node => _node.copyWith(message: value as String),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class PasskeyCredential extends PasskeyResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PasskeyCredential.fromTrusted({required this.credentialJson});

  final String credentialJson;

  static const PasskeyCredentialLenses lenses = PasskeyCredentialLenses();

  static const String credentialJsonPointer = '/credentialJson';

  PasskeyCredentialCopyWith get copyWith => _PasskeyCredentialCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PasskeyCredential &&
        this.credentialJson == other.credentialJson;
  }

  @override
  int get hashCode => Object.hashAll([credentialJson]);

  @override
  String toString() => 'PasskeyCredential(credentialJson: <redacted>)';

  static ZorphyBoundaryResult<PasskeyCredential> fromWire(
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
      return BoundaryErr<PasskeyCredential>(
        targetType: 'PasskeyCredential',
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
        if (!<String>{'credentialJson', 'kind'}.contains(key)) {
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
    final Object? raw_credentialJson = rawMap['credentialJson'];
    final String? _credentialJson = _boundaryAs<String>(
      raw_credentialJson,
      credentialJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PasskeyCredential>(
        targetType: 'PasskeyCredential',
        violations: violations,
      );
    }
    return BoundaryOk<PasskeyCredential>(
      PasskeyCredential.fromTrusted(credentialJson: _credentialJson!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PasskeyCredential',
      );
    }
    final map = <String, Object?>{'kind': 'passkey_credential'};
    map['credentialJson'] = this.credentialJson;
    return map;
  }

  static ZorphyBoundaryResult<PasskeyCredential> fromJson(
    Map<String, dynamic> json,
  ) {
    return PasskeyCredential.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PasskeyCredential].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PasskeyCredential, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      credentialJsonPointer => ZorphyLens<PasskeyCredential, Object?>(
        path: credentialJsonPointer,
        get: (root) => root.credentialJson,
        set: (root, value) => root.copyWith(credentialJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PasskeyCredentialCopyWith {
  PasskeyCredential call({String? credentialJson});
}

final class _PasskeyCredentialCopyWith implements PasskeyCredentialCopyWith {
  const _PasskeyCredentialCopyWith(this._value);

  final PasskeyCredential _value;

  @override
  PasskeyCredential call({Object? credentialJson}) {
    _value;
    return PasskeyCredential.fromTrusted(
      credentialJson: credentialJson == null
          ? _value.credentialJson
          : credentialJson as String,
    );
  }
}

final class PasskeyCancelled extends PasskeyResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PasskeyCancelled.fromTrusted();

  const PasskeyCancelled();

  PasskeyCancelledCopyWith get copyWith => _PasskeyCancelledCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PasskeyCancelled;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'PasskeyCancelled';

  static ZorphyBoundaryResult<PasskeyCancelled> fromWire(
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
      return BoundaryErr<PasskeyCancelled>(
        targetType: 'PasskeyCancelled',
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
      return BoundaryErr<PasskeyCancelled>(
        targetType: 'PasskeyCancelled',
        violations: violations,
      );
    }
    return BoundaryOk<PasskeyCancelled>(PasskeyCancelled.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PasskeyCancelled',
      );
    }
    final map = <String, Object?>{'kind': 'passkey_cancelled'};
    return map;
  }

  static ZorphyBoundaryResult<PasskeyCancelled> fromJson(
    Map<String, dynamic> json,
  ) {
    return PasskeyCancelled.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PasskeyCancelled].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PasskeyCancelled, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class PasskeyCancelledCopyWith {
  PasskeyCancelled call();
}

final class _PasskeyCancelledCopyWith implements PasskeyCancelledCopyWith {
  const _PasskeyCancelledCopyWith(this._value);

  final PasskeyCancelled _value;

  @override
  PasskeyCancelled call() {
    _value;
    return PasskeyCancelled.fromTrusted();
  }
}

final class PasskeyFailed extends PasskeyResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const PasskeyFailed.fromTrusted({required this.code, required this.message});

  final String code;

  final String message;

  static const PasskeyFailedLenses lenses = PasskeyFailedLenses();

  static const String codePointer = '/code';

  static const String messagePointer = '/message';

  PasskeyFailedCopyWith get copyWith => _PasskeyFailedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PasskeyFailed &&
        this.code == other.code &&
        this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([code, message]);

  @override
  String toString() => 'PasskeyFailed(code: ${code}, message: ${message})';

  static ZorphyBoundaryResult<PasskeyFailed> fromWire(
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
      return BoundaryErr<PasskeyFailed>(
        targetType: 'PasskeyFailed',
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
        if (!<String>{'code', 'message', 'kind'}.contains(key)) {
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
    final Object? raw_code = rawMap['code'];
    final String? _code = _boundaryAs<String>(
      raw_code,
      codePointer,
      violations,
    );
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PasskeyFailed>(
        targetType: 'PasskeyFailed',
        violations: violations,
      );
    }
    return BoundaryOk<PasskeyFailed>(
      PasskeyFailed.fromTrusted(code: _code!, message: _message!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PasskeyFailed',
      );
    }
    final map = <String, Object?>{'kind': 'passkey_failed'};
    map['code'] = this.code;
    map['message'] = this.message;
    return map;
  }

  static ZorphyBoundaryResult<PasskeyFailed> fromJson(
    Map<String, dynamic> json,
  ) {
    return PasskeyFailed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PasskeyFailed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PasskeyFailed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      codePointer => ZorphyLens<PasskeyFailed, Object?>(
        path: codePointer,
        get: (root) => root.code,
        set: (root, value) => root.copyWith(code: value as String),
      ),
      messagePointer => ZorphyLens<PasskeyFailed, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PasskeyFailedCopyWith {
  PasskeyFailed call({String? code, String? message});
}

final class _PasskeyFailedCopyWith implements PasskeyFailedCopyWith {
  const _PasskeyFailedCopyWith(this._value);

  final PasskeyFailed _value;

  @override
  PasskeyFailed call({Object? code, Object? message}) {
    _value;
    return PasskeyFailed.fromTrusted(
      code: code == null ? _value.code : code as String,
      message: message == null ? _value.message : message as String,
    );
  }
}

class PasskeyResultMockData {
  PasskeyResultMockData._();

  static PasskeyResult single({int seed = 0, int depth = 0}) {
    return switch (seed % 3) {
      0 => PasskeyCredentialMockData.single(seed: seed, depth: depth),
      1 => PasskeyCancelledMockData.single(seed: seed, depth: depth),
      2 => PasskeyFailedMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static PasskeyResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PasskeyResult> list({int count = 10}) {
    return List<PasskeyResult>.generate(count, (index) => single(seed: index));
  }
}

class PasskeyCredentialMockData {
  PasskeyCredentialMockData._();

  static PasskeyCredential single({int seed = 0, int depth = 0}) {
    return PasskeyCredential.fromTrusted(
      credentialJson: 'credentialjson-${seed}',
    );
  }

  static PasskeyCredential? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PasskeyCredential> list({int count = 10}) {
    return List<PasskeyCredential>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PasskeyCancelledMockData {
  PasskeyCancelledMockData._();

  static PasskeyCancelled single({int seed = 0, int depth = 0}) {
    return const PasskeyCancelled();
  }

  static PasskeyCancelled? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PasskeyCancelled> list({int count = 10}) {
    return List<PasskeyCancelled>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class PasskeyFailedMockData {
  PasskeyFailedMockData._();

  static PasskeyFailed single({int seed = 0, int depth = 0}) {
    return PasskeyFailed.fromTrusted(
      code: 'code-${seed}',
      message: 'message-${seed}',
    );
  }

  static PasskeyFailed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PasskeyFailed> list({int count = 10}) {
    return List<PasskeyFailed>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PasskeyCredential] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PasskeyCredential.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PasskeyCredentialLenses {
  const PasskeyCredentialLenses();

  ZorphyLens<PasskeyCredential, String> get credentialJson =>
      const ZorphyLens<PasskeyCredential, String>(
        path: PasskeyCredential.credentialJsonPointer,
        get: _getCredentialJson,
        set: _setCredentialJson,
      );

  static String _getCredentialJson(PasskeyCredential root) =>
      root.credentialJson;

  static PasskeyCredential _setCredentialJson(
    PasskeyCredential root,
    String value,
  ) => root.copyWith(credentialJson: value);
}

/// Typed lenses over [PasskeyFailed] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PasskeyFailed.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PasskeyFailedLenses {
  const PasskeyFailedLenses();

  ZorphyLens<PasskeyFailed, String> get code =>
      const ZorphyLens<PasskeyFailed, String>(
        path: PasskeyFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static String _getCode(PasskeyFailed root) => root.code;

  static PasskeyFailed _setCode(PasskeyFailed root, String value) =>
      root.copyWith(code: value);

  ZorphyLens<PasskeyFailed, String> get message =>
      const ZorphyLens<PasskeyFailed, String>(
        path: PasskeyFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(PasskeyFailed root) => root.message;

  static PasskeyFailed _setMessage(PasskeyFailed root, String value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [PasskeyCredential] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PasskeyCredentialFields.all`.
abstract final class PasskeyCredentialFields {
  static const ZorphyField<PasskeyCredential, String> credentialJson =
      ZorphyField<PasskeyCredential, String>(
        name: 'credentialJson',
        jsonKey: 'credentialJson',
        pointer: PasskeyCredential.credentialJsonPointer,
        get: _getCredentialJson,
        set: _setCredentialJson,
      );

  static final List<ZorphyField<PasskeyCredential, Object?>> all =
      List.unmodifiable([credentialJson.asObject]);

  static String _getCredentialJson(PasskeyCredential root) =>
      root.credentialJson;

  static PasskeyCredential _setCredentialJson(
    PasskeyCredential root,
    String value,
  ) => root.copyWith(credentialJson: value);
}

/// Typed field descriptors over [PasskeyFailed] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PasskeyFailedFields.all`.
abstract final class PasskeyFailedFields {
  static const ZorphyField<PasskeyFailed, String> code =
      ZorphyField<PasskeyFailed, String>(
        name: 'code',
        jsonKey: 'code',
        pointer: PasskeyFailed.codePointer,
        get: _getCode,
        set: _setCode,
      );

  static const ZorphyField<PasskeyFailed, String> message =
      ZorphyField<PasskeyFailed, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: PasskeyFailed.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<PasskeyFailed, Object?>> all =
      List.unmodifiable([code.asObject, message.asObject]);

  static String _getCode(PasskeyFailed root) => root.code;

  static PasskeyFailed _setCode(PasskeyFailed root, String value) =>
      root.copyWith(code: value);

  static String _getMessage(PasskeyFailed root) => root.message;

  static PasskeyFailed _setMessage(PasskeyFailed root, String value) =>
      root.copyWith(message: value);
}

extension PasskeyResultWhenE on PasskeyResult {
  T when<T>({
    required T Function(PasskeyCredential) passkeyCredential,
    required T Function(PasskeyCancelled) passkeyCancelled,
    required T Function(PasskeyFailed) passkeyFailed,
  }) {
    return switch (this) {
      PasskeyCredential value => passkeyCredential(value),
      PasskeyCancelled value => passkeyCancelled(value),
      PasskeyFailed value => passkeyFailed(value),
    };
  }

  T maybeWhen<T>({
    T Function(PasskeyCredential)? passkeyCredential,
    T Function(PasskeyCancelled)? passkeyCancelled,
    T Function(PasskeyFailed)? passkeyFailed,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is PasskeyCredential) {
      final callback = passkeyCredential;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PasskeyCancelled) {
      final callback = passkeyCancelled;
      return callback == null ? orElse() : callback(self);
    }
    if (self is PasskeyFailed) {
      final callback = passkeyFailed;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension PasskeyCredentialMorphing on PasskeyCredential {
  PasskeyCancelled changeToPasskeyCancelled() {
    return PasskeyCancelled.fromTrusted();
  }

  PasskeyFailed changeToPasskeyFailed({
    required String code,
    required String message,
  }) {
    return PasskeyFailed.fromTrusted(code: code, message: message);
  }
}

extension PasskeyCancelledMorphing on PasskeyCancelled {
  PasskeyCredential changeToPasskeyCredential({
    required String credentialJson,
  }) {
    return PasskeyCredential.fromTrusted(credentialJson: credentialJson);
  }

  PasskeyFailed changeToPasskeyFailed({
    required String code,
    required String message,
  }) {
    return PasskeyFailed.fromTrusted(code: code, message: message);
  }
}

extension PasskeyFailedMorphing on PasskeyFailed {
  PasskeyCredential changeToPasskeyCredential({
    required String credentialJson,
  }) {
    return PasskeyCredential.fromTrusted(credentialJson: credentialJson);
  }

  PasskeyCancelled changeToPasskeyCancelled() {
    return PasskeyCancelled.fromTrusted();
  }
}

final class PasskeyResultWireCodecs {
  PasskeyResultWireCodecs._();

  static final ZorphyWireCodecTable<PasskeyResult> table =
      ZorphyWireCodecTable<PasskeyResult>(<ZorphyWireCodecEntry<PasskeyResult>>[
        ZorphyWireCodecEntry<PasskeyResult>(
          typeName: 'passkey_credential',
          matches: (Object? value) => value is PasskeyCredential,
          encode: (PasskeyResult value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PasskeyCredential.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<PasskeyResult>(
          typeName: 'passkey_cancelled',
          matches: (Object? value) => value is PasskeyCancelled,
          encode: (PasskeyResult value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PasskeyCancelled.fromWire(wire).valueOrNull,
        ),
        ZorphyWireCodecEntry<PasskeyResult>(
          typeName: 'passkey_failed',
          matches: (Object? value) => value is PasskeyFailed,
          encode: (PasskeyResult value) => value.toWire(),
          decode: (Map<String, Object?> wire) =>
              PasskeyFailed.fromWire(wire).valueOrNull,
        ),
      ]);
}
