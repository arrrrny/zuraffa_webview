// dart format width=80
part of 'open_browser_intent.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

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

/// Typed lenses over [OpenBrowserIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `OpenBrowserIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class OpenBrowserIntentLenses {
  const OpenBrowserIntentLenses();

  ZorphyLens<OpenBrowserIntent, String> get url =>
      const ZorphyLens<OpenBrowserIntent, String>(
        path: OpenBrowserIntent.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(OpenBrowserIntent root) => root.url;

  static OpenBrowserIntent _setUrl(OpenBrowserIntent root, String value) =>
      root.copyWith(url: value);

  ZorphyLens<OpenBrowserIntent, String?> get chromeJson =>
      const ZorphyLens<OpenBrowserIntent, String?>(
        path: OpenBrowserIntent.chromeJsonPointer,
        get: _getChromeJson,
        set: _setChromeJson,
      );

  static String? _getChromeJson(OpenBrowserIntent root) => root.chromeJson;

  static OpenBrowserIntent _setChromeJson(
    OpenBrowserIntent root,
    String? value,
  ) => root.copyWith(chromeJson: value);
}

final class OpenBrowserIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  OpenBrowserIntent({required this.url, this.chromeJson});

  final String url;

  final String? chromeJson;

  static const ZorphyIntentDescriptor<OpenBrowserIntent> descriptor =
      _OpenBrowserIntentDescriptor._();

  static const OpenBrowserIntentLenses lenses = OpenBrowserIntentLenses();

  static const String urlPointer = '/url';

  static const String chromeJsonPointer = '/chromeJson';

  static ZorphyBoundaryResult<OpenBrowserIntent> fromWire(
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
      return BoundaryErr<OpenBrowserIntent>(
        targetType: 'OpenBrowserIntent',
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
    if (tag != 'open_browser_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'open_browser_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'url', 'chromeJson', 'kind'}.contains(key)) {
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
    final Object? raw_url = rawMap['url'];
    final String? _url = _boundaryAs<String>(raw_url, '/url', violations);
    final Object? raw_chromeJson = rawMap['chromeJson'];
    String? _chromeJson;
    if (raw_chromeJson != null) {
      _chromeJson = _boundaryAs<String>(
        raw_chromeJson,
        '/chromeJson',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<OpenBrowserIntent>(
        targetType: 'OpenBrowserIntent',
        violations: violations,
      );
    }
    return BoundaryOk<OpenBrowserIntent>(
      OpenBrowserIntent(url: _url!, chromeJson: _chromeJson),
    );
  }

  String get intentName => r'OpenBrowserIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'open_browser_intent',
      'url': this.url,
      'chromeJson': (() {
        final _chromeJson = this.chromeJson;
        return _chromeJson == null ? null : _chromeJson;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'url': this.url,
    'chromeJson': (() {
      final _chromeJson = this.chromeJson;
      return _chromeJson == null ? null : _chromeJson;
    })(),
  });

  OpenBrowserIntentCopyWith get copyWith => _OpenBrowserIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is OpenBrowserIntent &&
        this.url == other.url &&
        this.chromeJson == other.chromeJson;
  }

  @override
  int get hashCode => Object.hashAll([url, chromeJson]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [OpenBrowserIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<OpenBrowserIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlPointer => ZorphyLens<OpenBrowserIntent, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      chromeJsonPointer => ZorphyLens<OpenBrowserIntent, Object?>(
        path: chromeJsonPointer,
        get: (root) => root.chromeJson,
        set: (root, value) => root.copyWith(chromeJson: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class OpenBrowserIntentCopyWith {
  OpenBrowserIntent call({String? url, String? chromeJson});
}

final class _OpenBrowserIntentCopyWith implements OpenBrowserIntentCopyWith {
  const _OpenBrowserIntentCopyWith(this._value);

  final OpenBrowserIntent _value;

  @override
  OpenBrowserIntent call({Object? url, Object? chromeJson = _sentinel}) {
    _value;
    return OpenBrowserIntent(
      url: url == null ? _value.url : url as String,
      chromeJson: _zorphyCopyWithIdentical(chromeJson, _sentinel)
          ? _value.chromeJson
          : chromeJson as String?,
    );
  }
}

class _OpenBrowserIntentDescriptor
    implements ZorphyIntentDescriptor<OpenBrowserIntent> {
  const _OpenBrowserIntentDescriptor._();

  String get intentName => r'OpenBrowserIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<OpenBrowserIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<OpenBrowserIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return OpenBrowserIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class OpenBrowserIntentMockData {
  OpenBrowserIntentMockData._();

  static OpenBrowserIntent single({int seed = 0, int depth = 0}) {
    return OpenBrowserIntent(
      url: 'url-${seed}',
      chromeJson: 'chromejson-${seed}',
    );
  }

  static OpenBrowserIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<OpenBrowserIntent> list({int count = 10}) {
    return List<OpenBrowserIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class OpenBrowserIntentWireFixtures {
  OpenBrowserIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return OpenBrowserIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('url'));
    maps.add(Map<String, Object?>.of(base)..['url'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['chromeJson'] = 12345);
    return maps;
  }
}

final class OpenBrowserIntentWireCodecs {
  OpenBrowserIntentWireCodecs._();

  static final ZorphyWireCodecTable<OpenBrowserIntent> table =
      ZorphyWireCodecTable<OpenBrowserIntent>(
        <ZorphyWireCodecEntry<OpenBrowserIntent>>[
          ZorphyWireCodecEntry<OpenBrowserIntent>(
            typeName: 'open_browser_intent',
            matches: (Object? value) => value is OpenBrowserIntent,
            encode: (OpenBrowserIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                OpenBrowserIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
