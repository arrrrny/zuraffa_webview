// dart format width=80
part of 'captured_exchange.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class CapturedExchange
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  CapturedExchange.fromTrusted({
    required this.id,
    required this.webViewId,
    required this.requestUri,
    required this.method,
    required Map<String, String> requestHeaders,
    this.statusCode,
    required Map<String, String> responseHeaders,
    this.contentType,
    required this.sizeBytes,
    required this.startedAt,
    required this.durationMs,
    this.body,
    required List<String> redactedFields,
  }) : requestHeaders = Map<String, String>.unmodifiable(requestHeaders),
       responseHeaders = Map<String, String>.unmodifiable(responseHeaders),
       redactedFields = List<String>.unmodifiable(redactedFields);

  final String id;

  final String webViewId;

  final Uri requestUri;

  final String method;

  final Map<String, String> requestHeaders;

  final int? statusCode;

  final Map<String, String> responseHeaders;

  final String? contentType;

  final int sizeBytes;

  final DateTime startedAt;

  final int durationMs;

  final String? body;

  final List<String> redactedFields;

  static const CapturedExchangeLenses lenses = CapturedExchangeLenses();

  static const ZorphyValueDescriptor<CapturedExchange> descriptor =
      _CapturedExchangeDescriptor._();

  static const String idPointer = '/id';

  static const String webViewIdPointer = '/webViewId';

  static const String requestUriPointer = '/requestUri';

  static const String methodPointer = '/method';

  static const String requestHeadersPointer = '/requestHeaders';

  static const String statusCodePointer = '/statusCode';

  static const String responseHeadersPointer = '/responseHeaders';

  static const String contentTypePointer = '/contentType';

  static const String sizeBytesPointer = '/sizeBytes';

  static const String startedAtPointer = '/startedAt';

  static const String durationMsPointer = '/durationMs';

  static const String bodyPointer = '/body';

  static const String redactedFieldsPointer = '/redactedFields';

  CapturedExchangeCopyWith get copyWith => _CapturedExchangeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CapturedExchange &&
        this.id == other.id &&
        this.webViewId == other.webViewId &&
        this.requestUri == other.requestUri &&
        this.method == other.method &&
        ZorphyCollections.equals(this.requestHeaders, other.requestHeaders) &&
        this.statusCode == other.statusCode &&
        ZorphyCollections.equals(this.responseHeaders, other.responseHeaders) &&
        this.contentType == other.contentType &&
        this.sizeBytes == other.sizeBytes &&
        this.startedAt == other.startedAt &&
        this.durationMs == other.durationMs &&
        this.body == other.body &&
        ZorphyCollections.equals(this.redactedFields, other.redactedFields);
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    webViewId,
    requestUri,
    method,
    ZorphyCollections.hash(requestHeaders),
    statusCode,
    ZorphyCollections.hash(responseHeaders),
    contentType,
    sizeBytes,
    startedAt,
    durationMs,
    body,
    ZorphyCollections.hash(redactedFields),
  ]);

  @override
  String toString() =>
      'CapturedExchange(id: ${id}, webViewId: ${webViewId}, requestUri: ${requestUri}, method: ${method}, requestHeaders: <redacted>, statusCode: ${statusCode}, responseHeaders: <redacted>, contentType: ${contentType}, sizeBytes: ${sizeBytes}, startedAt: ${startedAt}, durationMs: ${durationMs}, body: <redacted>, redactedFields: ${redactedFields})';

  static ZorphyBoundaryResult<CapturedExchange> fromWire(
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
      return BoundaryErr<CapturedExchange>(
        targetType: 'CapturedExchange',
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
          'id',
          'webViewId',
          'requestUri',
          'method',
          'requestHeaders',
          'statusCode',
          'responseHeaders',
          'contentType',
          'sizeBytes',
          'startedAt',
          'durationMs',
          'body',
          'redactedFields',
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_webViewId = rawMap['webViewId'];
    final String? _webViewId = _boundaryAs<String>(
      raw_webViewId,
      webViewIdPointer,
      violations,
    );
    final Object? raw_requestUri = rawMap['requestUri'];
    final Uri? _requestUri = _boundaryUri(
      raw_requestUri,
      requestUriPointer,
      violations,
    );
    final Object? raw_method = rawMap['method'];
    final String? _method = _boundaryAs<String>(
      raw_method,
      methodPointer,
      violations,
    );
    final Object? raw_requestHeaders = rawMap['requestHeaders'];
    Map<String, String>? _requestHeaders;
    final map_requestHeaders = _boundaryObject(
      raw_requestHeaders,
      requestHeadersPointer,
      violations,
    );
    if (map_requestHeaders != null) {
      final decoded_requestHeaders = <String, String>{};
      for (final entry in map_requestHeaders.entries) {
        final path_requestHeaders =
            requestHeadersPointer +
            '/' +
            ZorphyPatchWire.pointerToken(entry.key);
        final element_requestHeaders = _boundaryAs<String>(
          map_requestHeaders[entry.key],
          path_requestHeaders,
          violations,
        );
        if (element_requestHeaders != null) {
          decoded_requestHeaders[entry.key] = element_requestHeaders;
        }
      }
      _requestHeaders = decoded_requestHeaders;
    }
    final Object? raw_statusCode = rawMap['statusCode'];
    int? _statusCode;
    if (raw_statusCode != null) {
      _statusCode = _boundaryAs<int>(
        raw_statusCode,
        statusCodePointer,
        violations,
      );
    }
    final Object? raw_responseHeaders = rawMap['responseHeaders'];
    Map<String, String>? _responseHeaders;
    final map_responseHeaders = _boundaryObject(
      raw_responseHeaders,
      responseHeadersPointer,
      violations,
    );
    if (map_responseHeaders != null) {
      final decoded_responseHeaders = <String, String>{};
      for (final entry in map_responseHeaders.entries) {
        final path_responseHeaders =
            responseHeadersPointer +
            '/' +
            ZorphyPatchWire.pointerToken(entry.key);
        final element_responseHeaders = _boundaryAs<String>(
          map_responseHeaders[entry.key],
          path_responseHeaders,
          violations,
        );
        if (element_responseHeaders != null) {
          decoded_responseHeaders[entry.key] = element_responseHeaders;
        }
      }
      _responseHeaders = decoded_responseHeaders;
    }
    final Object? raw_contentType = rawMap['contentType'];
    String? _contentType;
    if (raw_contentType != null) {
      _contentType = _boundaryAs<String>(
        raw_contentType,
        contentTypePointer,
        violations,
      );
    }
    final Object? raw_sizeBytes = rawMap['sizeBytes'];
    final int? _sizeBytes = _boundaryAs<int>(
      raw_sizeBytes,
      sizeBytesPointer,
      violations,
    );
    final Object? raw_startedAt = rawMap['startedAt'];
    final DateTime? _startedAt = _boundaryDateTime(
      raw_startedAt,
      startedAtPointer,
      violations,
    );
    final Object? raw_durationMs = rawMap['durationMs'];
    final int? _durationMs = _boundaryAs<int>(
      raw_durationMs,
      durationMsPointer,
      violations,
    );
    final Object? raw_body = rawMap['body'];
    String? _body;
    if (raw_body != null) {
      _body = _boundaryAs<String>(raw_body, bodyPointer, violations);
    }
    final Object? raw_redactedFields = rawMap['redactedFields'];
    List<String>? _redactedFields;
    final list_redactedFields = _boundaryList(
      raw_redactedFields,
      redactedFieldsPointer,
      violations,
    );
    if (list_redactedFields != null) {
      final decoded_redactedFields = <String>[];
      for (var i = 0; i < list_redactedFields.length; i++) {
        final path_redactedFields = redactedFieldsPointer + '[$i]';
        final element_redactedFields = _boundaryAs<String>(
          list_redactedFields[i],
          path_redactedFields,
          violations,
        );
        if (element_redactedFields != null) {
          decoded_redactedFields.add(element_redactedFields);
        }
      }
      _redactedFields = decoded_redactedFields;
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CapturedExchange>(
        targetType: 'CapturedExchange',
        violations: violations,
      );
    }
    return BoundaryOk<CapturedExchange>(
      CapturedExchange.fromTrusted(
        id: _id!,
        webViewId: _webViewId!,
        requestUri: _requestUri!,
        method: _method!,
        requestHeaders: _requestHeaders!,
        statusCode: _statusCode,
        responseHeaders: _responseHeaders!,
        contentType: _contentType,
        sizeBytes: _sizeBytes!,
        startedAt: _startedAt!,
        durationMs: _durationMs!,
        body: _body,
        redactedFields: _redactedFields!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CapturedExchange',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['webViewId'] = this.webViewId;
    map['requestUri'] = this.requestUri.toString();
    map['method'] = this.method;
    map['requestHeaders'] = this.requestHeaders;
    final _statusCode = this.statusCode;
    if (_statusCode != null) {
      map['statusCode'] = _statusCode;
    }
    map['responseHeaders'] = this.responseHeaders;
    final _contentType = this.contentType;
    if (_contentType != null) {
      map['contentType'] = _contentType;
    }
    map['sizeBytes'] = this.sizeBytes;
    map['startedAt'] = this.startedAt.toIso8601String();
    map['durationMs'] = this.durationMs;
    final _body = this.body;
    if (_body != null) {
      map['body'] = _body;
    }
    map['redactedFields'] = this.redactedFields;
    return map;
  }

  static ZorphyBoundaryResult<CapturedExchange> fromJson(
    Map<String, dynamic> json,
  ) {
    return CapturedExchange.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CapturedExchange].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CapturedExchange, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<CapturedExchange, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      webViewIdPointer => ZorphyLens<CapturedExchange, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      requestUriPointer => ZorphyLens<CapturedExchange, Object?>(
        path: requestUriPointer,
        get: (root) => root.requestUri,
        set: (root, value) => root.copyWith(requestUri: value as Uri),
      ),
      methodPointer => ZorphyLens<CapturedExchange, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as String),
      ),
      requestHeadersPointer => ZorphyLens<CapturedExchange, Object?>(
        path: requestHeadersPointer,
        get: (root) => root.requestHeaders,
        set: (root, value) =>
            root.copyWith(requestHeaders: value as Map<String, String>),
      ),
      statusCodePointer => ZorphyLens<CapturedExchange, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int?),
      ),
      responseHeadersPointer => ZorphyLens<CapturedExchange, Object?>(
        path: responseHeadersPointer,
        get: (root) => root.responseHeaders,
        set: (root, value) =>
            root.copyWith(responseHeaders: value as Map<String, String>),
      ),
      contentTypePointer => ZorphyLens<CapturedExchange, Object?>(
        path: contentTypePointer,
        get: (root) => root.contentType,
        set: (root, value) => root.copyWith(contentType: value as String?),
      ),
      sizeBytesPointer => ZorphyLens<CapturedExchange, Object?>(
        path: sizeBytesPointer,
        get: (root) => root.sizeBytes,
        set: (root, value) => root.copyWith(sizeBytes: value as int),
      ),
      startedAtPointer => ZorphyLens<CapturedExchange, Object?>(
        path: startedAtPointer,
        get: (root) => root.startedAt,
        set: (root, value) => root.copyWith(startedAt: value as DateTime),
      ),
      durationMsPointer => ZorphyLens<CapturedExchange, Object?>(
        path: durationMsPointer,
        get: (root) => root.durationMs,
        set: (root, value) => root.copyWith(durationMs: value as int),
      ),
      bodyPointer => ZorphyLens<CapturedExchange, Object?>(
        path: bodyPointer,
        get: (root) => root.body,
        set: (root, value) => root.copyWith(body: value as String?),
      ),
      redactedFieldsPointer => ZorphyLens<CapturedExchange, Object?>(
        path: redactedFieldsPointer,
        get: (root) => root.redactedFields,
        set: (root, value) =>
            root.copyWith(redactedFields: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class CapturedExchangeCopyWith {
  CapturedExchange call({
    String? id,
    String? webViewId,
    Uri? requestUri,
    String? method,
    Map<String, String>? requestHeaders,
    Object? statusCode = _sentinel,
    Map<String, String>? responseHeaders,
    Object? contentType = _sentinel,
    int? sizeBytes,
    DateTime? startedAt,
    int? durationMs,
    Object? body = _sentinel,
    List<String>? redactedFields,
  });
}

final class _CapturedExchangeCopyWith implements CapturedExchangeCopyWith {
  const _CapturedExchangeCopyWith(this._value);

  final CapturedExchange _value;

  @override
  CapturedExchange call({
    Object? id,
    Object? webViewId,
    Object? requestUri,
    Object? method,
    Object? requestHeaders,
    Object? statusCode = _sentinel,
    Object? responseHeaders,
    Object? contentType = _sentinel,
    Object? sizeBytes,
    Object? startedAt,
    Object? durationMs,
    Object? body = _sentinel,
    Object? redactedFields,
  }) {
    _value;
    return CapturedExchange.fromTrusted(
      id: id == null ? _value.id : id as String,
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      requestUri: requestUri == null ? _value.requestUri : requestUri as Uri,
      method: method == null ? _value.method : method as String,
      requestHeaders: requestHeaders == null
          ? _value.requestHeaders
          : requestHeaders as Map<String, String>,
      statusCode: _zorphyCopyWithIdentical(statusCode, _sentinel)
          ? _value.statusCode
          : statusCode as int?,
      responseHeaders: responseHeaders == null
          ? _value.responseHeaders
          : responseHeaders as Map<String, String>,
      contentType: _zorphyCopyWithIdentical(contentType, _sentinel)
          ? _value.contentType
          : contentType as String?,
      sizeBytes: sizeBytes == null ? _value.sizeBytes : sizeBytes as int,
      startedAt: startedAt == null ? _value.startedAt : startedAt as DateTime,
      durationMs: durationMs == null ? _value.durationMs : durationMs as int,
      body: _zorphyCopyWithIdentical(body, _sentinel)
          ? _value.body
          : body as String?,
      redactedFields: redactedFields == null
          ? _value.redactedFields
          : redactedFields as List<String>,
    );
  }
}

class CapturedExchangeMockData {
  CapturedExchangeMockData._();

  static CapturedExchange single({int seed = 0, int depth = 0}) {
    return CapturedExchange.fromTrusted(
      id: '1f77ddc5-49df-4456-81f4-49df45651f77',
      webViewId: 'webviewid-${seed}',
      requestUri: Uri.parse('https://example.com/${seed}'),
      method: 'method-${seed}',
      requestHeaders: {'requestheaders-${seed}': 'requestheaders-${seed}'},
      statusCode: seed % 97 + 535,
      responseHeaders: {'responseheaders-${seed}': 'responseheaders-${seed}'},
      contentType: 'contenttype-${seed}',
      sizeBytes: seed % 97 + 522,
      startedAt: DateTime.utc(2026, 1, 1).add(Duration(hours: seed + 420)),
      durationMs: seed % 97 + 642,
      body: 'body-${seed}',
      redactedFields: ['redactedfields-${seed}'],
    );
  }

  static CapturedExchange? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CapturedExchange> list({int count = 10}) {
    return List<CapturedExchange>.generate(
      count,
      (index) => single(seed: index),
    );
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

DateTime? _boundaryDateTime(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is DateTime) {
    return value;
  }
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) {
      return parsed;
    }
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'DateTime (ISO-8601 String)',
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

/// Typed lenses over [CapturedExchange] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CapturedExchange.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CapturedExchangeLenses {
  const CapturedExchangeLenses();

  ZorphyLens<CapturedExchange, String> get id =>
      const ZorphyLens<CapturedExchange, String>(
        path: CapturedExchange.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(CapturedExchange root) => root.id;

  static CapturedExchange _setId(CapturedExchange root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<CapturedExchange, String> get webViewId =>
      const ZorphyLens<CapturedExchange, String>(
        path: CapturedExchange.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(CapturedExchange root) => root.webViewId;

  static CapturedExchange _setWebViewId(CapturedExchange root, String value) =>
      root.copyWith(webViewId: value);

  ZorphyLens<CapturedExchange, Uri> get requestUri =>
      const ZorphyLens<CapturedExchange, Uri>(
        path: CapturedExchange.requestUriPointer,
        get: _getRequestUri,
        set: _setRequestUri,
      );

  static Uri _getRequestUri(CapturedExchange root) => root.requestUri;

  static CapturedExchange _setRequestUri(CapturedExchange root, Uri value) =>
      root.copyWith(requestUri: value);

  ZorphyLens<CapturedExchange, String> get method =>
      const ZorphyLens<CapturedExchange, String>(
        path: CapturedExchange.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static String _getMethod(CapturedExchange root) => root.method;

  static CapturedExchange _setMethod(CapturedExchange root, String value) =>
      root.copyWith(method: value);

  ZorphyLens<CapturedExchange, Map<String, String>> get requestHeaders =>
      const ZorphyLens<CapturedExchange, Map<String, String>>(
        path: CapturedExchange.requestHeadersPointer,
        get: _getRequestHeaders,
        set: _setRequestHeaders,
      );

  static Map<String, String> _getRequestHeaders(CapturedExchange root) =>
      root.requestHeaders;

  static CapturedExchange _setRequestHeaders(
    CapturedExchange root,
    Map<String, String> value,
  ) => root.copyWith(requestHeaders: value);

  ZorphyLens<CapturedExchange, int?> get statusCode =>
      const ZorphyLens<CapturedExchange, int?>(
        path: CapturedExchange.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static int? _getStatusCode(CapturedExchange root) => root.statusCode;

  static CapturedExchange _setStatusCode(CapturedExchange root, int? value) =>
      root.copyWith(statusCode: value);

  ZorphyLens<CapturedExchange, Map<String, String>> get responseHeaders =>
      const ZorphyLens<CapturedExchange, Map<String, String>>(
        path: CapturedExchange.responseHeadersPointer,
        get: _getResponseHeaders,
        set: _setResponseHeaders,
      );

  static Map<String, String> _getResponseHeaders(CapturedExchange root) =>
      root.responseHeaders;

  static CapturedExchange _setResponseHeaders(
    CapturedExchange root,
    Map<String, String> value,
  ) => root.copyWith(responseHeaders: value);

  ZorphyLens<CapturedExchange, String?> get contentType =>
      const ZorphyLens<CapturedExchange, String?>(
        path: CapturedExchange.contentTypePointer,
        get: _getContentType,
        set: _setContentType,
      );

  static String? _getContentType(CapturedExchange root) => root.contentType;

  static CapturedExchange _setContentType(
    CapturedExchange root,
    String? value,
  ) => root.copyWith(contentType: value);

  ZorphyLens<CapturedExchange, int> get sizeBytes =>
      const ZorphyLens<CapturedExchange, int>(
        path: CapturedExchange.sizeBytesPointer,
        get: _getSizeBytes,
        set: _setSizeBytes,
      );

  static int _getSizeBytes(CapturedExchange root) => root.sizeBytes;

  static CapturedExchange _setSizeBytes(CapturedExchange root, int value) =>
      root.copyWith(sizeBytes: value);

  ZorphyLens<CapturedExchange, DateTime> get startedAt =>
      const ZorphyLens<CapturedExchange, DateTime>(
        path: CapturedExchange.startedAtPointer,
        get: _getStartedAt,
        set: _setStartedAt,
      );

  static DateTime _getStartedAt(CapturedExchange root) => root.startedAt;

  static CapturedExchange _setStartedAt(
    CapturedExchange root,
    DateTime value,
  ) => root.copyWith(startedAt: value);

  ZorphyLens<CapturedExchange, int> get durationMs =>
      const ZorphyLens<CapturedExchange, int>(
        path: CapturedExchange.durationMsPointer,
        get: _getDurationMs,
        set: _setDurationMs,
      );

  static int _getDurationMs(CapturedExchange root) => root.durationMs;

  static CapturedExchange _setDurationMs(CapturedExchange root, int value) =>
      root.copyWith(durationMs: value);

  ZorphyLens<CapturedExchange, String?> get body =>
      const ZorphyLens<CapturedExchange, String?>(
        path: CapturedExchange.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static String? _getBody(CapturedExchange root) => root.body;

  static CapturedExchange _setBody(CapturedExchange root, String? value) =>
      root.copyWith(body: value);

  ZorphyLens<CapturedExchange, List<String>> get redactedFields =>
      const ZorphyLens<CapturedExchange, List<String>>(
        path: CapturedExchange.redactedFieldsPointer,
        get: _getRedactedFields,
        set: _setRedactedFields,
      );

  static List<String> _getRedactedFields(CapturedExchange root) =>
      root.redactedFields;

  static CapturedExchange _setRedactedFields(
    CapturedExchange root,
    List<String> value,
  ) => root.copyWith(redactedFields: value);
}

/// Typed field descriptors over [CapturedExchange] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CapturedExchangeFields.all`.
abstract final class CapturedExchangeFields {
  static const ZorphyField<CapturedExchange, String> id =
      ZorphyField<CapturedExchange, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: CapturedExchange.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<CapturedExchange, String> webViewId =
      ZorphyField<CapturedExchange, String>(
        name: 'webViewId',
        jsonKey: 'webViewId',
        pointer: CapturedExchange.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static const ZorphyField<CapturedExchange, Uri> requestUri =
      ZorphyField<CapturedExchange, Uri>(
        name: 'requestUri',
        jsonKey: 'requestUri',
        pointer: CapturedExchange.requestUriPointer,
        get: _getRequestUri,
        set: _setRequestUri,
      );

  static const ZorphyField<CapturedExchange, String> method =
      ZorphyField<CapturedExchange, String>(
        name: 'method',
        jsonKey: 'method',
        pointer: CapturedExchange.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static const ZorphyField<CapturedExchange, Map<String, String>>
  requestHeaders = ZorphyField<CapturedExchange, Map<String, String>>(
    name: 'requestHeaders',
    jsonKey: 'requestHeaders',
    pointer: CapturedExchange.requestHeadersPointer,
    get: _getRequestHeaders,
    set: _setRequestHeaders,
  );

  static const ZorphyField<CapturedExchange, int?> statusCode =
      ZorphyField<CapturedExchange, int?>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: CapturedExchange.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static const ZorphyField<CapturedExchange, Map<String, String>>
  responseHeaders = ZorphyField<CapturedExchange, Map<String, String>>(
    name: 'responseHeaders',
    jsonKey: 'responseHeaders',
    pointer: CapturedExchange.responseHeadersPointer,
    get: _getResponseHeaders,
    set: _setResponseHeaders,
  );

  static const ZorphyField<CapturedExchange, String?> contentType =
      ZorphyField<CapturedExchange, String?>(
        name: 'contentType',
        jsonKey: 'contentType',
        pointer: CapturedExchange.contentTypePointer,
        get: _getContentType,
        set: _setContentType,
      );

  static const ZorphyField<CapturedExchange, int> sizeBytes =
      ZorphyField<CapturedExchange, int>(
        name: 'sizeBytes',
        jsonKey: 'sizeBytes',
        pointer: CapturedExchange.sizeBytesPointer,
        get: _getSizeBytes,
        set: _setSizeBytes,
      );

  static const ZorphyField<CapturedExchange, DateTime> startedAt =
      ZorphyField<CapturedExchange, DateTime>(
        name: 'startedAt',
        jsonKey: 'startedAt',
        pointer: CapturedExchange.startedAtPointer,
        get: _getStartedAt,
        set: _setStartedAt,
      );

  static const ZorphyField<CapturedExchange, int> durationMs =
      ZorphyField<CapturedExchange, int>(
        name: 'durationMs',
        jsonKey: 'durationMs',
        pointer: CapturedExchange.durationMsPointer,
        get: _getDurationMs,
        set: _setDurationMs,
      );

  static const ZorphyField<CapturedExchange, String?> body =
      ZorphyField<CapturedExchange, String?>(
        name: 'body',
        jsonKey: 'body',
        pointer: CapturedExchange.bodyPointer,
        get: _getBody,
        set: _setBody,
      );

  static const ZorphyField<CapturedExchange, List<String>> redactedFields =
      ZorphyField<CapturedExchange, List<String>>(
        name: 'redactedFields',
        jsonKey: 'redactedFields',
        pointer: CapturedExchange.redactedFieldsPointer,
        get: _getRedactedFields,
        set: _setRedactedFields,
      );

  static final List<ZorphyField<CapturedExchange, Object?>> all =
      List.unmodifiable([
        id.asObject,
        webViewId.asObject,
        requestUri.asObject,
        method.asObject,
        requestHeaders.asObject,
        statusCode.asObject,
        responseHeaders.asObject,
        contentType.asObject,
        sizeBytes.asObject,
        startedAt.asObject,
        durationMs.asObject,
        body.asObject,
        redactedFields.asObject,
      ]);

  static String _getId(CapturedExchange root) => root.id;

  static CapturedExchange _setId(CapturedExchange root, String value) =>
      root.copyWith(id: value);

  static String _getWebViewId(CapturedExchange root) => root.webViewId;

  static CapturedExchange _setWebViewId(CapturedExchange root, String value) =>
      root.copyWith(webViewId: value);

  static Uri _getRequestUri(CapturedExchange root) => root.requestUri;

  static CapturedExchange _setRequestUri(CapturedExchange root, Uri value) =>
      root.copyWith(requestUri: value);

  static String _getMethod(CapturedExchange root) => root.method;

  static CapturedExchange _setMethod(CapturedExchange root, String value) =>
      root.copyWith(method: value);

  static Map<String, String> _getRequestHeaders(CapturedExchange root) =>
      root.requestHeaders;

  static CapturedExchange _setRequestHeaders(
    CapturedExchange root,
    Map<String, String> value,
  ) => root.copyWith(requestHeaders: value);

  static int? _getStatusCode(CapturedExchange root) => root.statusCode;

  static CapturedExchange _setStatusCode(CapturedExchange root, int? value) =>
      root.copyWith(statusCode: value);

  static Map<String, String> _getResponseHeaders(CapturedExchange root) =>
      root.responseHeaders;

  static CapturedExchange _setResponseHeaders(
    CapturedExchange root,
    Map<String, String> value,
  ) => root.copyWith(responseHeaders: value);

  static String? _getContentType(CapturedExchange root) => root.contentType;

  static CapturedExchange _setContentType(
    CapturedExchange root,
    String? value,
  ) => root.copyWith(contentType: value);

  static int _getSizeBytes(CapturedExchange root) => root.sizeBytes;

  static CapturedExchange _setSizeBytes(CapturedExchange root, int value) =>
      root.copyWith(sizeBytes: value);

  static DateTime _getStartedAt(CapturedExchange root) => root.startedAt;

  static CapturedExchange _setStartedAt(
    CapturedExchange root,
    DateTime value,
  ) => root.copyWith(startedAt: value);

  static int _getDurationMs(CapturedExchange root) => root.durationMs;

  static CapturedExchange _setDurationMs(CapturedExchange root, int value) =>
      root.copyWith(durationMs: value);

  static String? _getBody(CapturedExchange root) => root.body;

  static CapturedExchange _setBody(CapturedExchange root, String? value) =>
      root.copyWith(body: value);

  static List<String> _getRedactedFields(CapturedExchange root) =>
      root.redactedFields;

  static CapturedExchange _setRedactedFields(
    CapturedExchange root,
    List<String> value,
  ) => root.copyWith(redactedFields: value);
}

/// The reflection-free value descriptor for [CapturedExchange] (arrrrny/zorphy#1167).
final class _CapturedExchangeDescriptor
    implements ZorphyValueDescriptor<CapturedExchange> {
  const _CapturedExchangeDescriptor._();

  String get typeName {
    return 'CapturedExchange';
  }

  List<Field<CapturedExchange, Object?>> get fields {
    return [
      Field<CapturedExchange, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<CapturedExchange, Object?>(
        'webViewId',
        (entity) => entity.webViewId,
        (entity, value) => entity.copyWith(webViewId: value as String),
      ),
      Field<CapturedExchange, Object?>(
        'requestUri',
        (entity) => entity.requestUri,
        (entity, value) => entity.copyWith(requestUri: value as Uri),
      ),
      Field<CapturedExchange, Object?>(
        'method',
        (entity) => entity.method,
        (entity, value) => entity.copyWith(method: value as String),
      ),
      Field<CapturedExchange, Object?>(
        'requestHeaders',
        (entity) => entity.requestHeaders,
        (entity, value) =>
            entity.copyWith(requestHeaders: value as Map<String, String>),
      ),
      Field<CapturedExchange, Object?>(
        'statusCode',
        (entity) => entity.statusCode,
        (entity, value) => entity.copyWith(statusCode: value as int?),
      ),
      Field<CapturedExchange, Object?>(
        'responseHeaders',
        (entity) => entity.responseHeaders,
        (entity, value) =>
            entity.copyWith(responseHeaders: value as Map<String, String>),
      ),
      Field<CapturedExchange, Object?>(
        'contentType',
        (entity) => entity.contentType,
        (entity, value) => entity.copyWith(contentType: value as String?),
      ),
      Field<CapturedExchange, Object?>(
        'sizeBytes',
        (entity) => entity.sizeBytes,
        (entity, value) => entity.copyWith(sizeBytes: value as int),
      ),
      Field<CapturedExchange, Object?>(
        'startedAt',
        (entity) => entity.startedAt,
        (entity, value) => entity.copyWith(startedAt: value as DateTime),
      ),
      Field<CapturedExchange, Object?>(
        'durationMs',
        (entity) => entity.durationMs,
        (entity, value) => entity.copyWith(durationMs: value as int),
      ),
      Field<CapturedExchange, Object?>(
        'body',
        (entity) => entity.body,
        (entity, value) => entity.copyWith(body: value as String?),
      ),
      Field<CapturedExchange, Object?>(
        'redactedFields',
        (entity) => entity.redactedFields,
        (entity, value) =>
            entity.copyWith(redactedFields: value as List<String>),
      ),
    ];
  }

  Map<String, Object?> toWire(CapturedExchange entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<CapturedExchange> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return CapturedExchange.fromWire(raw, mode: mode);
  }

  Field<CapturedExchange, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
