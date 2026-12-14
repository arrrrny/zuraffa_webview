// dart format width=80
part of 'unregister_service_worker_intent.dart';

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

class UnregisterServiceWorkerIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  UnregisterServiceWorkerIntent({required this.scope, this.requestNonce});

  final String scope;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<UnregisterServiceWorkerIntent>
  descriptor = _UnregisterServiceWorkerIntentDescriptor._();

  static ZorphyBoundaryResult<UnregisterServiceWorkerIntent> fromWire(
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
      return BoundaryErr<UnregisterServiceWorkerIntent>(
        targetType: 'UnregisterServiceWorkerIntent',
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
        if (!<String>{'scope', 'requestNonce', 'kind'}.contains(key)) {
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
    final Object? raw_scope = rawMap['scope'];
    final String? _scope = _boundaryAs<String>(raw_scope, '/scope', violations);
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
      return BoundaryErr<UnregisterServiceWorkerIntent>(
        targetType: 'UnregisterServiceWorkerIntent',
        violations: violations,
      );
    }
    return BoundaryOk<UnregisterServiceWorkerIntent>(
      UnregisterServiceWorkerIntent(
        scope: _scope!,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'UnregisterServiceWorkerIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'unregister_service_worker_intent',
      'scope': this.scope,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'scope': this.scope,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _UnregisterServiceWorkerIntentDescriptor
    implements ZorphyIntentDescriptor<UnregisterServiceWorkerIntent> {
  const _UnregisterServiceWorkerIntentDescriptor._();

  String get intentName => r'UnregisterServiceWorkerIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<UnregisterServiceWorkerIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<UnregisterServiceWorkerIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return UnregisterServiceWorkerIntent.fromWire(raw);
  }
}

class UnregisterServiceWorkerIntentMockData {
  UnregisterServiceWorkerIntentMockData._();

  static UnregisterServiceWorkerIntent single({int seed = 0, int depth = 0}) {
    return UnregisterServiceWorkerIntent(
      scope: 'scope-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static UnregisterServiceWorkerIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UnregisterServiceWorkerIntent> list({int count = 10}) {
    return List<UnregisterServiceWorkerIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class UnregisterServiceWorkerIntentWireFixtures {
  UnregisterServiceWorkerIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return UnregisterServiceWorkerIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('scope'));
    maps.add(Map<String, Object?>.of(base)..['scope'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
