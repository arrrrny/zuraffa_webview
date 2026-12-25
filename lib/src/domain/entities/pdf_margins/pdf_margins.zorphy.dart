// dart format width=80
part of 'pdf_margins.dart';

// ignore_for_file: type=lint
final class PdfMargins implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const PdfMargins.fromTrusted({
    required this.top,
    required this.right,
    required this.bottom,
    required this.left,
  });

  final double top;

  final double right;

  final double bottom;

  final double left;

  static const PdfMarginsLenses lenses = PdfMarginsLenses();

  static const ZorphyValueDescriptor<PdfMargins> descriptor =
      _PdfMarginsDescriptor._();

  static const String topPointer = '/top';

  static const String rightPointer = '/right';

  static const String bottomPointer = '/bottom';

  static const String leftPointer = '/left';

  PdfMarginsCopyWith get copyWith => _PdfMarginsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PdfMargins &&
        this.top == other.top &&
        this.right == other.right &&
        this.bottom == other.bottom &&
        this.left == other.left;
  }

  @override
  int get hashCode => Object.hashAll([top, right, bottom, left]);

  @override
  String toString() =>
      'PdfMargins(top: ${top}, right: ${right}, bottom: ${bottom}, left: ${left})';

  static ZorphyBoundaryResult<PdfMargins> fromWire(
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
      return BoundaryErr<PdfMargins>(
        targetType: 'PdfMargins',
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
        if (!<String>{'top', 'right', 'bottom', 'left'}.contains(key)) {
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
    final Object? raw_top = rawMap['top'];
    final double? _top = _boundaryDouble(raw_top, topPointer, violations);
    final Object? raw_right = rawMap['right'];
    final double? _right = _boundaryDouble(raw_right, rightPointer, violations);
    final Object? raw_bottom = rawMap['bottom'];
    final double? _bottom = _boundaryDouble(
      raw_bottom,
      bottomPointer,
      violations,
    );
    final Object? raw_left = rawMap['left'];
    final double? _left = _boundaryDouble(raw_left, leftPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<PdfMargins>(
        targetType: 'PdfMargins',
        violations: violations,
      );
    }
    return BoundaryOk<PdfMargins>(
      PdfMargins.fromTrusted(
        top: _top!,
        right: _right!,
        bottom: _bottom!,
        left: _left!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PdfMargins',
      );
    }
    final map = <String, Object?>{};
    map['top'] = this.top;
    map['right'] = this.right;
    map['bottom'] = this.bottom;
    map['left'] = this.left;
    return map;
  }

  static ZorphyBoundaryResult<PdfMargins> fromJson(Map<String, dynamic> json) {
    return PdfMargins.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PdfMargins].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PdfMargins, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      topPointer => ZorphyLens<PdfMargins, Object?>(
        path: topPointer,
        get: (root) => root.top,
        set: (root, value) => root.copyWith(top: value as double),
      ),
      rightPointer => ZorphyLens<PdfMargins, Object?>(
        path: rightPointer,
        get: (root) => root.right,
        set: (root, value) => root.copyWith(right: value as double),
      ),
      bottomPointer => ZorphyLens<PdfMargins, Object?>(
        path: bottomPointer,
        get: (root) => root.bottom,
        set: (root, value) => root.copyWith(bottom: value as double),
      ),
      leftPointer => ZorphyLens<PdfMargins, Object?>(
        path: leftPointer,
        get: (root) => root.left,
        set: (root, value) => root.copyWith(left: value as double),
      ),
      _ => null,
    };
  }
}

abstract interface class PdfMarginsCopyWith {
  PdfMargins call({double? top, double? right, double? bottom, double? left});
}

final class _PdfMarginsCopyWith implements PdfMarginsCopyWith {
  const _PdfMarginsCopyWith(this._value);

  final PdfMargins _value;

  @override
  PdfMargins call({Object? top, Object? right, Object? bottom, Object? left}) {
    _value;
    return PdfMargins.fromTrusted(
      top: top == null ? _value.top : top as double,
      right: right == null ? _value.right : right as double,
      bottom: bottom == null ? _value.bottom : bottom as double,
      left: left == null ? _value.left : left as double,
    );
  }
}

class PdfMarginsMockData {
  PdfMarginsMockData._();

  static PdfMargins single({int seed = 0, int depth = 0}) {
    return PdfMargins.fromTrusted(
      top: (seed % 97 + 29).toDouble() + 0.5,
      right: (seed % 97 + 772).toDouble() + 0.5,
      bottom: (seed % 97 + 411).toDouble() + 0.5,
      left: (seed % 97 + 767).toDouble() + 0.5,
    );
  }

  static PdfMargins? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PdfMargins> list({int count = 10}) {
    return List<PdfMargins>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PdfMargins] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PdfMargins.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PdfMarginsLenses {
  const PdfMarginsLenses();

  ZorphyLens<PdfMargins, double> get top =>
      const ZorphyLens<PdfMargins, double>(
        path: PdfMargins.topPointer,
        get: _getTop,
        set: _setTop,
      );

  static double _getTop(PdfMargins root) => root.top;

  static PdfMargins _setTop(PdfMargins root, double value) =>
      root.copyWith(top: value);

  ZorphyLens<PdfMargins, double> get right =>
      const ZorphyLens<PdfMargins, double>(
        path: PdfMargins.rightPointer,
        get: _getRight,
        set: _setRight,
      );

  static double _getRight(PdfMargins root) => root.right;

  static PdfMargins _setRight(PdfMargins root, double value) =>
      root.copyWith(right: value);

  ZorphyLens<PdfMargins, double> get bottom =>
      const ZorphyLens<PdfMargins, double>(
        path: PdfMargins.bottomPointer,
        get: _getBottom,
        set: _setBottom,
      );

  static double _getBottom(PdfMargins root) => root.bottom;

  static PdfMargins _setBottom(PdfMargins root, double value) =>
      root.copyWith(bottom: value);

  ZorphyLens<PdfMargins, double> get left =>
      const ZorphyLens<PdfMargins, double>(
        path: PdfMargins.leftPointer,
        get: _getLeft,
        set: _setLeft,
      );

  static double _getLeft(PdfMargins root) => root.left;

  static PdfMargins _setLeft(PdfMargins root, double value) =>
      root.copyWith(left: value);
}

/// Typed field descriptors over [PdfMargins] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PdfMarginsFields.all`.
abstract final class PdfMarginsFields {
  static const ZorphyField<PdfMargins, double> top =
      ZorphyField<PdfMargins, double>(
        name: 'top',
        jsonKey: 'top',
        pointer: PdfMargins.topPointer,
        get: _getTop,
        set: _setTop,
      );

  static const ZorphyField<PdfMargins, double> right =
      ZorphyField<PdfMargins, double>(
        name: 'right',
        jsonKey: 'right',
        pointer: PdfMargins.rightPointer,
        get: _getRight,
        set: _setRight,
      );

  static const ZorphyField<PdfMargins, double> bottom =
      ZorphyField<PdfMargins, double>(
        name: 'bottom',
        jsonKey: 'bottom',
        pointer: PdfMargins.bottomPointer,
        get: _getBottom,
        set: _setBottom,
      );

  static const ZorphyField<PdfMargins, double> left =
      ZorphyField<PdfMargins, double>(
        name: 'left',
        jsonKey: 'left',
        pointer: PdfMargins.leftPointer,
        get: _getLeft,
        set: _setLeft,
      );

  static final List<ZorphyField<PdfMargins, Object?>> all = List.unmodifiable([
    top.asObject,
    right.asObject,
    bottom.asObject,
    left.asObject,
  ]);

  static double _getTop(PdfMargins root) => root.top;

  static PdfMargins _setTop(PdfMargins root, double value) =>
      root.copyWith(top: value);

  static double _getRight(PdfMargins root) => root.right;

  static PdfMargins _setRight(PdfMargins root, double value) =>
      root.copyWith(right: value);

  static double _getBottom(PdfMargins root) => root.bottom;

  static PdfMargins _setBottom(PdfMargins root, double value) =>
      root.copyWith(bottom: value);

  static double _getLeft(PdfMargins root) => root.left;

  static PdfMargins _setLeft(PdfMargins root, double value) =>
      root.copyWith(left: value);
}

/// The reflection-free value descriptor for [PdfMargins] (arrrrny/zorphy#1167).
final class _PdfMarginsDescriptor implements ZorphyValueDescriptor<PdfMargins> {
  const _PdfMarginsDescriptor._();

  String get typeName {
    return 'PdfMargins';
  }

  List<Field<PdfMargins, Object?>> get fields {
    return [
      Field<PdfMargins, Object?>(
        'top',
        (entity) => entity.top,
        (entity, value) => entity.copyWith(top: value as double),
      ),
      Field<PdfMargins, Object?>(
        'right',
        (entity) => entity.right,
        (entity, value) => entity.copyWith(right: value as double),
      ),
      Field<PdfMargins, Object?>(
        'bottom',
        (entity) => entity.bottom,
        (entity, value) => entity.copyWith(bottom: value as double),
      ),
      Field<PdfMargins, Object?>(
        'left',
        (entity) => entity.left,
        (entity, value) => entity.copyWith(left: value as double),
      ),
    ];
  }

  Map<String, Object?> toWire(PdfMargins entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PdfMargins> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PdfMargins.fromWire(raw, mode: mode);
  }

  Field<PdfMargins, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
