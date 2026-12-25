// dart format width=80
part of 'web_archive.dart';

// ignore_for_file: type=lint
final class WebArchive implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  WebArchive.fromTrusted({required List<int> bytes, required this.mimeType})
    : bytes = List<int>.unmodifiable(bytes);

  final List<int> bytes;

  final String mimeType;

  static const WebArchiveLenses lenses = WebArchiveLenses();

  static const ZorphyValueDescriptor<WebArchive> descriptor =
      _WebArchiveDescriptor._();

  static const String bytesPointer = '/bytes';

  static const String mimeTypePointer = '/mimeType';

  WebArchiveCopyWith get copyWith => _WebArchiveCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebArchive &&
        ZorphyCollections.equals(this.bytes, other.bytes) &&
        this.mimeType == other.mimeType;
  }

  @override
  int get hashCode => Object.hashAll([ZorphyCollections.hash(bytes), mimeType]);

  @override
  String toString() => 'WebArchive(bytes: ${bytes}, mimeType: ${mimeType})';

  static ZorphyBoundaryResult<WebArchive> fromWire(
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
      return BoundaryErr<WebArchive>(
        targetType: 'WebArchive',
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
        if (!<String>{'bytes', 'mimeType'}.contains(key)) {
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
    final Object? raw_bytes = rawMap['bytes'];
    List<int>? _bytes;
    final list_bytes = _boundaryList(raw_bytes, bytesPointer, violations);
    if (list_bytes != null) {
      final decoded_bytes = <int>[];
      for (var i = 0; i < list_bytes.length; i++) {
        final path_bytes = bytesPointer + '[$i]';
        final element_bytes = _boundaryAs<int>(
          list_bytes[i],
          path_bytes,
          violations,
        );
        if (element_bytes != null) {
          decoded_bytes.add(element_bytes);
        }
      }
      _bytes = decoded_bytes;
    }
    final Object? raw_mimeType = rawMap['mimeType'];
    final String? _mimeType = _boundaryAs<String>(
      raw_mimeType,
      mimeTypePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebArchive>(
        targetType: 'WebArchive',
        violations: violations,
      );
    }
    return BoundaryOk<WebArchive>(
      WebArchive.fromTrusted(bytes: _bytes!, mimeType: _mimeType!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebArchive',
      );
    }
    final map = <String, Object?>{};
    map['bytes'] = this.bytes;
    map['mimeType'] = this.mimeType;
    return map;
  }

  static ZorphyBoundaryResult<WebArchive> fromJson(Map<String, dynamic> json) {
    return WebArchive.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebArchive].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebArchive, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      bytesPointer => ZorphyLens<WebArchive, Object?>(
        path: bytesPointer,
        get: (root) => root.bytes,
        set: (root, value) => root.copyWith(bytes: value as List<int>),
      ),
      mimeTypePointer => ZorphyLens<WebArchive, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WebArchiveCopyWith {
  WebArchive call({List<int>? bytes, String? mimeType});
}

final class _WebArchiveCopyWith implements WebArchiveCopyWith {
  const _WebArchiveCopyWith(this._value);

  final WebArchive _value;

  @override
  WebArchive call({Object? bytes, Object? mimeType}) {
    _value;
    return WebArchive.fromTrusted(
      bytes: bytes == null ? _value.bytes : bytes as List<int>,
      mimeType: mimeType == null ? _value.mimeType : mimeType as String,
    );
  }
}

class WebArchiveMockData {
  WebArchiveMockData._();

  static WebArchive single({int seed = 0, int depth = 0}) {
    return WebArchive.fromTrusted(
      bytes: [seed % 97 + 491],
      mimeType: 'mimetype-${seed}',
    );
  }

  static WebArchive? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebArchive> list({int count = 10}) {
    return List<WebArchive>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [WebArchive] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebArchive.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebArchiveLenses {
  const WebArchiveLenses();

  ZorphyLens<WebArchive, List<int>> get bytes =>
      const ZorphyLens<WebArchive, List<int>>(
        path: WebArchive.bytesPointer,
        get: _getBytes,
        set: _setBytes,
      );

  static List<int> _getBytes(WebArchive root) => root.bytes;

  static WebArchive _setBytes(WebArchive root, List<int> value) =>
      root.copyWith(bytes: value);

  ZorphyLens<WebArchive, String> get mimeType =>
      const ZorphyLens<WebArchive, String>(
        path: WebArchive.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String _getMimeType(WebArchive root) => root.mimeType;

  static WebArchive _setMimeType(WebArchive root, String value) =>
      root.copyWith(mimeType: value);
}

/// Typed field descriptors over [WebArchive] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebArchiveFields.all`.
abstract final class WebArchiveFields {
  static const ZorphyField<WebArchive, List<int>> bytes =
      ZorphyField<WebArchive, List<int>>(
        name: 'bytes',
        jsonKey: 'bytes',
        pointer: WebArchive.bytesPointer,
        get: _getBytes,
        set: _setBytes,
      );

  static const ZorphyField<WebArchive, String> mimeType =
      ZorphyField<WebArchive, String>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: WebArchive.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static final List<ZorphyField<WebArchive, Object?>> all = List.unmodifiable([
    bytes.asObject,
    mimeType.asObject,
  ]);

  static List<int> _getBytes(WebArchive root) => root.bytes;

  static WebArchive _setBytes(WebArchive root, List<int> value) =>
      root.copyWith(bytes: value);

  static String _getMimeType(WebArchive root) => root.mimeType;

  static WebArchive _setMimeType(WebArchive root, String value) =>
      root.copyWith(mimeType: value);
}

/// The reflection-free value descriptor for [WebArchive] (arrrrny/zorphy#1167).
final class _WebArchiveDescriptor implements ZorphyValueDescriptor<WebArchive> {
  const _WebArchiveDescriptor._();

  String get typeName {
    return 'WebArchive';
  }

  List<Field<WebArchive, Object?>> get fields {
    return [
      Field<WebArchive, Object?>(
        'bytes',
        (entity) => entity.bytes,
        (entity, value) => entity.copyWith(bytes: value as List<int>),
      ),
      Field<WebArchive, Object?>(
        'mimeType',
        (entity) => entity.mimeType,
        (entity, value) => entity.copyWith(mimeType: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(WebArchive entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebArchive> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebArchive.fromWire(raw, mode: mode);
  }

  Field<WebArchive, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
