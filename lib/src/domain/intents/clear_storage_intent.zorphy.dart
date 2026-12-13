// dart format width=80
part of 'clear_storage_intent.dart';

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

class ClearStorageIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ClearStorageIntent({
    required this.webViewId,
    required this.area,
    this.requestNonce,
    this.origin,
  });

  final String webViewId;

  final String area;

  final String? requestNonce;

  final String? origin;

  static const ZorphyIntentDescriptor<ClearStorageIntent> descriptor =
      _ClearStorageIntentDescriptor._();

  static ZorphyBoundaryResult<ClearStorageIntent> fromWire(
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
      return BoundaryErr<ClearStorageIntent>(
        targetType: 'ClearStorageIntent',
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
          'area',
          'requestNonce',
          'origin',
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
    final Object? raw_area = rawMap['area'];
    final String? _area = _boundaryAs<String>(raw_area, '/area', violations);
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
    }
    final Object? raw_origin = rawMap['origin'];
    String? _origin;
    if (raw_origin != null) {
      _origin = _boundaryAs<String>(raw_origin, '/origin', violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ClearStorageIntent>(
        targetType: 'ClearStorageIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ClearStorageIntent>(
      ClearStorageIntent(
        webViewId: _webViewId!,
        area: _area!,
        requestNonce: _requestNonce,
        origin: _origin,
      ),
    );
  }

  String get intentName => r'ClearStorageIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'clear_storage_intent',
      'webViewId': this.webViewId,
      'area': this.area,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
      'origin': (() {
        final _origin = this.origin;
        return _origin == null ? null : _origin;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'area': this.area,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
    'origin': (() {
      final _origin = this.origin;
      return _origin == null ? null : _origin;
    })(),
  });
}

class _ClearStorageIntentDescriptor
    implements ZorphyIntentDescriptor<ClearStorageIntent> {
  const _ClearStorageIntentDescriptor._();

  String get intentName => r'ClearStorageIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ClearStorageIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ClearStorageIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ClearStorageIntent.fromWire(raw);
  }
}

class ClearStorageIntentMockData {
  ClearStorageIntentMockData._();

  static ClearStorageIntent single({int seed = 0, int depth = 0}) {
    return ClearStorageIntent(
      webViewId: 'webviewid-${seed}',
      area: 'area-${seed}',
      requestNonce: 'requestnonce-${seed}',
      origin: 'origin-${seed}',
    );
  }

  static ClearStorageIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClearStorageIntent> list({int count = 10}) {
    return List<ClearStorageIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ClearStorageIntentWireFixtures {
  ClearStorageIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ClearStorageIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('area'));
    maps.add(Map<String, Object?>.of(base)..['area'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['origin'] = 12345);
    return maps;
  }
}
