// dart format width=80
part of 'find_next_intent.dart';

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

/// Typed lenses over [FindNextIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FindNextIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FindNextIntentLenses {
  const FindNextIntentLenses();

  ZorphyLens<FindNextIntent, String> get webViewId =>
      const ZorphyLens<FindNextIntent, String>(
        path: FindNextIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(FindNextIntent root) => root.webViewId;

  static FindNextIntent _setWebViewId(FindNextIntent root, String value) =>
      root.copyWith(webViewId: value);
}

final class FindNextIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  FindNextIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<FindNextIntent> descriptor =
      _FindNextIntentDescriptor._();

  static const FindNextIntentLenses lenses = FindNextIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<FindNextIntent> fromWire(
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
      return BoundaryErr<FindNextIntent>(
        targetType: 'FindNextIntent',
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
    if (tag != 'find_next_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'find_next_intent',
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
      return BoundaryErr<FindNextIntent>(
        targetType: 'FindNextIntent',
        violations: violations,
      );
    }
    return BoundaryOk<FindNextIntent>(FindNextIntent(webViewId: _webViewId!));
  }

  String get intentName => r'FindNextIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'find_next_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  FindNextIntentCopyWith get copyWith => _FindNextIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is FindNextIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FindNextIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FindNextIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<FindNextIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class FindNextIntentCopyWith {
  FindNextIntent call({String? webViewId});
}

final class _FindNextIntentCopyWith implements FindNextIntentCopyWith {
  const _FindNextIntentCopyWith(this._value);

  final FindNextIntent _value;

  @override
  FindNextIntent call({Object? webViewId}) {
    _value;
    return FindNextIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _FindNextIntentDescriptor
    implements ZorphyIntentDescriptor<FindNextIntent> {
  const _FindNextIntentDescriptor._();

  String get intentName => r'FindNextIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<FindNextIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<FindNextIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return FindNextIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class FindNextIntentMockData {
  FindNextIntentMockData._();

  static FindNextIntent single({int seed = 0, int depth = 0}) {
    return FindNextIntent(webViewId: 'webviewid-${seed}');
  }

  static FindNextIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FindNextIntent> list({int count = 10}) {
    return List<FindNextIntent>.generate(count, (index) => single(seed: index));
  }
}

class FindNextIntentWireFixtures {
  FindNextIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return FindNextIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class FindNextIntentWireCodecs {
  FindNextIntentWireCodecs._();

  static final ZorphyWireCodecTable<FindNextIntent> table =
      ZorphyWireCodecTable<FindNextIntent>(
        <ZorphyWireCodecEntry<FindNextIntent>>[
          ZorphyWireCodecEntry<FindNextIntent>(
            typeName: 'find_next_intent',
            matches: (Object? value) => value is FindNextIntent,
            encode: (FindNextIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                FindNextIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
