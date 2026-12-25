// dart format width=80
part of 'pdf_options.dart';

// ignore_for_file: type=lint
final class PdfOptions implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PdfOptions.fromTrusted({
    required this.pageSize,
    required this.margins,
    required this.background,
  });

  final PdfPageSize pageSize;

  final PdfMargins margins;

  final bool background;

  static const PdfOptionsLenses lenses = PdfOptionsLenses();

  static const ZorphyValueDescriptor<PdfOptions> descriptor =
      _PdfOptionsDescriptor._();

  static const String pageSizePointer = '/pageSize';

  static const String marginsPointer = '/margins';

  static const String backgroundPointer = '/background';

  PdfOptionsCopyWith get copyWith => _PdfOptionsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PdfOptions &&
        this.pageSize == other.pageSize &&
        this.margins == other.margins &&
        this.background == other.background;
  }

  @override
  int get hashCode => Object.hashAll([pageSize, margins, background]);

  @override
  String toString() =>
      'PdfOptions(pageSize: ${pageSize}, margins: ${margins}, background: ${background})';

  static ZorphyBoundaryResult<PdfOptions> fromWire(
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
      return BoundaryErr<PdfOptions>(
        targetType: 'PdfOptions',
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
        if (!<String>{'pageSize', 'margins', 'background'}.contains(key)) {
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
    final Object? raw_pageSize = rawMap['pageSize'];
    PdfPageSize? _pageSize;
    final map_pageSize = _boundaryObject(
      raw_pageSize,
      pageSizePointer,
      violations,
    );
    if (map_pageSize != null) {
      PdfPageSize.fromWire(
        map_pageSize,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _pageSize = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, pageSizePointer),
        ),
      );
    }
    final Object? raw_margins = rawMap['margins'];
    PdfMargins? _margins;
    final map_margins = _boundaryObject(
      raw_margins,
      marginsPointer,
      violations,
    );
    if (map_margins != null) {
      PdfMargins.fromWire(
        map_margins,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _margins = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, marginsPointer),
        ),
      );
    }
    final Object? raw_background = rawMap['background'];
    final bool? _background = _boundaryAs<bool>(
      raw_background,
      backgroundPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PdfOptions>(
        targetType: 'PdfOptions',
        violations: violations,
      );
    }
    return BoundaryOk<PdfOptions>(
      PdfOptions.fromTrusted(
        pageSize: _pageSize!,
        margins: _margins!,
        background: _background!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PdfOptions',
      );
    }
    final map = <String, Object?>{};
    map['pageSize'] = this.pageSize.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    map['margins'] = this.margins.toWire(depth: depth + 1, maxDepth: maxDepth);
    map['background'] = this.background;
    return map;
  }

  static ZorphyBoundaryResult<PdfOptions> fromJson(Map<String, dynamic> json) {
    return PdfOptions.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PdfOptions].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PdfOptions, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/pageSize/')) {
        final nested = PdfPageSize.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<PdfOptions, PdfPageSize>(
          path: pageSizePointer,
          get: (root) => root.pageSize,
          set: (root, value) => root.copyWith(pageSize: value),
        ).then(nested);
      }
      if (pointer.startsWith('/margins/')) {
        final nested = PdfMargins.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<PdfOptions, PdfMargins>(
          path: marginsPointer,
          get: (root) => root.margins,
          set: (root, value) => root.copyWith(margins: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      pageSizePointer => ZorphyLens<PdfOptions, Object?>(
        path: pageSizePointer,
        get: (root) => root.pageSize,
        set: (root, value) => root.copyWith(pageSize: value as PdfPageSize),
      ),
      marginsPointer => ZorphyLens<PdfOptions, Object?>(
        path: marginsPointer,
        get: (root) => root.margins,
        set: (root, value) => root.copyWith(margins: value as PdfMargins),
      ),
      backgroundPointer => ZorphyLens<PdfOptions, Object?>(
        path: backgroundPointer,
        get: (root) => root.background,
        set: (root, value) => root.copyWith(background: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class PdfOptionsCopyWith {
  PdfOptions call({
    PdfPageSize? pageSize,
    PdfMargins? margins,
    bool? background,
  });
}

final class _PdfOptionsCopyWith implements PdfOptionsCopyWith {
  const _PdfOptionsCopyWith(this._value);

  final PdfOptions _value;

  @override
  PdfOptions call({Object? pageSize, Object? margins, Object? background}) {
    _value;
    return PdfOptions.fromTrusted(
      pageSize: pageSize == null ? _value.pageSize : pageSize as PdfPageSize,
      margins: margins == null ? _value.margins : margins as PdfMargins,
      background: background == null ? _value.background : background as bool,
    );
  }
}

class PdfOptionsMockData {
  PdfOptionsMockData._();

  static PdfOptions single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'PdfOptionsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return PdfOptions.fromTrusted(
      pageSize: PdfPageSizeMockData.single(seed: seed, depth: depth + 1),
      margins: PdfMarginsMockData.single(seed: seed, depth: depth + 1),
      background: seed.isEven,
    );
  }

  static PdfOptions? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PdfOptions> list({int count = 10}) {
    return List<PdfOptions>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PdfOptions] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PdfOptions.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PdfOptionsLenses {
  const PdfOptionsLenses();

  ZorphyLens<PdfOptions, PdfPageSize> get pageSize =>
      const ZorphyLens<PdfOptions, PdfPageSize>(
        path: PdfOptions.pageSizePointer,
        get: _getPageSize,
        set: _setPageSize,
      );

  static PdfPageSize _getPageSize(PdfOptions root) => root.pageSize;

  static PdfOptions _setPageSize(PdfOptions root, PdfPageSize value) =>
      root.copyWith(pageSize: value);

  ZorphyLens<PdfOptions, PdfMargins> get margins =>
      const ZorphyLens<PdfOptions, PdfMargins>(
        path: PdfOptions.marginsPointer,
        get: _getMargins,
        set: _setMargins,
      );

  static PdfMargins _getMargins(PdfOptions root) => root.margins;

  static PdfOptions _setMargins(PdfOptions root, PdfMargins value) =>
      root.copyWith(margins: value);

  ZorphyLens<PdfOptions, bool> get background =>
      const ZorphyLens<PdfOptions, bool>(
        path: PdfOptions.backgroundPointer,
        get: _getBackground,
        set: _setBackground,
      );

  static bool _getBackground(PdfOptions root) => root.background;

  static PdfOptions _setBackground(PdfOptions root, bool value) =>
      root.copyWith(background: value);
}

/// Typed field descriptors over [PdfOptions] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PdfOptionsFields.all`.
abstract final class PdfOptionsFields {
  static const ZorphyField<PdfOptions, PdfPageSize> pageSize =
      ZorphyField<PdfOptions, PdfPageSize>(
        name: 'pageSize',
        jsonKey: 'pageSize',
        pointer: PdfOptions.pageSizePointer,
        get: _getPageSize,
        set: _setPageSize,
      );

  static const ZorphyField<PdfOptions, PdfMargins> margins =
      ZorphyField<PdfOptions, PdfMargins>(
        name: 'margins',
        jsonKey: 'margins',
        pointer: PdfOptions.marginsPointer,
        get: _getMargins,
        set: _setMargins,
      );

  static const ZorphyField<PdfOptions, bool> background =
      ZorphyField<PdfOptions, bool>(
        name: 'background',
        jsonKey: 'background',
        pointer: PdfOptions.backgroundPointer,
        get: _getBackground,
        set: _setBackground,
      );

  static final List<ZorphyField<PdfOptions, Object?>> all = List.unmodifiable([
    pageSize.asObject,
    margins.asObject,
    background.asObject,
  ]);

  static PdfPageSize _getPageSize(PdfOptions root) => root.pageSize;

  static PdfOptions _setPageSize(PdfOptions root, PdfPageSize value) =>
      root.copyWith(pageSize: value);

  static PdfMargins _getMargins(PdfOptions root) => root.margins;

  static PdfOptions _setMargins(PdfOptions root, PdfMargins value) =>
      root.copyWith(margins: value);

  static bool _getBackground(PdfOptions root) => root.background;

  static PdfOptions _setBackground(PdfOptions root, bool value) =>
      root.copyWith(background: value);
}

/// The reflection-free value descriptor for [PdfOptions] (arrrrny/zorphy#1167).
final class _PdfOptionsDescriptor implements ZorphyValueDescriptor<PdfOptions> {
  const _PdfOptionsDescriptor._();

  String get typeName {
    return 'PdfOptions';
  }

  List<Field<PdfOptions, Object?>> get fields {
    return [
      Field<PdfOptions, Object?>(
        'pageSize',
        (entity) => entity.pageSize,
        (entity, value) => entity.copyWith(pageSize: value as PdfPageSize),
      ),
      Field<PdfOptions, Object?>(
        'margins',
        (entity) => entity.margins,
        (entity, value) => entity.copyWith(margins: value as PdfMargins),
      ),
      Field<PdfOptions, Object?>(
        'background',
        (entity) => entity.background,
        (entity, value) => entity.copyWith(background: value as bool),
      ),
    ];
  }

  Map<String, Object?> toWire(PdfOptions entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PdfOptions> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PdfOptions.fromWire(raw, mode: mode);
  }

  Field<PdfOptions, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
