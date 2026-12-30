// dart format width=80
part of 'java_script_result.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

sealed class JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptResult();

  static const String valuePointer = '/value';

  static const String valuesJsonPointer = '/valuesJson';

  static const String valueJsonPointer = '/valueJson';

  static const String messagePointer = '/message';

  static const String stackPointer = '/stack';

  static const String limitBytesPointer = '/limitBytes';

  static ZorphyBoundaryResult<JavaScriptResult> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final Object? tag = raw['kind'];
    if (tag is String) {
      switch (tag) {
        case 'java_script_string':
          return JavaScriptString.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_number':
          return JavaScriptNumber.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_boolean':
          return JavaScriptBoolean.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_list':
          return JavaScriptList.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_map':
          return JavaScriptMap.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_null':
          return JavaScriptNull.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_exception':
          return JavaScriptException.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_result_too_large':
          return JavaScriptResultTooLarge.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
        case 'java_script_disposed':
          return JavaScriptDisposed.fromWire(
            raw,
            mode: mode,
            depth: depth,
            maxDepth: maxDepth,
          ).fold<ZorphyBoundaryResult<JavaScriptResult>>(
            (value) => BoundaryOk<JavaScriptResult>(value),
            (error) => BoundaryErr<JavaScriptResult>(
              targetType: error.targetType,
              violations: error.violations,
            ),
          );
      }
    }
    return BoundaryErr<JavaScriptResult>(
      targetType: 'JavaScriptResult',
      violations: <FieldViolation>[
        FieldViolation(
          path: '/kind',
          expected: 'String (one of: java_script_string, java_script_number, java_script_boolean, java_script_list, java_script_map, java_script_null, java_script_exception, java_script_result_too_large, java_script_disposed)',
          actual: _boundaryDescribe(tag),
        ),
      ],
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});
  static ZorphyBoundaryResult<JavaScriptResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptResult, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      valuePointer => ZorphyLens<JavaScriptResult, Object?>(
        path: valuePointer,
        get: (root) => switch (root) {
          JavaScriptString _node => _node.value,
          JavaScriptNumber _node => _node.value,
          JavaScriptBoolean _node => _node.value,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptString _node => _node.copyWith(value: value as String),
          JavaScriptNumber _node => _node.copyWith(value: value as double),
          JavaScriptBoolean _node => _node.copyWith(value: value as bool),
          _ => root,
        },
      ),
      valuesJsonPointer => ZorphyLens<JavaScriptResult, Object?>(
        path: valuesJsonPointer,
        get: (root) => switch (root) {
          JavaScriptList _node => _node.valuesJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptList _node => _node.copyWith(valuesJson: value as String),
          _ => root,
        },
      ),
      valueJsonPointer => ZorphyLens<JavaScriptResult, Object?>(
        path: valueJsonPointer,
        get: (root) => switch (root) {
          JavaScriptMap _node => _node.valueJson,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptMap _node => _node.copyWith(valueJson: value as String),
          _ => root,
        },
      ),
      messagePointer => ZorphyLens<JavaScriptResult, Object?>(
        path: messagePointer,
        get: (root) => switch (root) {
          JavaScriptException _node => _node.message,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptException _node => _node.copyWith(message: value as String),
          _ => root,
        },
      ),
      stackPointer => ZorphyLens<JavaScriptResult, Object?>(
        path: stackPointer,
        get: (root) => switch (root) {
          JavaScriptException _node => _node.stack,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptException _node => _node.copyWith(stack: value as String?),
          _ => root,
        },
      ),
      limitBytesPointer => ZorphyLens<JavaScriptResult, Object?>(
        path: limitBytesPointer,
        get: (root) => switch (root) {
          JavaScriptResultTooLarge _node => _node.limitBytes,
          _ => null,
        },
        set: (root, value) => switch (root) {
          JavaScriptResultTooLarge _node => _node.copyWith(
            limitBytes: value as int,
          ),
          _ => root,
        },
      ),
      _ => null,
    };
  }
}

final class JavaScriptString extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptString.fromTrusted({required this.value});

  final String value;

  static const JavaScriptStringLenses lenses = JavaScriptStringLenses();

  static const String valuePointer = '/value';

  JavaScriptStringCopyWith get copyWith => _JavaScriptStringCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptString && this.value == other.value;
  }

  @override
  int get hashCode => Object.hashAll([value]);

  @override
  String toString() => 'JavaScriptString(value: ${value})';

  static ZorphyBoundaryResult<JavaScriptString> fromWire(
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
      return BoundaryErr<JavaScriptString>(
        targetType: 'JavaScriptString',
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
        if (!<String>{'value', 'kind'}.contains(key)) {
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
    final Object? raw_value = rawMap['value'];
    final String? _value = _boundaryAs<String>(
      raw_value,
      valuePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptString>(
        targetType: 'JavaScriptString',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptString>(
      JavaScriptString.fromTrusted(value: _value!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptString',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_string'};
    map['value'] = this.value;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptString> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptString.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptString].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptString, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      valuePointer => ZorphyLens<JavaScriptString, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptStringCopyWith {
  JavaScriptString call({String? value});
}

final class _JavaScriptStringCopyWith implements JavaScriptStringCopyWith {
  const _JavaScriptStringCopyWith(this._value);

  final JavaScriptString _value;

  @override
  JavaScriptString call({Object? value}) {
    _value;
    return JavaScriptString.fromTrusted(
      value: value == null ? _value.value : value as String,
    );
  }
}

final class JavaScriptNumber extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptNumber.fromTrusted({required this.value});

  final double value;

  static const JavaScriptNumberLenses lenses = JavaScriptNumberLenses();

  static const String valuePointer = '/value';

  JavaScriptNumberCopyWith get copyWith => _JavaScriptNumberCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptNumber && this.value == other.value;
  }

  @override
  int get hashCode => Object.hashAll([value]);

  @override
  String toString() => 'JavaScriptNumber(value: ${value})';

  static ZorphyBoundaryResult<JavaScriptNumber> fromWire(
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
      return BoundaryErr<JavaScriptNumber>(
        targetType: 'JavaScriptNumber',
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
        if (!<String>{'value', 'kind'}.contains(key)) {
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
    final Object? raw_value = rawMap['value'];
    final double? _value = _boundaryDouble(raw_value, valuePointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptNumber>(
        targetType: 'JavaScriptNumber',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptNumber>(
      JavaScriptNumber.fromTrusted(value: _value!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptNumber',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_number'};
    map['value'] = this.value;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptNumber> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptNumber.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptNumber].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptNumber, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      valuePointer => ZorphyLens<JavaScriptNumber, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as double),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptNumberCopyWith {
  JavaScriptNumber call({double? value});
}

final class _JavaScriptNumberCopyWith implements JavaScriptNumberCopyWith {
  const _JavaScriptNumberCopyWith(this._value);

  final JavaScriptNumber _value;

  @override
  JavaScriptNumber call({Object? value}) {
    _value;
    return JavaScriptNumber.fromTrusted(
      value: value == null ? _value.value : value as double,
    );
  }
}

final class JavaScriptBoolean extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptBoolean.fromTrusted({required this.value});

  final bool value;

  static const JavaScriptBooleanLenses lenses = JavaScriptBooleanLenses();

  static const String valuePointer = '/value';

  JavaScriptBooleanCopyWith get copyWith => _JavaScriptBooleanCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptBoolean && this.value == other.value;
  }

  @override
  int get hashCode => Object.hashAll([value]);

  @override
  String toString() => 'JavaScriptBoolean(value: ${value})';

  static ZorphyBoundaryResult<JavaScriptBoolean> fromWire(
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
      return BoundaryErr<JavaScriptBoolean>(
        targetType: 'JavaScriptBoolean',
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
        if (!<String>{'value', 'kind'}.contains(key)) {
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
    final Object? raw_value = rawMap['value'];
    final bool? _value = _boundaryAs<bool>(raw_value, valuePointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptBoolean>(
        targetType: 'JavaScriptBoolean',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptBoolean>(
      JavaScriptBoolean.fromTrusted(value: _value!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptBoolean',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_boolean'};
    map['value'] = this.value;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptBoolean> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptBoolean.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptBoolean].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptBoolean, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      valuePointer => ZorphyLens<JavaScriptBoolean, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptBooleanCopyWith {
  JavaScriptBoolean call({bool? value});
}

final class _JavaScriptBooleanCopyWith implements JavaScriptBooleanCopyWith {
  const _JavaScriptBooleanCopyWith(this._value);

  final JavaScriptBoolean _value;

  @override
  JavaScriptBoolean call({Object? value}) {
    _value;
    return JavaScriptBoolean.fromTrusted(
      value: value == null ? _value.value : value as bool,
    );
  }
}

final class JavaScriptList extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptList.fromTrusted({required this.valuesJson});

  final String valuesJson;

  static const JavaScriptListLenses lenses = JavaScriptListLenses();

  static const String valuesJsonPointer = '/valuesJson';

  JavaScriptListCopyWith get copyWith => _JavaScriptListCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptList && this.valuesJson == other.valuesJson;
  }

  @override
  int get hashCode => Object.hashAll([valuesJson]);

  @override
  String toString() => 'JavaScriptList(valuesJson: ${valuesJson})';

  static ZorphyBoundaryResult<JavaScriptList> fromWire(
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
      return BoundaryErr<JavaScriptList>(
        targetType: 'JavaScriptList',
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
        if (!<String>{'valuesJson', 'kind'}.contains(key)) {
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
    final Object? raw_valuesJson = rawMap['valuesJson'];
    final String? _valuesJson = _boundaryAs<String>(
      raw_valuesJson,
      valuesJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptList>(
        targetType: 'JavaScriptList',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptList>(
      JavaScriptList.fromTrusted(valuesJson: _valuesJson!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptList',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_list'};
    map['valuesJson'] = this.valuesJson;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptList> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptList.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptList].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptList, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      valuesJsonPointer => ZorphyLens<JavaScriptList, Object?>(
        path: valuesJsonPointer,
        get: (root) => root.valuesJson,
        set: (root, value) => root.copyWith(valuesJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptListCopyWith {
  JavaScriptList call({String? valuesJson});
}

final class _JavaScriptListCopyWith implements JavaScriptListCopyWith {
  const _JavaScriptListCopyWith(this._value);

  final JavaScriptList _value;

  @override
  JavaScriptList call({Object? valuesJson}) {
    _value;
    return JavaScriptList.fromTrusted(
      valuesJson: valuesJson == null ? _value.valuesJson : valuesJson as String,
    );
  }
}

final class JavaScriptMap extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptMap.fromTrusted({required this.valueJson});

  final String valueJson;

  static const JavaScriptMapLenses lenses = JavaScriptMapLenses();

  static const String valueJsonPointer = '/valueJson';

  JavaScriptMapCopyWith get copyWith => _JavaScriptMapCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptMap && this.valueJson == other.valueJson;
  }

  @override
  int get hashCode => Object.hashAll([valueJson]);

  @override
  String toString() => 'JavaScriptMap(valueJson: ${valueJson})';

  static ZorphyBoundaryResult<JavaScriptMap> fromWire(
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
      return BoundaryErr<JavaScriptMap>(
        targetType: 'JavaScriptMap',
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
        if (!<String>{'valueJson', 'kind'}.contains(key)) {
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
    final Object? raw_valueJson = rawMap['valueJson'];
    final String? _valueJson = _boundaryAs<String>(
      raw_valueJson,
      valueJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptMap>(
        targetType: 'JavaScriptMap',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptMap>(
      JavaScriptMap.fromTrusted(valueJson: _valueJson!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptMap',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_map'};
    map['valueJson'] = this.valueJson;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptMap> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptMap.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptMap].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptMap, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      valueJsonPointer => ZorphyLens<JavaScriptMap, Object?>(
        path: valueJsonPointer,
        get: (root) => root.valueJson,
        set: (root, value) => root.copyWith(valueJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptMapCopyWith {
  JavaScriptMap call({String? valueJson});
}

final class _JavaScriptMapCopyWith implements JavaScriptMapCopyWith {
  const _JavaScriptMapCopyWith(this._value);

  final JavaScriptMap _value;

  @override
  JavaScriptMap call({Object? valueJson}) {
    _value;
    return JavaScriptMap.fromTrusted(
      valueJson: valueJson == null ? _value.valueJson : valueJson as String,
    );
  }
}

final class JavaScriptNull extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptNull.fromTrusted();

  const JavaScriptNull();

  JavaScriptNullCopyWith get copyWith => _JavaScriptNullCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptNull;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'JavaScriptNull';

  static ZorphyBoundaryResult<JavaScriptNull> fromWire(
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
      return BoundaryErr<JavaScriptNull>(
        targetType: 'JavaScriptNull',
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
      return BoundaryErr<JavaScriptNull>(
        targetType: 'JavaScriptNull',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptNull>(JavaScriptNull.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptNull',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_null'};
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptNull> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptNull.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptNull].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptNull, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class JavaScriptNullCopyWith {
  JavaScriptNull call();
}

final class _JavaScriptNullCopyWith implements JavaScriptNullCopyWith {
  const _JavaScriptNullCopyWith(this._value);

  final JavaScriptNull _value;

  @override
  JavaScriptNull call() {
    _value;
    return JavaScriptNull.fromTrusted();
  }
}

final class JavaScriptException extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptException.fromTrusted({required this.message, this.stack});

  final String message;

  final String? stack;

  static const JavaScriptExceptionLenses lenses = JavaScriptExceptionLenses();

  static const String messagePointer = '/message';

  static const String stackPointer = '/stack';

  JavaScriptExceptionCopyWith get copyWith =>
      _JavaScriptExceptionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptException &&
        this.message == other.message &&
        this.stack == other.stack;
  }

  @override
  int get hashCode => Object.hashAll([message, stack]);

  @override
  String toString() =>
      'JavaScriptException(message: ${message}, stack: ${stack})';

  static ZorphyBoundaryResult<JavaScriptException> fromWire(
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
      return BoundaryErr<JavaScriptException>(
        targetType: 'JavaScriptException',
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
        if (!<String>{'message', 'stack', 'kind'}.contains(key)) {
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
    final Object? raw_message = rawMap['message'];
    final String? _message = _boundaryAs<String>(
      raw_message,
      messagePointer,
      violations,
    );
    final Object? raw_stack = rawMap['stack'];
    String? _stack;
    if (raw_stack != null) {
      _stack = _boundaryAs<String>(raw_stack, stackPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptException>(
        targetType: 'JavaScriptException',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptException>(
      JavaScriptException.fromTrusted(message: _message!, stack: _stack),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptException',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_exception'};
    map['message'] = this.message;
    final _stack = this.stack;
    if (_stack != null) {
      map['stack'] = _stack;
    }
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptException> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptException.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptException].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptException, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<JavaScriptException, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      stackPointer => ZorphyLens<JavaScriptException, Object?>(
        path: stackPointer,
        get: (root) => root.stack,
        set: (root, value) => root.copyWith(stack: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptExceptionCopyWith {
  JavaScriptException call({String? message, Object? stack = _sentinel});
}

final class _JavaScriptExceptionCopyWith
    implements JavaScriptExceptionCopyWith {
  const _JavaScriptExceptionCopyWith(this._value);

  final JavaScriptException _value;

  @override
  JavaScriptException call({Object? message, Object? stack = _sentinel}) {
    _value;
    return JavaScriptException.fromTrusted(
      message: message == null ? _value.message : message as String,
      stack: _zorphyCopyWithIdentical(stack, _sentinel)
          ? _value.stack
          : stack as String?,
    );
  }
}

final class JavaScriptResultTooLarge extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptResultTooLarge.fromTrusted({required this.limitBytes});

  final int limitBytes;

  static const JavaScriptResultTooLargeLenses lenses =
      JavaScriptResultTooLargeLenses();

  static const String limitBytesPointer = '/limitBytes';

  JavaScriptResultTooLargeCopyWith get copyWith =>
      _JavaScriptResultTooLargeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptResultTooLarge &&
        this.limitBytes == other.limitBytes;
  }

  @override
  int get hashCode => Object.hashAll([limitBytes]);

  @override
  String toString() => 'JavaScriptResultTooLarge(limitBytes: ${limitBytes})';

  static ZorphyBoundaryResult<JavaScriptResultTooLarge> fromWire(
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
      return BoundaryErr<JavaScriptResultTooLarge>(
        targetType: 'JavaScriptResultTooLarge',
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
        if (!<String>{'limitBytes', 'kind'}.contains(key)) {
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
    final Object? raw_limitBytes = rawMap['limitBytes'];
    final int? _limitBytes = _boundaryAs<int>(
      raw_limitBytes,
      limitBytesPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<JavaScriptResultTooLarge>(
        targetType: 'JavaScriptResultTooLarge',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptResultTooLarge>(
      JavaScriptResultTooLarge.fromTrusted(limitBytes: _limitBytes!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptResultTooLarge',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_result_too_large'};
    map['limitBytes'] = this.limitBytes;
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptResultTooLarge> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptResultTooLarge.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptResultTooLarge].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptResultTooLarge, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      limitBytesPointer => ZorphyLens<JavaScriptResultTooLarge, Object?>(
        path: limitBytesPointer,
        get: (root) => root.limitBytes,
        set: (root, value) => root.copyWith(limitBytes: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class JavaScriptResultTooLargeCopyWith {
  JavaScriptResultTooLarge call({int? limitBytes});
}

final class _JavaScriptResultTooLargeCopyWith
    implements JavaScriptResultTooLargeCopyWith {
  const _JavaScriptResultTooLargeCopyWith(this._value);

  final JavaScriptResultTooLarge _value;

  @override
  JavaScriptResultTooLarge call({Object? limitBytes}) {
    _value;
    return JavaScriptResultTooLarge.fromTrusted(
      limitBytes: limitBytes == null ? _value.limitBytes : limitBytes as int,
    );
  }
}

final class JavaScriptDisposed extends JavaScriptResult
    implements ZorphyUnionBase, ZorphyBoundedWireEncodable {
  const JavaScriptDisposed.fromTrusted();

  const JavaScriptDisposed();

  JavaScriptDisposedCopyWith get copyWith => _JavaScriptDisposedCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JavaScriptDisposed;
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'JavaScriptDisposed';

  static ZorphyBoundaryResult<JavaScriptDisposed> fromWire(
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
      return BoundaryErr<JavaScriptDisposed>(
        targetType: 'JavaScriptDisposed',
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
      return BoundaryErr<JavaScriptDisposed>(
        targetType: 'JavaScriptDisposed',
        violations: violations,
      );
    }
    return BoundaryOk<JavaScriptDisposed>(JavaScriptDisposed.fromTrusted());
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JavaScriptDisposed',
      );
    }
    final map = <String, Object?>{'kind': 'java_script_disposed'};
    return map;
  }

  static ZorphyBoundaryResult<JavaScriptDisposed> fromJson(
    Map<String, dynamic> json,
  ) {
    return JavaScriptDisposed.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JavaScriptDisposed].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JavaScriptDisposed, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      _ => null,
    };
  }
}

abstract interface class JavaScriptDisposedCopyWith {
  JavaScriptDisposed call();
}

final class _JavaScriptDisposedCopyWith implements JavaScriptDisposedCopyWith {
  const _JavaScriptDisposedCopyWith(this._value);

  final JavaScriptDisposed _value;

  @override
  JavaScriptDisposed call() {
    _value;
    return JavaScriptDisposed.fromTrusted();
  }
}

class JavaScriptResultMockData {
  JavaScriptResultMockData._();

  static JavaScriptResult single({int seed = 0, int depth = 0}) {
    return switch (seed % 9) {
      0 => JavaScriptStringMockData.single(seed: seed, depth: depth),
      1 => JavaScriptNumberMockData.single(seed: seed, depth: depth),
      2 => JavaScriptBooleanMockData.single(seed: seed, depth: depth),
      3 => JavaScriptListMockData.single(seed: seed, depth: depth),
      4 => JavaScriptMapMockData.single(seed: seed, depth: depth),
      5 => JavaScriptNullMockData.single(seed: seed, depth: depth),
      6 => JavaScriptExceptionMockData.single(seed: seed, depth: depth),
      7 => JavaScriptResultTooLargeMockData.single(seed: seed, depth: depth),
      8 => JavaScriptDisposedMockData.single(seed: seed, depth: depth),
      _ => throw StateError('seed outside the rotation'),
    };
  }

  static JavaScriptResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptResult> list({int count = 10}) {
    return List<JavaScriptResult>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptStringMockData {
  JavaScriptStringMockData._();

  static JavaScriptString single({int seed = 0, int depth = 0}) {
    return JavaScriptString.fromTrusted(value: 'value-${seed}');
  }

  static JavaScriptString? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptString> list({int count = 10}) {
    return List<JavaScriptString>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptNumberMockData {
  JavaScriptNumberMockData._();

  static JavaScriptNumber single({int seed = 0, int depth = 0}) {
    return JavaScriptNumber.fromTrusted(
      value: (seed % 97 + 721).toDouble() + 0.5,
    );
  }

  static JavaScriptNumber? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptNumber> list({int count = 10}) {
    return List<JavaScriptNumber>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptBooleanMockData {
  JavaScriptBooleanMockData._();

  static JavaScriptBoolean single({int seed = 0, int depth = 0}) {
    return JavaScriptBoolean.fromTrusted(value: (seed + 721) % 2 == 0);
  }

  static JavaScriptBoolean? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptBoolean> list({int count = 10}) {
    return List<JavaScriptBoolean>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptListMockData {
  JavaScriptListMockData._();

  static JavaScriptList single({int seed = 0, int depth = 0}) {
    return JavaScriptList.fromTrusted(valuesJson: 'valuesjson-${seed}');
  }

  static JavaScriptList? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptList> list({int count = 10}) {
    return List<JavaScriptList>.generate(count, (index) => single(seed: index));
  }
}

class JavaScriptMapMockData {
  JavaScriptMapMockData._();

  static JavaScriptMap single({int seed = 0, int depth = 0}) {
    return JavaScriptMap.fromTrusted(valueJson: 'valuejson-${seed}');
  }

  static JavaScriptMap? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptMap> list({int count = 10}) {
    return List<JavaScriptMap>.generate(count, (index) => single(seed: index));
  }
}

class JavaScriptNullMockData {
  JavaScriptNullMockData._();

  static JavaScriptNull single({int seed = 0, int depth = 0}) {
    return const JavaScriptNull();
  }

  static JavaScriptNull? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptNull> list({int count = 10}) {
    return List<JavaScriptNull>.generate(count, (index) => single(seed: index));
  }
}

class JavaScriptExceptionMockData {
  JavaScriptExceptionMockData._();

  static JavaScriptException single({int seed = 0, int depth = 0}) {
    return JavaScriptException.fromTrusted(
      message: 'message-${seed}',
      stack: 'stack-${seed}',
    );
  }

  static JavaScriptException? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptException> list({int count = 10}) {
    return List<JavaScriptException>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptResultTooLargeMockData {
  JavaScriptResultTooLargeMockData._();

  static JavaScriptResultTooLarge single({int seed = 0, int depth = 0}) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: seed % 97 + 712);
  }

  static JavaScriptResultTooLarge? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptResultTooLarge> list({int count = 10}) {
    return List<JavaScriptResultTooLarge>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class JavaScriptDisposedMockData {
  JavaScriptDisposedMockData._();

  static JavaScriptDisposed single({int seed = 0, int depth = 0}) {
    return const JavaScriptDisposed();
  }

  static JavaScriptDisposed? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JavaScriptDisposed> list({int count = 10}) {
    return List<JavaScriptDisposed>.generate(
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

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [JavaScriptString] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptString.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptStringLenses {
  const JavaScriptStringLenses();

  ZorphyLens<JavaScriptString, String> get value =>
      const ZorphyLens<JavaScriptString, String>(
        path: JavaScriptString.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static String _getValue(JavaScriptString root) => root.value;

  static JavaScriptString _setValue(JavaScriptString root, String value) =>
      root.copyWith(value: value);
}

/// Typed lenses over [JavaScriptNumber] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptNumber.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptNumberLenses {
  const JavaScriptNumberLenses();

  ZorphyLens<JavaScriptNumber, double> get value =>
      const ZorphyLens<JavaScriptNumber, double>(
        path: JavaScriptNumber.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static double _getValue(JavaScriptNumber root) => root.value;

  static JavaScriptNumber _setValue(JavaScriptNumber root, double value) =>
      root.copyWith(value: value);
}

/// Typed lenses over [JavaScriptBoolean] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptBoolean.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptBooleanLenses {
  const JavaScriptBooleanLenses();

  ZorphyLens<JavaScriptBoolean, bool> get value =>
      const ZorphyLens<JavaScriptBoolean, bool>(
        path: JavaScriptBoolean.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static bool _getValue(JavaScriptBoolean root) => root.value;

  static JavaScriptBoolean _setValue(JavaScriptBoolean root, bool value) =>
      root.copyWith(value: value);
}

/// Typed lenses over [JavaScriptList] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptList.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptListLenses {
  const JavaScriptListLenses();

  ZorphyLens<JavaScriptList, String> get valuesJson =>
      const ZorphyLens<JavaScriptList, String>(
        path: JavaScriptList.valuesJsonPointer,
        get: _getValuesJson,
        set: _setValuesJson,
      );

  static String _getValuesJson(JavaScriptList root) => root.valuesJson;

  static JavaScriptList _setValuesJson(JavaScriptList root, String value) =>
      root.copyWith(valuesJson: value);
}

/// Typed lenses over [JavaScriptMap] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptMap.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptMapLenses {
  const JavaScriptMapLenses();

  ZorphyLens<JavaScriptMap, String> get valueJson =>
      const ZorphyLens<JavaScriptMap, String>(
        path: JavaScriptMap.valueJsonPointer,
        get: _getValueJson,
        set: _setValueJson,
      );

  static String _getValueJson(JavaScriptMap root) => root.valueJson;

  static JavaScriptMap _setValueJson(JavaScriptMap root, String value) =>
      root.copyWith(valueJson: value);
}

/// Typed lenses over [JavaScriptException] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptException.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptExceptionLenses {
  const JavaScriptExceptionLenses();

  ZorphyLens<JavaScriptException, String> get message =>
      const ZorphyLens<JavaScriptException, String>(
        path: JavaScriptException.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JavaScriptException root) => root.message;

  static JavaScriptException _setMessage(
    JavaScriptException root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<JavaScriptException, String?> get stack =>
      const ZorphyLens<JavaScriptException, String?>(
        path: JavaScriptException.stackPointer,
        get: _getStack,
        set: _setStack,
      );

  static String? _getStack(JavaScriptException root) => root.stack;

  static JavaScriptException _setStack(
    JavaScriptException root,
    String? value,
  ) => root.copyWith(stack: value);
}

/// Typed lenses over [JavaScriptResultTooLarge] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JavaScriptResultTooLarge.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JavaScriptResultTooLargeLenses {
  const JavaScriptResultTooLargeLenses();

  ZorphyLens<JavaScriptResultTooLarge, int> get limitBytes =>
      const ZorphyLens<JavaScriptResultTooLarge, int>(
        path: JavaScriptResultTooLarge.limitBytesPointer,
        get: _getLimitBytes,
        set: _setLimitBytes,
      );

  static int _getLimitBytes(JavaScriptResultTooLarge root) => root.limitBytes;

  static JavaScriptResultTooLarge _setLimitBytes(
    JavaScriptResultTooLarge root,
    int value,
  ) => root.copyWith(limitBytes: value);
}

/// Typed field descriptors over [JavaScriptString] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptStringFields.all`.
abstract final class JavaScriptStringFields {
  static const ZorphyField<JavaScriptString, String> value =
      ZorphyField<JavaScriptString, String>(
        name: 'value',
        jsonKey: 'value',
        pointer: JavaScriptString.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static final List<ZorphyField<JavaScriptString, Object?>> all =
      List.unmodifiable([value.asObject]);

  static String _getValue(JavaScriptString root) => root.value;

  static JavaScriptString _setValue(JavaScriptString root, String value) =>
      root.copyWith(value: value);
}

/// Typed field descriptors over [JavaScriptNumber] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptNumberFields.all`.
abstract final class JavaScriptNumberFields {
  static const ZorphyField<JavaScriptNumber, double> value =
      ZorphyField<JavaScriptNumber, double>(
        name: 'value',
        jsonKey: 'value',
        pointer: JavaScriptNumber.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static final List<ZorphyField<JavaScriptNumber, Object?>> all =
      List.unmodifiable([value.asObject]);

  static double _getValue(JavaScriptNumber root) => root.value;

  static JavaScriptNumber _setValue(JavaScriptNumber root, double value) =>
      root.copyWith(value: value);
}

/// Typed field descriptors over [JavaScriptBoolean] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptBooleanFields.all`.
abstract final class JavaScriptBooleanFields {
  static const ZorphyField<JavaScriptBoolean, bool> value =
      ZorphyField<JavaScriptBoolean, bool>(
        name: 'value',
        jsonKey: 'value',
        pointer: JavaScriptBoolean.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static final List<ZorphyField<JavaScriptBoolean, Object?>> all =
      List.unmodifiable([value.asObject]);

  static bool _getValue(JavaScriptBoolean root) => root.value;

  static JavaScriptBoolean _setValue(JavaScriptBoolean root, bool value) =>
      root.copyWith(value: value);
}

/// Typed field descriptors over [JavaScriptList] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptListFields.all`.
abstract final class JavaScriptListFields {
  static const ZorphyField<JavaScriptList, String> valuesJson =
      ZorphyField<JavaScriptList, String>(
        name: 'valuesJson',
        jsonKey: 'valuesJson',
        pointer: JavaScriptList.valuesJsonPointer,
        get: _getValuesJson,
        set: _setValuesJson,
      );

  static final List<ZorphyField<JavaScriptList, Object?>> all =
      List.unmodifiable([valuesJson.asObject]);

  static String _getValuesJson(JavaScriptList root) => root.valuesJson;

  static JavaScriptList _setValuesJson(JavaScriptList root, String value) =>
      root.copyWith(valuesJson: value);
}

/// Typed field descriptors over [JavaScriptMap] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptMapFields.all`.
abstract final class JavaScriptMapFields {
  static const ZorphyField<JavaScriptMap, String> valueJson =
      ZorphyField<JavaScriptMap, String>(
        name: 'valueJson',
        jsonKey: 'valueJson',
        pointer: JavaScriptMap.valueJsonPointer,
        get: _getValueJson,
        set: _setValueJson,
      );

  static final List<ZorphyField<JavaScriptMap, Object?>> all =
      List.unmodifiable([valueJson.asObject]);

  static String _getValueJson(JavaScriptMap root) => root.valueJson;

  static JavaScriptMap _setValueJson(JavaScriptMap root, String value) =>
      root.copyWith(valueJson: value);
}

/// Typed field descriptors over [JavaScriptException] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptExceptionFields.all`.
abstract final class JavaScriptExceptionFields {
  static const ZorphyField<JavaScriptException, String> message =
      ZorphyField<JavaScriptException, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JavaScriptException.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JavaScriptException, String?> stack =
      ZorphyField<JavaScriptException, String?>(
        name: 'stack',
        jsonKey: 'stack',
        pointer: JavaScriptException.stackPointer,
        get: _getStack,
        set: _setStack,
      );

  static final List<ZorphyField<JavaScriptException, Object?>> all =
      List.unmodifiable([message.asObject, stack.asObject]);

  static String _getMessage(JavaScriptException root) => root.message;

  static JavaScriptException _setMessage(
    JavaScriptException root,
    String value,
  ) => root.copyWith(message: value);

  static String? _getStack(JavaScriptException root) => root.stack;

  static JavaScriptException _setStack(
    JavaScriptException root,
    String? value,
  ) => root.copyWith(stack: value);
}

/// Typed field descriptors over [JavaScriptResultTooLarge] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JavaScriptResultTooLargeFields.all`.
abstract final class JavaScriptResultTooLargeFields {
  static const ZorphyField<JavaScriptResultTooLarge, int> limitBytes =
      ZorphyField<JavaScriptResultTooLarge, int>(
        name: 'limitBytes',
        jsonKey: 'limitBytes',
        pointer: JavaScriptResultTooLarge.limitBytesPointer,
        get: _getLimitBytes,
        set: _setLimitBytes,
      );

  static final List<ZorphyField<JavaScriptResultTooLarge, Object?>> all =
      List.unmodifiable([limitBytes.asObject]);

  static int _getLimitBytes(JavaScriptResultTooLarge root) => root.limitBytes;

  static JavaScriptResultTooLarge _setLimitBytes(
    JavaScriptResultTooLarge root,
    int value,
  ) => root.copyWith(limitBytes: value);
}

extension JavaScriptResultWhenE on JavaScriptResult {
  T when<T>({
    required T Function(JavaScriptString) javaScriptString,
    required T Function(JavaScriptNumber) javaScriptNumber,
    required T Function(JavaScriptBoolean) javaScriptBoolean,
    required T Function(JavaScriptList) javaScriptList,
    required T Function(JavaScriptMap) javaScriptMap,
    required T Function(JavaScriptNull) javaScriptNull,
    required T Function(JavaScriptException) javaScriptException,
    required T Function(JavaScriptResultTooLarge) javaScriptResultTooLarge,
    required T Function(JavaScriptDisposed) javaScriptDisposed,
  }) {
    return switch (this) {
      JavaScriptString value => javaScriptString(value),
      JavaScriptNumber value => javaScriptNumber(value),
      JavaScriptBoolean value => javaScriptBoolean(value),
      JavaScriptList value => javaScriptList(value),
      JavaScriptMap value => javaScriptMap(value),
      JavaScriptNull value => javaScriptNull(value),
      JavaScriptException value => javaScriptException(value),
      JavaScriptResultTooLarge value => javaScriptResultTooLarge(value),
      JavaScriptDisposed value => javaScriptDisposed(value),
    };
  }

  T maybeWhen<T>({
    T Function(JavaScriptString)? javaScriptString,
    T Function(JavaScriptNumber)? javaScriptNumber,
    T Function(JavaScriptBoolean)? javaScriptBoolean,
    T Function(JavaScriptList)? javaScriptList,
    T Function(JavaScriptMap)? javaScriptMap,
    T Function(JavaScriptNull)? javaScriptNull,
    T Function(JavaScriptException)? javaScriptException,
    T Function(JavaScriptResultTooLarge)? javaScriptResultTooLarge,
    T Function(JavaScriptDisposed)? javaScriptDisposed,
    required T Function() orElse,
  }) {
    final self = this;
    if (self is JavaScriptString) {
      final callback = javaScriptString;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptNumber) {
      final callback = javaScriptNumber;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptBoolean) {
      final callback = javaScriptBoolean;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptList) {
      final callback = javaScriptList;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptMap) {
      final callback = javaScriptMap;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptNull) {
      final callback = javaScriptNull;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptException) {
      final callback = javaScriptException;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptResultTooLarge) {
      final callback = javaScriptResultTooLarge;
      return callback == null ? orElse() : callback(self);
    }
    if (self is JavaScriptDisposed) {
      final callback = javaScriptDisposed;
      return callback == null ? orElse() : callback(self);
    }
    return orElse();
  }
}

extension JavaScriptStringMorphing on JavaScriptString {
  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptNumberMorphing on JavaScriptNumber {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptBooleanMorphing on JavaScriptBoolean {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptListMorphing on JavaScriptList {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptMapMorphing on JavaScriptMap {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptNullMorphing on JavaScriptNull {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptExceptionMorphing on JavaScriptException {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptResultTooLargeMorphing on JavaScriptResultTooLarge {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptDisposed changeToJavaScriptDisposed() {
    return JavaScriptDisposed.fromTrusted();
  }
}

extension JavaScriptDisposedMorphing on JavaScriptDisposed {
  JavaScriptString changeToJavaScriptString({required String value}) {
    return JavaScriptString.fromTrusted(value: value);
  }

  JavaScriptNumber changeToJavaScriptNumber({required double value}) {
    return JavaScriptNumber.fromTrusted(value: value);
  }

  JavaScriptBoolean changeToJavaScriptBoolean({required bool value}) {
    return JavaScriptBoolean.fromTrusted(value: value);
  }

  JavaScriptList changeToJavaScriptList({required String valuesJson}) {
    return JavaScriptList.fromTrusted(valuesJson: valuesJson);
  }

  JavaScriptMap changeToJavaScriptMap({required String valueJson}) {
    return JavaScriptMap.fromTrusted(valueJson: valueJson);
  }

  JavaScriptNull changeToJavaScriptNull() {
    return JavaScriptNull.fromTrusted();
  }

  JavaScriptException changeToJavaScriptException({
    required String message,
    String? stack,
  }) {
    return JavaScriptException.fromTrusted(message: message, stack: stack);
  }

  JavaScriptResultTooLarge changeToJavaScriptResultTooLarge({
    required int limitBytes,
  }) {
    return JavaScriptResultTooLarge.fromTrusted(limitBytes: limitBytes);
  }
}

final class JavaScriptResultWireCodecs {
  JavaScriptResultWireCodecs._();

  static final ZorphyWireCodecTable<JavaScriptResult> table =
      ZorphyWireCodecTable<JavaScriptResult>(
        <ZorphyWireCodecEntry<JavaScriptResult>>[
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_string',
            matches: (Object? value) => value is JavaScriptString,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptString.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_number',
            matches: (Object? value) => value is JavaScriptNumber,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptNumber.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_boolean',
            matches: (Object? value) => value is JavaScriptBoolean,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptBoolean.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_list',
            matches: (Object? value) => value is JavaScriptList,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptList.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_map',
            matches: (Object? value) => value is JavaScriptMap,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptMap.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_null',
            matches: (Object? value) => value is JavaScriptNull,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptNull.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_exception',
            matches: (Object? value) => value is JavaScriptException,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptException.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_result_too_large',
            matches: (Object? value) => value is JavaScriptResultTooLarge,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptResultTooLarge.fromWire(wire).valueOrNull,
          ),
          ZorphyWireCodecEntry<JavaScriptResult>(
            typeName: 'java_script_disposed',
            matches: (Object? value) => value is JavaScriptDisposed,
            encode: (JavaScriptResult value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                JavaScriptDisposed.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
