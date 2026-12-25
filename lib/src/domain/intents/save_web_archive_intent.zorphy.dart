// dart format width=80
part of 'save_web_archive_intent.dart';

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

/// Typed lenses over [SaveWebArchiveIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SaveWebArchiveIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SaveWebArchiveIntentLenses {
  const SaveWebArchiveIntentLenses();

  ZorphyLens<SaveWebArchiveIntent, String> get webViewId =>
      const ZorphyLens<SaveWebArchiveIntent, String>(
        path: SaveWebArchiveIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(SaveWebArchiveIntent root) => root.webViewId;

  static SaveWebArchiveIntent _setWebViewId(
    SaveWebArchiveIntent root,
    String value,
  ) => root.copyWith(webViewId: value);
}

final class SaveWebArchiveIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  SaveWebArchiveIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<SaveWebArchiveIntent> descriptor =
      _SaveWebArchiveIntentDescriptor._();

  static const SaveWebArchiveIntentLenses lenses = SaveWebArchiveIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static ZorphyBoundaryResult<SaveWebArchiveIntent> fromWire(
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
      return BoundaryErr<SaveWebArchiveIntent>(
        targetType: 'SaveWebArchiveIntent',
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
    if (tag != 'save_web_archive_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'save_web_archive_intent',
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
      return BoundaryErr<SaveWebArchiveIntent>(
        targetType: 'SaveWebArchiveIntent',
        violations: violations,
      );
    }
    return BoundaryOk<SaveWebArchiveIntent>(
      SaveWebArchiveIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'SaveWebArchiveIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'save_web_archive_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});

  SaveWebArchiveIntentCopyWith get copyWith =>
      _SaveWebArchiveIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is SaveWebArchiveIntent && this.webViewId == other.webViewId;
  }

  @override
  int get hashCode => Object.hashAll([webViewId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SaveWebArchiveIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SaveWebArchiveIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<SaveWebArchiveIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class SaveWebArchiveIntentCopyWith {
  SaveWebArchiveIntent call({String? webViewId});
}

final class _SaveWebArchiveIntentCopyWith
    implements SaveWebArchiveIntentCopyWith {
  const _SaveWebArchiveIntentCopyWith(this._value);

  final SaveWebArchiveIntent _value;

  @override
  SaveWebArchiveIntent call({Object? webViewId}) {
    _value;
    return SaveWebArchiveIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
    );
  }
}

class _SaveWebArchiveIntentDescriptor
    implements ZorphyIntentDescriptor<SaveWebArchiveIntent> {
  const _SaveWebArchiveIntentDescriptor._();

  String get intentName => r'SaveWebArchiveIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<SaveWebArchiveIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<SaveWebArchiveIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return SaveWebArchiveIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class SaveWebArchiveIntentMockData {
  SaveWebArchiveIntentMockData._();

  static SaveWebArchiveIntent single({int seed = 0, int depth = 0}) {
    return SaveWebArchiveIntent(webViewId: 'webviewid-${seed}');
  }

  static SaveWebArchiveIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SaveWebArchiveIntent> list({int count = 10}) {
    return List<SaveWebArchiveIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class SaveWebArchiveIntentWireFixtures {
  SaveWebArchiveIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return SaveWebArchiveIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}

final class SaveWebArchiveIntentWireCodecs {
  SaveWebArchiveIntentWireCodecs._();

  static final ZorphyWireCodecTable<SaveWebArchiveIntent> table =
      ZorphyWireCodecTable<SaveWebArchiveIntent>(
        <ZorphyWireCodecEntry<SaveWebArchiveIntent>>[
          ZorphyWireCodecEntry<SaveWebArchiveIntent>(
            typeName: 'save_web_archive_intent',
            matches: (Object? value) => value is SaveWebArchiveIntent,
            encode: (SaveWebArchiveIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                SaveWebArchiveIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
