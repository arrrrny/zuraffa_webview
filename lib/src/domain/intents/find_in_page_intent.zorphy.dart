// dart format width=80
part of 'find_in_page_intent.dart';

// ignore_for_file: type=lint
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

/// Typed lenses over [FindInPageIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FindInPageIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FindInPageIntentLenses {
  const FindInPageIntentLenses();

  ZorphyLens<FindInPageIntent, String> get webViewId =>
      const ZorphyLens<FindInPageIntent, String>(
        path: FindInPageIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(FindInPageIntent root) => root.webViewId;

  static FindInPageIntent _setWebViewId(FindInPageIntent root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<FindInPageIntent, String> get query =>
      const ZorphyLens<FindInPageIntent, String>(
        path: FindInPageIntent.queryPointer,
        get: _getQuery,
        set: _setQuery,
      );

  static String _getQuery(FindInPageIntent root) => root.query;

  static FindInPageIntent _setQuery(FindInPageIntent root, String value) =>
      root.copyWith(query: value);
}

final class FindInPageIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  FindInPageIntent({required this.webViewId, required this.query});

  final String webViewId;

  final String query;

  static const ZorphyIntentDescriptor<FindInPageIntent> descriptor =
      _FindInPageIntentDescriptor._();

  static const FindInPageIntentLenses lenses = FindInPageIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String queryPointer = '/query';

  static ZorphyBoundaryResult<FindInPageIntent> fromWire(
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
      return BoundaryErr<FindInPageIntent>(
        targetType: 'FindInPageIntent',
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
    if (tag != 'find_in_page_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'find_in_page_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'query', 'kind'}.contains(key)) {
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
    final Object? raw_query = rawMap['query'];
    final String? _query = _boundaryAs<String>(raw_query, '/query', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<FindInPageIntent>(
        targetType: 'FindInPageIntent',
        violations: violations,
      );
    }
    return BoundaryOk<FindInPageIntent>(
      FindInPageIntent(webViewId: _webViewId!, query: _query!),
    );
  }

  String get intentName => r'FindInPageIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'find_in_page_intent',
      'webViewId': this.webViewId,
      'query': this.query,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'query': this.query,
  });

  FindInPageIntentCopyWith get copyWith => _FindInPageIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is FindInPageIntent &&
        this.webViewId == other.webViewId &&
        this.query == other.query;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, query]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FindInPageIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FindInPageIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<FindInPageIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      queryPointer => ZorphyLens<FindInPageIntent, Object?>(
        path: queryPointer,
        get: (root) => root.query,
        set: (root, value) => root.copyWith(query: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class FindInPageIntentCopyWith {
  FindInPageIntent call({String? webViewId, String? query});
}

final class _FindInPageIntentCopyWith implements FindInPageIntentCopyWith {
  const _FindInPageIntentCopyWith(this._value);

  final FindInPageIntent _value;

  @override
  FindInPageIntent call({Object? webViewId, Object? query}) {
    _value;
    return FindInPageIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      query: query == null ? _value.query : query as String,
    );
  }
}

class _FindInPageIntentDescriptor
    implements ZorphyIntentDescriptor<FindInPageIntent> {
  const _FindInPageIntentDescriptor._();

  String get intentName => r'FindInPageIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<FindInPageIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<FindInPageIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return FindInPageIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class FindInPageIntentMockData {
  FindInPageIntentMockData._();

  static FindInPageIntent single({int seed = 0, int depth = 0}) {
    return FindInPageIntent(
      webViewId: 'webviewid-${seed}',
      query: 'query-${seed}',
    );
  }

  static FindInPageIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FindInPageIntent> list({int count = 10}) {
    return List<FindInPageIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class FindInPageIntentWireFixtures {
  FindInPageIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return FindInPageIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('query'));
    maps.add(Map<String, Object?>.of(base)..['query'] = 12345);
    return maps;
  }
}

final class FindInPageIntentWireCodecs {
  FindInPageIntentWireCodecs._();

  static final ZorphyWireCodecTable<FindInPageIntent> table =
      ZorphyWireCodecTable<FindInPageIntent>(
        <ZorphyWireCodecEntry<FindInPageIntent>>[
          ZorphyWireCodecEntry<FindInPageIntent>(
            typeName: 'find_in_page_intent',
            matches: (Object? value) => value is FindInPageIntent,
            encode: (FindInPageIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                FindInPageIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
