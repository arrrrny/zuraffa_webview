// dart format width=80
part of 'interception_rule.dart';

// ignore_for_file: type=lint
final class InterceptionRule
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const InterceptionRule.fromTrusted({
    required this.id,
    required this.position,
    required this.urlPattern,
    required this.action,
  });

  final String id;

  final int position;

  final String urlPattern;

  final InterceptionAction action;

  static const InterceptionRuleLenses lenses = InterceptionRuleLenses();

  static const ZorphyValueDescriptor<InterceptionRule> descriptor =
      _InterceptionRuleDescriptor._();

  static const String idPointer = '/id';

  static const String positionPointer = '/position';

  static const String urlPatternPointer = '/urlPattern';

  static const String actionPointer = '/action';

  InterceptionRuleCopyWith get copyWith => _InterceptionRuleCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InterceptionRule &&
        this.id == other.id &&
        this.position == other.position &&
        this.urlPattern == other.urlPattern &&
        this.action == other.action;
  }

  @override
  int get hashCode => Object.hashAll([id, position, urlPattern, action]);

  @override
  String toString() =>
      'InterceptionRule(id: ${id}, position: ${position}, urlPattern: ${urlPattern}, action: ${action})';

  static ZorphyBoundaryResult<InterceptionRule> fromWire(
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
      return BoundaryErr<InterceptionRule>(
        targetType: 'InterceptionRule',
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
        if (!<String>{'id', 'position', 'urlPattern', 'action'}.contains(key)) {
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
    final Object? raw_position = rawMap['position'];
    final int? _position = _boundaryAs<int>(
      raw_position,
      positionPointer,
      violations,
    );
    final Object? raw_urlPattern = rawMap['urlPattern'];
    final String? _urlPattern = _boundaryAs<String>(
      raw_urlPattern,
      urlPatternPointer,
      violations,
    );
    final Object? raw_action = rawMap['action'];
    InterceptionAction? _action;
    final map_action = _boundaryObject(raw_action, actionPointer, violations);
    if (map_action != null) {
      InterceptionAction.fromWire(
        map_action,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _action = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, actionPointer)),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<InterceptionRule>(
        targetType: 'InterceptionRule',
        violations: violations,
      );
    }
    return BoundaryOk<InterceptionRule>(
      InterceptionRule.fromTrusted(
        id: _id!,
        position: _position!,
        urlPattern: _urlPattern!,
        action: _action!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding InterceptionRule',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['position'] = this.position;
    map['urlPattern'] = this.urlPattern;
    map['action'] = this.action.toWire(depth: depth + 1, maxDepth: maxDepth);
    return map;
  }

  static ZorphyBoundaryResult<InterceptionRule> fromJson(
    Map<String, dynamic> json,
  ) {
    return InterceptionRule.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InterceptionRule].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InterceptionRule, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/action/')) {
        final nested = InterceptionAction.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<InterceptionRule, InterceptionAction>(
          path: actionPointer,
          get: (root) => root.action,
          set: (root, value) => root.copyWith(action: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      idPointer => ZorphyLens<InterceptionRule, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      positionPointer => ZorphyLens<InterceptionRule, Object?>(
        path: positionPointer,
        get: (root) => root.position,
        set: (root, value) => root.copyWith(position: value as int),
      ),
      urlPatternPointer => ZorphyLens<InterceptionRule, Object?>(
        path: urlPatternPointer,
        get: (root) => root.urlPattern,
        set: (root, value) => root.copyWith(urlPattern: value as String),
      ),
      actionPointer => ZorphyLens<InterceptionRule, Object?>(
        path: actionPointer,
        get: (root) => root.action,
        set: (root, value) =>
            root.copyWith(action: value as InterceptionAction),
      ),
      _ => null,
    };
  }
}

abstract interface class InterceptionRuleCopyWith {
  InterceptionRule call({
    String? id,
    int? position,
    String? urlPattern,
    InterceptionAction? action,
  });
}

final class _InterceptionRuleCopyWith implements InterceptionRuleCopyWith {
  const _InterceptionRuleCopyWith(this._value);

  final InterceptionRule _value;

  @override
  InterceptionRule call({
    Object? id,
    Object? position,
    Object? urlPattern,
    Object? action,
  }) {
    _value;
    return InterceptionRule.fromTrusted(
      id: id == null ? _value.id : id as String,
      position: position == null ? _value.position : position as int,
      urlPattern: urlPattern == null ? _value.urlPattern : urlPattern as String,
      action: action == null ? _value.action : action as InterceptionAction,
    );
  }
}

class InterceptionRuleMockData {
  InterceptionRuleMockData._();

  static InterceptionRule single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'InterceptionRuleMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return InterceptionRule.fromTrusted(
      id: '1f77ddc5-49df-4456-81f4-49df45651f77',
      position: seed % 97 + 305,
      urlPattern: 'urlpattern-${seed}',
      action: InterceptionActionMockData.single(seed: seed, depth: depth + 1),
    );
  }

  static InterceptionRule? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InterceptionRule> list({int count = 10}) {
    return List<InterceptionRule>.generate(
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

/// Typed lenses over [InterceptionRule] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `InterceptionRule.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class InterceptionRuleLenses {
  const InterceptionRuleLenses();

  ZorphyLens<InterceptionRule, String> get id =>
      const ZorphyLens<InterceptionRule, String>(
        path: InterceptionRule.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(InterceptionRule root) => root.id;

  static InterceptionRule _setId(InterceptionRule root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<InterceptionRule, int> get position =>
      const ZorphyLens<InterceptionRule, int>(
        path: InterceptionRule.positionPointer,
        get: _getPosition,
        set: _setPosition,
      );

  static int _getPosition(InterceptionRule root) => root.position;

  static InterceptionRule _setPosition(InterceptionRule root, int value) =>
      root.copyWith(position: value);

  ZorphyLens<InterceptionRule, String> get urlPattern =>
      const ZorphyLens<InterceptionRule, String>(
        path: InterceptionRule.urlPatternPointer,
        get: _getUrlPattern,
        set: _setUrlPattern,
      );

  static String _getUrlPattern(InterceptionRule root) => root.urlPattern;

  static InterceptionRule _setUrlPattern(InterceptionRule root, String value) =>
      root.copyWith(urlPattern: value);

  ZorphyLens<InterceptionRule, InterceptionAction> get action =>
      const ZorphyLens<InterceptionRule, InterceptionAction>(
        path: InterceptionRule.actionPointer,
        get: _getAction,
        set: _setAction,
      );

  static InterceptionAction _getAction(InterceptionRule root) => root.action;

  static InterceptionRule _setAction(
    InterceptionRule root,
    InterceptionAction value,
  ) => root.copyWith(action: value);
}

/// Typed field descriptors over [InterceptionRule] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `InterceptionRuleFields.all`.
abstract final class InterceptionRuleFields {
  static const ZorphyField<InterceptionRule, String> id =
      ZorphyField<InterceptionRule, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: InterceptionRule.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<InterceptionRule, int> position =
      ZorphyField<InterceptionRule, int>(
        name: 'position',
        jsonKey: 'position',
        pointer: InterceptionRule.positionPointer,
        get: _getPosition,
        set: _setPosition,
      );

  static const ZorphyField<InterceptionRule, String> urlPattern =
      ZorphyField<InterceptionRule, String>(
        name: 'urlPattern',
        jsonKey: 'urlPattern',
        pointer: InterceptionRule.urlPatternPointer,
        get: _getUrlPattern,
        set: _setUrlPattern,
      );

  static const ZorphyField<InterceptionRule, InterceptionAction> action =
      ZorphyField<InterceptionRule, InterceptionAction>(
        name: 'action',
        jsonKey: 'action',
        pointer: InterceptionRule.actionPointer,
        get: _getAction,
        set: _setAction,
      );

  static final List<ZorphyField<InterceptionRule, Object?>> all =
      List.unmodifiable([
        id.asObject,
        position.asObject,
        urlPattern.asObject,
        action.asObject,
      ]);

  static String _getId(InterceptionRule root) => root.id;

  static InterceptionRule _setId(InterceptionRule root, String value) =>
      root.copyWith(id: value);

  static int _getPosition(InterceptionRule root) => root.position;

  static InterceptionRule _setPosition(InterceptionRule root, int value) =>
      root.copyWith(position: value);

  static String _getUrlPattern(InterceptionRule root) => root.urlPattern;

  static InterceptionRule _setUrlPattern(InterceptionRule root, String value) =>
      root.copyWith(urlPattern: value);

  static InterceptionAction _getAction(InterceptionRule root) => root.action;

  static InterceptionRule _setAction(
    InterceptionRule root,
    InterceptionAction value,
  ) => root.copyWith(action: value);
}

/// The reflection-free value descriptor for [InterceptionRule] (arrrrny/zorphy#1167).
final class _InterceptionRuleDescriptor
    implements ZorphyValueDescriptor<InterceptionRule> {
  const _InterceptionRuleDescriptor._();

  String get typeName {
    return 'InterceptionRule';
  }

  List<Field<InterceptionRule, Object?>> get fields {
    return [
      Field<InterceptionRule, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<InterceptionRule, Object?>(
        'position',
        (entity) => entity.position,
        (entity, value) => entity.copyWith(position: value as int),
      ),
      Field<InterceptionRule, Object?>(
        'urlPattern',
        (entity) => entity.urlPattern,
        (entity, value) => entity.copyWith(urlPattern: value as String),
      ),
      Field<InterceptionRule, Object?>(
        'action',
        (entity) => entity.action,
        (entity, value) => entity.copyWith(action: value as InterceptionAction),
      ),
    ];
  }

  Map<String, Object?> toWire(InterceptionRule entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<InterceptionRule> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return InterceptionRule.fromWire(raw, mode: mode);
  }

  Field<InterceptionRule, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
