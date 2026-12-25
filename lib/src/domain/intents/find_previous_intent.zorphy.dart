// dart format width=80
part of 'find_previous_intent.dart';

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

/// Typed lenses over [FindPreviousIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FindPreviousIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FindPreviousIntentLenses {
  const FindPreviousIntentLenses();

  ZorphyLens<FindPreviousIntent, String> get webViewId =>
      const ZorphyLens<FindPreviousIntent, String>(
        path: FindPreviousIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(FindPreviousIntent root) => root.webViewId;

  static FindPreviousIntent _setWebViewId(
    FindPreviousIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class FindPreviousIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  FindPreviousIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<FindPreviousIntent> descriptor =
      _FindPreviousIntentDescriptor._();

  static const FindPreviousIntentLenses lenses = FindPreviousIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<FindPreviousIntent> fromWire(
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
      return BoundaryErr<FindPreviousIntent>(
        targetType: 'FindPreviousIntent',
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
    if (tag != 'find_previous_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'find_previous_intent',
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
      return BoundaryErr<FindPreviousIntent>(
        targetType: 'FindPreviousIntent',
        violations: violations,
      );
    }
    return BoundaryOk<FindPreviousIntent>(
      FindPreviousIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'FindPreviousIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'find_previous_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  FindPreviousIntentCopyWith get copyWith => _FindPreviousIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is FindPreviousIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FindPreviousIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FindPreviousIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<FindPreviousIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class FindPreviousIntentCopyWith {
  FindPreviousIntent call({String? webViewId});
}

final class _FindPreviousIntentCopyWith implements FindPreviousIntentCopyWith {
  const _FindPreviousIntentCopyWith(this._value);

  final FindPreviousIntent _value;

  @override
  FindPreviousIntent call({Object? webViewId}) {
    _value;
    return FindPreviousIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _FindPreviousIntentDescriptor
    implements ZorphyIntentDescriptor<FindPreviousIntent> {
  const _FindPreviousIntentDescriptor._();

  String get intentName => r'FindPreviousIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<FindPreviousIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<FindPreviousIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return FindPreviousIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class FindPreviousIntentMockData {
  FindPreviousIntentMockData._();

  static FindPreviousIntent single({int seed = 0, int depth = 0}) {
    return FindPreviousIntent(webViewId: 'webviewid-${seed}');
  }

  static FindPreviousIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FindPreviousIntent> list({int count = 10}) {
    return List<FindPreviousIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class FindPreviousIntentWireFixtures {
  FindPreviousIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return FindPreviousIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class FindPreviousIntentWireCodecs {
  FindPreviousIntentWireCodecs._();

  static final ZorphyWireCodecTable<FindPreviousIntent> table =
      ZorphyWireCodecTable<FindPreviousIntent>(
        <ZorphyWireCodecEntry<FindPreviousIntent>>[
          ZorphyWireCodecEntry<FindPreviousIntent>(
            typeName: 'find_previous_intent',
            matches: (Object? value) => value is FindPreviousIntent,
            encode: (FindPreviousIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                FindPreviousIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
