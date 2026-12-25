// dart format width=80
part of 'read_navigation_state_intent.dart';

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

/// Typed lenses over [ReadNavigationStateIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadNavigationStateIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadNavigationStateIntentLenses {
  const ReadNavigationStateIntentLenses();

  ZorphyLens<ReadNavigationStateIntent, String> get webViewId =>
      const ZorphyLens<ReadNavigationStateIntent, String>(
        path: ReadNavigationStateIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReadNavigationStateIntent root) => root.webViewId;

  static ReadNavigationStateIntent _setWebViewId(
    ReadNavigationStateIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class ReadNavigationStateIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadNavigationStateIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<ReadNavigationStateIntent> descriptor =
      _ReadNavigationStateIntentDescriptor._();

  static const ReadNavigationStateIntentLenses lenses =
      ReadNavigationStateIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<ReadNavigationStateIntent> fromWire(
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
      return BoundaryErr<ReadNavigationStateIntent>(
        targetType: 'ReadNavigationStateIntent',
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
    if (tag != 'read_navigation_state_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_navigation_state_intent',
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
      return BoundaryErr<ReadNavigationStateIntent>(
        targetType: 'ReadNavigationStateIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadNavigationStateIntent>(
      ReadNavigationStateIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'ReadNavigationStateIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_navigation_state_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  ReadNavigationStateIntentCopyWith get copyWith =>
      _ReadNavigationStateIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadNavigationStateIntent &&
        this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadNavigationStateIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadNavigationStateIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReadNavigationStateIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadNavigationStateIntentCopyWith {
  ReadNavigationStateIntent call({String? webViewId});
}

final class _ReadNavigationStateIntentCopyWith
    implements ReadNavigationStateIntentCopyWith {
  const _ReadNavigationStateIntentCopyWith(this._value);

  final ReadNavigationStateIntent _value;

  @override
  ReadNavigationStateIntent call({Object? webViewId}) {
    _value;
    return ReadNavigationStateIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _ReadNavigationStateIntentDescriptor
    implements ZorphyIntentDescriptor<ReadNavigationStateIntent> {
  const _ReadNavigationStateIntentDescriptor._();

  String get intentName => r'ReadNavigationStateIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadNavigationStateIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadNavigationStateIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadNavigationStateIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadNavigationStateIntentMockData {
  ReadNavigationStateIntentMockData._();

  static ReadNavigationStateIntent single({int seed = 0, int depth = 0}) {
    return ReadNavigationStateIntent(webViewId: 'webviewid-${seed}');
  }

  static ReadNavigationStateIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadNavigationStateIntent> list({int count = 10}) {
    return List<ReadNavigationStateIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadNavigationStateIntentWireFixtures {
  ReadNavigationStateIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadNavigationStateIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class ReadNavigationStateIntentWireCodecs {
  ReadNavigationStateIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadNavigationStateIntent> table =
      ZorphyWireCodecTable<ReadNavigationStateIntent>(
        <ZorphyWireCodecEntry<ReadNavigationStateIntent>>[
          ZorphyWireCodecEntry<ReadNavigationStateIntent>(
            typeName: 'read_navigation_state_intent',
            matches: (Object? value) => value is ReadNavigationStateIntent,
            encode: (ReadNavigationStateIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadNavigationStateIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
