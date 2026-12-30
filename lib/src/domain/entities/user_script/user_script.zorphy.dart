// dart format width=80
part of 'user_script.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class UserScript implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  UserScript.fromTrusted({
    required this.id,
    required this.source,
    required this.injectionTime,
    required List<String> allowList,
    required List<String> blockList,
    this.forMainFrameOnly,
  }) : allowList = List<String>.unmodifiable(allowList),
       blockList = List<String>.unmodifiable(blockList);

  final String id;

  final String source;

  final ScriptInjectionTime injectionTime;

  final List<String> allowList;

  final List<String> blockList;

  final bool? forMainFrameOnly;

  static const UserScriptLenses lenses = UserScriptLenses();

  static const ZorphyValueDescriptor<UserScript> descriptor =
      _UserScriptDescriptor._();

  static const String idPointer = '/id';

  static const String sourcePointer = '/source';

  static const String injectionTimePointer = '/injectionTime';

  static const String allowListPointer = '/allowList';

  static const String blockListPointer = '/blockList';

  static const String forMainFrameOnlyPointer = '/forMainFrameOnly';

  UserScriptCopyWith get copyWith => _UserScriptCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserScript &&
        this.id == other.id &&
        this.source == other.source &&
        this.injectionTime == other.injectionTime &&
        ZorphyCollections.equals(this.allowList, other.allowList) &&
        ZorphyCollections.equals(this.blockList, other.blockList) &&
        this.forMainFrameOnly == other.forMainFrameOnly;
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    source,
    injectionTime,
    ZorphyCollections.hash(allowList),
    ZorphyCollections.hash(blockList),
    forMainFrameOnly,
  ]);

  @override
  String toString() =>
      'UserScript(id: ${id}, source: ${source}, injectionTime: ${injectionTime}, allowList: ${allowList}, blockList: ${blockList}, forMainFrameOnly: ${forMainFrameOnly})';

  static ZorphyBoundaryResult<UserScript> fromWire(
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
      return BoundaryErr<UserScript>(
        targetType: 'UserScript',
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
          'source',
          'injectionTime',
          'allowList',
          'blockList',
          'forMainFrameOnly',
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
    final Object? raw_source = rawMap['source'];
    final String? _source = _boundaryAs<String>(
      raw_source,
      sourcePointer,
      violations,
    );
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
    final Object? raw_allowList = rawMap['allowList'];
    List<String>? _allowList;
    final list_allowList = _boundaryList(
      raw_allowList,
      allowListPointer,
      violations,
    );
    if (list_allowList != null) {
      final decoded_allowList = <String>[];
      for (var i = 0; i < list_allowList.length; i++) {
        final path_allowList = allowListPointer + '[$i]';
        final element_allowList = _boundaryAs<String>(
          list_allowList[i],
          path_allowList,
          violations,
        );
        if (element_allowList != null) {
          decoded_allowList.add(element_allowList);
        }
      }
      _allowList = decoded_allowList;
    }
    final Object? raw_blockList = rawMap['blockList'];
    List<String>? _blockList;
    final list_blockList = _boundaryList(
      raw_blockList,
      blockListPointer,
      violations,
    );
    if (list_blockList != null) {
      final decoded_blockList = <String>[];
      for (var i = 0; i < list_blockList.length; i++) {
        final path_blockList = blockListPointer + '[$i]';
        final element_blockList = _boundaryAs<String>(
          list_blockList[i],
          path_blockList,
          violations,
        );
        if (element_blockList != null) {
          decoded_blockList.add(element_blockList);
        }
      }
      _blockList = decoded_blockList;
    }
    final Object? raw_forMainFrameOnly = rawMap['forMainFrameOnly'];
    bool? _forMainFrameOnly;
    if (raw_forMainFrameOnly != null) {
      _forMainFrameOnly = _boundaryAs<bool>(
        raw_forMainFrameOnly,
        forMainFrameOnlyPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<UserScript>(
        targetType: 'UserScript',
        violations: violations,
      );
    }
    return BoundaryOk<UserScript>(
      UserScript.fromTrusted(
        id: _id!,
        source: _source!,
        injectionTime: _injectionTime!,
        allowList: _allowList!,
        blockList: _blockList!,
        forMainFrameOnly: _forMainFrameOnly,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UserScript',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['source'] = this.source;
    map['injectionTime'] = this.injectionTime.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    map['allowList'] = this.allowList;
    map['blockList'] = this.blockList;
    final _forMainFrameOnly = this.forMainFrameOnly;
    if (_forMainFrameOnly != null) {
      map['forMainFrameOnly'] = _forMainFrameOnly;
    }
    return map;
  }

  static ZorphyBoundaryResult<UserScript> fromJson(Map<String, dynamic> json) {
    return UserScript.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UserScript].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UserScript, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/injectionTime/')) {
        final nested = ScriptInjectionTime.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<UserScript, ScriptInjectionTime>(
          path: injectionTimePointer,
          get: (root) => root.injectionTime,
          set: (root, value) => root.copyWith(injectionTime: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      idPointer => ZorphyLens<UserScript, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      sourcePointer => ZorphyLens<UserScript, Object?>(
        path: sourcePointer,
        get: (root) => root.source,
        set: (root, value) => root.copyWith(source: value as String),
      ),
      injectionTimePointer => ZorphyLens<UserScript, Object?>(
        path: injectionTimePointer,
        get: (root) => root.injectionTime,
        set: (root, value) =>
            root.copyWith(injectionTime: value as ScriptInjectionTime),
      ),
      allowListPointer => ZorphyLens<UserScript, Object?>(
        path: allowListPointer,
        get: (root) => root.allowList,
        set: (root, value) => root.copyWith(allowList: value as List<String>),
      ),
      blockListPointer => ZorphyLens<UserScript, Object?>(
        path: blockListPointer,
        get: (root) => root.blockList,
        set: (root, value) => root.copyWith(blockList: value as List<String>),
      ),
      forMainFrameOnlyPointer => ZorphyLens<UserScript, Object?>(
        path: forMainFrameOnlyPointer,
        get: (root) => root.forMainFrameOnly,
        set: (root, value) => root.copyWith(forMainFrameOnly: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class UserScriptCopyWith {
  UserScript call({
    String? id,
    String? source,
    ScriptInjectionTime? injectionTime,
    List<String>? allowList,
    List<String>? blockList,
    Object? forMainFrameOnly = _sentinel,
  });
}

final class _UserScriptCopyWith implements UserScriptCopyWith {
  const _UserScriptCopyWith(this._value);

  final UserScript _value;

  @override
  UserScript call({
    Object? id,
    Object? source,
    Object? injectionTime,
    Object? allowList,
    Object? blockList,
    Object? forMainFrameOnly = _sentinel,
  }) {
    _value;
    return UserScript.fromTrusted(
      id: id == null ? _value.id : id as String,
      source: source == null ? _value.source : source as String,
      injectionTime: injectionTime == null
          ? _value.injectionTime
          : injectionTime as ScriptInjectionTime,
      allowList: allowList == null
          ? _value.allowList
          : allowList as List<String>,
      blockList: blockList == null
          ? _value.blockList
          : blockList as List<String>,
      forMainFrameOnly: _zorphyCopyWithIdentical(forMainFrameOnly, _sentinel)
          ? _value.forMainFrameOnly
          : forMainFrameOnly as bool?,
    );
  }
}

class UserScriptMockData {
  UserScriptMockData._();

  static UserScript single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'UserScriptMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return UserScript.fromTrusted(
      id: 'id-${seed}',
      source: 'source-${seed}',
      injectionTime: ScriptInjectionTimeMockData.single(
        seed: seed,
        depth: depth + 1,
      ),
      allowList: ['allowlist-${seed}'],
      blockList: ['blocklist-${seed}'],
      forMainFrameOnly: (seed + 455) % 2 == 0,
    );
  }

  static UserScript? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UserScript> list({int count = 10}) {
    return List<UserScript>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [UserScript] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UserScript.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UserScriptLenses {
  const UserScriptLenses();

  ZorphyLens<UserScript, String> get id => const ZorphyLens<UserScript, String>(
    path: UserScript.idPointer,
    get: _getId,
    set: _setId,
  );

  static String _getId(UserScript root) => root.id;

  static UserScript _setId(UserScript root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<UserScript, String> get source =>
      const ZorphyLens<UserScript, String>(
        path: UserScript.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static String _getSource(UserScript root) => root.source;

  static UserScript _setSource(UserScript root, String value) =>
      root.copyWith(source: value);

  ZorphyLens<UserScript, ScriptInjectionTime> get injectionTime =>
      const ZorphyLens<UserScript, ScriptInjectionTime>(
        path: UserScript.injectionTimePointer,
        get: _getInjectionTime,
        set: _setInjectionTime,
      );

  static ScriptInjectionTime _getInjectionTime(UserScript root) =>
      root.injectionTime;

  static UserScript _setInjectionTime(
    UserScript root,
    ScriptInjectionTime value,
  ) => root.copyWith(injectionTime: value);

  ZorphyLens<UserScript, List<String>> get allowList =>
      const ZorphyLens<UserScript, List<String>>(
        path: UserScript.allowListPointer,
        get: _getAllowList,
        set: _setAllowList,
      );

  static List<String> _getAllowList(UserScript root) => root.allowList;

  static UserScript _setAllowList(UserScript root, List<String> value) =>
      root.copyWith(allowList: value);

  ZorphyLens<UserScript, List<String>> get blockList =>
      const ZorphyLens<UserScript, List<String>>(
        path: UserScript.blockListPointer,
        get: _getBlockList,
        set: _setBlockList,
      );

  static List<String> _getBlockList(UserScript root) => root.blockList;

  static UserScript _setBlockList(UserScript root, List<String> value) =>
      root.copyWith(blockList: value);

  ZorphyLens<UserScript, bool?> get forMainFrameOnly =>
      const ZorphyLens<UserScript, bool?>(
        path: UserScript.forMainFrameOnlyPointer,
        get: _getForMainFrameOnly,
        set: _setForMainFrameOnly,
      );

  static bool? _getForMainFrameOnly(UserScript root) => root.forMainFrameOnly;

  static UserScript _setForMainFrameOnly(UserScript root, bool? value) =>
      root.copyWith(forMainFrameOnly: value);
}

/// Typed field descriptors over [UserScript] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UserScriptFields.all`.
abstract final class UserScriptFields {
  static const ZorphyField<UserScript, String> id =
      ZorphyField<UserScript, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: UserScript.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<UserScript, String> source =
      ZorphyField<UserScript, String>(
        name: 'source',
        jsonKey: 'source',
        pointer: UserScript.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static const ZorphyField<UserScript, ScriptInjectionTime> injectionTime =
      ZorphyField<UserScript, ScriptInjectionTime>(
        name: 'injectionTime',
        jsonKey: 'injectionTime',
        pointer: UserScript.injectionTimePointer,
        get: _getInjectionTime,
        set: _setInjectionTime,
      );

  static const ZorphyField<UserScript, List<String>> allowList =
      ZorphyField<UserScript, List<String>>(
        name: 'allowList',
        jsonKey: 'allowList',
        pointer: UserScript.allowListPointer,
        get: _getAllowList,
        set: _setAllowList,
      );

  static const ZorphyField<UserScript, List<String>> blockList =
      ZorphyField<UserScript, List<String>>(
        name: 'blockList',
        jsonKey: 'blockList',
        pointer: UserScript.blockListPointer,
        get: _getBlockList,
        set: _setBlockList,
      );

  static const ZorphyField<UserScript, bool?> forMainFrameOnly =
      ZorphyField<UserScript, bool?>(
        name: 'forMainFrameOnly',
        jsonKey: 'forMainFrameOnly',
        pointer: UserScript.forMainFrameOnlyPointer,
        get: _getForMainFrameOnly,
        set: _setForMainFrameOnly,
      );

  static final List<ZorphyField<UserScript, Object?>> all = List.unmodifiable([
    id.asObject,
    source.asObject,
    injectionTime.asObject,
    allowList.asObject,
    blockList.asObject,
    forMainFrameOnly.asObject,
  ]);

  static String _getId(UserScript root) => root.id;

  static UserScript _setId(UserScript root, String value) =>
      root.copyWith(id: value);

  static String _getSource(UserScript root) => root.source;

  static UserScript _setSource(UserScript root, String value) =>
      root.copyWith(source: value);

  static ScriptInjectionTime _getInjectionTime(UserScript root) =>
      root.injectionTime;

  static UserScript _setInjectionTime(
    UserScript root,
    ScriptInjectionTime value,
  ) => root.copyWith(injectionTime: value);

  static List<String> _getAllowList(UserScript root) => root.allowList;

  static UserScript _setAllowList(UserScript root, List<String> value) =>
      root.copyWith(allowList: value);

  static List<String> _getBlockList(UserScript root) => root.blockList;

  static UserScript _setBlockList(UserScript root, List<String> value) =>
      root.copyWith(blockList: value);

  static bool? _getForMainFrameOnly(UserScript root) => root.forMainFrameOnly;

  static UserScript _setForMainFrameOnly(UserScript root, bool? value) =>
      root.copyWith(forMainFrameOnly: value);
}

/// The reflection-free value descriptor for [UserScript] (arrrrny/zorphy#1167).
final class _UserScriptDescriptor implements ZorphyValueDescriptor<UserScript> {
  const _UserScriptDescriptor._();

  String get typeName {
    return 'UserScript';
  }

  List<Field<UserScript, Object?>> get fields {
    return [
      Field<UserScript, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<UserScript, Object?>(
        'source',
        (entity) => entity.source,
        (entity, value) => entity.copyWith(source: value as String),
      ),
      Field<UserScript, Object?>(
        'injectionTime',
        (entity) => entity.injectionTime,
        (entity, value) =>
            entity.copyWith(injectionTime: value as ScriptInjectionTime),
      ),
      Field<UserScript, Object?>(
        'allowList',
        (entity) => entity.allowList,
        (entity, value) => entity.copyWith(allowList: value as List<String>),
      ),
      Field<UserScript, Object?>(
        'blockList',
        (entity) => entity.blockList,
        (entity, value) => entity.copyWith(blockList: value as List<String>),
      ),
      Field<UserScript, Object?>(
        'forMainFrameOnly',
        (entity) => entity.forMainFrameOnly,
        (entity, value) => entity.copyWith(forMainFrameOnly: value as bool?),
      ),
    ];
  }

  Map<String, Object?> toWire(UserScript entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<UserScript> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return UserScript.fromWire(raw, mode: mode);
  }

  Field<UserScript, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
