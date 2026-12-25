// dart format width=80
part of 'read_web_history_intent.dart';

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

/// Typed lenses over [ReadWebHistoryIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadWebHistoryIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadWebHistoryIntentLenses {
  const ReadWebHistoryIntentLenses();

  ZorphyLens<ReadWebHistoryIntent, String> get webViewId =>
      const ZorphyLens<ReadWebHistoryIntent, String>(
        path: ReadWebHistoryIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReadWebHistoryIntent root) => root.webViewId;

  static ReadWebHistoryIntent _setWebViewId(
    ReadWebHistoryIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class ReadWebHistoryIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadWebHistoryIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<ReadWebHistoryIntent> descriptor =
      _ReadWebHistoryIntentDescriptor._();

  static const ReadWebHistoryIntentLenses lenses = ReadWebHistoryIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<ReadWebHistoryIntent> fromWire(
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
      return BoundaryErr<ReadWebHistoryIntent>(
        targetType: 'ReadWebHistoryIntent',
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
    if (tag != 'read_web_history_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_web_history_intent',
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
      return BoundaryErr<ReadWebHistoryIntent>(
        targetType: 'ReadWebHistoryIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadWebHistoryIntent>(
      ReadWebHistoryIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'ReadWebHistoryIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_web_history_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  ReadWebHistoryIntentCopyWith get copyWith =>
      _ReadWebHistoryIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadWebHistoryIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadWebHistoryIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadWebHistoryIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReadWebHistoryIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadWebHistoryIntentCopyWith {
  ReadWebHistoryIntent call({String? webViewId});
}

final class _ReadWebHistoryIntentCopyWith
    implements ReadWebHistoryIntentCopyWith {
  const _ReadWebHistoryIntentCopyWith(this._value);

  final ReadWebHistoryIntent _value;

  @override
  ReadWebHistoryIntent call({Object? webViewId}) {
    _value;
    return ReadWebHistoryIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _ReadWebHistoryIntentDescriptor
    implements ZorphyIntentDescriptor<ReadWebHistoryIntent> {
  const _ReadWebHistoryIntentDescriptor._();

  String get intentName => r'ReadWebHistoryIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadWebHistoryIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadWebHistoryIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadWebHistoryIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadWebHistoryIntentMockData {
  ReadWebHistoryIntentMockData._();

  static ReadWebHistoryIntent single({int seed = 0, int depth = 0}) {
    return ReadWebHistoryIntent(webViewId: 'webviewid-${seed}');
  }

  static ReadWebHistoryIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadWebHistoryIntent> list({int count = 10}) {
    return List<ReadWebHistoryIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadWebHistoryIntentWireFixtures {
  ReadWebHistoryIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadWebHistoryIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class ReadWebHistoryIntentWireCodecs {
  ReadWebHistoryIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadWebHistoryIntent> table =
      ZorphyWireCodecTable<ReadWebHistoryIntent>(
        <ZorphyWireCodecEntry<ReadWebHistoryIntent>>[
          ZorphyWireCodecEntry<ReadWebHistoryIntent>(
            typeName: 'read_web_history_intent',
            matches: (Object? value) => value is ReadWebHistoryIntent,
            encode: (ReadWebHistoryIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadWebHistoryIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
