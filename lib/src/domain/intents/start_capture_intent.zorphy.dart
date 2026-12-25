// dart format width=80
part of 'start_capture_intent.dart';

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

/// Typed lenses over [StartCaptureIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StartCaptureIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StartCaptureIntentLenses {
  const StartCaptureIntentLenses();

  ZorphyLens<StartCaptureIntent, String> get webViewId =>
      const ZorphyLens<StartCaptureIntent, String>(
        path: StartCaptureIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(StartCaptureIntent root) => root.webViewId;

  static StartCaptureIntent _setWebViewId(
    StartCaptureIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<StartCaptureIntent, int?> get capacity =>
      const ZorphyLens<StartCaptureIntent, int?>(
        path: StartCaptureIntent.capacityPointer,
        get: _getCapacity,
        set: _setCapacity,
      );

  static int? _getCapacity(StartCaptureIntent root) => root.capacity;

  static StartCaptureIntent _setCapacity(StartCaptureIntent root, int? value) =>
      root.copyWith(capacity: value);

  ZorphyLens<StartCaptureIntent, int?> get bodyByteLimit =>
      const ZorphyLens<StartCaptureIntent, int?>(
        path: StartCaptureIntent.bodyByteLimitPointer,
        get: _getBodyByteLimit,
        set: _setBodyByteLimit,
      );

  static int? _getBodyByteLimit(StartCaptureIntent root) => root.bodyByteLimit;

  static StartCaptureIntent _setBodyByteLimit(
    StartCaptureIntent root,
    int? value,
  ) => root.copyWith(bodyByteLimit: value);
}

final class StartCaptureIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartCaptureIntent({
    required this.webViewId,
    this.capacity,
    this.bodyByteLimit,
  });

  final String webViewId;

  final int? capacity;

  final int? bodyByteLimit;

  static const ZorphyIntentDescriptor<StartCaptureIntent> descriptor =
      _StartCaptureIntentDescriptor._();

  static const StartCaptureIntentLenses lenses = StartCaptureIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String capacityPointer = '/capacity';

  static const String bodyByteLimitPointer = '/bodyByteLimit';

  static ZorphyBoundaryResult<StartCaptureIntent> fromWire(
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
      return BoundaryErr<StartCaptureIntent>(
        targetType: 'StartCaptureIntent',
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
    if (tag != 'start_capture_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'start_capture_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'capacity',
          'bodyByteLimit',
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
    final Object? raw_capacity = rawMap['capacity'];
    int? _capacity;
    if (raw_capacity != null) {
      _capacity = _boundaryAs<int>(raw_capacity, '/capacity', violations);
    }
    final Object? raw_bodyByteLimit = rawMap['bodyByteLimit'];
    int? _bodyByteLimit;
    if (raw_bodyByteLimit != null) {
      _bodyByteLimit = _boundaryAs<int>(
        raw_bodyByteLimit,
        '/bodyByteLimit',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<StartCaptureIntent>(
        targetType: 'StartCaptureIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartCaptureIntent>(
      StartCaptureIntent(
        webViewId: _webViewId!,
        capacity: _capacity,
        bodyByteLimit: _bodyByteLimit,
      ),
    );
  }

  String get intentName => r'StartCaptureIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'start_capture_intent',
      'webViewId': this.webViewId,
      'capacity': (() {
        final _capacity = this.capacity;
        return _capacity == null ? null : _capacity;
      })(),
      'bodyByteLimit': (() {
        final _bodyByteLimit = this.bodyByteLimit;
        return _bodyByteLimit == null ? null : _bodyByteLimit;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'capacity': (() {
      final _capacity = this.capacity;
      return _capacity == null ? null : _capacity;
    })(),
    'bodyByteLimit': (() {
      final _bodyByteLimit = this.bodyByteLimit;
      return _bodyByteLimit == null ? null : _bodyByteLimit;
    })(),
  });

  StartCaptureIntentCopyWith get copyWith => _StartCaptureIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StartCaptureIntent &&
        this.webViewId == other.webViewId &&
        this.capacity == other.capacity &&
        this.bodyByteLimit == other.bodyByteLimit;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, capacity, bodyByteLimit]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StartCaptureIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StartCaptureIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<StartCaptureIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      capacityPointer => ZorphyLens<StartCaptureIntent, Object?>(
        path: capacityPointer,
        get: (root) => root.capacity,
        set: (root, value) => root.copyWith(capacity: value as int?),
      ),
      bodyByteLimitPointer => ZorphyLens<StartCaptureIntent, Object?>(
        path: bodyByteLimitPointer,
        get: (root) => root.bodyByteLimit,
        set: (root, value) => root.copyWith(bodyByteLimit: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class StartCaptureIntentCopyWith {
  StartCaptureIntent call({
    String? webViewId,
    int? capacity,
    int? bodyByteLimit,
  });
}

final class _StartCaptureIntentCopyWith implements StartCaptureIntentCopyWith {
  const _StartCaptureIntentCopyWith(this._value);

  final StartCaptureIntent _value;

  @override
  StartCaptureIntent call({
    Object? webViewId,
    Object? capacity = _sentinel,
    Object? bodyByteLimit = _sentinel,
  }) {
    _value;
    return StartCaptureIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      capacity: _zorphyCopyWithIdentical(capacity, _sentinel)
          ? _value.capacity
          : capacity as int?,
      bodyByteLimit: _zorphyCopyWithIdentical(bodyByteLimit, _sentinel)
          ? _value.bodyByteLimit
          : bodyByteLimit as int?,
    );
  }
}

class _StartCaptureIntentDescriptor
    implements ZorphyIntentDescriptor<StartCaptureIntent> {
  const _StartCaptureIntentDescriptor._();

  String get intentName => r'StartCaptureIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartCaptureIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartCaptureIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartCaptureIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StartCaptureIntentMockData {
  StartCaptureIntentMockData._();

  static StartCaptureIntent single({int seed = 0, int depth = 0}) {
    return StartCaptureIntent(
      webViewId: 'webviewid-${seed}',
      capacity: seed % 97 + 426,
      bodyByteLimit: seed % 97 + 665,
    );
  }

  static StartCaptureIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartCaptureIntent> list({int count = 10}) {
    return List<StartCaptureIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartCaptureIntentWireFixtures {
  StartCaptureIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartCaptureIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['capacity'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['bodyByteLimit'] = 'not-an-int');
    return maps;
  }
}

final class StartCaptureIntentWireCodecs {
  StartCaptureIntentWireCodecs._();

  static final ZorphyWireCodecTable<StartCaptureIntent> table =
      ZorphyWireCodecTable<StartCaptureIntent>(
        <ZorphyWireCodecEntry<StartCaptureIntent>>[
          ZorphyWireCodecEntry<StartCaptureIntent>(
            typeName: 'start_capture_intent',
            matches: (Object? value) => value is StartCaptureIntent,
            encode: (StartCaptureIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StartCaptureIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
