// dart format width=80
part of 'user_script_group.dart';

// ignore_for_file: type=lint
final class UserScriptGroup
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  UserScriptGroup.fromTrusted({
    required this.id,
    required this.injectionTime,
    required this.forMainFrameOnly,
    required List<InjectionContent> scripts,
    required List<InjectionContent> styles,
  }) : scripts = List<InjectionContent>.unmodifiable(scripts),
       styles = List<InjectionContent>.unmodifiable(styles);

  final String id;

  final ScriptInjectionTime injectionTime;

  final bool forMainFrameOnly;

  final List<InjectionContent> scripts;

  final List<InjectionContent> styles;

  static const UserScriptGroupLenses lenses = UserScriptGroupLenses();

  static const ZorphyValueDescriptor<UserScriptGroup> descriptor =
      _UserScriptGroupDescriptor._();

  static const String idPointer = '/id';

  static const String injectionTimePointer = '/injectionTime';

  static const String forMainFrameOnlyPointer = '/forMainFrameOnly';

  static const String scriptsPointer = '/scripts';

  static const String stylesPointer = '/styles';

  UserScriptGroupCopyWith get copyWith => _UserScriptGroupCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserScriptGroup &&
        this.id == other.id &&
        this.injectionTime == other.injectionTime &&
        this.forMainFrameOnly == other.forMainFrameOnly &&
        ZorphyCollections.equals(this.scripts, other.scripts) &&
        ZorphyCollections.equals(this.styles, other.styles);
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    injectionTime,
    forMainFrameOnly,
    ZorphyCollections.hash(scripts),
    ZorphyCollections.hash(styles),
  ]);

  @override
  String toString() =>
      'UserScriptGroup(id: ${id}, injectionTime: ${injectionTime}, forMainFrameOnly: ${forMainFrameOnly}, scripts: ${scripts}, styles: ${styles})';

  static ZorphyBoundaryResult<UserScriptGroup> fromWire(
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
      return BoundaryErr<UserScriptGroup>(
        targetType: 'UserScriptGroup',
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
        if (!<String>{
          'id',
          'injectionTime',
          'forMainFrameOnly',
          'scripts',
          'styles',
        }.contains(key)) {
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_injectionTime = rawMap['injectionTime'];
    ScriptInjectionTime? _injectionTime;
    final map_injectionTime = _boundaryObject(
      raw_injectionTime,
      injectionTimePointer,
      violations,
    );
    if (map_injectionTime != null) {
      ScriptInjectionTime.fromWire(
        map_injectionTime,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _injectionTime = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, injectionTimePointer),
        ),
      );
    }
    final Object? raw_forMainFrameOnly = rawMap['forMainFrameOnly'];
    final bool? _forMainFrameOnly = _boundaryAs<bool>(
      raw_forMainFrameOnly,
      forMainFrameOnlyPointer,
      violations,
    );
    final Object? raw_scripts = rawMap['scripts'];
    List<InjectionContent>? _scripts;
    final list_scripts = _boundaryList(raw_scripts, scriptsPointer, violations);
    if (list_scripts != null) {
      final decoded_scripts = <InjectionContent>[];
      for (var i = 0; i < list_scripts.length; i++) {
        final path_scripts = scriptsPointer + '[$i]';
        final element_scripts = _boundaryObject(
          list_scripts[i],
          path_scripts,
          violations,
        );
        if (element_scripts != null) {
          InjectionContent.fromWire(
            element_scripts,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_scripts.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_scripts),
            ),
          );
        }
      }
      _scripts = decoded_scripts;
    }
    final Object? raw_styles = rawMap['styles'];
    List<InjectionContent>? _styles;
    final list_styles = _boundaryList(raw_styles, stylesPointer, violations);
    if (list_styles != null) {
      final decoded_styles = <InjectionContent>[];
      for (var i = 0; i < list_styles.length; i++) {
        final path_styles = stylesPointer + '[$i]';
        final element_styles = _boundaryObject(
          list_styles[i],
          path_styles,
          violations,
        );
        if (element_styles != null) {
          InjectionContent.fromWire(
            element_styles,
            mode: mode,
            depth: depth + 1,
            maxDepth: maxDepth,
          ).fold(
            (value) => decoded_styles.add(value),
            (error) => violations.addAll(
              _boundaryPrefix(error.violations, path_styles),
            ),
          );
        }
      }
      _styles = decoded_styles;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<UserScriptGroup>(
        targetType: 'UserScriptGroup',
        violations: violations,
      );
    }
    return BoundaryOk<UserScriptGroup>(
      UserScriptGroup.fromTrusted(
        id: _id!,
        injectionTime: _injectionTime!,
        forMainFrameOnly: _forMainFrameOnly!,
        scripts: _scripts!,
        styles: _styles!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UserScriptGroup',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['injectionTime'] = this.injectionTime.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    map['forMainFrameOnly'] = this.forMainFrameOnly;
    map['scripts'] = this.scripts
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    map['styles'] = this.styles
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    return map;
  }

  static ZorphyBoundaryResult<UserScriptGroup> fromJson(
    Map<String, dynamic> json,
  ) {
    return UserScriptGroup.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UserScriptGroup].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UserScriptGroup, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/injectionTime/')) {
        final nested = ScriptInjectionTime.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<UserScriptGroup, ScriptInjectionTime>(
          path: injectionTimePointer,
          get: (root) => root.injectionTime,
          set: (root, value) => root.copyWith(injectionTime: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      idPointer => ZorphyLens<UserScriptGroup, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      injectionTimePointer => ZorphyLens<UserScriptGroup, Object?>(
        path: injectionTimePointer,
        get: (root) => root.injectionTime,
        set: (root, value) =>
            root.copyWith(injectionTime: value as ScriptInjectionTime),
      ),
      forMainFrameOnlyPointer => ZorphyLens<UserScriptGroup, Object?>(
        path: forMainFrameOnlyPointer,
        get: (root) => root.forMainFrameOnly,
        set: (root, value) => root.copyWith(forMainFrameOnly: value as bool),
      ),
      scriptsPointer => ZorphyLens<UserScriptGroup, Object?>(
        path: scriptsPointer,
        get: (root) => root.scripts,
        set: (root, value) =>
            root.copyWith(scripts: value as List<InjectionContent>),
      ),
      stylesPointer => ZorphyLens<UserScriptGroup, Object?>(
        path: stylesPointer,
        get: (root) => root.styles,
        set: (root, value) =>
            root.copyWith(styles: value as List<InjectionContent>),
      ),
      _ => null,
    };
  }
}

abstract interface class UserScriptGroupCopyWith {
  UserScriptGroup call({
    String? id,
    ScriptInjectionTime? injectionTime,
    bool? forMainFrameOnly,
    List<InjectionContent>? scripts,
    List<InjectionContent>? styles,
  });
}

final class _UserScriptGroupCopyWith implements UserScriptGroupCopyWith {
  const _UserScriptGroupCopyWith(this._value);

  final UserScriptGroup _value;

  @override
  UserScriptGroup call({
    Object? id,
    Object? injectionTime,
    Object? forMainFrameOnly,
    Object? scripts,
    Object? styles,
  }) {
    _value;
    return UserScriptGroup.fromTrusted(
      id: id == null ? _value.id : id as String,
      injectionTime: injectionTime == null
          ? _value.injectionTime
          : injectionTime as ScriptInjectionTime,
      forMainFrameOnly: forMainFrameOnly == null
          ? _value.forMainFrameOnly
          : forMainFrameOnly as bool,
      scripts: scripts == null
          ? _value.scripts
          : scripts as List<InjectionContent>,
      styles: styles == null ? _value.styles : styles as List<InjectionContent>,
    );
  }
}

class UserScriptGroupMockData {
  UserScriptGroupMockData._();

  static UserScriptGroup single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'UserScriptGroupMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return UserScriptGroup.fromTrusted(
      id: 'id-${seed}',
      injectionTime: ScriptInjectionTimeMockData.single(
        seed: seed,
        depth: depth + 1,
      ),
      forMainFrameOnly: (seed + 455) % 2 == 0,
      scripts: [
        ?InjectionContentMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
      styles: [
        ?InjectionContentMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
    );
  }

  static UserScriptGroup? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UserScriptGroup> list({int count = 10}) {
    return List<UserScriptGroup>.generate(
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

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [UserScriptGroup] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UserScriptGroup.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UserScriptGroupLenses {
  const UserScriptGroupLenses();

  ZorphyLens<UserScriptGroup, String> get id =>
      const ZorphyLens<UserScriptGroup, String>(
        path: UserScriptGroup.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(UserScriptGroup root) => root.id;

  static UserScriptGroup _setId(UserScriptGroup root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<UserScriptGroup, ScriptInjectionTime> get injectionTime =>
      const ZorphyLens<UserScriptGroup, ScriptInjectionTime>(
        path: UserScriptGroup.injectionTimePointer,
        get: _getInjectionTime,
        set: _setInjectionTime,
      );

  static ScriptInjectionTime _getInjectionTime(UserScriptGroup root) =>
      root.injectionTime;

  static UserScriptGroup _setInjectionTime(
    UserScriptGroup root,
    ScriptInjectionTime value,
  ) => root.copyWith(injectionTime: value);

  ZorphyLens<UserScriptGroup, bool> get forMainFrameOnly =>
      const ZorphyLens<UserScriptGroup, bool>(
        path: UserScriptGroup.forMainFrameOnlyPointer,
        get: _getForMainFrameOnly,
        set: _setForMainFrameOnly,
      );

  static bool _getForMainFrameOnly(UserScriptGroup root) =>
      root.forMainFrameOnly;

  static UserScriptGroup _setForMainFrameOnly(
    UserScriptGroup root,
    bool value,
  ) => root.copyWith(forMainFrameOnly: value);

  ZorphyLens<UserScriptGroup, List<InjectionContent>> get scripts =>
      const ZorphyLens<UserScriptGroup, List<InjectionContent>>(
        path: UserScriptGroup.scriptsPointer,
        get: _getScripts,
        set: _setScripts,
      );

  static List<InjectionContent> _getScripts(UserScriptGroup root) =>
      root.scripts;

  static UserScriptGroup _setScripts(
    UserScriptGroup root,
    List<InjectionContent> value,
  ) => root.copyWith(scripts: value);

  ZorphyLens<UserScriptGroup, List<InjectionContent>> get styles =>
      const ZorphyLens<UserScriptGroup, List<InjectionContent>>(
        path: UserScriptGroup.stylesPointer,
        get: _getStyles,
        set: _setStyles,
      );

  static List<InjectionContent> _getStyles(UserScriptGroup root) => root.styles;

  static UserScriptGroup _setStyles(
    UserScriptGroup root,
    List<InjectionContent> value,
  ) => root.copyWith(styles: value);
}

/// Typed field descriptors over [UserScriptGroup] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UserScriptGroupFields.all`.
abstract final class UserScriptGroupFields {
  static const ZorphyField<UserScriptGroup, String> id =
      ZorphyField<UserScriptGroup, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: UserScriptGroup.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<UserScriptGroup, ScriptInjectionTime> injectionTime =
      ZorphyField<UserScriptGroup, ScriptInjectionTime>(
        name: 'injectionTime',
        jsonKey: 'injectionTime',
        pointer: UserScriptGroup.injectionTimePointer,
        get: _getInjectionTime,
        set: _setInjectionTime,
      );

  static const ZorphyField<UserScriptGroup, bool> forMainFrameOnly =
      ZorphyField<UserScriptGroup, bool>(
        name: 'forMainFrameOnly',
        jsonKey: 'forMainFrameOnly',
        pointer: UserScriptGroup.forMainFrameOnlyPointer,
        get: _getForMainFrameOnly,
        set: _setForMainFrameOnly,
      );

  static const ZorphyField<UserScriptGroup, List<InjectionContent>> scripts =
      ZorphyField<UserScriptGroup, List<InjectionContent>>(
        name: 'scripts',
        jsonKey: 'scripts',
        pointer: UserScriptGroup.scriptsPointer,
        get: _getScripts,
        set: _setScripts,
      );

  static const ZorphyField<UserScriptGroup, List<InjectionContent>> styles =
      ZorphyField<UserScriptGroup, List<InjectionContent>>(
        name: 'styles',
        jsonKey: 'styles',
        pointer: UserScriptGroup.stylesPointer,
        get: _getStyles,
        set: _setStyles,
      );

  static final List<ZorphyField<UserScriptGroup, Object?>> all =
      List.unmodifiable([
        id.asObject,
        injectionTime.asObject,
        forMainFrameOnly.asObject,
        scripts.asObject,
        styles.asObject,
      ]);

  static String _getId(UserScriptGroup root) => root.id;

  static UserScriptGroup _setId(UserScriptGroup root, String value) =>
      root.copyWith(id: value);

  static ScriptInjectionTime _getInjectionTime(UserScriptGroup root) =>
      root.injectionTime;

  static UserScriptGroup _setInjectionTime(
    UserScriptGroup root,
    ScriptInjectionTime value,
  ) => root.copyWith(injectionTime: value);

  static bool _getForMainFrameOnly(UserScriptGroup root) =>
      root.forMainFrameOnly;

  static UserScriptGroup _setForMainFrameOnly(
    UserScriptGroup root,
    bool value,
  ) => root.copyWith(forMainFrameOnly: value);

  static List<InjectionContent> _getScripts(UserScriptGroup root) =>
      root.scripts;

  static UserScriptGroup _setScripts(
    UserScriptGroup root,
    List<InjectionContent> value,
  ) => root.copyWith(scripts: value);

  static List<InjectionContent> _getStyles(UserScriptGroup root) => root.styles;

  static UserScriptGroup _setStyles(
    UserScriptGroup root,
    List<InjectionContent> value,
  ) => root.copyWith(styles: value);
}

/// The reflection-free value descriptor for [UserScriptGroup] (arrrrny/zorphy#1167).
final class _UserScriptGroupDescriptor
    implements ZorphyValueDescriptor<UserScriptGroup> {
  const _UserScriptGroupDescriptor._();

  String get typeName {
    return 'UserScriptGroup';
  }

  List<Field<UserScriptGroup, Object?>> get fields {
    return [
      Field<UserScriptGroup, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<UserScriptGroup, Object?>(
        'injectionTime',
        (entity) => entity.injectionTime,
        (entity, value) =>
            entity.copyWith(injectionTime: value as ScriptInjectionTime),
      ),
      Field<UserScriptGroup, Object?>(
        'forMainFrameOnly',
        (entity) => entity.forMainFrameOnly,
        (entity, value) => entity.copyWith(forMainFrameOnly: value as bool),
      ),
      Field<UserScriptGroup, Object?>(
        'scripts',
        (entity) => entity.scripts,
        (entity, value) =>
            entity.copyWith(scripts: value as List<InjectionContent>),
      ),
      Field<UserScriptGroup, Object?>(
        'styles',
        (entity) => entity.styles,
        (entity, value) =>
            entity.copyWith(styles: value as List<InjectionContent>),
      ),
    ];
  }

  Map<String, Object?> toWire(UserScriptGroup entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<UserScriptGroup> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return UserScriptGroup.fromWire(raw, mode: mode);
  }

  Field<UserScriptGroup, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
