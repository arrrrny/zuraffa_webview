// dart format width=80
part of 'configure_tracing_intent.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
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

/// Typed lenses over [ConfigureTracingIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ConfigureTracingIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ConfigureTracingIntentLenses {
  const ConfigureTracingIntentLenses();

  ZorphyLens<ConfigureTracingIntent, List<String>> get categories =>
      const ZorphyLens<ConfigureTracingIntent, List<String>>(
        path: ConfigureTracingIntent.categoriesPointer,
        get: _getCategories,
        set: _setCategories,
      );

  static List<String> _getCategories(ConfigureTracingIntent root) =>
      root.categories;

  static ConfigureTracingIntent _setCategories(
    ConfigureTracingIntent root,
    List<String> value,
  ) => root.copyWith(categories: value);

  ZorphyLens<ConfigureTracingIntent, String?> get destination =>
      const ZorphyLens<ConfigureTracingIntent, String?>(
        path: ConfigureTracingIntent.destinationPointer,
        get: _getDestination,
        set: _setDestination,
      );

  static String? _getDestination(ConfigureTracingIntent root) =>
      root.destination;

  static ConfigureTracingIntent _setDestination(
    ConfigureTracingIntent root,
    String? value,
  ) => root.copyWith(destination: value);
}

final class ConfigureTracingIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ConfigureTracingIntent({required List<String> categories, this.destination})
    : categories = List<String>.unmodifiable(categories);

  final List<String> categories;

  final String? destination;

  static const ZorphyIntentDescriptor<ConfigureTracingIntent> descriptor =
      _ConfigureTracingIntentDescriptor._();

  static const ConfigureTracingIntentLenses lenses =
      ConfigureTracingIntentLenses();

  static const String categoriesPointer = '/categories';

  static const String destinationPointer = '/destination';

  static ZorphyBoundaryResult<ConfigureTracingIntent> fromWire(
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
      return BoundaryErr<ConfigureTracingIntent>(
        targetType: 'ConfigureTracingIntent',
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
    final Object? tag = rawMap['kind'];
    if (tag != 'configure_tracing_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'configure_tracing_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'categories', 'destination', 'kind'}.contains(key)) {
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
      '/categories',
      violations,
    );
    if (list_categories != null) {
      final decoded_categories = <String>[];
      for (var i = 0; i < list_categories.length; i++) {
        final path_categories = '/categories' + '[$i]';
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
        '/destination',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ConfigureTracingIntent>(
        targetType: 'ConfigureTracingIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ConfigureTracingIntent>(
      ConfigureTracingIntent(
        categories: _categories!,
        destination: _destination,
      ),
    );
  }

  String get intentName => r'ConfigureTracingIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'configure_tracing_intent',
      'categories': this.categories,
      'destination': (() {
        final _destination = this.destination;
        return _destination == null ? null : _destination;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'categories': this.categories,
    'destination': (() {
      final _destination = this.destination;
      return _destination == null ? null : _destination;
    })(),
  });

  ConfigureTracingIntentCopyWith get copyWith =>
      _ConfigureTracingIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ConfigureTracingIntent &&
        ZorphyCollections.equals(this.categories, other.categories) &&
        this.destination == other.destination;
  }

  @override
  int get hashCode =>
      Object.hashAll([ZorphyCollections.hash(categories), destination]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ConfigureTracingIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ConfigureTracingIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      categoriesPointer => ZorphyLens<ConfigureTracingIntent, Object?>(
        path: categoriesPointer,
        get: (root) => root.categories,
        set: (root, value) => root.copyWith(categories: value as List<String>),
      ),
      destinationPointer => ZorphyLens<ConfigureTracingIntent, Object?>(
        path: destinationPointer,
        get: (root) => root.destination,
        set: (root, value) => root.copyWith(destination: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class ConfigureTracingIntentCopyWith {
  ConfigureTracingIntent call({List<String>? categories, String? destination});
}

final class _ConfigureTracingIntentCopyWith
    implements ConfigureTracingIntentCopyWith {
  const _ConfigureTracingIntentCopyWith(this._value);

  final ConfigureTracingIntent _value;

  @override
  ConfigureTracingIntent call({
    Object? categories,
    Object? destination = _sentinel,
  }) {
    _value;
    return ConfigureTracingIntent(
      categories: categories == null
          ? _value.categories
          : categories as List<String>,
      destination: _zorphyCopyWithIdentical(destination, _sentinel)
          ? _value.destination
          : destination as String?,
    );
  }
}

class _ConfigureTracingIntentDescriptor
    implements ZorphyIntentDescriptor<ConfigureTracingIntent> {
  const _ConfigureTracingIntentDescriptor._();

  String get intentName => r'ConfigureTracingIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ConfigureTracingIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ConfigureTracingIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ConfigureTracingIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ConfigureTracingIntentMockData {
  ConfigureTracingIntentMockData._();

  static ConfigureTracingIntent single({int seed = 0, int depth = 0}) {
    return ConfigureTracingIntent(
      categories: ['categories-${seed}'],
      destination: 'destination-${seed}',
    );
  }

  static ConfigureTracingIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ConfigureTracingIntent> list({int count = 10}) {
    return List<ConfigureTracingIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ConfigureTracingIntentWireFixtures {
  ConfigureTracingIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ConfigureTracingIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('categories'));
    maps.add(Map<String, Object?>.of(base)..['categories'] = 'not-a-list');
    maps.add(Map<String, Object?>.of(base)..['destination'] = 12345);
    return maps;
  }
}

final class ConfigureTracingIntentWireCodecs {
  ConfigureTracingIntentWireCodecs._();

  static final ZorphyWireCodecTable<ConfigureTracingIntent> table =
      ZorphyWireCodecTable<ConfigureTracingIntent>(
        <ZorphyWireCodecEntry<ConfigureTracingIntent>>[
          ZorphyWireCodecEntry<ConfigureTracingIntent>(
            typeName: 'configure_tracing_intent',
            matches: (Object? value) => value is ConfigureTracingIntent,
            encode: (ConfigureTracingIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ConfigureTracingIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
