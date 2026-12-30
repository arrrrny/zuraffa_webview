// dart format width=80
part of 'web_view_request.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  WebViewRequest.fromTrusted({
    required this.loadType,
    this.uri,
    required this.method,
    required Map<String, String> headers,
    this.body,
    this.html,
    this.baseUri,
  }) : headers = Map<String, String>.unmodifiable(headers);

  final WebViewLoadType loadType;

  final Uri? uri;

  final WebViewHttpMethod method;

  final Map<String, String> headers;

  final String? body;

  final String? html;

  final Uri? baseUri;

  static const WebViewRequestLenses lenses = WebViewRequestLenses();

  static const ZorphyValueDescriptor<WebViewRequest> descriptor =
      _WebViewRequestDescriptor._();

  static const String loadTypePointer = '/loadType';

  static const String uriPointer = '/uri';

  static const String methodPointer = '/method';

  static const String headersPointer = '/headers';

  static const String bodyPointer = '/body';

  static const String htmlPointer = '/html';

  static const String baseUriPointer = '/baseUri';

  WebViewRequestCopyWith get copyWith => _WebViewRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewRequest &&
        this.loadType == other.loadType &&
        this.uri == other.uri &&
        this.method == other.method &&
        ZorphyCollections.equals(this.headers, other.headers) &&
        this.body == other.body &&
        this.html == other.html &&
        this.baseUri == other.baseUri;
  }

  @override
  int get hashCode => Object.hashAll([
    loadType,
    uri,
    method,
    ZorphyCollections.hash(headers),
    body,
    html,
    baseUri,
  ]);

  @override
  String toString() =>
      'WebViewRequest(loadType: ${loadType}, uri: ${uri}, method: ${method}, headers: <redacted>, body: <redacted>, html: ${html}, baseUri: ${baseUri})';

  static ZorphyBoundaryResult<WebViewRequest> fromWire(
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
      return BoundaryErr<WebViewRequest>(
        targetType: 'WebViewRequest',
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
          'loadType',
          'uri',
          'method',
          'headers',
          'body',
          'html',
          'baseUri',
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
    final Object? raw_loadType = rawMap['loadType'];
    WebViewLoadType? _loadType;
    final map_loadType = _boundaryObject(
      raw_loadType,
      loadTypePointer,
      violations,
    );
    if (map_loadType != null) {
      WebViewLoadType.fromWire(
        map_loadType,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _loadType = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, loadTypePointer),
        ),
      );
    }
    final Object? raw_uri = rawMap['uri'];
    Uri? _uri;
    if (raw_uri != null) {
      _uri = _boundaryUri(raw_uri, uriPointer, violations);
    }
    final Object? raw_method = rawMap['method'];
    WebViewHttpMethod? _method;
    final map_method = _boundaryObject(raw_method, methodPointer, violations);
    if (map_method != null) {
      WebViewHttpMethod.fromWire(
        map_method,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _method = value;
        },
        (error) =>
            violations.addAll(_boundaryPrefix(error.violations, methodPointer)),
      );
    }
    final Object? raw_headers = rawMap['headers'];
    Map<String, String>? _headers;
    final map_headers = _boundaryObject(
      raw_headers,
      headersPointer,
      violations,
    );
    if (map_headers != null) {
      final decoded_headers = <String, String>{};
      for (final entry in map_headers.entries) {
        final path_headers =
            headersPointer + '/' + ZorphyPatchWire.pointerToken(entry.key);
        final element_headers = _boundaryAs<String>(
          map_headers[entry.key],
          path_headers,
          violations,
        );
        if (element_headers != null) {
          decoded_headers[entry.key] = element_headers;
        }
      }
      _headers = decoded_headers;
    }
    final Object? raw_body = rawMap['body'];
    String? _body;
    if (raw_body != null) {
      _body = _boundaryAs<String>(raw_body, bodyPointer, violations);
    }
    final Object? raw_html = rawMap['html'];
    String? _html;
    if (raw_html != null) {
      _html = _boundaryAs<String>(raw_html, htmlPointer, violations);
    }
    final Object? raw_baseUri = rawMap['baseUri'];
    Uri? _baseUri;
    if (raw_baseUri != null) {
      _baseUri = _boundaryUri(raw_baseUri, baseUriPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewRequest>(
        targetType: 'WebViewRequest',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewRequest>(
      WebViewRequest.fromTrusted(
        loadType: _loadType!,
        uri: _uri,
        method: _method!,
        headers: _headers!,
        body: _body,
        html: _html,
        baseUri: _baseUri,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewRequest',
      );
    }
    final map = <String, Object?>{};
    map['loadType'] = this.loadType.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    final _uri = this.uri;
    if (_uri != null) {
      map['uri'] = _uri.toString();
    }
    map['method'] = this.method.toWire(depth: depth + 1, maxDepth: maxDepth);
    map['headers'] = this.headers;
    final _body = this.body;
    if (_body != null) {
      map['body'] = _body;
    }
    final _html = this.html;
    if (_html != null) {
      map['html'] = _html;
    }
    final _baseUri = this.baseUri;
    if (_baseUri != null) {
      map['baseUri'] = _baseUri.toString();
    }
    return map;
  }

  static ZorphyBoundaryResult<WebViewRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewRequest, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/loadType/')) {
        final nested = WebViewLoadType.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<WebViewRequest, WebViewLoadType>(
          path: loadTypePointer,
          get: (root) => root.loadType,
          set: (root, value) => root.copyWith(loadType: value),
        ).then(nested);
      }
      if (pointer.startsWith('/method/')) {
        final nested = WebViewHttpMethod.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<WebViewRequest, WebViewHttpMethod>(
          path: methodPointer,
          get: (root) => root.method,
          set: (root, value) => root.copyWith(method: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      loadTypePointer => ZorphyLens<WebViewRequest, Object?>(
        path: loadTypePointer,
        get: (root) => root.loadType,
        set: (root, value) => root.copyWith(loadType: value as WebViewLoadType),
      ),
      uriPointer => ZorphyLens<WebViewRequest, Object?>(
        path: uriPointer,
        get: (root) => root.uri,
        set: (root, value) => root.copyWith(uri: value as Uri?),
      ),
      methodPointer => ZorphyLens<WebViewRequest, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as WebViewHttpMethod),
      ),
      headersPointer => ZorphyLens<WebViewRequest, Object?>(
        path: headersPointer,
        get: (root) => root.headers,
        set: (root, value) =>
            root.copyWith(headers: value as Map<String, String>),
      ),
      bodyPointer => ZorphyLens<WebViewRequest, Object?>(
        path: bodyPointer,
        get: (root) => root.body,
        set: (root, value) => root.copyWith(body: value as String?),
      ),
      htmlPointer => ZorphyLens<WebViewRequest, Object?>(
        path: htmlPointer,
        get: (root) => root.html,
        set: (root, value) => root.copyWith(html: value as String?),
      ),
      baseUriPointer => ZorphyLens<WebViewRequest, Object?>(
        path: baseUriPointer,
        get: (root) => root.baseUri,
        set: (root, value) => root.copyWith(baseUri: value as Uri?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewRequestCopyWith {
  WebViewRequest call({
    WebViewLoadType? loadType,
    Object? uri = _sentinel,
    WebViewHttpMethod? method,
    Map<String, String>? headers,
    Object? body = _sentinel,
    Object? html = _sentinel,
    Object? baseUri = _sentinel,
  });
}

final class _WebViewRequestCopyWith implements WebViewRequestCopyWith {
  const _WebViewRequestCopyWith(this._value);

  final WebViewRequest _value;

  @override
  WebViewRequest call({
    Object? loadType,
    Object? uri = _sentinel,
    Object? method,
    Object? headers,
    Object? body = _sentinel,
    Object? html = _sentinel,
    Object? baseUri = _sentinel,
  }) {
    _value;
    return WebViewRequest.fromTrusted(
      loadType: loadType == null
          ? _value.loadType
          : loadType as WebViewLoadType,
      uri: _zorphyCopyWithIdentical(uri, _sentinel) ? _value.uri : uri as Uri?,
      method: method == null ? _value.method : method as WebViewHttpMethod,
      headers: headers == null
          ? _value.headers
          : headers as Map<String, String>,
      body: _zorphyCopyWithIdentical(body, _sentinel)
          ? _value.body
          : body as String?,
      html: _zorphyCopyWithIdentical(html, _sentinel)
          ? _value.html
          : html as String?,
      baseUri: _zorphyCopyWithIdentical(baseUri, _sentinel)
          ? _value.baseUri
          : baseUri as Uri?,
    );
  }
}

class WebViewRequestMockData {
  WebViewRequestMockData._();

  static WebViewRequest single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebViewRequestMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebViewRequest.fromTrusted(
      loadType: WebViewLoadTypeMockData.single(seed: seed, depth: depth + 1),
      uri: Uri.parse('https://example.com/${seed}'),
      method: WebViewHttpMethodMockData.single(seed: seed, depth: depth + 1),
      headers: {'headers-${seed}': 'headers-${seed}'},
      body: 'body-${seed}',
      html: 'html-${seed}',
      baseUri: Uri.parse('https://example.com/${seed}'),
    );
  }

  static WebViewRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewRequest> list({int count = 10}) {
    return List<WebViewRequest>.generate(count, (index) => single(seed: index));
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

Uri? _boundaryUri(Object? value, String path, List<FieldViolation> violations) {
  if (value is Uri) {
    return value;
  }
  if (value is String) {
    final parsed = Uri.tryParse(value);
    if (parsed != null) {
      return parsed;
    }
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Uri (String)',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebViewRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewRequestLenses {
  const WebViewRequestLenses();

  ZorphyLens<WebViewRequest, WebViewLoadType> get loadType =>
      const ZorphyLens<WebViewRequest, WebViewLoadType>(
        path: WebViewRequest.loadTypePointer,
        get: _getLoadType,
        set: _setLoadType,
      );

  static WebViewLoadType _getLoadType(WebViewRequest root) => root.loadType;

  static WebViewRequest _setLoadType(
    WebViewRequest root,
    WebViewLoadType value,
  ) => root.copyWith(loadType: value);

  ZorphyLens<WebViewRequest, Uri?> get uri =>
      const ZorphyLens<WebViewRequest, Uri?>(
        path: WebViewRequest.uriPointer,
        get: _getUri,
        set: _setUri,
      );

  static Uri? _getUri(WebViewRequest root) => root.uri;

  static WebViewRequest _setUri(WebViewRequest root, Uri? value) =>
      root.copyWith(uri: value);

  ZorphyLens<WebViewRequest, WebViewHttpMethod> get method =>
      const ZorphyLens<WebViewRequest, WebViewHttpMethod>(
        path: WebViewRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static WebViewHttpMethod _getMethod(WebViewRequest root) => root.method;

  static WebViewRequest _setMethod(
    WebViewRequest root,
    WebViewHttpMethod value,
  ) => root.copyWith(method: value);

  ZorphyLens<WebViewRequest, Map<String, String>> get headers =>
      const ZorphyLens<WebViewRequest, Map<String, String>>(
        path: WebViewRequest.headersPointer,
        get: _getHeaders,
        set: _setHeaders,
      );

  static Map<String, String> _getHeaders(WebViewRequest root) => root.headers;

  static WebViewRequest _setHeaders(
    WebViewRequest root,
    Map<String, String> value,
  ) => root.copyWith(headers: value);

  ZorphyLens<WebViewRequest, String?> get body =>
      const ZorphyLens<WebViewRequest, String?>(
        path: WebViewRequest.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static String? _getBody(WebViewRequest root) => root.body;

  static WebViewRequest _setBody(WebViewRequest root, String? value) =>
      root.copyWith(body: value);

  ZorphyLens<WebViewRequest, String?> get html =>
      const ZorphyLens<WebViewRequest, String?>(
        path: WebViewRequest.htmlPointer,
        get: _getHtml,
        set: _setHtml,
      );

  static String? _getHtml(WebViewRequest root) => root.html;

  static WebViewRequest _setHtml(WebViewRequest root, String? value) =>
      root.copyWith(html: value);

  ZorphyLens<WebViewRequest, Uri?> get baseUri =>
      const ZorphyLens<WebViewRequest, Uri?>(
        path: WebViewRequest.baseUriPointer,
        get: _getBaseUri,
        set: _setBaseUri,
      );

  static Uri? _getBaseUri(WebViewRequest root) => root.baseUri;

  static WebViewRequest _setBaseUri(WebViewRequest root, Uri? value) =>
      root.copyWith(baseUri: value);
}

/// Typed field descriptors over [WebViewRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewRequestFields.all`.
abstract final class WebViewRequestFields {
  static const ZorphyField<WebViewRequest, WebViewLoadType> loadType =
      ZorphyField<WebViewRequest, WebViewLoadType>(
        name: 'loadType',
        jsonKey: 'loadType',
        pointer: WebViewRequest.loadTypePointer,
        get: _getLoadType,
        set: _setLoadType,
      );

  static const ZorphyField<WebViewRequest, Uri?> uri =
      ZorphyField<WebViewRequest, Uri?>(
        name: 'uri',
        jsonKey: 'uri',
        pointer: WebViewRequest.uriPointer,
        get: _getUri,
        set: _setUri,
      );

  static const ZorphyField<WebViewRequest, WebViewHttpMethod> method =
      ZorphyField<WebViewRequest, WebViewHttpMethod>(
        name: 'method',
        jsonKey: 'method',
        pointer: WebViewRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static const ZorphyField<WebViewRequest, Map<String, String>> headers =
      ZorphyField<WebViewRequest, Map<String, String>>(
        name: 'headers',
        jsonKey: 'headers',
        pointer: WebViewRequest.headersPointer,
        get: _getHeaders,
        set: _setHeaders,
      );

  static const ZorphyField<WebViewRequest, String?> body =
      ZorphyField<WebViewRequest, String?>(
        name: 'body',
        jsonKey: 'body',
        pointer: WebViewRequest.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static const ZorphyField<WebViewRequest, String?> html =
      ZorphyField<WebViewRequest, String?>(
        name: 'html',
        jsonKey: 'html',
        pointer: WebViewRequest.htmlPointer,
        get: _getHtml,
        set: _setHtml,
      );

  static const ZorphyField<WebViewRequest, Uri?> baseUri =
      ZorphyField<WebViewRequest, Uri?>(
        name: 'baseUri',
        jsonKey: 'baseUri',
        pointer: WebViewRequest.baseUriPointer,
        get: _getBaseUri,
        set: _setBaseUri,
      );

  static final List<ZorphyField<WebViewRequest, Object?>> all =
      List.unmodifiable([
        loadType.asObject,
        uri.asObject,
        method.asObject,
        headers.asObject,
        body.asObject,
        html.asObject,
        baseUri.asObject,
      ]);

  static WebViewLoadType _getLoadType(WebViewRequest root) => root.loadType;

  static WebViewRequest _setLoadType(
    WebViewRequest root,
    WebViewLoadType value,
  ) => root.copyWith(loadType: value);

  static Uri? _getUri(WebViewRequest root) => root.uri;

  static WebViewRequest _setUri(WebViewRequest root, Uri? value) =>
      root.copyWith(uri: value);

  static WebViewHttpMethod _getMethod(WebViewRequest root) => root.method;

  static WebViewRequest _setMethod(
    WebViewRequest root,
    WebViewHttpMethod value,
  ) => root.copyWith(method: value);

  static Map<String, String> _getHeaders(WebViewRequest root) => root.headers;

  static WebViewRequest _setHeaders(
    WebViewRequest root,
    Map<String, String> value,
  ) => root.copyWith(headers: value);

  static String? _getBody(WebViewRequest root) => root.body;

  static WebViewRequest _setBody(WebViewRequest root, String? value) =>
      root.copyWith(body: value);

  static String? _getHtml(WebViewRequest root) => root.html;

  static WebViewRequest _setHtml(WebViewRequest root, String? value) =>
      root.copyWith(html: value);

  static Uri? _getBaseUri(WebViewRequest root) => root.baseUri;

  static WebViewRequest _setBaseUri(WebViewRequest root, Uri? value) =>
      root.copyWith(baseUri: value);
}

/// The reflection-free value descriptor for [WebViewRequest] (arrrrny/zorphy#1167).
final class _WebViewRequestDescriptor
    implements ZorphyValueDescriptor<WebViewRequest> {
  const _WebViewRequestDescriptor._();

  String get typeName {
    return 'WebViewRequest';
  }

  List<Field<WebViewRequest, Object?>> get fields {
    return [
      Field<WebViewRequest, Object?>(
        'loadType',
        (entity) => entity.loadType,
        (entity, value) => entity.copyWith(loadType: value as WebViewLoadType),
      ),
      Field<WebViewRequest, Object?>(
        'uri',
        (entity) => entity.uri,
        (entity, value) => entity.copyWith(uri: value as Uri?),
      ),
      Field<WebViewRequest, Object?>(
        'method',
        (entity) => entity.method,
        (entity, value) => entity.copyWith(method: value as WebViewHttpMethod),
      ),
      Field<WebViewRequest, Object?>(
        'headers',
        (entity) => entity.headers,
        (entity, value) =>
            entity.copyWith(headers: value as Map<String, String>),
      ),
      Field<WebViewRequest, Object?>(
        'body',
        (entity) => entity.body,
        (entity, value) => entity.copyWith(body: value as String?),
      ),
      Field<WebViewRequest, Object?>(
        'html',
        (entity) => entity.html,
        (entity, value) => entity.copyWith(html: value as String?),
      ),
      Field<WebViewRequest, Object?>(
        'baseUri',
        (entity) => entity.baseUri,
        (entity, value) => entity.copyWith(baseUri: value as Uri?),
      ),
    ];
  }

  Map<String, Object?> toWire(WebViewRequest entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebViewRequest> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebViewRequest.fromWire(raw, mode: mode);
  }

  Field<WebViewRequest, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
