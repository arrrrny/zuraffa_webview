// dart format width=80
part of 'screenshot.dart';

// ignore_for_file: type=lint
final class Screenshot implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  Screenshot.fromTrusted({
    required List<int> bytes,
    required this.width,
    required this.height,
  }) : bytes = List<int>.unmodifiable(bytes);

  final List<int> bytes;

  final int width;

  final int height;

  static const ScreenshotLenses lenses = ScreenshotLenses();

  static const ZorphyValueDescriptor<Screenshot> descriptor =
      _ScreenshotDescriptor._();

  static const String bytesPointer = '/bytes';

  static const String widthPointer = '/width';

  static const String heightPointer = '/height';

  ScreenshotCopyWith get copyWith => _ScreenshotCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Screenshot &&
        ZorphyCollections.equals(this.bytes, other.bytes) &&
        this.width == other.width &&
        this.height == other.height;
  }

  @override
  int get hashCode =>
      Object.hashAll([ZorphyCollections.hash(bytes), width, height]);

  @override
  String toString() =>
      'Screenshot(bytes: ${bytes}, width: ${width}, height: ${height})';

  static ZorphyBoundaryResult<Screenshot> fromWire(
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
      return BoundaryErr<Screenshot>(
        targetType: 'Screenshot',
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
        if (!<String>{'bytes', 'width', 'height'}.contains(key)) {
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
    final Object? raw_width = rawMap['width'];
    final int? _width = _boundaryAs<int>(raw_width, widthPointer, violations);
    final Object? raw_height = rawMap['height'];
    final int? _height = _boundaryAs<int>(
      raw_height,
      heightPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<Screenshot>(
        targetType: 'Screenshot',
        violations: violations,
      );
    }
    return BoundaryOk<Screenshot>(
      Screenshot.fromTrusted(bytes: _bytes!, width: _width!, height: _height!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Screenshot',
      );
    }
    final map = <String, Object?>{};
    map['bytes'] = this.bytes;
    map['width'] = this.width;
    map['height'] = this.height;
    return map;
  }

  static ZorphyBoundaryResult<Screenshot> fromJson(Map<String, dynamic> json) {
    return Screenshot.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Screenshot].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Screenshot, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      bytesPointer => ZorphyLens<Screenshot, Object?>(
        path: bytesPointer,
        get: (root) => root.bytes,
        set: (root, value) => root.copyWith(bytes: value as List<int>),
      ),
      widthPointer => ZorphyLens<Screenshot, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as int),
      ),
      heightPointer => ZorphyLens<Screenshot, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class ScreenshotCopyWith {
  Screenshot call({List<int>? bytes, int? width, int? height});
}

final class _ScreenshotCopyWith implements ScreenshotCopyWith {
  const _ScreenshotCopyWith(this._value);

  final Screenshot _value;

  @override
  Screenshot call({Object? bytes, Object? width, Object? height}) {
    _value;
    return Screenshot.fromTrusted(
      bytes: bytes == null ? _value.bytes : bytes as List<int>,
      width: width == null ? _value.width : width as int,
      height: height == null ? _value.height : height as int,
    );
  }
}

class ScreenshotMockData {
  ScreenshotMockData._();

  static Screenshot single({int seed = 0, int depth = 0}) {
    return Screenshot.fromTrusted(
      bytes: [seed % 97 + 491],
      width: seed % 97 + 854,
      height: seed % 97 + 703,
    );
  }

  static Screenshot? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Screenshot> list({int count = 10}) {
    return List<Screenshot>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [Screenshot] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Screenshot.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ScreenshotLenses {
  const ScreenshotLenses();

  ZorphyLens<Screenshot, List<int>> get bytes =>
      const ZorphyLens<Screenshot, List<int>>(
        path: Screenshot.bytesPointer,
        get: _getBytes,
        set: _setBytes,
      );

  static List<int> _getBytes(Screenshot root) => root.bytes;

  static Screenshot _setBytes(Screenshot root, List<int> value) =>
      root.copyWith(bytes: value);

  ZorphyLens<Screenshot, int> get width => const ZorphyLens<Screenshot, int>(
    path: Screenshot.widthPointer,
    get: _getWidth,
    set: _setWidth,
  );

  static int _getWidth(Screenshot root) => root.width;

  static Screenshot _setWidth(Screenshot root, int value) =>
      root.copyWith(width: value);

  ZorphyLens<Screenshot, int> get height => const ZorphyLens<Screenshot, int>(
    path: Screenshot.heightPointer,
    get: _getHeight,
    set: _setHeight,
  );

  static int _getHeight(Screenshot root) => root.height;

  static Screenshot _setHeight(Screenshot root, int value) =>
      root.copyWith(height: value);
}

/// Typed field descriptors over [Screenshot] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ScreenshotFields.all`.
abstract final class ScreenshotFields {
  static const ZorphyField<Screenshot, List<int>> bytes =
      ZorphyField<Screenshot, List<int>>(
        name: 'bytes',
        jsonKey: 'bytes',
        pointer: Screenshot.bytesPointer,
        get: _getBytes,
        set: _setBytes,
      );

  static const ZorphyField<Screenshot, int> width =
      ZorphyField<Screenshot, int>(
        name: 'width',
        jsonKey: 'width',
        pointer: Screenshot.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static const ZorphyField<Screenshot, int> height =
      ZorphyField<Screenshot, int>(
        name: 'height',
        jsonKey: 'height',
        pointer: Screenshot.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static final List<ZorphyField<Screenshot, Object?>> all = List.unmodifiable([
    bytes.asObject,
    width.asObject,
    height.asObject,
  ]);

  static List<int> _getBytes(Screenshot root) => root.bytes;

  static Screenshot _setBytes(Screenshot root, List<int> value) =>
      root.copyWith(bytes: value);

  static int _getWidth(Screenshot root) => root.width;

  static Screenshot _setWidth(Screenshot root, int value) =>
      root.copyWith(width: value);

  static int _getHeight(Screenshot root) => root.height;

  static Screenshot _setHeight(Screenshot root, int value) =>
      root.copyWith(height: value);
}

/// The reflection-free value descriptor for [Screenshot] (arrrrny/zorphy#1167).
final class _ScreenshotDescriptor implements ZorphyValueDescriptor<Screenshot> {
  const _ScreenshotDescriptor._();

  String get typeName {
    return 'Screenshot';
  }

  List<Field<Screenshot, Object?>> get fields {
    return [
      Field<Screenshot, Object?>(
        'bytes',
        (entity) => entity.bytes,
        (entity, value) => entity.copyWith(bytes: value as List<int>),
      ),
      Field<Screenshot, Object?>(
        'width',
        (entity) => entity.width,
        (entity, value) => entity.copyWith(width: value as int),
      ),
      Field<Screenshot, Object?>(
        'height',
        (entity) => entity.height,
        (entity, value) => entity.copyWith(height: value as int),
      ),
    ];
  }

  Map<String, Object?> toWire(Screenshot entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<Screenshot> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return Screenshot.fromWire(raw, mode: mode);
  }

  Field<Screenshot, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
