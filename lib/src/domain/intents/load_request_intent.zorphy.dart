// dart format width=80
part of 'load_request_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class LoadRequestIntent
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
    this.requestNonce,
  });

  final String webViewId;

  final String loadType;

  final String? uri;

  final String method;

  final String headersJson;

  final String? body;

  final String? html;

  final String? baseUri;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<LoadRequestIntent> descriptor =
      _LoadRequestIntentDescriptor._();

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
          'requestNonce',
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
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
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
        requestNonce: _requestNonce,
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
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
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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
      requestNonce: 'requestnonce-${seed}',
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
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
