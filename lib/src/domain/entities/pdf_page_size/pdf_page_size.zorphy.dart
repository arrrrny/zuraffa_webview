// dart format width=80
part of 'pdf_page_size.dart';

// ignore_for_file: type=lint
final class PdfPageSize implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PdfPageSize.fromTrusted({required this.width, required this.height});

  final double width;

  final double height;

  static const PdfPageSizeLenses lenses = PdfPageSizeLenses();

  static const ZorphyValueDescriptor<PdfPageSize> descriptor =
      _PdfPageSizeDescriptor._();

  static const String widthPointer = '/width';

  static const String heightPointer = '/height';

  PdfPageSizeCopyWith get copyWith => _PdfPageSizeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PdfPageSize &&
        this.width == other.width &&
        this.height == other.height;
  }

  @override
  int get hashCode => Object.hashAll([width, height]);

  @override
  String toString() => 'PdfPageSize(width: ${width}, height: ${height})';

  static ZorphyBoundaryResult<PdfPageSize> fromWire(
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
      return BoundaryErr<PdfPageSize>(
        targetType: 'PdfPageSize',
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
        if (!<String>{'width', 'height'}.contains(key)) {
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
    final Object? raw_width = rawMap['width'];
    final double? _width = _boundaryDouble(raw_width, widthPointer, violations);
    final Object? raw_height = rawMap['height'];
    final double? _height = _boundaryDouble(
      raw_height,
      heightPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PdfPageSize>(
        targetType: 'PdfPageSize',
        violations: violations,
      );
    }
    return BoundaryOk<PdfPageSize>(
      PdfPageSize.fromTrusted(width: _width!, height: _height!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PdfPageSize',
      );
    }
    final map = <String, Object?>{};
    map['width'] = this.width;
    map['height'] = this.height;
    return map;
  }

  static ZorphyBoundaryResult<PdfPageSize> fromJson(Map<String, dynamic> json) {
    return PdfPageSize.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PdfPageSize].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PdfPageSize, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      widthPointer => ZorphyLens<PdfPageSize, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as double),
      ),
      heightPointer => ZorphyLens<PdfPageSize, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as double),
      ),
      _ => null,
    };
  }
}

abstract interface class PdfPageSizeCopyWith {
  PdfPageSize call({double? width, double? height});
}

final class _PdfPageSizeCopyWith implements PdfPageSizeCopyWith {
  const _PdfPageSizeCopyWith(this._value);

  final PdfPageSize _value;

  @override
  PdfPageSize call({Object? width, Object? height}) {
    _value;
    return PdfPageSize.fromTrusted(
      width: width == null ? _value.width : width as double,
      height: height == null ? _value.height : height as double,
    );
  }
}

class PdfPageSizeMockData {
  PdfPageSizeMockData._();

  static PdfPageSize single({int seed = 0, int depth = 0}) {
    return PdfPageSize.fromTrusted(
      width: (seed % 97 + 854).toDouble() + 0.5,
      height: (seed % 97 + 703).toDouble() + 0.5,
    );
  }

  static PdfPageSize? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PdfPageSize> list({int count = 10}) {
    return List<PdfPageSize>.generate(count, (index) => single(seed: index));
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

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [PdfPageSize] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PdfPageSize.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PdfPageSizeLenses {
  const PdfPageSizeLenses();

  ZorphyLens<PdfPageSize, double> get width =>
      const ZorphyLens<PdfPageSize, double>(
        path: PdfPageSize.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static double _getWidth(PdfPageSize root) => root.width;

  static PdfPageSize _setWidth(PdfPageSize root, double value) =>
      root.copyWith(width: value);

  ZorphyLens<PdfPageSize, double> get height =>
      const ZorphyLens<PdfPageSize, double>(
        path: PdfPageSize.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static double _getHeight(PdfPageSize root) => root.height;

  static PdfPageSize _setHeight(PdfPageSize root, double value) =>
      root.copyWith(height: value);
}

/// Typed field descriptors over [PdfPageSize] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PdfPageSizeFields.all`.
abstract final class PdfPageSizeFields {
  static const ZorphyField<PdfPageSize, double> width =
      ZorphyField<PdfPageSize, double>(
        name: 'width',
        jsonKey: 'width',
        pointer: PdfPageSize.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static const ZorphyField<PdfPageSize, double> height =
      ZorphyField<PdfPageSize, double>(
        name: 'height',
        jsonKey: 'height',
        pointer: PdfPageSize.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static final List<ZorphyField<PdfPageSize, Object?>> all = List.unmodifiable([
    width.asObject,
    height.asObject,
  ]);

  static double _getWidth(PdfPageSize root) => root.width;

  static PdfPageSize _setWidth(PdfPageSize root, double value) =>
      root.copyWith(width: value);

  static double _getHeight(PdfPageSize root) => root.height;

  static PdfPageSize _setHeight(PdfPageSize root, double value) =>
      root.copyWith(height: value);
}

/// The reflection-free value descriptor for [PdfPageSize] (arrrrny/zorphy#1167).
final class _PdfPageSizeDescriptor
    implements ZorphyValueDescriptor<PdfPageSize> {
  const _PdfPageSizeDescriptor._();

  String get typeName {
    return 'PdfPageSize';
  }

  List<Field<PdfPageSize, Object?>> get fields {
    return [
      Field<PdfPageSize, Object?>(
        'width',
        (entity) => entity.width,
        (entity, value) => entity.copyWith(width: value as double),
      ),
      Field<PdfPageSize, Object?>(
        'height',
        (entity) => entity.height,
        (entity, value) => entity.copyWith(height: value as double),
      ),
    ];
  }

  Map<String, Object?> toWire(PdfPageSize entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PdfPageSize> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PdfPageSize.fromWire(raw, mode: mode);
  }

  Field<PdfPageSize, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
