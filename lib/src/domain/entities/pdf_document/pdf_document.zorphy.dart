// dart format width=80
part of 'pdf_document.dart';

// ignore_for_file: type=lint
final class PdfDocument implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  PdfDocument.fromTrusted({required List<int> bytes, required this.pageCount})
    : bytes = List<int>.unmodifiable(bytes);

  final List<int> bytes;

  final int pageCount;

  static const PdfDocumentLenses lenses = PdfDocumentLenses();

  static const ZorphyValueDescriptor<PdfDocument> descriptor =
      _PdfDocumentDescriptor._();

  static const String bytesPointer = '/bytes';

  static const String pageCountPointer = '/pageCount';

  PdfDocumentCopyWith get copyWith => _PdfDocumentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PdfDocument &&
        ZorphyCollections.equals(this.bytes, other.bytes) &&
        this.pageCount == other.pageCount;
  }

  @override
  int get hashCode =>
      Object.hashAll([ZorphyCollections.hash(bytes), pageCount]);

  @override
  String toString() => 'PdfDocument(bytes: ${bytes}, pageCount: ${pageCount})';

  static ZorphyBoundaryResult<PdfDocument> fromWire(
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
      return BoundaryErr<PdfDocument>(
        targetType: 'PdfDocument',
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
        if (!<String>{'bytes', 'pageCount'}.contains(key)) {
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
    final Object? raw_pageCount = rawMap['pageCount'];
    final int? _pageCount = _boundaryAs<int>(
      raw_pageCount,
      pageCountPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PdfDocument>(
        targetType: 'PdfDocument',
        violations: violations,
      );
    }
    return BoundaryOk<PdfDocument>(
      PdfDocument.fromTrusted(bytes: _bytes!, pageCount: _pageCount!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PdfDocument',
      );
    }
    final map = <String, Object?>{};
    map['bytes'] = this.bytes;
    map['pageCount'] = this.pageCount;
    return map;
  }

  static ZorphyBoundaryResult<PdfDocument> fromJson(Map<String, dynamic> json) {
    return PdfDocument.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PdfDocument].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PdfDocument, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      bytesPointer => ZorphyLens<PdfDocument, Object?>(
        path: bytesPointer,
        get: (root) => root.bytes,
        set: (root, value) => root.copyWith(bytes: value as List<int>),
      ),
      pageCountPointer => ZorphyLens<PdfDocument, Object?>(
        path: pageCountPointer,
        get: (root) => root.pageCount,
        set: (root, value) => root.copyWith(pageCount: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class PdfDocumentCopyWith {
  PdfDocument call({List<int>? bytes, int? pageCount});
}

final class _PdfDocumentCopyWith implements PdfDocumentCopyWith {
  const _PdfDocumentCopyWith(this._value);

  final PdfDocument _value;

  @override
  PdfDocument call({Object? bytes, Object? pageCount}) {
    _value;
    return PdfDocument.fromTrusted(
      bytes: bytes == null ? _value.bytes : bytes as List<int>,
      pageCount: pageCount == null ? _value.pageCount : pageCount as int,
    );
  }
}

class PdfDocumentMockData {
  PdfDocumentMockData._();

  static PdfDocument single({int seed = 0, int depth = 0}) {
    return PdfDocument.fromTrusted(
      bytes: [seed % 97 + 491],
      pageCount: seed % 97 + 224,
    );
  }

  static PdfDocument? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PdfDocument> list({int count = 10}) {
    return List<PdfDocument>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PdfDocument] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PdfDocument.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PdfDocumentLenses {
  const PdfDocumentLenses();

  ZorphyLens<PdfDocument, List<int>> get bytes =>
      const ZorphyLens<PdfDocument, List<int>>(
        path: PdfDocument.bytesPointer,
        get: _getBytes,
        set: _setBytes,
      );

  static List<int> _getBytes(PdfDocument root) => root.bytes;

  static PdfDocument _setBytes(PdfDocument root, List<int> value) =>
      root.copyWith(bytes: value);

  ZorphyLens<PdfDocument, int> get pageCount =>
      const ZorphyLens<PdfDocument, int>(
        path: PdfDocument.pageCountPointer,
        get: _getPageCount,
        set: _setPageCount,
      );

  static int _getPageCount(PdfDocument root) => root.pageCount;

  static PdfDocument _setPageCount(PdfDocument root, int value) =>
      root.copyWith(pageCount: value);
}

/// Typed field descriptors over [PdfDocument] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PdfDocumentFields.all`.
abstract final class PdfDocumentFields {
  static const ZorphyField<PdfDocument, List<int>> bytes =
      ZorphyField<PdfDocument, List<int>>(
        name: 'bytes',
        jsonKey: 'bytes',
        pointer: PdfDocument.bytesPointer,
        get: _getBytes,
        set: _setBytes,
      );

  static const ZorphyField<PdfDocument, int> pageCount =
      ZorphyField<PdfDocument, int>(
        name: 'pageCount',
        jsonKey: 'pageCount',
        pointer: PdfDocument.pageCountPointer,
        get: _getPageCount,
        set: _setPageCount,
      );

  static final List<ZorphyField<PdfDocument, Object?>> all = List.unmodifiable([
    bytes.asObject,
    pageCount.asObject,
  ]);

  static List<int> _getBytes(PdfDocument root) => root.bytes;

  static PdfDocument _setBytes(PdfDocument root, List<int> value) =>
      root.copyWith(bytes: value);

  static int _getPageCount(PdfDocument root) => root.pageCount;

  static PdfDocument _setPageCount(PdfDocument root, int value) =>
      root.copyWith(pageCount: value);
}

/// The reflection-free value descriptor for [PdfDocument] (arrrrny/zorphy#1167).
final class _PdfDocumentDescriptor
    implements ZorphyValueDescriptor<PdfDocument> {
  const _PdfDocumentDescriptor._();

  String get typeName {
    return 'PdfDocument';
  }

  List<Field<PdfDocument, Object?>> get fields {
    return [
      Field<PdfDocument, Object?>(
        'bytes',
        (entity) => entity.bytes,
        (entity, value) => entity.copyWith(bytes: value as List<int>),
      ),
      Field<PdfDocument, Object?>(
        'pageCount',
        (entity) => entity.pageCount,
        (entity, value) => entity.copyWith(pageCount: value as int),
      ),
    ];
  }

  Map<String, Object?> toWire(PdfDocument entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PdfDocument> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PdfDocument.fromWire(raw, mode: mode);
  }

  Field<PdfDocument, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
