// dart format width=80
part of 'evaluate_javascript_intent.dart';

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

class EvaluateJavaScriptIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  EvaluateJavaScriptIntent({required this.webViewId, required this.script});

  final String webViewId;

  final String script;

  static const ZorphyIntentDescriptor<EvaluateJavaScriptIntent> descriptor =
      _EvaluateJavaScriptIntentDescriptor._();

  static ZorphyBoundaryResult<EvaluateJavaScriptIntent> fromWire(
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
      return BoundaryErr<EvaluateJavaScriptIntent>(
        targetType: 'EvaluateJavaScriptIntent',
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
        if (!<String>{'webViewId', 'script', 'kind'}.contains(key)) {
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
    final Object? raw_script = rawMap['script'];
    final String? _script = _boundaryAs<String>(
      raw_script,
      '/script',
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<EvaluateJavaScriptIntent>(
        targetType: 'EvaluateJavaScriptIntent',
        violations: violations,
      );
    }
    return BoundaryOk<EvaluateJavaScriptIntent>(
      EvaluateJavaScriptIntent(webViewId: _webViewId!, script: _script!),
    );
  }

  String get intentName => r'EvaluateJavaScriptIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'evaluate_java_script_intent',
      'webViewId': this.webViewId,
      'script': this.script,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'script': this.script,
  });
}

class _EvaluateJavaScriptIntentDescriptor
    implements ZorphyIntentDescriptor<EvaluateJavaScriptIntent> {
  const _EvaluateJavaScriptIntentDescriptor._();

  String get intentName => r'EvaluateJavaScriptIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<EvaluateJavaScriptIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<EvaluateJavaScriptIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return EvaluateJavaScriptIntent.fromWire(raw);
  }
}

class EvaluateJavaScriptIntentMockData {
  EvaluateJavaScriptIntentMockData._();

  static EvaluateJavaScriptIntent single({int seed = 0, int depth = 0}) {
    return EvaluateJavaScriptIntent(
      webViewId: 'webviewid-${seed}',
      script: 'script-${seed}',
    );
  }

  static EvaluateJavaScriptIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<EvaluateJavaScriptIntent> list({int count = 10}) {
    return List<EvaluateJavaScriptIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class EvaluateJavaScriptIntentWireFixtures {
  EvaluateJavaScriptIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return EvaluateJavaScriptIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('script'));
    maps.add(Map<String, Object?>.of(base)..['script'] = 12345);
    return maps;
  }
}
