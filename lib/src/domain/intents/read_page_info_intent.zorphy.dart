// dart format width=80
part of 'read_page_info_intent.dart';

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

/// Typed lenses over [ReadPageInfoIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ReadPageInfoIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ReadPageInfoIntentLenses {
  const ReadPageInfoIntentLenses();

  ZorphyLens<ReadPageInfoIntent, String> get webViewId =>
      const ZorphyLens<ReadPageInfoIntent, String>(
        path: ReadPageInfoIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ReadPageInfoIntent root) => root.webViewId;

  static ReadPageInfoIntent _setWebViewId(
    ReadPageInfoIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class ReadPageInfoIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadPageInfoIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<ReadPageInfoIntent> descriptor =
      _ReadPageInfoIntentDescriptor._();

  static const ReadPageInfoIntentLenses lenses = ReadPageInfoIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<ReadPageInfoIntent> fromWire(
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
      return BoundaryErr<ReadPageInfoIntent>(
        targetType: 'ReadPageInfoIntent',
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
    if (tag != 'read_page_info_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_page_info_intent',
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
      return BoundaryErr<ReadPageInfoIntent>(
        targetType: 'ReadPageInfoIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadPageInfoIntent>(
      ReadPageInfoIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'ReadPageInfoIntent';

  bool get replaySafe => true;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_page_info_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  ReadPageInfoIntentCopyWith get copyWith => _ReadPageInfoIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ReadPageInfoIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ReadPageInfoIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ReadPageInfoIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ReadPageInfoIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ReadPageInfoIntentCopyWith {
  ReadPageInfoIntent call({String? webViewId});
}

final class _ReadPageInfoIntentCopyWith implements ReadPageInfoIntentCopyWith {
  const _ReadPageInfoIntentCopyWith(this._value);

  final ReadPageInfoIntent _value;

  @override
  ReadPageInfoIntent call({Object? webViewId}) {
    _value;
    return ReadPageInfoIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _ReadPageInfoIntentDescriptor
    implements ZorphyIntentDescriptor<ReadPageInfoIntent> {
  const _ReadPageInfoIntentDescriptor._();

  String get intentName => r'ReadPageInfoIntent';

  bool get replaySafe => true;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadPageInfoIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadPageInfoIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadPageInfoIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ReadPageInfoIntentMockData {
  ReadPageInfoIntentMockData._();

  static ReadPageInfoIntent single({int seed = 0, int depth = 0}) {
    return ReadPageInfoIntent(webViewId: 'webviewid-${seed}');
  }

  static ReadPageInfoIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadPageInfoIntent> list({int count = 10}) {
    return List<ReadPageInfoIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadPageInfoIntentWireFixtures {
  ReadPageInfoIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadPageInfoIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class ReadPageInfoIntentWireCodecs {
  ReadPageInfoIntentWireCodecs._();

  static final ZorphyWireCodecTable<ReadPageInfoIntent> table =
      ZorphyWireCodecTable<ReadPageInfoIntent>(
        <ZorphyWireCodecEntry<ReadPageInfoIntent>>[
          ZorphyWireCodecEntry<ReadPageInfoIntent>(
            typeName: 'read_page_info_intent',
            matches: (Object? value) => value is ReadPageInfoIntent,
            encode: (ReadPageInfoIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ReadPageInfoIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
