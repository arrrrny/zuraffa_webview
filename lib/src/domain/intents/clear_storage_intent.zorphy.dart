// dart format width=80
part of 'clear_storage_intent.dart';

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

/// Typed lenses over [ClearStorageIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ClearStorageIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ClearStorageIntentLenses {
  const ClearStorageIntentLenses();

  ZorphyLens<ClearStorageIntent, String> get webViewId =>
      const ZorphyLens<ClearStorageIntent, String>(
        path: ClearStorageIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ClearStorageIntent root) => root.webViewId;

  static ClearStorageIntent _setWebViewId(
    ClearStorageIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ClearStorageIntent, String> get area =>
      const ZorphyLens<ClearStorageIntent, String>(
        path: ClearStorageIntent.areaPointer,
        get: _getArea,
        set: _setArea,
      );

  static String _getArea(ClearStorageIntent root) => root.area;

  static ClearStorageIntent _setArea(ClearStorageIntent root, String value) =>
      root.copyWith(area: value);

  ZorphyLens<ClearStorageIntent, String?> get origin =>
      const ZorphyLens<ClearStorageIntent, String?>(
        path: ClearStorageIntent.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String? _getOrigin(ClearStorageIntent root) => root.origin;

  static ClearStorageIntent _setOrigin(
    ClearStorageIntent root,
    String? value,
  ) => root.copyWith(origin: value);
}

final class ClearStorageIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ClearStorageIntent({
    required this.webViewId,
    required this.area,
    this.origin,
  });

  final String webViewId;

  final String area;

  final String? origin;

  static const ZorphyIntentDescriptor<ClearStorageIntent> descriptor =
      _ClearStorageIntentDescriptor._();

  static const ClearStorageIntentLenses lenses = ClearStorageIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String areaPointer = '/area';

  static const String originPointer = '/origin';

  static ZorphyBoundaryResult<ClearStorageIntent> fromWire(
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
      return BoundaryErr<ClearStorageIntent>(
        targetType: 'ClearStorageIntent',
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
    if (tag != 'clear_storage_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'clear_storage_intent',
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
      return BoundaryErr<ClearStorageIntent>(
        targetType: 'ClearStorageIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ClearStorageIntent>(
      ClearStorageIntent(webViewId: _webViewId!, area: _area!, origin: _origin),
    );
  }

  String get intentName => r'ClearStorageIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'clear_storage_intent',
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

  ClearStorageIntentCopyWith get copyWith => _ClearStorageIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ClearStorageIntent &&
        this.webViewId == other.webViewId &&
        this.area == other.area &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, area, origin]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClearStorageIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClearStorageIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ClearStorageIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      areaPointer => ZorphyLens<ClearStorageIntent, Object?>(
        path: areaPointer,
        get: (root) => root.area,
        set: (root, value) => root.copyWith(area: value as String),
      ),
      originPointer => ZorphyLens<ClearStorageIntent, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class ClearStorageIntentCopyWith {
  ClearStorageIntent call({String? webViewId, String? area, String? origin});
}

final class _ClearStorageIntentCopyWith implements ClearStorageIntentCopyWith {
  const _ClearStorageIntentCopyWith(this._value);

  final ClearStorageIntent _value;

  @override
  ClearStorageIntent call({
    Object? webViewId,
    Object? area,
    Object? origin = _sentinel,
  }) {
    _value;
    return ClearStorageIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      area: area == null ? _value.area : area as String,
      origin: _zorphyCopyWithIdentical(origin, _sentinel)
          ? _value.origin
          : origin as String?,
    );
  }
}

class _ClearStorageIntentDescriptor
    implements ZorphyIntentDescriptor<ClearStorageIntent> {
  const _ClearStorageIntentDescriptor._();

  String get intentName => r'ClearStorageIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ClearStorageIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ClearStorageIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ClearStorageIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ClearStorageIntentMockData {
  ClearStorageIntentMockData._();

  static ClearStorageIntent single({int seed = 0, int depth = 0}) {
    return ClearStorageIntent(
      webViewId: 'webviewid-${seed}',
      area: 'area-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static ClearStorageIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClearStorageIntent> list({int count = 10}) {
    return List<ClearStorageIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClearStorageIntentWireFixtures {
  ClearStorageIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ClearStorageIntentMockData.single(seed: seed).toWire();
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

final class ClearStorageIntentWireCodecs {
  ClearStorageIntentWireCodecs._();

  static final ZorphyWireCodecTable<ClearStorageIntent> table =
      ZorphyWireCodecTable<ClearStorageIntent>(
        <ZorphyWireCodecEntry<ClearStorageIntent>>[
          ZorphyWireCodecEntry<ClearStorageIntent>(
            typeName: 'clear_storage_intent',
            matches: (Object? value) => value is ClearStorageIntent,
            encode: (ClearStorageIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ClearStorageIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
