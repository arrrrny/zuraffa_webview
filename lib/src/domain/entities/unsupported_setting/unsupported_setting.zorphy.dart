// dart format width=80
part of 'unsupported_setting.dart';

// ignore_for_file: type=lint
final class UnsupportedSetting
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const UnsupportedSetting.fromTrusted({
    required this.name,
    required this.reason,
  });

  final String name;

  final String reason;

  static const UnsupportedSettingLenses lenses = UnsupportedSettingLenses();

  static const ZorphyValueDescriptor<UnsupportedSetting> descriptor =
      _UnsupportedSettingDescriptor._();

  static const String namePointer = '/name';

  static const String reasonPointer = '/reason';

  UnsupportedSettingCopyWith get copyWith => _UnsupportedSettingCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UnsupportedSetting &&
        this.name == other.name &&
        this.reason == other.reason;
  }

  @override
  int get hashCode => Object.hashAll([name, reason]);

  @override
  String toString() => 'UnsupportedSetting(name: ${name}, reason: ${reason})';

  static ZorphyBoundaryResult<UnsupportedSetting> fromWire(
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
      return BoundaryErr<UnsupportedSetting>(
        targetType: 'UnsupportedSetting',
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
        if (!<String>{'name', 'reason'}.contains(key)) {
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
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(
      raw_name,
      namePointer,
      violations,
    );
    final Object? raw_reason = rawMap['reason'];
    final String? _reason = _boundaryAs<String>(
      raw_reason,
      reasonPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<UnsupportedSetting>(
        targetType: 'UnsupportedSetting',
        violations: violations,
      );
    }
    return BoundaryOk<UnsupportedSetting>(
      UnsupportedSetting.fromTrusted(name: _name!, reason: _reason!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UnsupportedSetting',
      );
    }
    final map = <String, Object?>{};
    map['name'] = this.name;
    map['reason'] = this.reason;
    return map;
  }

  static ZorphyBoundaryResult<UnsupportedSetting> fromJson(
    Map<String, dynamic> json,
  ) {
    return UnsupportedSetting.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UnsupportedSetting].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UnsupportedSetting, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<UnsupportedSetting, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      reasonPointer => ZorphyLens<UnsupportedSetting, Object?>(
        path: reasonPointer,
        get: (root) => root.reason,
        set: (root, value) => root.copyWith(reason: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class UnsupportedSettingCopyWith {
  UnsupportedSetting call({String? name, String? reason});
}

final class _UnsupportedSettingCopyWith implements UnsupportedSettingCopyWith {
  const _UnsupportedSettingCopyWith(this._value);

  final UnsupportedSetting _value;

  @override
  UnsupportedSetting call({Object? name, Object? reason}) {
    _value;
    return UnsupportedSetting.fromTrusted(
      name: name == null ? _value.name : name as String,
      reason: reason == null ? _value.reason : reason as String,
    );
  }
}

class UnsupportedSettingMockData {
  UnsupportedSettingMockData._();

  static UnsupportedSetting single({int seed = 0, int depth = 0}) {
    return UnsupportedSetting.fromTrusted(
      name: 'name-${seed}',
      reason: 'reason-${seed}',
    );
  }

  static UnsupportedSetting? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UnsupportedSetting> list({int count = 10}) {
    return List<UnsupportedSetting>.generate(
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

/// Typed lenses over [UnsupportedSetting] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UnsupportedSetting.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UnsupportedSettingLenses {
  const UnsupportedSettingLenses();

  ZorphyLens<UnsupportedSetting, String> get name =>
      const ZorphyLens<UnsupportedSetting, String>(
        path: UnsupportedSetting.namePointer,
        get: _getName,
        set: _setName,
      );

  static String _getName(UnsupportedSetting root) => root.name;

  static UnsupportedSetting _setName(UnsupportedSetting root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<UnsupportedSetting, String> get reason =>
      const ZorphyLens<UnsupportedSetting, String>(
        path: UnsupportedSetting.reasonPointer,
        get: _getReason,
        set: _setReason,
      );

  static String _getReason(UnsupportedSetting root) => root.reason;

  static UnsupportedSetting _setReason(UnsupportedSetting root, String value) =>
      root.copyWith(reason: value);
}

/// Typed field descriptors over [UnsupportedSetting] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UnsupportedSettingFields.all`.
abstract final class UnsupportedSettingFields {
  static const ZorphyField<UnsupportedSetting, String> name =
      ZorphyField<UnsupportedSetting, String>(
        name: 'name',
        jsonKey: 'name',
        pointer: UnsupportedSetting.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<UnsupportedSetting, String> reason =
      ZorphyField<UnsupportedSetting, String>(
        name: 'reason',
        jsonKey: 'reason',
        pointer: UnsupportedSetting.reasonPointer,
        get: _getReason,
        set: _setReason,
      );

  static final List<ZorphyField<UnsupportedSetting, Object?>> all =
      List.unmodifiable([name.asObject, reason.asObject]);

  static String _getName(UnsupportedSetting root) => root.name;

  static UnsupportedSetting _setName(UnsupportedSetting root, String value) =>
      root.copyWith(name: value);

  static String _getReason(UnsupportedSetting root) => root.reason;

  static UnsupportedSetting _setReason(UnsupportedSetting root, String value) =>
      root.copyWith(reason: value);
}

/// The reflection-free value descriptor for [UnsupportedSetting] (arrrrny/zorphy#1167).
final class _UnsupportedSettingDescriptor
    implements ZorphyValueDescriptor<UnsupportedSetting> {
  const _UnsupportedSettingDescriptor._();

  String get typeName {
    return 'UnsupportedSetting';
  }

  List<Field<UnsupportedSetting, Object?>> get fields {
    return [
      Field<UnsupportedSetting, Object?>(
        'name',
        (entity) => entity.name,
        (entity, value) => entity.copyWith(name: value as String),
      ),
      Field<UnsupportedSetting, Object?>(
        'reason',
        (entity) => entity.reason,
        (entity, value) => entity.copyWith(reason: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(UnsupportedSetting entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<UnsupportedSetting> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return UnsupportedSetting.fromWire(raw, mode: mode);
  }

  Field<UnsupportedSetting, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
