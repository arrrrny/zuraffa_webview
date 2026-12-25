// dart format width=80
part of 'evaluate_javascript_intent.dart';

// ignore_for_file: type=lint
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

/// Typed lenses over [EvaluateJavaScriptIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `EvaluateJavaScriptIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class EvaluateJavaScriptIntentLenses {
  const EvaluateJavaScriptIntentLenses();

  ZorphyLens<EvaluateJavaScriptIntent, String> get webViewId =>
      const ZorphyLens<EvaluateJavaScriptIntent, String>(
        path: EvaluateJavaScriptIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(EvaluateJavaScriptIntent root) => root.webViewId;

  static EvaluateJavaScriptIntent _setWebViewId(
    EvaluateJavaScriptIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<EvaluateJavaScriptIntent, String> get script =>
      const ZorphyLens<EvaluateJavaScriptIntent, String>(
        path: EvaluateJavaScriptIntent.scriptPointer,
        get: _getScript,
        set: _setScript,
      );

  static String _getScript(EvaluateJavaScriptIntent root) => root.script;

  static EvaluateJavaScriptIntent _setScript(
    EvaluateJavaScriptIntent root,
    String value,
  ) => root.copyWith(script: value);
}

final class EvaluateJavaScriptIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  EvaluateJavaScriptIntent({required this.webViewId, required this.script});

  final String webViewId;

  final String script;

  static const ZorphyIntentDescriptor<EvaluateJavaScriptIntent> descriptor =
      _EvaluateJavaScriptIntentDescriptor._();

  static const EvaluateJavaScriptIntentLenses lenses =
      EvaluateJavaScriptIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String scriptPointer = '/script';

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
    final Object? tag = rawMap['kind'];
    if (tag != 'evaluate_java_script_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'evaluate_java_script_intent',
          actual: _boundaryDescribe(tag),
        ),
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

  EvaluateJavaScriptIntentCopyWith get copyWith =>
      _EvaluateJavaScriptIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is EvaluateJavaScriptIntent &&
        this.webViewId == other.webViewId &&
        this.script == other.script;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, script]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [EvaluateJavaScriptIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<EvaluateJavaScriptIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<EvaluateJavaScriptIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      scriptPointer => ZorphyLens<EvaluateJavaScriptIntent, Object?>(
        path: scriptPointer,
        get: (root) => root.script,
        set: (root, value) => root.copyWith(script: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class EvaluateJavaScriptIntentCopyWith {
  EvaluateJavaScriptIntent call({String? webViewId, String? script});
}

final class _EvaluateJavaScriptIntentCopyWith
    implements EvaluateJavaScriptIntentCopyWith {
  const _EvaluateJavaScriptIntentCopyWith(this._value);

  final EvaluateJavaScriptIntent _value;

  @override
  EvaluateJavaScriptIntent call({Object? webViewId, Object? script}) {
    _value;
    return EvaluateJavaScriptIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      script: script == null ? _value.script : script as String,
    );
  }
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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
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

final class EvaluateJavaScriptIntentWireCodecs {
  EvaluateJavaScriptIntentWireCodecs._();

  static final ZorphyWireCodecTable<EvaluateJavaScriptIntent> table =
      ZorphyWireCodecTable<EvaluateJavaScriptIntent>(
        <ZorphyWireCodecEntry<EvaluateJavaScriptIntent>>[
          ZorphyWireCodecEntry<EvaluateJavaScriptIntent>(
            typeName: 'evaluate_java_script_intent',
            matches: (Object? value) => value is EvaluateJavaScriptIntent,
            encode: (EvaluateJavaScriptIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                EvaluateJavaScriptIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
