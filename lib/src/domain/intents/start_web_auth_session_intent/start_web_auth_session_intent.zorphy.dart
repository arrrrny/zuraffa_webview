// dart format width=80
part of 'start_web_auth_session_intent.dart';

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

/// Typed lenses over [StartWebAuthSessionIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `StartWebAuthSessionIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class StartWebAuthSessionIntentLenses {
  const StartWebAuthSessionIntentLenses();

  ZorphyLens<StartWebAuthSessionIntent, String> get url =>
      const ZorphyLens<StartWebAuthSessionIntent, String>(
        path: StartWebAuthSessionIntent.urlPointer,
        get: _getUrl,
        set: _setUrl,
      );

  static String _getUrl(StartWebAuthSessionIntent root) => root.url;

  static StartWebAuthSessionIntent _setUrl(
    StartWebAuthSessionIntent root,
    String value,
  ) => root.copyWith(url: value);

  ZorphyLens<StartWebAuthSessionIntent, String> get callbackScheme =>
      const ZorphyLens<StartWebAuthSessionIntent, String>(
        path: StartWebAuthSessionIntent.callbackSchemePointer,
        get: _getCallbackScheme,
        set: _setCallbackScheme,
      );

  static String _getCallbackScheme(StartWebAuthSessionIntent root) =>
      root.callbackScheme;

  static StartWebAuthSessionIntent _setCallbackScheme(
    StartWebAuthSessionIntent root,
    String value,
  ) => root.copyWith(callbackScheme: value);
}

final class StartWebAuthSessionIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  StartWebAuthSessionIntent({required this.url, required this.callbackScheme});

  final String url;

  final String callbackScheme;

  static const ZorphyIntentDescriptor<StartWebAuthSessionIntent> descriptor =
      _StartWebAuthSessionIntentDescriptor._();

  static const StartWebAuthSessionIntentLenses lenses =
      StartWebAuthSessionIntentLenses();

  static const String urlPointer = '/url';

  static const String callbackSchemePointer = '/callbackScheme';

  static ZorphyBoundaryResult<StartWebAuthSessionIntent> fromWire(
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
      return BoundaryErr<StartWebAuthSessionIntent>(
        targetType: 'StartWebAuthSessionIntent',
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
    if (tag != 'start_web_auth_session_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'start_web_auth_session_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'url', 'callbackScheme', 'kind'}.contains(key)) {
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
    final Object? raw_callbackScheme = rawMap['callbackScheme'];
    final String? _callbackScheme = _boundaryAs<String>(
      raw_callbackScheme,
      '/callbackScheme',
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<StartWebAuthSessionIntent>(
        targetType: 'StartWebAuthSessionIntent',
        violations: violations,
      );
    }
    return BoundaryOk<StartWebAuthSessionIntent>(
      StartWebAuthSessionIntent(url: _url!, callbackScheme: _callbackScheme!),
    );
  }

  String get intentName => r'StartWebAuthSessionIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'start_web_auth_session_intent',
      'url': this.url,
      'callbackScheme': this.callbackScheme,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'url': this.url,
    'callbackScheme': this.callbackScheme,
  });

  StartWebAuthSessionIntentCopyWith get copyWith =>
      _StartWebAuthSessionIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is StartWebAuthSessionIntent &&
        this.url == other.url &&
        this.callbackScheme == other.callbackScheme;
  }

  @override
  int get hashCode => Object.hashAll([url, callbackScheme]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [StartWebAuthSessionIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<StartWebAuthSessionIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      urlPointer => ZorphyLens<StartWebAuthSessionIntent, Object?>(
        path: urlPointer,
        get: (root) => root.url,
        set: (root, value) => root.copyWith(url: value as String),
      ),
      callbackSchemePointer => ZorphyLens<StartWebAuthSessionIntent, Object?>(
        path: callbackSchemePointer,
        get: (root) => root.callbackScheme,
        set: (root, value) => root.copyWith(callbackScheme: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class StartWebAuthSessionIntentCopyWith {
  StartWebAuthSessionIntent call({String? url, String? callbackScheme});
}

final class _StartWebAuthSessionIntentCopyWith
    implements StartWebAuthSessionIntentCopyWith {
  const _StartWebAuthSessionIntentCopyWith(this._value);

  final StartWebAuthSessionIntent _value;

  @override
  StartWebAuthSessionIntent call({Object? url, Object? callbackScheme}) {
    _value;
    return StartWebAuthSessionIntent(
      url: url == null ? _value.url : url as String,
      callbackScheme: callbackScheme == null
          ? _value.callbackScheme
          : callbackScheme as String,
    );
  }
}

class _StartWebAuthSessionIntentDescriptor
    implements ZorphyIntentDescriptor<StartWebAuthSessionIntent> {
  const _StartWebAuthSessionIntentDescriptor._();

  String get intentName => r'StartWebAuthSessionIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<StartWebAuthSessionIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<StartWebAuthSessionIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return StartWebAuthSessionIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class StartWebAuthSessionIntentMockData {
  StartWebAuthSessionIntentMockData._();

  static StartWebAuthSessionIntent single({int seed = 0, int depth = 0}) {
    return StartWebAuthSessionIntent(
      url: 'url-${seed}',
      callbackScheme: 'callbackscheme-${seed}',
    );
  }

  static StartWebAuthSessionIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<StartWebAuthSessionIntent> list({int count = 10}) {
    return List<StartWebAuthSessionIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class StartWebAuthSessionIntentWireFixtures {
  StartWebAuthSessionIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return StartWebAuthSessionIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('url'));
    maps.add(Map<String, Object?>.of(base)..['url'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('callbackScheme'));
    maps.add(Map<String, Object?>.of(base)..['callbackScheme'] = 12345);
    return maps;
  }
}

final class StartWebAuthSessionIntentWireCodecs {
  StartWebAuthSessionIntentWireCodecs._();

  static final ZorphyWireCodecTable<StartWebAuthSessionIntent> table =
      ZorphyWireCodecTable<StartWebAuthSessionIntent>(
        <ZorphyWireCodecEntry<StartWebAuthSessionIntent>>[
          ZorphyWireCodecEntry<StartWebAuthSessionIntent>(
            typeName: 'start_web_auth_session_intent',
            matches: (Object? value) => value is StartWebAuthSessionIntent,
            encode: (StartWebAuthSessionIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                StartWebAuthSessionIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
