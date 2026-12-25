// dart format width=80
part of 'read_captured_exchanges_intent.dart';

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

/// Typed lenses over [ReadCapturedExchangesIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadCapturedExchangesIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadCapturedExchangesIntentLenses {
  const ReadCapturedExchangesIntentLenses();

  ZorphyLens<ReadCapturedExchangesIntent, String> get webViewId =>
      const ZorphyLens<ReadCapturedExchangesIntent, String>(
        path: ReadCapturedExchangesIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReadCapturedExchangesIntent root) =>
      root.webViewId;

  static ReadCapturedExchangesIntent _setWebViewId(
    ReadCapturedExchangesIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ReadCapturedExchangesIntent, int?> get limit =>
      const ZorphyLens<ReadCapturedExchangesIntent, int?>(
        path: ReadCapturedExchangesIntent.limitPointer,
        get: _getLimit,
        set: _setLimit,
      );

  static int? _getLimit(ReadCapturedExchangesIntent root) => root.limit;

  static ReadCapturedExchangesIntent _setLimit(
    ReadCapturedExchangesIntent root,
    int? value,
  ) => root.copyWith(limit: value);
}

final class ReadCapturedExchangesIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadCapturedExchangesIntent({required this.webViewId, this.limit});

  final String webViewId;

  final int? limit;

  static const ZorphyIntentDescriptor<ReadCapturedExchangesIntent> descriptor =
      _ReadCapturedExchangesIntentDescriptor._();

  static const ReadCapturedExchangesIntentLenses lenses =
      ReadCapturedExchangesIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String limitPointer = '/limit';

  static ZorphyBoundaryResult<ReadCapturedExchangesIntent> fromWire(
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
      return BoundaryErr<ReadCapturedExchangesIntent>(
        targetType: 'ReadCapturedExchangesIntent',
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
    if (tag != 'read_captured_exchanges_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_captured_exchanges_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'limit', 'kind'}.contains(key)) {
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
    final Object? raw_limit = rawMap['limit'];
    int? _limit;
    if (raw_limit != null) {
      _limit = _boundaryAs<int>(raw_limit, '/limit', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ReadCapturedExchangesIntent>(
        targetType: 'ReadCapturedExchangesIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadCapturedExchangesIntent>(
      ReadCapturedExchangesIntent(webViewId: _webViewId!, limit: _limit),
    );
  }

  String get intentName => r'ReadCapturedExchangesIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_captured_exchanges_intent',
      'webViewId': this.webViewId,
      'limit': (() {
        final _limit = this.limit;
        return _limit == null ? null : _limit;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'limit': (() {
      final _limit = this.limit;
      return _limit == null ? null : _limit;
    })(),
  });

  ReadCapturedExchangesIntentCopyWith get copyWith =>
      _ReadCapturedExchangesIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadCapturedExchangesIntent &&
        this.webViewId == other.webViewId &&
        this.limit == other.limit;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, limit]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadCapturedExchangesIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadCapturedExchangesIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReadCapturedExchangesIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      limitPointer => ZorphyLens<ReadCapturedExchangesIntent, Object?>(
        path: limitPointer,
        get: (root) => root.limit,
        set: (root, value) => root.copyWith(limit: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadCapturedExchangesIntentCopyWith {
  ReadCapturedExchangesIntent call({String? webViewId, int? limit});
}

final class _ReadCapturedExchangesIntentCopyWith
    implements ReadCapturedExchangesIntentCopyWith {
  const _ReadCapturedExchangesIntentCopyWith(this._value);

  final ReadCapturedExchangesIntent _value;

  @override
  ReadCapturedExchangesIntent call({
    Object? webViewId,
    Object? limit = _sentinel,
  }) {
    _value;
    return ReadCapturedExchangesIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      limit: _zorphyCopyWithIdentical(limit, _sentinel)
          ? _value.limit
          : limit as int?,
    );
  }
}

class _ReadCapturedExchangesIntentDescriptor
    implements ZorphyIntentDescriptor<ReadCapturedExchangesIntent> {
  const _ReadCapturedExchangesIntentDescriptor._();

  String get intentName => r'ReadCapturedExchangesIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadCapturedExchangesIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadCapturedExchangesIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadCapturedExchangesIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadCapturedExchangesIntentMockData {
  ReadCapturedExchangesIntentMockData._();

  static ReadCapturedExchangesIntent single({int seed = 0, int depth = 0}) {
    return ReadCapturedExchangesIntent(
      webViewId: 'webviewid-${seed}',
      limit: seed % 97 + 443,
    );
  }

  static ReadCapturedExchangesIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadCapturedExchangesIntent> list({int count = 10}) {
    return List<ReadCapturedExchangesIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadCapturedExchangesIntentWireFixtures {
  ReadCapturedExchangesIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadCapturedExchangesIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['limit'] = 'not-an-int');
    return maps;
  }
}

final class ReadCapturedExchangesIntentWireCodecs {
  ReadCapturedExchangesIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadCapturedExchangesIntent> table =
      ZorphyWireCodecTable<ReadCapturedExchangesIntent>(
        <ZorphyWireCodecEntry<ReadCapturedExchangesIntent>>[
          ZorphyWireCodecEntry<ReadCapturedExchangesIntent>(
            typeName: 'read_captured_exchanges_intent',
            matches: (Object? value) => value is ReadCapturedExchangesIntent,
            encode: (ReadCapturedExchangesIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadCapturedExchangesIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
