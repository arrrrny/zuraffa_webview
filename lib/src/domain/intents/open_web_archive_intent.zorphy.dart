// dart format width=80
part of 'open_web_archive_intent.dart';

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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class OpenWebArchiveIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  OpenWebArchiveIntent({
    required this.webViewId,
    required this.data,
    required this.mimeType,
    this.requestNonce,
  });

  final String webViewId;

  final List<int> data;

  final String mimeType;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<OpenWebArchiveIntent> descriptor =
      _OpenWebArchiveIntentDescriptor._();

  static ZorphyBoundaryResult<OpenWebArchiveIntent> fromWire(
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
      return BoundaryErr<OpenWebArchiveIntent>(
        targetType: 'OpenWebArchiveIntent',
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
          'data',
          'mimeType',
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
    final Object? raw_data = rawMap['data'];
    List<int>? _data;
    final list_data = _boundaryList(raw_data, '/data', violations);
    if (list_data != null) {
      final decoded_data = <int>[];
      for (var i = 0; i < list_data.length; i++) {
        final path_data = '/data' + '[$i]';
        final element_data = _boundaryAs<int>(
          list_data[i],
          path_data,
          violations,
        );
        if (element_data != null) {
          decoded_data.add(element_data);
        }
      }
      _data = decoded_data;
    }
    final Object? raw_mimeType = rawMap['mimeType'];
    final String? _mimeType = _boundaryAs<String>(
      raw_mimeType,
      '/mimeType',
      violations,
    );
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
      return BoundaryErr<OpenWebArchiveIntent>(
        targetType: 'OpenWebArchiveIntent',
        violations: violations,
      );
    }
    return BoundaryOk<OpenWebArchiveIntent>(
      OpenWebArchiveIntent(
        webViewId: _webViewId!,
        data: _data!,
        mimeType: _mimeType!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'OpenWebArchiveIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'open_web_archive_intent',
      'webViewId': this.webViewId,
      'data': this.data,
      'mimeType': this.mimeType,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'data': this.data,
    'mimeType': this.mimeType,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _OpenWebArchiveIntentDescriptor
    implements ZorphyIntentDescriptor<OpenWebArchiveIntent> {
  const _OpenWebArchiveIntentDescriptor._();

  String get intentName => r'OpenWebArchiveIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<OpenWebArchiveIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<OpenWebArchiveIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return OpenWebArchiveIntent.fromWire(raw);
  }
}

class OpenWebArchiveIntentMockData {
  OpenWebArchiveIntentMockData._();

  static OpenWebArchiveIntent single({int seed = 0, int depth = 0}) {
    return OpenWebArchiveIntent(
      webViewId: 'webviewid-${seed}',
      data: [seed % 97 + 10],
      mimeType: 'mimetype-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static OpenWebArchiveIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<OpenWebArchiveIntent> list({int count = 10}) {
    return List<OpenWebArchiveIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class OpenWebArchiveIntentWireFixtures {
  OpenWebArchiveIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return OpenWebArchiveIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('data'));
    maps.add(Map<String, Object?>.of(base)..['data'] = 'not-a-list');
    maps.add(Map<String, Object?>.of(base)..remove('mimeType'));
    maps.add(Map<String, Object?>.of(base)..['mimeType'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
