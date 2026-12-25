// dart format width=80
part of 'read_cookies_intent.dart';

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

/// Typed lenses over [ReadCookiesIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadCookiesIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadCookiesIntentLenses {
  const ReadCookiesIntentLenses();

  ZorphyLens<ReadCookiesIntent, String> get webViewId =>
      const ZorphyLens<ReadCookiesIntent, String>(
        path: ReadCookiesIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReadCookiesIntent root) => root.webViewId;

  static ReadCookiesIntent _setWebViewId(
    ReadCookiesIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ReadCookiesIntent, String> get url =>
      const ZorphyLens<ReadCookiesIntent, String>(
        path: ReadCookiesIntent.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(ReadCookiesIntent root) => root.url;

  static ReadCookiesIntent _setUrl(ReadCookiesIntent root, String value) =>
      root.copyWith(url: value);
}

final class ReadCookiesIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadCookiesIntent({required this.webViewId, required this.url});

  final String webViewId;

  final String url;

  static const ZorphyIntentDescriptor<ReadCookiesIntent> descriptor =
      _ReadCookiesIntentDescriptor._();

  static const ReadCookiesIntentLenses lenses = ReadCookiesIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String urlPointer = '/url';

  static ZorphyBoundaryResult<ReadCookiesIntent> fromWire(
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
      return BoundaryErr<ReadCookiesIntent>(
        targetType: 'ReadCookiesIntent',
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
    if (tag != 'read_cookies_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_cookies_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'url', 'kind'}.contains(key)) {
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
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, '/url', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<ReadCookiesIntent>(
        targetType: 'ReadCookiesIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadCookiesIntent>(
      ReadCookiesIntent(webViewId: _webViewId!, url: _url!),
    );
  }

  String get intentName => r'ReadCookiesIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_cookies_intent',
      'webViewId': this.webViewId,
      'url': this.url,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'url': this.url,
  });

  ReadCookiesIntentCopyWith get copyWith => _ReadCookiesIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadCookiesIntent &&
        this.webViewId == other.webViewId &&
        this.url == other.url;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, url]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadCookiesIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadCookiesIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReadCookiesIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      urlPointer => ZorphyLens<ReadCookiesIntent, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadCookiesIntentCopyWith {
  ReadCookiesIntent call({String? webViewId, String? url});
}

final class _ReadCookiesIntentCopyWith implements ReadCookiesIntentCopyWith {
  const _ReadCookiesIntentCopyWith(this._value);

  final ReadCookiesIntent _value;

  @override
  ReadCookiesIntent call({Object? webViewId, Object? url}) {
    _value;
    return ReadCookiesIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      url: url == null ? _value.url : url as String,
    );
  }
}

class _ReadCookiesIntentDescriptor
    implements ZorphyIntentDescriptor<ReadCookiesIntent> {
  const _ReadCookiesIntentDescriptor._();

  String get intentName => r'ReadCookiesIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadCookiesIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadCookiesIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadCookiesIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadCookiesIntentMockData {
  ReadCookiesIntentMockData._();

  static ReadCookiesIntent single({int seed = 0, int depth = 0}) {
    return ReadCookiesIntent(
      webViewId: 'webviewid-${seed}',
      url: 'url-${seed}',
    );
  }

  static ReadCookiesIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadCookiesIntent> list({int count = 10}) {
    return List<ReadCookiesIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadCookiesIntentWireFixtures {
  ReadCookiesIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadCookiesIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('url'));
    maps.add(Map<String, Object?>.of(base)..['url'] = 12345);
    return maps;
  }
}

final class ReadCookiesIntentWireCodecs {
  ReadCookiesIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadCookiesIntent> table =
      ZorphyWireCodecTable<ReadCookiesIntent>(
        <ZorphyWireCodecEntry<ReadCookiesIntent>>[
          ZorphyWireCodecEntry<ReadCookiesIntent>(
            typeName: 'read_cookies_intent',
            matches: (Object? value) => value is ReadCookiesIntent,
            encode: (ReadCookiesIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadCookiesIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
