// dart format width=80
part of 'tracing_settings.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class TracingSettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  TracingSettings.fromTrusted({
    required List<String> categories,
    this.destination,
  }) : categories = List<String>.unmodifiable(categories);

  final List<String> categories;

  final String? destination;

  static const TracingSettingsLenses lenses = TracingSettingsLenses();

  static const ZorphyValueDescriptor<TracingSettings> descriptor =
      _TracingSettingsDescriptor._();

  static const String categoriesPointer = '/categories';

  static const String destinationPointer = '/destination';

  TracingSettingsCopyWith get copyWith => _TracingSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TracingSettings &&
        ZorphyCollections.equals(this.categories, other.categories) &&
        this.destination == other.destination;
  }

  @override
  int get hashCode =>
      Object.hashAll([ZorphyCollections.hash(categories), destination]);

  @override
  String toString() =>
      'TracingSettings(categories: ${categories}, destination: ${destination})';

  static ZorphyBoundaryResult<TracingSettings> fromWire(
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
      return BoundaryErr<TracingSettings>(
        targetType: 'TracingSettings',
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
        if (!<String>{'categories', 'destination'}.contains(key)) {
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
    final Object? raw_categories = rawMap['categories'];
    List<String>? _categories;
    final list_categories = _boundaryList(
      raw_categories,
      categoriesPointer,
      violations,
    );
    if (list_categories != null) {
      final decoded_categories = <String>[];
      for (var i = 0; i < list_categories.length; i++) {
        final path_categories = categoriesPointer + '[$i]';
        final element_categories = _boundaryAs<String>(
          list_categories[i],
          path_categories,
          violations,
        );
        if (element_categories != null) {
          decoded_categories.add(element_categories);
        }
      }
      _categories = decoded_categories;
    }
    final Object? raw_destination = rawMap['destination'];
    String? _destination;
    if (raw_destination != null) {
      _destination = _boundaryAs<String>(
        raw_destination,
        destinationPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<TracingSettings>(
        targetType: 'TracingSettings',
        violations: violations,
      );
    }
    return BoundaryOk<TracingSettings>(
      TracingSettings.fromTrusted(
        categories: _categories!,
        destination: _destination,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding TracingSettings',
      );
    }
    final map = <String, Object?>{};
    map['categories'] = this.categories;
    final _destination = this.destination;
    if (_destination != null) {
      map['destination'] = _destination;
    }
    return map;
  }

  static ZorphyBoundaryResult<TracingSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return TracingSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [TracingSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<TracingSettings, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      categoriesPointer => ZorphyLens<TracingSettings, Object?>(
        path: categoriesPointer,
        get: (root) => root.categories,
        set: (root, value) => root.copyWith(categories: value as List<String>),
      ),
      destinationPointer => ZorphyLens<TracingSettings, Object?>(
        path: destinationPointer,
        get: (root) => root.destination,
        set: (root, value) => root.copyWith(destination: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class TracingSettingsCopyWith {
  TracingSettings call({
    List<String>? categories,
    Object? destination = _sentinel,
  });
}

final class _TracingSettingsCopyWith implements TracingSettingsCopyWith {
  const _TracingSettingsCopyWith(this._value);

  final TracingSettings _value;

  @override
  TracingSettings call({Object? categories, Object? destination = _sentinel}) {
    _value;
    return TracingSettings.fromTrusted(
      categories: categories == null
          ? _value.categories
          : categories as List<String>,
      destination: _zorphyCopyWithIdentical(destination, _sentinel)
          ? _value.destination
          : destination as String?,
    );
  }
}

class TracingSettingsMockData {
  TracingSettingsMockData._();

  static TracingSettings single({int seed = 0, int depth = 0}) {
    return TracingSettings.fromTrusted(
      categories: ['categories-${seed}'],
      destination: 'destination-${seed}',
    );
  }

  static TracingSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<TracingSettings> list({int count = 10}) {
    return List<TracingSettings>.generate(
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

/// Typed lenses over [TracingSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `TracingSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class TracingSettingsLenses {
  const TracingSettingsLenses();

  ZorphyLens<TracingSettings, List<String>> get categories =>
      const ZorphyLens<TracingSettings, List<String>>(
        path: TracingSettings.categoriesPointer,
        get: _getCategories,
        set: _setCategories,
      );

  static List<String> _getCategories(TracingSettings root) => root.categories;

  static TracingSettings _setCategories(
    TracingSettings root,
    List<String> value,
  ) => root.copyWith(categories: value);

  ZorphyLens<TracingSettings, String?> get destination =>
      const ZorphyLens<TracingSettings, String?>(
        path: TracingSettings.destinationPointer,
        get: _getDestination,
        set: _setDestination,
      );

  static String? _getDestination(TracingSettings root) => root.destination;

  static TracingSettings _setDestination(TracingSettings root, String? value) =>
      root.copyWith(destination: value);
}

/// Typed field descriptors over [TracingSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `TracingSettingsFields.all`.
abstract final class TracingSettingsFields {
  static const ZorphyField<TracingSettings, List<String>> categories =
      ZorphyField<TracingSettings, List<String>>(
        name: 'categories',
        jsonKey: 'categories',
        pointer: TracingSettings.categoriesPointer,
        get: _getCategories,
        set: _setCategories,
      );

  static const ZorphyField<TracingSettings, String?> destination =
      ZorphyField<TracingSettings, String?>(
        name: 'destination',
        jsonKey: 'destination',
        pointer: TracingSettings.destinationPointer,
        get: _getDestination,
        set: _setDestination,
      );

  static final List<ZorphyField<TracingSettings, Object?>> all =
      List.unmodifiable([categories.asObject, destination.asObject]);

  static List<String> _getCategories(TracingSettings root) => root.categories;

  static TracingSettings _setCategories(
    TracingSettings root,
    List<String> value,
  ) => root.copyWith(categories: value);

  static String? _getDestination(TracingSettings root) => root.destination;

  static TracingSettings _setDestination(TracingSettings root, String? value) =>
      root.copyWith(destination: value);
}

/// The reflection-free value descriptor for [TracingSettings] (arrrrny/zorphy#1167).
final class _TracingSettingsDescriptor
    implements ZorphyValueDescriptor<TracingSettings> {
  const _TracingSettingsDescriptor._();

  String get typeName {
    return 'TracingSettings';
  }

  List<Field<TracingSettings, Object?>> get fields {
    return [
      Field<TracingSettings, Object?>(
        'categories',
        (entity) => entity.categories,
        (entity, value) => entity.copyWith(categories: value as List<String>),
      ),
      Field<TracingSettings, Object?>(
        'destination',
        (entity) => entity.destination,
        (entity, value) => entity.copyWith(destination: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(TracingSettings entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<TracingSettings> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return TracingSettings.fromWire(raw, mode: mode);
  }

  Field<TracingSettings, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
