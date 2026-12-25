// dart format width=80
part of 'read_storage_intent.dart';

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

/// Typed lenses over [ReadStorageIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadStorageIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadStorageIntentLenses {
  const ReadStorageIntentLenses();

  ZorphyLens<ReadStorageIntent, String> get webViewId =>
      const ZorphyLens<ReadStorageIntent, String>(
        path: ReadStorageIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReadStorageIntent root) => root.webViewId;

  static ReadStorageIntent _setWebViewId(
    ReadStorageIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ReadStorageIntent, String> get area =>
      const ZorphyLens<ReadStorageIntent, String>(
        path: ReadStorageIntent.areaPointer,
        get: _getArea,
        set: _setArea,
      );

  static String _getArea(ReadStorageIntent root) => root.area;

  static ReadStorageIntent _setArea(ReadStorageIntent root, String value) =>
      root.copyWith(area: value);

  ZorphyLens<ReadStorageIntent, String?> get origin =>
      const ZorphyLens<ReadStorageIntent, String?>(
        path: ReadStorageIntent.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String? _getOrigin(ReadStorageIntent root) => root.origin;

  static ReadStorageIntent _setOrigin(ReadStorageIntent root, String? value) =>
      root.copyWith(origin: value);
}

final class ReadStorageIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadStorageIntent({required this.webViewId, required this.area, this.origin});

  final String webViewId;

  final String area;

  final String? origin;

  static const ZorphyIntentDescriptor<ReadStorageIntent> descriptor =
      _ReadStorageIntentDescriptor._();

  static const ReadStorageIntentLenses lenses = ReadStorageIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String areaPointer = '/area';

  static const String originPointer = '/origin';

  static ZorphyBoundaryResult<ReadStorageIntent> fromWire(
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
      return BoundaryErr<ReadStorageIntent>(
        targetType: 'ReadStorageIntent',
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
    if (tag != 'read_storage_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_storage_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'area', 'origin', 'kind'}.contains(key)) {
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
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      '/webViewId',
      violations,
    );
    final Object? raw_area = rawMap['area'];
    final String? _area = _boundaryAs<String>(raw_area, '/area', violations);
    final Object? raw_origin = rawMap['origin'];
    String? _origin;
    if (raw_origin != null) {
      _origin = _boundaryAs<String>(raw_origin, '/origin', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ReadStorageIntent>(
        targetType: 'ReadStorageIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadStorageIntent>(
      ReadStorageIntent(webViewId: _webViewId!, area: _area!, origin: _origin),
    );
  }

  String get intentName => r'ReadStorageIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_storage_intent',
      'webViewId': this.webViewId,
      'area': this.area,
      'origin': (() {
        final _origin = this.origin;
        return _origin == null ? null : _origin;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'area': this.area,
    'origin': (() {
      final _origin = this.origin;
      return _origin == null ? null : _origin;
    })(),
  });

  ReadStorageIntentCopyWith get copyWith => _ReadStorageIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadStorageIntent &&
        this.webViewId == other.webViewId &&
        this.area == other.area &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, area, origin]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadStorageIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadStorageIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReadStorageIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      areaPointer => ZorphyLens<ReadStorageIntent, Object?>(
        path: areaPointer,
        get: (root) => root.area,
        set: (root, value) => root.copyWith(area: value as String),
      ),
      originPointer => ZorphyLens<ReadStorageIntent, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadStorageIntentCopyWith {
  ReadStorageIntent call({String? webViewId, String? area, String? origin});
}

final class _ReadStorageIntentCopyWith implements ReadStorageIntentCopyWith {
  const _ReadStorageIntentCopyWith(this._value);

  final ReadStorageIntent _value;

  @override
  ReadStorageIntent call({
    Object? webViewId,
    Object? area,
    Object? origin = _sentinel,
  }) {
    _value;
    return ReadStorageIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      area: area == null ? _value.area : area as String,
      origin: _zorphyCopyWithIdentical(origin, _sentinel)
          ? _value.origin
          : origin as String?,
    );
  }
}

class _ReadStorageIntentDescriptor
    implements ZorphyIntentDescriptor<ReadStorageIntent> {
  const _ReadStorageIntentDescriptor._();

  String get intentName => r'ReadStorageIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadStorageIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadStorageIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadStorageIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadStorageIntentMockData {
  ReadStorageIntentMockData._();

  static ReadStorageIntent single({int seed = 0, int depth = 0}) {
    return ReadStorageIntent(
      webViewId: 'webviewid-${seed}',
      area: 'area-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static ReadStorageIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadStorageIntent> list({int count = 10}) {
    return List<ReadStorageIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadStorageIntentWireFixtures {
  ReadStorageIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadStorageIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('area'));
    maps.add(Map<String, Object?>.of(base)..['area'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['origin'] = 12345);
    return maps;
  }
}

final class ReadStorageIntentWireCodecs {
  ReadStorageIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadStorageIntent> table =
      ZorphyWireCodecTable<ReadStorageIntent>(
        <ZorphyWireCodecEntry<ReadStorageIntent>>[
          ZorphyWireCodecEntry<ReadStorageIntent>(
            typeName: 'read_storage_intent',
            matches: (Object? value) => value is ReadStorageIntent,
            encode: (ReadStorageIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadStorageIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
