// dart format width=80
part of 'dispose_webview_intent.dart';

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

/// Typed lenses over [DisposeWebViewIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DisposeWebViewIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DisposeWebViewIntentLenses {
  const DisposeWebViewIntentLenses();

  ZorphyLens<DisposeWebViewIntent, String> get webViewId =>
      const ZorphyLens<DisposeWebViewIntent, String>(
        path: DisposeWebViewIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(DisposeWebViewIntent root) => root.webViewId;

  static DisposeWebViewIntent _setWebViewId(
    DisposeWebViewIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class DisposeWebViewIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  DisposeWebViewIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<DisposeWebViewIntent> descriptor =
      _DisposeWebViewIntentDescriptor._();

  static const DisposeWebViewIntentLenses lenses = DisposeWebViewIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<DisposeWebViewIntent> fromWire(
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
      return BoundaryErr<DisposeWebViewIntent>(
        targetType: 'DisposeWebViewIntent',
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
    if (tag != 'dispose_web_view_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'dispose_web_view_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'kind'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<DisposeWebViewIntent>(
        targetType: 'DisposeWebViewIntent',
        violations: violations,
      );
    }
    return BoundaryOk<DisposeWebViewIntent>(
      DisposeWebViewIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'DisposeWebViewIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'dispose_web_view_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  DisposeWebViewIntentCopyWith get copyWith =>
      _DisposeWebViewIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is DisposeWebViewIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DisposeWebViewIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DisposeWebViewIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<DisposeWebViewIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class DisposeWebViewIntentCopyWith {
  DisposeWebViewIntent call({String? webViewId});
}

final class _DisposeWebViewIntentCopyWith
    implements DisposeWebViewIntentCopyWith {
  const _DisposeWebViewIntentCopyWith(this._value);

  final DisposeWebViewIntent _value;

  @override
  DisposeWebViewIntent call({Object? webViewId}) {
    _value;
    return DisposeWebViewIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _DisposeWebViewIntentDescriptor
    implements ZorphyIntentDescriptor<DisposeWebViewIntent> {
  const _DisposeWebViewIntentDescriptor._();

  String get intentName => r'DisposeWebViewIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<DisposeWebViewIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<DisposeWebViewIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return DisposeWebViewIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class DisposeWebViewIntentMockData {
  DisposeWebViewIntentMockData._();

  static DisposeWebViewIntent single({int seed = 0, int depth = 0}) {
    return DisposeWebViewIntent(webViewId: 'webviewid-${seed}');
  }

  static DisposeWebViewIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DisposeWebViewIntent> list({int count = 10}) {
    return List<DisposeWebViewIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class DisposeWebViewIntentWireFixtures {
  DisposeWebViewIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return DisposeWebViewIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class DisposeWebViewIntentWireCodecs {
  DisposeWebViewIntentWireCodecs._();

  static final ZorphyWireCodecTable<DisposeWebViewIntent> table =
      ZorphyWireCodecTable<DisposeWebViewIntent>(
        <ZorphyWireCodecEntry<DisposeWebViewIntent>>[
          ZorphyWireCodecEntry<DisposeWebViewIntent>(
            typeName: 'dispose_web_view_intent',
            matches: (Object? value) => value is DisposeWebViewIntent,
            encode: (DisposeWebViewIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                DisposeWebViewIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
