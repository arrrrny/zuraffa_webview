// dart format width=80
part of 'storage_snapshot.dart';

// ignore_for_file: type=lint
final class StorageSnapshot
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  StorageSnapshot.fromTrusted({
    required this.area,
    required Map<String, String> entries,
  }) : entries = Map<String, String>.unmodifiable(entries);

  final String area;

  final Map<String, String> entries;

  static const StorageSnapshotLenses lenses = StorageSnapshotLenses();

  static const ZorphyValueDescriptor<StorageSnapshot> descriptor =
      _StorageSnapshotDescriptor._();

  static const String areaPointer = '/area';

  static const String entriesPointer = '/entries';

  StorageSnapshotCopyWith get copyWith => _StorageSnapshotCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StorageSnapshot &&
        this.area == other.area &&
        ZorphyCollections.equals(this.entries, other.entries);
  }

  @override
  int get hashCode => Object.hashAll([area, ZorphyCollections.hash(entries)]);

  @override
  String toString() => 'StorageSnapshot(area: ${area}, entries: <redacted>)';

  static ZorphyBoundaryResult<StorageSnapshot> fromWire(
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
      return BoundaryErr<StorageSnapshot>(
        targetType: 'StorageSnapshot',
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
        if (!<String>{'area', 'entries'}.contains(key)) {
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
    final Object? raw_area = rawMap['area'];
    final String? _area = _boundaryAs<String>(
      raw_area,
      areaPointer,
      violations,
    );
    final Object? raw_entries = rawMap['entries'];
    Map<String, String>? _entries;
    final map_entries = _boundaryObject(
      raw_entries,
      entriesPointer,
      violations,
    );
    if (map_entries != null) {
      final decoded_entries = <String, String>{};
      for (final entry in map_entries.entries) {
        final path_entries =
            entriesPointer + '/' + ZorphyPatchWire.pointerToken(entry.key);
        final element_entries = _boundaryAs<String>(
          map_entries[entry.key],
          path_entries,
          violations,
        );
        if (element_entries != null) {
          decoded_entries[entry.key] = element_entries;
        }
      }
      _entries = decoded_entries;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<StorageSnapshot>(
        targetType: 'StorageSnapshot',
        violations: violations,
      );
    }
    return BoundaryOk<StorageSnapshot>(
      StorageSnapshot.fromTrusted(area: _area!, entries: _entries!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding StorageSnapshot',
      );
    }
    final map = <String, Object?>{};
    map['area'] = this.area;
    map['entries'] = this.entries;
    return map;
  }

  static ZorphyBoundaryResult<StorageSnapshot> fromJson(
    Map<String, dynamic> json,
  ) {
    return StorageSnapshot.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StorageSnapshot].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StorageSnapshot, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      areaPointer => ZorphyLens<StorageSnapshot, Object?>(
        path: areaPointer,
        get: (root) => root.area,
        set: (root, value) => root.copyWith(area: value as String),
      ),
      entriesPointer => ZorphyLens<StorageSnapshot, Object?>(
        path: entriesPointer,
        get: (root) => root.entries,
        set: (root, value) =>
            root.copyWith(entries: value as Map<String, String>),
      ),
      _ => null,
    };
  }
}

abstract interface class StorageSnapshotCopyWith {
  StorageSnapshot call({String? area, Map<String, String>? entries});
}

final class _StorageSnapshotCopyWith implements StorageSnapshotCopyWith {
  const _StorageSnapshotCopyWith(this._value);

  final StorageSnapshot _value;

  @override
  StorageSnapshot call({Object? area, Object? entries}) {
    _value;
    return StorageSnapshot.fromTrusted(
      area: area == null ? _value.area : area as String,
      entries: entries == null
          ? _value.entries
          : entries as Map<String, String>,
    );
  }
}

class StorageSnapshotMockData {
  StorageSnapshotMockData._();

  static StorageSnapshot single({int seed = 0, int depth = 0}) {
    return StorageSnapshot.fromTrusted(
      area: 'area-${seed}',
      entries: {'entries-${seed}': 'entries-${seed}'},
    );
  }

  static StorageSnapshot? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StorageSnapshot> list({int count = 10}) {
    return List<StorageSnapshot>.generate(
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

/// Typed lenses over [StorageSnapshot] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StorageSnapshot.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StorageSnapshotLenses {
  const StorageSnapshotLenses();

  ZorphyLens<StorageSnapshot, String> get area =>
      const ZorphyLens<StorageSnapshot, String>(
        path: StorageSnapshot.areaPointer,
        get: _getArea,
        set: _setArea,
      );

  static String _getArea(StorageSnapshot root) => root.area;

  static StorageSnapshot _setArea(StorageSnapshot root, String value) =>
      root.copyWith(area: value);

  ZorphyLens<StorageSnapshot, Map<String, String>> get entries =>
      const ZorphyLens<StorageSnapshot, Map<String, String>>(
        path: StorageSnapshot.entriesPointer,
        get: _getEntries,
        set: _setEntries,
      );

  static Map<String, String> _getEntries(StorageSnapshot root) => root.entries;

  static StorageSnapshot _setEntries(
    StorageSnapshot root,
    Map<String, String> value,
  ) => root.copyWith(entries: value);
}

/// Typed field descriptors over [StorageSnapshot] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `StorageSnapshotFields.all`.
abstract final class StorageSnapshotFields {
  static const ZorphyField<StorageSnapshot, String> area =
      ZorphyField<StorageSnapshot, String>(
        name: 'area',
        jsonKey: 'area',
        pointer: StorageSnapshot.areaPointer,
        get: _getArea,
        set: _setArea,
      );

  static const ZorphyField<StorageSnapshot, Map<String, String>> entries =
      ZorphyField<StorageSnapshot, Map<String, String>>(
        name: 'entries',
        jsonKey: 'entries',
        pointer: StorageSnapshot.entriesPointer,
        get: _getEntries,
        set: _setEntries,
      );

  static final List<ZorphyField<StorageSnapshot, Object?>> all =
      List.unmodifiable([area.asObject, entries.asObject]);

  static String _getArea(StorageSnapshot root) => root.area;

  static StorageSnapshot _setArea(StorageSnapshot root, String value) =>
      root.copyWith(area: value);

  static Map<String, String> _getEntries(StorageSnapshot root) => root.entries;

  static StorageSnapshot _setEntries(
    StorageSnapshot root,
    Map<String, String> value,
  ) => root.copyWith(entries: value);
}

/// The reflection-free value descriptor for [StorageSnapshot] (arrrrny/zorphy#1167).
final class _StorageSnapshotDescriptor
    implements ZorphyValueDescriptor<StorageSnapshot> {
  const _StorageSnapshotDescriptor._();

  String get typeName {
    return 'StorageSnapshot';
  }

  List<Field<StorageSnapshot, Object?>> get fields {
    return [
      Field<StorageSnapshot, Object?>(
        'area',
        (entity) => entity.area,
        (entity, value) => entity.copyWith(area: value as String),
      ),
      Field<StorageSnapshot, Object?>(
        'entries',
        (entity) => entity.entries,
        (entity, value) =>
            entity.copyWith(entries: value as Map<String, String>),
      ),
    ];
  }

  Map<String, Object?> toWire(StorageSnapshot entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<StorageSnapshot> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return StorageSnapshot.fromWire(raw, mode: mode);
  }

  Field<StorageSnapshot, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
