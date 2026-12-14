// dart format width=80
part of 'save_web_archive_intent.dart';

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

class SaveWebArchiveIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  SaveWebArchiveIntent({required this.webViewId, this.requestNonce});

  final String webViewId;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<SaveWebArchiveIntent> descriptor =
      _SaveWebArchiveIntentDescriptor._();

  static ZorphyBoundaryResult<SaveWebArchiveIntent> fromWire(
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
      return BoundaryErr<SaveWebArchiveIntent>(
        targetType: 'SaveWebArchiveIntent',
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
        if (!<String>{'webViewId', 'requestNonce', 'kind'}.contains(key)) {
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
      return BoundaryErr<SaveWebArchiveIntent>(
        targetType: 'SaveWebArchiveIntent',
        violations: violations,
      );
    }
    return BoundaryOk<SaveWebArchiveIntent>(
      SaveWebArchiveIntent(webViewId: _webViewId!, requestNonce: _requestNonce),
    );
  }

  String get intentName => r'SaveWebArchiveIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'save_web_archive_intent',
      'webViewId': this.webViewId,
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _SaveWebArchiveIntentDescriptor
    implements ZorphyIntentDescriptor<SaveWebArchiveIntent> {
  const _SaveWebArchiveIntentDescriptor._();

  String get intentName => r'SaveWebArchiveIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<SaveWebArchiveIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<SaveWebArchiveIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return SaveWebArchiveIntent.fromWire(raw);
  }
}

class SaveWebArchiveIntentMockData {
  SaveWebArchiveIntentMockData._();

  static SaveWebArchiveIntent single({int seed = 0, int depth = 0}) {
    return SaveWebArchiveIntent(
      webViewId: 'webviewid-${seed}',
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static SaveWebArchiveIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SaveWebArchiveIntent> list({int count = 10}) {
    return List<SaveWebArchiveIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SaveWebArchiveIntentWireFixtures {
  SaveWebArchiveIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return SaveWebArchiveIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
