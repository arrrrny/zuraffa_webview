// dart format width=80
part of 'close_browser_intent.dart';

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

/// Typed lenses over [CloseBrowserIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CloseBrowserIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CloseBrowserIntentLenses {
  const CloseBrowserIntentLenses();

  ZorphyLens<CloseBrowserIntent, String> get webViewId =>
      const ZorphyLens<CloseBrowserIntent, String>(
        path: CloseBrowserIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(CloseBrowserIntent root) => root.webViewId;

  static CloseBrowserIntent _setWebViewId(
    CloseBrowserIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class CloseBrowserIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CloseBrowserIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<CloseBrowserIntent> descriptor =
      _CloseBrowserIntentDescriptor._();

  static const CloseBrowserIntentLenses lenses = CloseBrowserIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<CloseBrowserIntent> fromWire(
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
      return BoundaryErr<CloseBrowserIntent>(
        targetType: 'CloseBrowserIntent',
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
    if (tag != 'close_browser_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'close_browser_intent',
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
      return BoundaryErr<CloseBrowserIntent>(
        targetType: 'CloseBrowserIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CloseBrowserIntent>(
      CloseBrowserIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'CloseBrowserIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'close_browser_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  CloseBrowserIntentCopyWith get copyWith => _CloseBrowserIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is CloseBrowserIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CloseBrowserIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CloseBrowserIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<CloseBrowserIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class CloseBrowserIntentCopyWith {
  CloseBrowserIntent call({String? webViewId});
}

final class _CloseBrowserIntentCopyWith implements CloseBrowserIntentCopyWith {
  const _CloseBrowserIntentCopyWith(this._value);

  final CloseBrowserIntent _value;

  @override
  CloseBrowserIntent call({Object? webViewId}) {
    _value;
    return CloseBrowserIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _CloseBrowserIntentDescriptor
    implements ZorphyIntentDescriptor<CloseBrowserIntent> {
  const _CloseBrowserIntentDescriptor._();

  String get intentName => r'CloseBrowserIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CloseBrowserIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CloseBrowserIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CloseBrowserIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class CloseBrowserIntentMockData {
  CloseBrowserIntentMockData._();

  static CloseBrowserIntent single({int seed = 0, int depth = 0}) {
    return CloseBrowserIntent(webViewId: 'webviewid-${seed}');
  }

  static CloseBrowserIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CloseBrowserIntent> list({int count = 10}) {
    return List<CloseBrowserIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CloseBrowserIntentWireFixtures {
  CloseBrowserIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CloseBrowserIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class CloseBrowserIntentWireCodecs {
  CloseBrowserIntentWireCodecs._();

  static final ZorphyWireCodecTable<CloseBrowserIntent> table =
      ZorphyWireCodecTable<CloseBrowserIntent>(
        <ZorphyWireCodecEntry<CloseBrowserIntent>>[
          ZorphyWireCodecEntry<CloseBrowserIntent>(
            typeName: 'close_browser_intent',
            matches: (Object? value) => value is CloseBrowserIntent,
            encode: (CloseBrowserIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CloseBrowserIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
