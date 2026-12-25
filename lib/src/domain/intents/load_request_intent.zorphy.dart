// dart format width=80
part of 'load_request_intent.dart';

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

/// Typed lenses over [LoadRequestIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LoadRequestIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LoadRequestIntentLenses {
  const LoadRequestIntentLenses();

  ZorphyLens<LoadRequestIntent, String> get webViewId =>
      const ZorphyLens<LoadRequestIntent, String>(
        path: LoadRequestIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(LoadRequestIntent root) => root.webViewId;

  static LoadRequestIntent _setWebViewId(
    LoadRequestIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<LoadRequestIntent, String> get loadType =>
      const ZorphyLens<LoadRequestIntent, String>(
        path: LoadRequestIntent.loadTypePointer,
        get: _getLoadType,
        set: _setLoadType,
      );

  static String _getLoadType(LoadRequestIntent root) => root.loadType;

  static LoadRequestIntent _setLoadType(LoadRequestIntent root, String value) =>
      root.copyWith(loadType: value);

  ZorphyLens<LoadRequestIntent, String?> get uri =>
      const ZorphyLens<LoadRequestIntent, String?>(
        path: LoadRequestIntent.uriPointer,
        get: _getUri,
        set: _setUri,
      );

  static String? _getUri(LoadRequestIntent root) => root.uri;

  static LoadRequestIntent _setUri(LoadRequestIntent root, String? value) =>
      root.copyWith(uri: value);

  ZorphyLens<LoadRequestIntent, String> get method =>
      const ZorphyLens<LoadRequestIntent, String>(
        path: LoadRequestIntent.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static String _getMethod(LoadRequestIntent root) => root.method;

  static LoadRequestIntent _setMethod(LoadRequestIntent root, String value) =>
      root.copyWith(method: value);

  ZorphyLens<LoadRequestIntent, String> get headersJson =>
      const ZorphyLens<LoadRequestIntent, String>(
        path: LoadRequestIntent.headersJsonPointer,
        get: _getHeadersJson,
        set: _setHeadersJson,
      );

  static String _getHeadersJson(LoadRequestIntent root) => root.headersJson;

  static LoadRequestIntent _setHeadersJson(
    LoadRequestIntent root,
    String value,
  ) => root.copyWith(headersJson: value);

  ZorphyLens<LoadRequestIntent, String?> get body =>
      const ZorphyLens<LoadRequestIntent, String?>(
        path: LoadRequestIntent.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static String? _getBody(LoadRequestIntent root) => root.body;

  static LoadRequestIntent _setBody(LoadRequestIntent root, String? value) =>
      root.copyWith(body: value);

  ZorphyLens<LoadRequestIntent, String?> get html =>
      const ZorphyLens<LoadRequestIntent, String?>(
        path: LoadRequestIntent.htmlPointer,
        get: _getHtml,
        set: _setHtml,
      );

  static String? _getHtml(LoadRequestIntent root) => root.html;

  static LoadRequestIntent _setHtml(LoadRequestIntent root, String? value) =>
      root.copyWith(html: value);

  ZorphyLens<LoadRequestIntent, String?> get baseUri =>
      const ZorphyLens<LoadRequestIntent, String?>(
        path: LoadRequestIntent.baseUriPointer,
        get: _getBaseUri,
        set: _setBaseUri,
      );

  static String? _getBaseUri(LoadRequestIntent root) => root.baseUri;

  static LoadRequestIntent _setBaseUri(LoadRequestIntent root, String? value) =>
      root.copyWith(baseUri: value);
}

final class LoadRequestIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  LoadRequestIntent({
    required this.webViewId,
    required this.loadType,
    this.uri,
    required this.method,
    required this.headersJson,
    this.body,
    this.html,
    this.baseUri,
  });

  final String webViewId;

  final String loadType;

  final String? uri;

  final String method;

  final String headersJson;

  final String? body;

  final String? html;

  final String? baseUri;

  static const ZorphyIntentDescriptor<LoadRequestIntent> descriptor =
      _LoadRequestIntentDescriptor._();

  static const LoadRequestIntentLenses lenses = LoadRequestIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String loadTypePointer = '/loadType';

  static const String uriPointer = '/uri';

  static const String methodPointer = '/method';

  static const String headersJsonPointer = '/headersJson';

  static const String bodyPointer = '/body';

  static const String htmlPointer = '/html';

  static const String baseUriPointer = '/baseUri';

  static ZorphyBoundaryResult<LoadRequestIntent> fromWire(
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
      return BoundaryErr<LoadRequestIntent>(
        targetType: 'LoadRequestIntent',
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
    if (tag != 'load_request_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'load_request_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'loadType',
          'uri',
          'method',
          'headersJson',
          'body',
          'html',
          'baseUri',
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
    final Object? raw_loadType = rawMap['loadType'];
    final String? _loadType = _boundaryAs<String>(
      raw_loadType,
      '/loadType',
      violations,
    );
    final Object? raw_uri = rawMap['uri'];
    String? _uri;
    if (raw_uri != null) {
      _uri = _boundaryAs<String>(raw_uri, '/uri', violations);
    }
    final Object? raw_method = rawMap['method'];
    final String? _method = _boundaryAs<String>(
      raw_method,
      '/method',
      violations,
    );
    final Object? raw_headersJson = rawMap['headersJson'];
    final String? _headersJson = _boundaryAs<String>(
      raw_headersJson,
      '/headersJson',
      violations,
    );
    final Object? raw_body = rawMap['body'];
    String? _body;
    if (raw_body != null) {
      _body = _boundaryAs<String>(raw_body, '/body', violations);
    }
    final Object? raw_html = rawMap['html'];
    String? _html;
    if (raw_html != null) {
      _html = _boundaryAs<String>(raw_html, '/html', violations);
    }
    final Object? raw_baseUri = rawMap['baseUri'];
    String? _baseUri;
    if (raw_baseUri != null) {
      _baseUri = _boundaryAs<String>(raw_baseUri, '/baseUri', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<LoadRequestIntent>(
        targetType: 'LoadRequestIntent',
        violations: violations,
      );
    }
    return BoundaryOk<LoadRequestIntent>(
      LoadRequestIntent(
        webViewId: _webViewId!,
        loadType: _loadType!,
        uri: _uri,
        method: _method!,
        headersJson: _headersJson!,
        body: _body,
        html: _html,
        baseUri: _baseUri,
      ),
    );
  }

  String get intentName => r'LoadRequestIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'load_request_intent',
      'webViewId': this.webViewId,
      'loadType': this.loadType,
      'uri': (() {
        final _uri = this.uri;
        return _uri == null ? null : _uri;
      })(),
      'method': this.method,
      'headersJson': this.headersJson,
      'body': (() {
        final _body = this.body;
        return _body == null ? null : _body;
      })(),
      'html': (() {
        final _html = this.html;
        return _html == null ? null : _html;
      })(),
      'baseUri': (() {
        final _baseUri = this.baseUri;
        return _baseUri == null ? null : _baseUri;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'loadType': this.loadType,
    'uri': (() {
      final _uri = this.uri;
      return _uri == null ? null : _uri;
    })(),
    'method': this.method,
    'headersJson': this.headersJson,
    'body': (() {
      final _body = this.body;
      return _body == null ? null : _body;
    })(),
    'html': (() {
      final _html = this.html;
      return _html == null ? null : _html;
    })(),
    'baseUri': (() {
      final _baseUri = this.baseUri;
      return _baseUri == null ? null : _baseUri;
    })(),
  });

  LoadRequestIntentCopyWith get copyWith => _LoadRequestIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is LoadRequestIntent &&
        this.webViewId == other.webViewId &&
        this.loadType == other.loadType &&
        this.uri == other.uri &&
        this.method == other.method &&
        this.headersJson == other.headersJson &&
        this.body == other.body &&
        this.html == other.html &&
        this.baseUri == other.baseUri;
  }

  @override
  int get hashCode => Object.hashAll([
    webViewId,
    loadType,
    uri,
    method,
    headersJson,
    body,
    html,
    baseUri,
  ]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LoadRequestIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LoadRequestIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      loadTypePointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: loadTypePointer,
        get: (root) => root.loadType,
        set: (root, value) => root.copyWith(loadType: value as String),
      ),
      uriPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: uriPointer,
        get: (root) => root.uri,
        set: (root, value) => root.copyWith(uri: value as String?),
      ),
      methodPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as String),
      ),
      headersJsonPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: headersJsonPointer,
        get: (root) => root.headersJson,
        set: (root, value) => root.copyWith(headersJson: value as String),
      ),
      bodyPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: bodyPointer,
        get: (root) => root.body,
        set: (root, value) => root.copyWith(body: value as String?),
      ),
      htmlPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: htmlPointer,
        get: (root) => root.html,
        set: (root, value) => root.copyWith(html: value as String?),
      ),
      baseUriPointer => ZorphyLens<LoadRequestIntent, Object?>(
        path: baseUriPointer,
        get: (root) => root.baseUri,
        set: (root, value) => root.copyWith(baseUri: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class LoadRequestIntentCopyWith {
  LoadRequestIntent call({
    String? webViewId,
    String? loadType,
    String? uri,
    String? method,
    String? headersJson,
    String? body,
    String? html,
    String? baseUri,
  });
}

final class _LoadRequestIntentCopyWith implements LoadRequestIntentCopyWith {
  const _LoadRequestIntentCopyWith(this._value);

  final LoadRequestIntent _value;

  @override
  LoadRequestIntent call({
    Object? webViewId,
    Object? loadType,
    Object? uri = _sentinel,
    Object? method,
    Object? headersJson,
    Object? body = _sentinel,
    Object? html = _sentinel,
    Object? baseUri = _sentinel,
  }) {
    _value;
    return LoadRequestIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      loadType: loadType == null ? _value.loadType : loadType as String,
      uri: _zorphyCopyWithIdentical(uri, _sentinel)
          ? _value.uri
          : uri as String?,
      method: method == null ? _value.method : method as String,
      headersJson: headersJson == null
          ? _value.headersJson
          : headersJson as String,
      body: _zorphyCopyWithIdentical(body, _sentinel)
          ? _value.body
          : body as String?,
      html: _zorphyCopyWithIdentical(html, _sentinel)
          ? _value.html
          : html as String?,
      baseUri: _zorphyCopyWithIdentical(baseUri, _sentinel)
          ? _value.baseUri
          : baseUri as String?,
    );
  }
}

class _LoadRequestIntentDescriptor
    implements ZorphyIntentDescriptor<LoadRequestIntent> {
  const _LoadRequestIntentDescriptor._();

  String get intentName => r'LoadRequestIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<LoadRequestIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<LoadRequestIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return LoadRequestIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class LoadRequestIntentMockData {
  LoadRequestIntentMockData._();

  static LoadRequestIntent single({int seed = 0, int depth = 0}) {
    return LoadRequestIntent(
      webViewId: 'webviewid-${seed}',
      loadType: 'loadtype-${seed}',
      uri: 'uri-${seed}',
      method: 'method-${seed}',
      headersJson: 'headersjson-${seed}',
      body: 'body-${seed}',
      html: 'html-${seed}',
      baseUri: 'baseuri-${seed}',
    );
  }

  static LoadRequestIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LoadRequestIntent> list({int count = 10}) {
    return List<LoadRequestIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class LoadRequestIntentWireFixtures {
  LoadRequestIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return LoadRequestIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('loadType'));
    maps.add(Map<String, Object?>.of(base)..['loadType'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['uri'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('method'));
    maps.add(Map<String, Object?>.of(base)..['method'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('headersJson'));
    maps.add(Map<String, Object?>.of(base)..['headersJson'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['body'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['html'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['baseUri'] = 12345);
    return maps;
  }
}

final class LoadRequestIntentWireCodecs {
  LoadRequestIntentWireCodecs._();

  static final ZorphyWireCodecTable<LoadRequestIntent> table =
      ZorphyWireCodecTable<LoadRequestIntent>(
        <ZorphyWireCodecEntry<LoadRequestIntent>>[
          ZorphyWireCodecEntry<LoadRequestIntent>(
            typeName: 'load_request_intent',
            matches: (Object? value) => value is LoadRequestIntent,
            encode: (LoadRequestIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                LoadRequestIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
