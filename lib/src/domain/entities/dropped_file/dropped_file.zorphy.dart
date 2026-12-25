// dart format width=80
part of 'dropped_file.dart';

// ignore_for_file: type=lint
final class DroppedFile implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const DroppedFile.fromTrusted({required this.path, required this.mimeType});

  final String path;

  final String mimeType;

  static const DroppedFileLenses lenses = DroppedFileLenses();

  static const ZorphyValueDescriptor<DroppedFile> descriptor =
      _DroppedFileDescriptor._();

  static const String pathPointer = '/path';

  static const String mimeTypePointer = '/mimeType';

  DroppedFileCopyWith get copyWith => _DroppedFileCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DroppedFile &&
        this.path == other.path &&
        this.mimeType == other.mimeType;
  }

  @override
  int get hashCode => Object.hashAll([path, mimeType]);

  @override
  String toString() => 'DroppedFile(path: ${path}, mimeType: ${mimeType})';

  static ZorphyBoundaryResult<DroppedFile> fromWire(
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
      return BoundaryErr<DroppedFile>(
        targetType: 'DroppedFile',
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
        if (!<String>{'path', 'mimeType'}.contains(key)) {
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
    final Object? raw_path = rawMap['path'];
    final String? _path = _boundaryAs<String>(
      raw_path,
      pathPointer,
      violations,
    );
    final Object? raw_mimeType = rawMap['mimeType'];
    final String? _mimeType = _boundaryAs<String>(
      raw_mimeType,
      mimeTypePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<DroppedFile>(
        targetType: 'DroppedFile',
        violations: violations,
      );
    }
    return BoundaryOk<DroppedFile>(
      DroppedFile.fromTrusted(path: _path!, mimeType: _mimeType!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DroppedFile',
      );
    }
    final map = <String, Object?>{};
    map['path'] = this.path;
    map['mimeType'] = this.mimeType;
    return map;
  }

  static ZorphyBoundaryResult<DroppedFile> fromJson(Map<String, dynamic> json) {
    return DroppedFile.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DroppedFile].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DroppedFile, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      pathPointer => ZorphyLens<DroppedFile, Object?>(
        path: pathPointer,
        get: (root) => root.path,
        set: (root, value) => root.copyWith(path: value as String),
      ),
      mimeTypePointer => ZorphyLens<DroppedFile, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DroppedFileCopyWith {
  DroppedFile call({String? path, String? mimeType});
}

final class _DroppedFileCopyWith implements DroppedFileCopyWith {
  const _DroppedFileCopyWith(this._value);

  final DroppedFile _value;

  @override
  DroppedFile call({Object? path, Object? mimeType}) {
    _value;
    return DroppedFile.fromTrusted(
      path: path == null ? _value.path : path as String,
      mimeType: mimeType == null ? _value.mimeType : mimeType as String,
    );
  }
}

class DroppedFileMockData {
  DroppedFileMockData._();

  static DroppedFile single({int seed = 0, int depth = 0}) {
    return DroppedFile.fromTrusted(
      path: 'path-${seed}',
      mimeType: 'mimetype-${seed}',
    );
  }

  static DroppedFile? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DroppedFile> list({int count = 10}) {
    return List<DroppedFile>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [DroppedFile] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DroppedFile.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DroppedFileLenses {
  const DroppedFileLenses();

  ZorphyLens<DroppedFile, String> get path =>
      const ZorphyLens<DroppedFile, String>(
        path: DroppedFile.pathPointer,
        get: _getPath,
        set: _setPath,
      );

  static String _getPath(DroppedFile root) => root.path;

  static DroppedFile _setPath(DroppedFile root, String value) =>
      root.copyWith(path: value);

  ZorphyLens<DroppedFile, String> get mimeType =>
      const ZorphyLens<DroppedFile, String>(
        path: DroppedFile.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String _getMimeType(DroppedFile root) => root.mimeType;

  static DroppedFile _setMimeType(DroppedFile root, String value) =>
      root.copyWith(mimeType: value);
}

/// Typed field descriptors over [DroppedFile] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DroppedFileFields.all`.
abstract final class DroppedFileFields {
  static const ZorphyField<DroppedFile, String> path =
      ZorphyField<DroppedFile, String>(
        name: 'path',
        jsonKey: 'path',
        pointer: DroppedFile.pathPointer,
        get: _getPath,
        set: _setPath,
      );

  static const ZorphyField<DroppedFile, String> mimeType =
      ZorphyField<DroppedFile, String>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: DroppedFile.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static final List<ZorphyField<DroppedFile, Object?>> all = List.unmodifiable([
    path.asObject,
    mimeType.asObject,
  ]);

  static String _getPath(DroppedFile root) => root.path;

  static DroppedFile _setPath(DroppedFile root, String value) =>
      root.copyWith(path: value);

  static String _getMimeType(DroppedFile root) => root.mimeType;

  static DroppedFile _setMimeType(DroppedFile root, String value) =>
      root.copyWith(mimeType: value);
}

/// The reflection-free value descriptor for [DroppedFile] (arrrrny/zorphy#1167).
final class _DroppedFileDescriptor
    implements ZorphyValueDescriptor<DroppedFile> {
  const _DroppedFileDescriptor._();

  String get typeName {
    return 'DroppedFile';
  }

  List<Field<DroppedFile, Object?>> get fields {
    return [
      Field<DroppedFile, Object?>(
        'path',
        (entity) => entity.path,
        (entity, value) => entity.copyWith(path: value as String),
      ),
      Field<DroppedFile, Object?>(
        'mimeType',
        (entity) => entity.mimeType,
        (entity, value) => entity.copyWith(mimeType: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(DroppedFile entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<DroppedFile> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return DroppedFile.fromWire(raw, mode: mode);
  }

  Field<DroppedFile, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
