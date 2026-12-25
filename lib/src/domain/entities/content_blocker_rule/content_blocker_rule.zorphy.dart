// dart format width=80
part of 'content_blocker_rule.dart';

// ignore_for_file: type=lint
final class ContentBlockerRule
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ContentBlockerRule.fromTrusted({
    required this.identifier,
    required this.triggerJson,
    required this.actionJson,
  });

  final String identifier;

  final String triggerJson;

  final String actionJson;

  static const ContentBlockerRuleLenses lenses = ContentBlockerRuleLenses();

  static const ZorphyValueDescriptor<ContentBlockerRule> descriptor =
      _ContentBlockerRuleDescriptor._();

  static const String identifierPointer = '/identifier';

  static const String triggerJsonPointer = '/triggerJson';

  static const String actionJsonPointer = '/actionJson';

  ContentBlockerRuleCopyWith get copyWith => _ContentBlockerRuleCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContentBlockerRule &&
        this.identifier == other.identifier &&
        this.triggerJson == other.triggerJson &&
        this.actionJson == other.actionJson;
  }

  @override
  int get hashCode => Object.hashAll([identifier, triggerJson, actionJson]);

  @override
  String toString() =>
      'ContentBlockerRule(identifier: ${identifier}, triggerJson: ${triggerJson}, actionJson: ${actionJson})';

  static ZorphyBoundaryResult<ContentBlockerRule> fromWire(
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
      return BoundaryErr<ContentBlockerRule>(
        targetType: 'ContentBlockerRule',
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
          'identifier',
          'triggerJson',
          'actionJson',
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
    final Object? raw_identifier = rawMap['identifier'];
    final String? _identifier = _boundaryAs<String>(
      raw_identifier,
      identifierPointer,
      violations,
    );
    final Object? raw_triggerJson = rawMap['triggerJson'];
    final String? _triggerJson = _boundaryAs<String>(
      raw_triggerJson,
      triggerJsonPointer,
      violations,
    );
    final Object? raw_actionJson = rawMap['actionJson'];
    final String? _actionJson = _boundaryAs<String>(
      raw_actionJson,
      actionJsonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ContentBlockerRule>(
        targetType: 'ContentBlockerRule',
        violations: violations,
      );
    }
    return BoundaryOk<ContentBlockerRule>(
      ContentBlockerRule.fromTrusted(
        identifier: _identifier!,
        triggerJson: _triggerJson!,
        actionJson: _actionJson!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ContentBlockerRule',
      );
    }
    final map = <String, Object?>{};
    map['identifier'] = this.identifier;
    map['triggerJson'] = this.triggerJson;
    map['actionJson'] = this.actionJson;
    return map;
  }

  static ZorphyBoundaryResult<ContentBlockerRule> fromJson(
    Map<String, dynamic> json,
  ) {
    return ContentBlockerRule.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ContentBlockerRule].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ContentBlockerRule, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      identifierPointer => ZorphyLens<ContentBlockerRule, Object?>(
        path: identifierPointer,
        get: (root) => root.identifier,
        set: (root, value) => root.copyWith(identifier: value as String),
      ),
      triggerJsonPointer => ZorphyLens<ContentBlockerRule, Object?>(
        path: triggerJsonPointer,
        get: (root) => root.triggerJson,
        set: (root, value) => root.copyWith(triggerJson: value as String),
      ),
      actionJsonPointer => ZorphyLens<ContentBlockerRule, Object?>(
        path: actionJsonPointer,
        get: (root) => root.actionJson,
        set: (root, value) => root.copyWith(actionJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ContentBlockerRuleCopyWith {
  ContentBlockerRule call({
    String? identifier,
    String? triggerJson,
    String? actionJson,
  });
}

final class _ContentBlockerRuleCopyWith implements ContentBlockerRuleCopyWith {
  const _ContentBlockerRuleCopyWith(this._value);

  final ContentBlockerRule _value;

  @override
  ContentBlockerRule call({
    Object? identifier,
    Object? triggerJson,
    Object? actionJson,
  }) {
    _value;
    return ContentBlockerRule.fromTrusted(
      identifier: identifier == null ? _value.identifier : identifier as String,
      triggerJson: triggerJson == null
          ? _value.triggerJson
          : triggerJson as String,
      actionJson: actionJson == null ? _value.actionJson : actionJson as String,
    );
  }
}

class ContentBlockerRuleMockData {
  ContentBlockerRuleMockData._();

  static ContentBlockerRule single({int seed = 0, int depth = 0}) {
    return ContentBlockerRule.fromTrusted(
      identifier: 'identifier-${seed}',
      triggerJson: 'triggerjson-${seed}',
      actionJson: 'actionjson-${seed}',
    );
  }

  static ContentBlockerRule? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ContentBlockerRule> list({int count = 10}) {
    return List<ContentBlockerRule>.generate(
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

/// Typed lenses over [ContentBlockerRule] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ContentBlockerRule.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ContentBlockerRuleLenses {
  const ContentBlockerRuleLenses();

  ZorphyLens<ContentBlockerRule, String> get identifier =>
      const ZorphyLens<ContentBlockerRule, String>(
        path: ContentBlockerRule.identifierPointer,
        get: _getIdentifier,
        set: _setIdentifier,
      );

  static String _getIdentifier(ContentBlockerRule root) => root.identifier;

  static ContentBlockerRule _setIdentifier(
    ContentBlockerRule root,
    String value,
  ) => root.copyWith(identifier: value);

  ZorphyLens<ContentBlockerRule, String> get triggerJson =>
      const ZorphyLens<ContentBlockerRule, String>(
        path: ContentBlockerRule.triggerJsonPointer,
        get: _getTriggerJson,
        set: _setTriggerJson,
      );

  static String _getTriggerJson(ContentBlockerRule root) => root.triggerJson;

  static ContentBlockerRule _setTriggerJson(
    ContentBlockerRule root,
    String value,
  ) => root.copyWith(triggerJson: value);

  ZorphyLens<ContentBlockerRule, String> get actionJson =>
      const ZorphyLens<ContentBlockerRule, String>(
        path: ContentBlockerRule.actionJsonPointer,
        get: _getActionJson,
        set: _setActionJson,
      );

  static String _getActionJson(ContentBlockerRule root) => root.actionJson;

  static ContentBlockerRule _setActionJson(
    ContentBlockerRule root,
    String value,
  ) => root.copyWith(actionJson: value);
}

/// Typed field descriptors over [ContentBlockerRule] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ContentBlockerRuleFields.all`.
abstract final class ContentBlockerRuleFields {
  static const ZorphyField<ContentBlockerRule, String> identifier =
      ZorphyField<ContentBlockerRule, String>(
        name: 'identifier',
        jsonKey: 'identifier',
        pointer: ContentBlockerRule.identifierPointer,
        get: _getIdentifier,
        set: _setIdentifier,
      );

  static const ZorphyField<ContentBlockerRule, String> triggerJson =
      ZorphyField<ContentBlockerRule, String>(
        name: 'triggerJson',
        jsonKey: 'triggerJson',
        pointer: ContentBlockerRule.triggerJsonPointer,
        get: _getTriggerJson,
        set: _setTriggerJson,
      );

  static const ZorphyField<ContentBlockerRule, String> actionJson =
      ZorphyField<ContentBlockerRule, String>(
        name: 'actionJson',
        jsonKey: 'actionJson',
        pointer: ContentBlockerRule.actionJsonPointer,
        get: _getActionJson,
        set: _setActionJson,
      );

  static final List<ZorphyField<ContentBlockerRule, Object?>> all =
      List.unmodifiable([
        identifier.asObject,
        triggerJson.asObject,
        actionJson.asObject,
      ]);

  static String _getIdentifier(ContentBlockerRule root) => root.identifier;

  static ContentBlockerRule _setIdentifier(
    ContentBlockerRule root,
    String value,
  ) => root.copyWith(identifier: value);

  static String _getTriggerJson(ContentBlockerRule root) => root.triggerJson;

  static ContentBlockerRule _setTriggerJson(
    ContentBlockerRule root,
    String value,
  ) => root.copyWith(triggerJson: value);

  static String _getActionJson(ContentBlockerRule root) => root.actionJson;

  static ContentBlockerRule _setActionJson(
    ContentBlockerRule root,
    String value,
  ) => root.copyWith(actionJson: value);
}

/// The reflection-free value descriptor for [ContentBlockerRule] (arrrrny/zorphy#1167).
final class _ContentBlockerRuleDescriptor
    implements ZorphyValueDescriptor<ContentBlockerRule> {
  const _ContentBlockerRuleDescriptor._();

  String get typeName {
    return 'ContentBlockerRule';
  }

  List<Field<ContentBlockerRule, Object?>> get fields {
    return [
      Field<ContentBlockerRule, Object?>(
        'identifier',
        (entity) => entity.identifier,
        (entity, value) => entity.copyWith(identifier: value as String),
      ),
      Field<ContentBlockerRule, Object?>(
        'triggerJson',
        (entity) => entity.triggerJson,
        (entity, value) => entity.copyWith(triggerJson: value as String),
      ),
      Field<ContentBlockerRule, Object?>(
        'actionJson',
        (entity) => entity.actionJson,
        (entity, value) => entity.copyWith(actionJson: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(ContentBlockerRule entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ContentBlockerRule> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ContentBlockerRule.fromWire(raw, mode: mode);
  }

  Field<ContentBlockerRule, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
