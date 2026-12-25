// dart format width=80
part of 'write_storage_intent.dart';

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

/// Typed lenses over [WriteStorageIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WriteStorageIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WriteStorageIntentLenses {
  const WriteStorageIntentLenses();

  ZorphyLens<WriteStorageIntent, String> get webViewId =>
      const ZorphyLens<WriteStorageIntent, String>(
        path: WriteStorageIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(WriteStorageIntent root) => root.webViewId;

  static WriteStorageIntent _setWebViewId(
    WriteStorageIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<WriteStorageIntent, String> get area =>
      const ZorphyLens<WriteStorageIntent, String>(
        path: WriteStorageIntent.areaPointer,
        get: _getArea,
        set: _setArea,
      );

  static String _getArea(WriteStorageIntent root) => root.area;

  static WriteStorageIntent _setArea(WriteStorageIntent root, String value) =>
      root.copyWith(area: value);

  ZorphyLens<WriteStorageIntent, String> get entriesJson =>
      const ZorphyLens<WriteStorageIntent, String>(
        path: WriteStorageIntent.entriesJsonPointer,
        get: _getEntriesJson,
        set: _setEntriesJson,
      );

  static String _getEntriesJson(WriteStorageIntent root) => root.entriesJson;

  static WriteStorageIntent _setEntriesJson(
    WriteStorageIntent root,
    String value,
  ) => root.copyWith(entriesJson: value);

  ZorphyLens<WriteStorageIntent, String?> get origin =>
      const ZorphyLens<WriteStorageIntent, String?>(
        path: WriteStorageIntent.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String? _getOrigin(WriteStorageIntent root) => root.origin;

  static WriteStorageIntent _setOrigin(
    WriteStorageIntent root,
    String? value,
  ) => root.copyWith(origin: value);
}

final class WriteStorageIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  WriteStorageIntent({
    required this.webViewId,
    required this.area,
    required this.entriesJson,
    this.origin,
  });

  final String webViewId;

  final String area;

  final String entriesJson;

  final String? origin;

  static const ZorphyIntentDescriptor<WriteStorageIntent> descriptor =
      _WriteStorageIntentDescriptor._();

  static const WriteStorageIntentLenses lenses = WriteStorageIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String areaPointer = '/area';

  static const String entriesJsonPointer = '/entriesJson';

  static const String originPointer = '/origin';

  static ZorphyBoundaryResult<WriteStorageIntent> fromWire(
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
      return BoundaryErr<WriteStorageIntent>(
        targetType: 'WriteStorageIntent',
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
    if (tag != 'write_storage_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'write_storage_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'area',
          'entriesJson',
          'origin',
          'kind',
        }.contains(key)) {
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
    final Object? raw_entriesJson = rawMap['entriesJson'];
    final String? _entriesJson = _boundaryAs<String>(
      raw_entriesJson,
      '/entriesJson',
      violations,
    );
    final Object? raw_origin = rawMap['origin'];
    String? _origin;
    if (raw_origin != null) {
      _origin = _boundaryAs<String>(raw_origin, '/origin', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WriteStorageIntent>(
        targetType: 'WriteStorageIntent',
        violations: violations,
      );
    }
    return BoundaryOk<WriteStorageIntent>(
      WriteStorageIntent(
        webViewId: _webViewId!,
        area: _area!,
        entriesJson: _entriesJson!,
        origin: _origin,
      ),
    );
  }

  String get intentName => r'WriteStorageIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'write_storage_intent',
      'webViewId': this.webViewId,
      'area': this.area,
      'entriesJson': this.entriesJson,
      'origin': (() {
        final _origin = this.origin;
        return _origin == null ? null : _origin;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'area': this.area,
    'entriesJson': this.entriesJson,
    'origin': (() {
      final _origin = this.origin;
      return _origin == null ? null : _origin;
    })(),
  });

  WriteStorageIntentCopyWith get copyWith => _WriteStorageIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is WriteStorageIntent &&
        this.webViewId == other.webViewId &&
        this.area == other.area &&
        this.entriesJson == other.entriesJson &&
        this.origin == other.origin;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, area, entriesJson, origin]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WriteStorageIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WriteStorageIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<WriteStorageIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      areaPointer => ZorphyLens<WriteStorageIntent, Object?>(
        path: areaPointer,
        get: (root) => root.area,
        set: (root, value) => root.copyWith(area: value as String),
      ),
      entriesJsonPointer => ZorphyLens<WriteStorageIntent, Object?>(
        path: entriesJsonPointer,
        get: (root) => root.entriesJson,
        set: (root, value) => root.copyWith(entriesJson: value as String),
      ),
      originPointer => ZorphyLens<WriteStorageIntent, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WriteStorageIntentCopyWith {
  WriteStorageIntent call({
    String? webViewId,
    String? area,
    String? entriesJson,
    String? origin,
  });
}

final class _WriteStorageIntentCopyWith implements WriteStorageIntentCopyWith {
  const _WriteStorageIntentCopyWith(this._value);

  final WriteStorageIntent _value;

  @override
  WriteStorageIntent call({
    Object? webViewId,
    Object? area,
    Object? entriesJson,
    Object? origin = _sentinel,
  }) {
    _value;
    return WriteStorageIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      area: area == null ? _value.area : area as String,
      entriesJson: entriesJson == null
          ? _value.entriesJson
          : entriesJson as String,
      origin: _zorphyCopyWithIdentical(origin, _sentinel)
          ? _value.origin
          : origin as String?,
    );
  }
}

class _WriteStorageIntentDescriptor
    implements ZorphyIntentDescriptor<WriteStorageIntent> {
  const _WriteStorageIntentDescriptor._();

  String get intentName => r'WriteStorageIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<WriteStorageIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<WriteStorageIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return WriteStorageIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class WriteStorageIntentMockData {
  WriteStorageIntentMockData._();

  static WriteStorageIntent single({int seed = 0, int depth = 0}) {
    return WriteStorageIntent(
      webViewId: 'webviewid-${seed}',
      area: 'area-${seed}',
      entriesJson: 'entriesjson-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static WriteStorageIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WriteStorageIntent> list({int count = 10}) {
    return List<WriteStorageIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class WriteStorageIntentWireFixtures {
  WriteStorageIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return WriteStorageIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('area'));
    maps.add(Map<String, Object?>.of(base)..['area'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('entriesJson'));
    maps.add(Map<String, Object?>.of(base)..['entriesJson'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['origin'] = 12345);
    return maps;
  }
}

final class WriteStorageIntentWireCodecs {
  WriteStorageIntentWireCodecs._();

  static final ZorphyWireCodecTable<WriteStorageIntent> table =
      ZorphyWireCodecTable<WriteStorageIntent>(
        <ZorphyWireCodecEntry<WriteStorageIntent>>[
          ZorphyWireCodecEntry<WriteStorageIntent>(
            typeName: 'write_storage_intent',
            matches: (Object? value) => value is WriteStorageIntent,
            encode: (WriteStorageIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                WriteStorageIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
