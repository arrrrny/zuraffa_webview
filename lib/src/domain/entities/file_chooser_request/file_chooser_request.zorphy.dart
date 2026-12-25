// dart format width=80
part of 'file_chooser_request.dart';

// ignore_for_file: type=lint
final class FileChooserRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const FileChooserRequest.fromTrusted({
    required this.acceptTypesJson,
    required this.allowsMultiple,
  });

  final String acceptTypesJson;

  final bool allowsMultiple;

  static const FileChooserRequestLenses lenses = FileChooserRequestLenses();

  static const ZorphyValueDescriptor<FileChooserRequest> descriptor =
      _FileChooserRequestDescriptor._();

  static const String acceptTypesJsonPointer = '/acceptTypesJson';

  static const String allowsMultiplePointer = '/allowsMultiple';

  FileChooserRequestCopyWith get copyWith => _FileChooserRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FileChooserRequest &&
        this.acceptTypesJson == other.acceptTypesJson &&
        this.allowsMultiple == other.allowsMultiple;
  }

  @override
  int get hashCode => Object.hashAll([acceptTypesJson, allowsMultiple]);

  @override
  String toString() =>
      'FileChooserRequest(acceptTypesJson: ${acceptTypesJson}, allowsMultiple: ${allowsMultiple})';

  static ZorphyBoundaryResult<FileChooserRequest> fromWire(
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
      return BoundaryErr<FileChooserRequest>(
        targetType: 'FileChooserRequest',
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
        if (!<String>{'acceptTypesJson', 'allowsMultiple'}.contains(key)) {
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
    final Object? raw_acceptTypesJson = rawMap['acceptTypesJson'];
    final String? _acceptTypesJson = _boundaryAs<String>(
      raw_acceptTypesJson,
      acceptTypesJsonPointer,
      violations,
    );
    final Object? raw_allowsMultiple = rawMap['allowsMultiple'];
    final bool? _allowsMultiple = _boundaryAs<bool>(
      raw_allowsMultiple,
      allowsMultiplePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<FileChooserRequest>(
        targetType: 'FileChooserRequest',
        violations: violations,
      );
    }
    return BoundaryOk<FileChooserRequest>(
      FileChooserRequest.fromTrusted(
        acceptTypesJson: _acceptTypesJson!,
        allowsMultiple: _allowsMultiple!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FileChooserRequest',
      );
    }
    final map = <String, Object?>{};
    map['acceptTypesJson'] = this.acceptTypesJson;
    map['allowsMultiple'] = this.allowsMultiple;
    return map;
  }

  static ZorphyBoundaryResult<FileChooserRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return FileChooserRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FileChooserRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FileChooserRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      acceptTypesJsonPointer => ZorphyLens<FileChooserRequest, Object?>(
        path: acceptTypesJsonPointer,
        get: (root) => root.acceptTypesJson,
        set: (root, value) => root.copyWith(acceptTypesJson: value as String),
      ),
      allowsMultiplePointer => ZorphyLens<FileChooserRequest, Object?>(
        path: allowsMultiplePointer,
        get: (root) => root.allowsMultiple,
        set: (root, value) => root.copyWith(allowsMultiple: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class FileChooserRequestCopyWith {
  FileChooserRequest call({String? acceptTypesJson, bool? allowsMultiple});
}

final class _FileChooserRequestCopyWith implements FileChooserRequestCopyWith {
  const _FileChooserRequestCopyWith(this._value);

  final FileChooserRequest _value;

  @override
  FileChooserRequest call({Object? acceptTypesJson, Object? allowsMultiple}) {
    _value;
    return FileChooserRequest.fromTrusted(
      acceptTypesJson: acceptTypesJson == null
          ? _value.acceptTypesJson
          : acceptTypesJson as String,
      allowsMultiple: allowsMultiple == null
          ? _value.allowsMultiple
          : allowsMultiple as bool,
    );
  }
}

class FileChooserRequestMockData {
  FileChooserRequestMockData._();

  static FileChooserRequest single({int seed = 0, int depth = 0}) {
    return FileChooserRequest.fromTrusted(
      acceptTypesJson: 'accepttypesjson-${seed}',
      allowsMultiple: seed.isEven,
    );
  }

  static FileChooserRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FileChooserRequest> list({int count = 10}) {
    return List<FileChooserRequest>.generate(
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

/// Typed lenses over [FileChooserRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FileChooserRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FileChooserRequestLenses {
  const FileChooserRequestLenses();

  ZorphyLens<FileChooserRequest, String> get acceptTypesJson =>
      const ZorphyLens<FileChooserRequest, String>(
        path: FileChooserRequest.acceptTypesJsonPointer,
        get: _getAcceptTypesJson,
        set: _setAcceptTypesJson,
      );

  static String _getAcceptTypesJson(FileChooserRequest root) =>
      root.acceptTypesJson;

  static FileChooserRequest _setAcceptTypesJson(
    FileChooserRequest root,
    String value,
  ) => root.copyWith(acceptTypesJson: value);

  ZorphyLens<FileChooserRequest, bool> get allowsMultiple =>
      const ZorphyLens<FileChooserRequest, bool>(
        path: FileChooserRequest.allowsMultiplePointer,
        get: _getAllowsMultiple,
        set: _setAllowsMultiple,
      );

  static bool _getAllowsMultiple(FileChooserRequest root) =>
      root.allowsMultiple;

  static FileChooserRequest _setAllowsMultiple(
    FileChooserRequest root,
    bool value,
  ) => root.copyWith(allowsMultiple: value);
}

/// Typed field descriptors over [FileChooserRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FileChooserRequestFields.all`.
abstract final class FileChooserRequestFields {
  static const ZorphyField<FileChooserRequest, String> acceptTypesJson =
      ZorphyField<FileChooserRequest, String>(
        name: 'acceptTypesJson',
        jsonKey: 'acceptTypesJson',
        pointer: FileChooserRequest.acceptTypesJsonPointer,
        get: _getAcceptTypesJson,
        set: _setAcceptTypesJson,
      );

  static const ZorphyField<FileChooserRequest, bool> allowsMultiple =
      ZorphyField<FileChooserRequest, bool>(
        name: 'allowsMultiple',
        jsonKey: 'allowsMultiple',
        pointer: FileChooserRequest.allowsMultiplePointer,
        get: _getAllowsMultiple,
        set: _setAllowsMultiple,
      );

  static final List<ZorphyField<FileChooserRequest, Object?>> all =
      List.unmodifiable([acceptTypesJson.asObject, allowsMultiple.asObject]);

  static String _getAcceptTypesJson(FileChooserRequest root) =>
      root.acceptTypesJson;

  static FileChooserRequest _setAcceptTypesJson(
    FileChooserRequest root,
    String value,
  ) => root.copyWith(acceptTypesJson: value);

  static bool _getAllowsMultiple(FileChooserRequest root) =>
      root.allowsMultiple;

  static FileChooserRequest _setAllowsMultiple(
    FileChooserRequest root,
    bool value,
  ) => root.copyWith(allowsMultiple: value);
}

/// The reflection-free value descriptor for [FileChooserRequest] (arrrrny/zorphy#1167).
final class _FileChooserRequestDescriptor
    implements ZorphyValueDescriptor<FileChooserRequest> {
  const _FileChooserRequestDescriptor._();

  String get typeName {
    return 'FileChooserRequest';
  }

  List<Field<FileChooserRequest, Object?>> get fields {
    return [
      Field<FileChooserRequest, Object?>(
        'acceptTypesJson',
        (entity) => entity.acceptTypesJson,
        (entity, value) => entity.copyWith(acceptTypesJson: value as String),
      ),
      Field<FileChooserRequest, Object?>(
        'allowsMultiple',
        (entity) => entity.allowsMultiple,
        (entity, value) => entity.copyWith(allowsMultiple: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(FileChooserRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<FileChooserRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return FileChooserRequest.fromWire(raw, mode: mode);
  }

  Field<FileChooserRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
