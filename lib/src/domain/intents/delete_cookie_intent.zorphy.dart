// dart format width=80
part of 'delete_cookie_intent.dart';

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

class DeleteCookieIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  DeleteCookieIntent({
    required this.webViewId,
    required this.name,
    this.domain,
    this.path,
    this.requestNonce,
  });

  final String webViewId;

  final String name;

  final String? domain;

  final String? path;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<DeleteCookieIntent> descriptor =
      _DeleteCookieIntentDescriptor._();

  static ZorphyBoundaryResult<DeleteCookieIntent> fromWire(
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
      return BoundaryErr<DeleteCookieIntent>(
        targetType: 'DeleteCookieIntent',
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
          'name',
          'domain',
          'path',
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
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(raw_name, '/name', violations);
    final Object? raw_domain = rawMap['domain'];
    String? _domain;
    if (raw_domain != null) {
      _domain = _boundaryAs<String>(raw_domain, '/domain', violations);
    }
    final Object? raw_path = rawMap['path'];
    String? _path;
    if (raw_path != null) {
      _path = _boundaryAs<String>(raw_path, '/path', violations);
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
      return BoundaryErr<DeleteCookieIntent>(
        targetType: 'DeleteCookieIntent',
        violations: violations,
      );
    }
    return BoundaryOk<DeleteCookieIntent>(
      DeleteCookieIntent(
        webViewId: _webViewId!,
        name: _name!,
        domain: _domain,
        path: _path,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'DeleteCookieIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'delete_cookie_intent',
      'webViewId': this.webViewId,
      'name': this.name,
      'domain': (() {
        final _domain = this.domain;
        return _domain == null ? null : _domain;
      })(),
      'path': (() {
        final _path = this.path;
        return _path == null ? null : _path;
      })(),
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'name': this.name,
    'domain': (() {
      final _domain = this.domain;
      return _domain == null ? null : _domain;
    })(),
    'path': (() {
      final _path = this.path;
      return _path == null ? null : _path;
    })(),
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _DeleteCookieIntentDescriptor
    implements ZorphyIntentDescriptor<DeleteCookieIntent> {
  const _DeleteCookieIntentDescriptor._();

  String get intentName => r'DeleteCookieIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<DeleteCookieIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<DeleteCookieIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return DeleteCookieIntent.fromWire(raw);
  }
}

class DeleteCookieIntentMockData {
  DeleteCookieIntentMockData._();

  static DeleteCookieIntent single({int seed = 0, int depth = 0}) {
    return DeleteCookieIntent(
      webViewId: 'webviewid-${seed}',
      name: 'name-${seed}',
      domain: 'domain-${seed}',
      path: 'path-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static DeleteCookieIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DeleteCookieIntent> list({int count = 10}) {
    return List<DeleteCookieIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DeleteCookieIntentWireFixtures {
  DeleteCookieIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return DeleteCookieIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('name'));
    maps.add(Map<String, Object?>.of(base)..['name'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['domain'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['path'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
