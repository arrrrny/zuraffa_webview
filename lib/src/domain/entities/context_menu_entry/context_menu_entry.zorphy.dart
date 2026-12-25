// dart format width=80
part of 'context_menu_entry.dart';

// ignore_for_file: type=lint
final class ContextMenuEntry
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ContextMenuEntry.fromTrusted({required this.id, required this.label});

  final String id;

  final String label;

  static const ContextMenuEntryLenses lenses = ContextMenuEntryLenses();

  static const ZorphyValueDescriptor<ContextMenuEntry> descriptor =
      _ContextMenuEntryDescriptor._();

  static const String idPointer = '/id';

  static const String labelPointer = '/label';

  ContextMenuEntryCopyWith get copyWith => _ContextMenuEntryCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContextMenuEntry &&
        this.id == other.id &&
        this.label == other.label;
  }

  @override
  int get hashCode => Object.hashAll([id, label]);

  @override
  String toString() => 'ContextMenuEntry(id: ${id}, label: ${label})';

  static ZorphyBoundaryResult<ContextMenuEntry> fromWire(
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
      return BoundaryErr<ContextMenuEntry>(
        targetType: 'ContextMenuEntry',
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
        if (!<String>{'id', 'label'}.contains(key)) {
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
    final Object? raw_label = rawMap['label'];
    final String? _label = _boundaryAs<String>(
      raw_label,
      labelPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ContextMenuEntry>(
        targetType: 'ContextMenuEntry',
        violations: violations,
      );
    }
    return BoundaryOk<ContextMenuEntry>(
      ContextMenuEntry.fromTrusted(id: _id!, label: _label!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ContextMenuEntry',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['label'] = this.label;
    return map;
  }

  static ZorphyBoundaryResult<ContextMenuEntry> fromJson(
    Map<String, dynamic> json,
  ) {
    return ContextMenuEntry.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ContextMenuEntry].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ContextMenuEntry, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<ContextMenuEntry, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      labelPointer => ZorphyLens<ContextMenuEntry, Object?>(
        path: labelPointer,
        get: (root) => root.label,
        set: (root, value) => root.copyWith(label: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ContextMenuEntryCopyWith {
  ContextMenuEntry call({String? id, String? label});
}

final class _ContextMenuEntryCopyWith implements ContextMenuEntryCopyWith {
  const _ContextMenuEntryCopyWith(this._value);

  final ContextMenuEntry _value;

  @override
  ContextMenuEntry call({Object? id, Object? label}) {
    _value;
    return ContextMenuEntry.fromTrusted(
      id: id == null ? _value.id : id as String,
      label: label == null ? _value.label : label as String,
    );
  }
}

class ContextMenuEntryMockData {
  ContextMenuEntryMockData._();

  static ContextMenuEntry single({int seed = 0, int depth = 0}) {
    return ContextMenuEntry.fromTrusted(
      id: '1f77ddc5-49df-4456-81f4-49df45651f77',
      label: 'label-${seed}',
    );
  }

  static ContextMenuEntry? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ContextMenuEntry> list({int count = 10}) {
    return List<ContextMenuEntry>.generate(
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

/// Typed lenses over [ContextMenuEntry] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ContextMenuEntry.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ContextMenuEntryLenses {
  const ContextMenuEntryLenses();

  ZorphyLens<ContextMenuEntry, String> get id =>
      const ZorphyLens<ContextMenuEntry, String>(
        path: ContextMenuEntry.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(ContextMenuEntry root) => root.id;

  static ContextMenuEntry _setId(ContextMenuEntry root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<ContextMenuEntry, String> get label =>
      const ZorphyLens<ContextMenuEntry, String>(
        path: ContextMenuEntry.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static String _getLabel(ContextMenuEntry root) => root.label;

  static ContextMenuEntry _setLabel(ContextMenuEntry root, String value) =>
      root.copyWith(label: value);
}

/// Typed field descriptors over [ContextMenuEntry] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ContextMenuEntryFields.all`.
abstract final class ContextMenuEntryFields {
  static const ZorphyField<ContextMenuEntry, String> id =
      ZorphyField<ContextMenuEntry, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: ContextMenuEntry.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<ContextMenuEntry, String> label =
      ZorphyField<ContextMenuEntry, String>(
        name: 'label',
        jsonKey: 'label',
        pointer: ContextMenuEntry.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static final List<ZorphyField<ContextMenuEntry, Object?>> all =
      List.unmodifiable([id.asObject, label.asObject]);

  static String _getId(ContextMenuEntry root) => root.id;

  static ContextMenuEntry _setId(ContextMenuEntry root, String value) =>
      root.copyWith(id: value);

  static String _getLabel(ContextMenuEntry root) => root.label;

  static ContextMenuEntry _setLabel(ContextMenuEntry root, String value) =>
      root.copyWith(label: value);
}

/// The reflection-free value descriptor for [ContextMenuEntry] (arrrrny/zorphy#1167).
final class _ContextMenuEntryDescriptor
    implements ZorphyValueDescriptor<ContextMenuEntry> {
  const _ContextMenuEntryDescriptor._();

  String get typeName {
    return 'ContextMenuEntry';
  }

  List<Field<ContextMenuEntry, Object?>> get fields {
    return [
      Field<ContextMenuEntry, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<ContextMenuEntry, Object?>(
        'label',
        (entity) => entity.label,
        (entity, value) => entity.copyWith(label: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(ContextMenuEntry entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<ContextMenuEntry> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return ContextMenuEntry.fromWire(raw, mode: mode);
  }

  Field<ContextMenuEntry, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
