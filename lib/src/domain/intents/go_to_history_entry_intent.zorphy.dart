// dart format width=80
part of 'go_to_history_entry_intent.dart';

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

/// Typed lenses over [GoToHistoryEntryIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `GoToHistoryEntryIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class GoToHistoryEntryIntentLenses {
  const GoToHistoryEntryIntentLenses();

  ZorphyLens<GoToHistoryEntryIntent, String> get webViewId =>
      const ZorphyLens<GoToHistoryEntryIntent, String>(
        path: GoToHistoryEntryIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(GoToHistoryEntryIntent root) => root.webViewId;

  static GoToHistoryEntryIntent _setWebViewId(
    GoToHistoryEntryIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<GoToHistoryEntryIntent, int> get index =>
      const ZorphyLens<GoToHistoryEntryIntent, int>(
        path: GoToHistoryEntryIntent.indexPointer,
        get: _getIndex,
        set: _setIndex,
      );

  static int _getIndex(GoToHistoryEntryIntent root) => root.index;

  static GoToHistoryEntryIntent _setIndex(
    GoToHistoryEntryIntent root,
    int value,
  ) => root.copyWith(index: value);
}

final class GoToHistoryEntryIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  GoToHistoryEntryIntent({required this.webViewId, required this.index});

  final String webViewId;

  final int index;

  static const ZorphyIntentDescriptor<GoToHistoryEntryIntent> descriptor =
      _GoToHistoryEntryIntentDescriptor._();

  static const GoToHistoryEntryIntentLenses lenses =
      GoToHistoryEntryIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String indexPointer = '/index';

  static ZorphyBoundaryResult<GoToHistoryEntryIntent> fromWire(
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
      return BoundaryErr<GoToHistoryEntryIntent>(
        targetType: 'GoToHistoryEntryIntent',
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
    if (tag != 'go_to_history_entry_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'go_to_history_entry_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'index', 'kind'}.contains(key)) {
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
    final Object? raw_index = rawMap['index'];
    final int? _index = _boundaryAs<int>(raw_index, '/index', violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<GoToHistoryEntryIntent>(
        targetType: 'GoToHistoryEntryIntent',
        violations: violations,
      );
    }
    return BoundaryOk<GoToHistoryEntryIntent>(
      GoToHistoryEntryIntent(webViewId: _webViewId!, index: _index!),
    );
  }

  String get intentName => r'GoToHistoryEntryIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'go_to_history_entry_intent',
      'webViewId': this.webViewId,
      'index': this.index,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'index': this.index,
  });

  GoToHistoryEntryIntentCopyWith get copyWith =>
      _GoToHistoryEntryIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is GoToHistoryEntryIntent &&
        this.webViewId == other.webViewId &&
        this.index == other.index;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, index]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [GoToHistoryEntryIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<GoToHistoryEntryIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<GoToHistoryEntryIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      indexPointer => ZorphyLens<GoToHistoryEntryIntent, Object?>(
        path: indexPointer,
        get: (root) => root.index,
        set: (root, value) => root.copyWith(index: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class GoToHistoryEntryIntentCopyWith {
  GoToHistoryEntryIntent call({String? webViewId, int? index});
}

final class _GoToHistoryEntryIntentCopyWith
    implements GoToHistoryEntryIntentCopyWith {
  const _GoToHistoryEntryIntentCopyWith(this._value);

  final GoToHistoryEntryIntent _value;

  @override
  GoToHistoryEntryIntent call({Object? webViewId, Object? index}) {
    _value;
    return GoToHistoryEntryIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      index: index == null ? _value.index : index as int,
    );
  }
}

class _GoToHistoryEntryIntentDescriptor
    implements ZorphyIntentDescriptor<GoToHistoryEntryIntent> {
  const _GoToHistoryEntryIntentDescriptor._();

  String get intentName => r'GoToHistoryEntryIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<GoToHistoryEntryIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<GoToHistoryEntryIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return GoToHistoryEntryIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class GoToHistoryEntryIntentMockData {
  GoToHistoryEntryIntentMockData._();

  static GoToHistoryEntryIntent single({int seed = 0, int depth = 0}) {
    return GoToHistoryEntryIntent(
      webViewId: 'webviewid-${seed}',
      index: seed % 97 + 66,
    );
  }

  static GoToHistoryEntryIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<GoToHistoryEntryIntent> list({int count = 10}) {
    return List<GoToHistoryEntryIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class GoToHistoryEntryIntentWireFixtures {
  GoToHistoryEntryIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return GoToHistoryEntryIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('index'));
    maps.add(Map<String, Object?>.of(base)..['index'] = 'not-an-int');
    return maps;
  }
}

final class GoToHistoryEntryIntentWireCodecs {
  GoToHistoryEntryIntentWireCodecs._();

  static final ZorphyWireCodecTable<GoToHistoryEntryIntent> table =
      ZorphyWireCodecTable<GoToHistoryEntryIntent>(
        <ZorphyWireCodecEntry<GoToHistoryEntryIntent>>[
          ZorphyWireCodecEntry<GoToHistoryEntryIntent>(
            typeName: 'go_to_history_entry_intent',
            matches: (Object? value) => value is GoToHistoryEntryIntent,
            encode: (GoToHistoryEntryIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                GoToHistoryEntryIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
