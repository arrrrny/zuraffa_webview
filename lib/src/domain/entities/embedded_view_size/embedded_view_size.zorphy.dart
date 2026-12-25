// dart format width=80
part of 'embedded_view_size.dart';

// ignore_for_file: type=lint
final class EmbeddedViewSize
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const EmbeddedViewSize.fromTrusted({
    required this.width,
    required this.height,
    required this.devicePixelRatio,
  });

  final int width;

  final int height;

  final double devicePixelRatio;

  static const EmbeddedViewSizeLenses lenses = EmbeddedViewSizeLenses();

  static const ZorphyValueDescriptor<EmbeddedViewSize> descriptor =
      _EmbeddedViewSizeDescriptor._();

  static const String widthPointer = '/width';

  static const String heightPointer = '/height';

  static const String devicePixelRatioPointer = '/devicePixelRatio';

  EmbeddedViewSizeCopyWith get copyWith => _EmbeddedViewSizeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EmbeddedViewSize &&
        this.width == other.width &&
        this.height == other.height &&
        this.devicePixelRatio == other.devicePixelRatio;
  }

  @override
  int get hashCode => Object.hashAll([width, height, devicePixelRatio]);

  @override
  String toString() =>
      'EmbeddedViewSize(width: ${width}, height: ${height}, devicePixelRatio: ${devicePixelRatio})';

  static ZorphyBoundaryResult<EmbeddedViewSize> fromWire(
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
      return BoundaryErr<EmbeddedViewSize>(
        targetType: 'EmbeddedViewSize',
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
        if (!<String>{'width', 'height', 'devicePixelRatio'}.contains(key)) {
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
    final int? _width = _boundaryAs<int>(raw_width, widthPointer, violations);
    final Object? raw_height = rawMap['height'];
    final int? _height = _boundaryAs<int>(
      raw_height,
      heightPointer,
      violations,
    );
    final Object? raw_devicePixelRatio = rawMap['devicePixelRatio'];
    final double? _devicePixelRatio = _boundaryDouble(
      raw_devicePixelRatio,
      devicePixelRatioPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<EmbeddedViewSize>(
        targetType: 'EmbeddedViewSize',
        violations: violations,
      );
    }
    return BoundaryOk<EmbeddedViewSize>(
      EmbeddedViewSize.fromTrusted(
        width: _width!,
        height: _height!,
        devicePixelRatio: _devicePixelRatio!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding EmbeddedViewSize',
      );
    }
    final map = <String, Object?>{};
    map['width'] = this.width;
    map['height'] = this.height;
    map['devicePixelRatio'] = this.devicePixelRatio;
    return map;
  }

  static ZorphyBoundaryResult<EmbeddedViewSize> fromJson(
    Map<String, dynamic> json,
  ) {
    return EmbeddedViewSize.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [EmbeddedViewSize].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<EmbeddedViewSize, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      widthPointer => ZorphyLens<EmbeddedViewSize, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as int),
      ),
      heightPointer => ZorphyLens<EmbeddedViewSize, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as int),
      ),
      devicePixelRatioPointer => ZorphyLens<EmbeddedViewSize, Object?>(
        path: devicePixelRatioPointer,
        get: (root) => root.devicePixelRatio,
        set: (root, value) => root.copyWith(devicePixelRatio: value as double),
      ),
      _ => null,
    };
  }
}

abstract interface class EmbeddedViewSizeCopyWith {
  EmbeddedViewSize call({int? width, int? height, double? devicePixelRatio});
}

final class _EmbeddedViewSizeCopyWith implements EmbeddedViewSizeCopyWith {
  const _EmbeddedViewSizeCopyWith(this._value);

  final EmbeddedViewSize _value;

  @override
  EmbeddedViewSize call({
    Object? width,
    Object? height,
    Object? devicePixelRatio,
  }) {
    _value;
    return EmbeddedViewSize.fromTrusted(
      width: width == null ? _value.width : width as int,
      height: height == null ? _value.height : height as int,
      devicePixelRatio: devicePixelRatio == null
          ? _value.devicePixelRatio
          : devicePixelRatio as double,
    );
  }
}

class EmbeddedViewSizeMockData {
  EmbeddedViewSizeMockData._();

  static EmbeddedViewSize single({int seed = 0, int depth = 0}) {
    return EmbeddedViewSize.fromTrusted(
      width: seed % 97 + 854,
      height: seed % 97 + 703,
      devicePixelRatio: (seed % 97 + 19).toDouble() + 0.5,
    );
  }

  static EmbeddedViewSize? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<EmbeddedViewSize> list({int count = 10}) {
    return List<EmbeddedViewSize>.generate(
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

/// Typed lenses over [EmbeddedViewSize] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `EmbeddedViewSize.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class EmbeddedViewSizeLenses {
  const EmbeddedViewSizeLenses();

  ZorphyLens<EmbeddedViewSize, int> get width =>
      const ZorphyLens<EmbeddedViewSize, int>(
        path: EmbeddedViewSize.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static int _getWidth(EmbeddedViewSize root) => root.width;

  static EmbeddedViewSize _setWidth(EmbeddedViewSize root, int value) =>
      root.copyWith(width: value);

  ZorphyLens<EmbeddedViewSize, int> get height =>
      const ZorphyLens<EmbeddedViewSize, int>(
        path: EmbeddedViewSize.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static int _getHeight(EmbeddedViewSize root) => root.height;

  static EmbeddedViewSize _setHeight(EmbeddedViewSize root, int value) =>
      root.copyWith(height: value);

  ZorphyLens<EmbeddedViewSize, double> get devicePixelRatio =>
      const ZorphyLens<EmbeddedViewSize, double>(
        path: EmbeddedViewSize.devicePixelRatioPointer,
        get: _getDevicePixelRatio,
        set: _setDevicePixelRatio,
      );

  static double _getDevicePixelRatio(EmbeddedViewSize root) =>
      root.devicePixelRatio;

  static EmbeddedViewSize _setDevicePixelRatio(
    EmbeddedViewSize root,
    double value,
  ) => root.copyWith(devicePixelRatio: value);
}

/// Typed field descriptors over [EmbeddedViewSize] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `EmbeddedViewSizeFields.all`.
abstract final class EmbeddedViewSizeFields {
  static const ZorphyField<EmbeddedViewSize, int> width =
      ZorphyField<EmbeddedViewSize, int>(
        name: 'width',
        jsonKey: 'width',
        pointer: EmbeddedViewSize.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static const ZorphyField<EmbeddedViewSize, int> height =
      ZorphyField<EmbeddedViewSize, int>(
        name: 'height',
        jsonKey: 'height',
        pointer: EmbeddedViewSize.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static const ZorphyField<EmbeddedViewSize, double> devicePixelRatio =
      ZorphyField<EmbeddedViewSize, double>(
        name: 'devicePixelRatio',
        jsonKey: 'devicePixelRatio',
        pointer: EmbeddedViewSize.devicePixelRatioPointer,
        get: _getDevicePixelRatio,
        set: _setDevicePixelRatio,
      );

  static final List<ZorphyField<EmbeddedViewSize, Object?>> all =
      List.unmodifiable([
        width.asObject,
        height.asObject,
        devicePixelRatio.asObject,
      ]);

  static int _getWidth(EmbeddedViewSize root) => root.width;

  static EmbeddedViewSize _setWidth(EmbeddedViewSize root, int value) =>
      root.copyWith(width: value);

  static int _getHeight(EmbeddedViewSize root) => root.height;

  static EmbeddedViewSize _setHeight(EmbeddedViewSize root, int value) =>
      root.copyWith(height: value);

  static double _getDevicePixelRatio(EmbeddedViewSize root) =>
      root.devicePixelRatio;

  static EmbeddedViewSize _setDevicePixelRatio(
    EmbeddedViewSize root,
    double value,
  ) => root.copyWith(devicePixelRatio: value);
}

/// The reflection-free value descriptor for [EmbeddedViewSize] (arrrrny/zorphy#1167).
final class _EmbeddedViewSizeDescriptor
    implements ZorphyValueDescriptor<EmbeddedViewSize> {
  const _EmbeddedViewSizeDescriptor._();

  String get typeName {
    return 'EmbeddedViewSize';
  }

  List<Field<EmbeddedViewSize, Object?>> get fields {
    return [
      Field<EmbeddedViewSize, Object?>(
        'width',
        (entity) => entity.width,
        (entity, value) => entity.copyWith(width: value as int),
      ),
      Field<EmbeddedViewSize, Object?>(
        'height',
        (entity) => entity.height,
        (entity, value) => entity.copyWith(height: value as int),
      ),
      Field<EmbeddedViewSize, Object?>(
        'devicePixelRatio',
        (entity) => entity.devicePixelRatio,
        (entity, value) => entity.copyWith(devicePixelRatio: value as double),
      ),
    ];
  }

  Map<String, Object?> toWire(EmbeddedViewSize entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<EmbeddedViewSize> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return EmbeddedViewSize.fromWire(raw, mode: mode);
  }

  Field<EmbeddedViewSize, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
