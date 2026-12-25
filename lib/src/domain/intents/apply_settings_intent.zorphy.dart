// dart format width=80
part of 'apply_settings_intent.dart';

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

/// Typed lenses over [ApplySettingsIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ApplySettingsIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ApplySettingsIntentLenses {
  const ApplySettingsIntentLenses();

  ZorphyLens<ApplySettingsIntent, String> get webViewId =>
      const ZorphyLens<ApplySettingsIntent, String>(
        path: ApplySettingsIntent.webViewIdPointer,
        get: _getWebViewId,
        set: _setWebViewId,
      );

  static String _getWebViewId(ApplySettingsIntent root) => root.webViewId;

  static ApplySettingsIntent _setWebViewId(
    ApplySettingsIntent root,
    String value,
  ) => root.copyWith(webViewId: value);

  ZorphyLens<ApplySettingsIntent, String> get settingsJson =>
      const ZorphyLens<ApplySettingsIntent, String>(
        path: ApplySettingsIntent.settingsJsonPointer,
        get: _getSettingsJson,
        set: _setSettingsJson,
      );

  static String _getSettingsJson(ApplySettingsIntent root) => root.settingsJson;

  static ApplySettingsIntent _setSettingsJson(
    ApplySettingsIntent root,
    String value,
  ) => root.copyWith(settingsJson: value);
}

final class ApplySettingsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ApplySettingsIntent({required this.webViewId, required this.settingsJson});

  final String webViewId;

  final String settingsJson;

  static const ZorphyIntentDescriptor<ApplySettingsIntent> descriptor =
      _ApplySettingsIntentDescriptor._();

  static const ApplySettingsIntentLenses lenses = ApplySettingsIntentLenses();

  static const String webViewIdPointer = '/webViewId';

  static const String settingsJsonPointer = '/settingsJson';

  static ZorphyBoundaryResult<ApplySettingsIntent> fromWire(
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
      return BoundaryErr<ApplySettingsIntent>(
        targetType: 'ApplySettingsIntent',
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
    if (tag != 'apply_settings_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'apply_settings_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{'webViewId', 'settingsJson', 'kind'}.contains(key)) {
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
    final Object? raw_settingsJson = rawMap['settingsJson'];
    final String? _settingsJson = _boundaryAs<String>(
      raw_settingsJson,
      '/settingsJson',
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ApplySettingsIntent>(
        targetType: 'ApplySettingsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ApplySettingsIntent>(
      ApplySettingsIntent(webViewId: _webViewId!, settingsJson: _settingsJson!),
    );
  }

  String get intentName => r'ApplySettingsIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'apply_settings_intent',
      'webViewId': this.webViewId,
      'settingsJson': this.settingsJson,
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'settingsJson': this.settingsJson,
  });

  ApplySettingsIntentCopyWith get copyWith =>
      _ApplySettingsIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is ApplySettingsIntent &&
        this.webViewId == other.webViewId &&
        this.settingsJson == other.settingsJson;
  }

  @override
  int get hashCode => Object.hashAll([webViewId, settingsJson]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ApplySettingsIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ApplySettingsIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      webViewIdPointer => ZorphyLens<ApplySettingsIntent, Object?>(
        path: webViewIdPointer,
        get: (root) => root.webViewId,
        set: (root, value) => root.copyWith(webViewId: value as String),
      ),
      settingsJsonPointer => ZorphyLens<ApplySettingsIntent, Object?>(
        path: settingsJsonPointer,
        get: (root) => root.settingsJson,
        set: (root, value) => root.copyWith(settingsJson: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ApplySettingsIntentCopyWith {
  ApplySettingsIntent call({String? webViewId, String? settingsJson});
}

final class _ApplySettingsIntentCopyWith
    implements ApplySettingsIntentCopyWith {
  const _ApplySettingsIntentCopyWith(this._value);

  final ApplySettingsIntent _value;

  @override
  ApplySettingsIntent call({Object? webViewId, Object? settingsJson}) {
    _value;
    return ApplySettingsIntent(
      webViewId: webViewId == null ? _value.webViewId : webViewId as String,
      settingsJson: settingsJson == null
          ? _value.settingsJson
          : settingsJson as String,
    );
  }
}

class _ApplySettingsIntentDescriptor
    implements ZorphyIntentDescriptor<ApplySettingsIntent> {
  const _ApplySettingsIntentDescriptor._();

  String get intentName => r'ApplySettingsIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ApplySettingsIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ApplySettingsIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ApplySettingsIntent.fromWire(raw);
  }
}

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class ApplySettingsIntentMockData {
  ApplySettingsIntentMockData._();

  static ApplySettingsIntent single({int seed = 0, int depth = 0}) {
    return ApplySettingsIntent(
      webViewId: 'webviewid-${seed}',
      settingsJson: 'settingsjson-${seed}',
    );
  }

  static ApplySettingsIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ApplySettingsIntent> list({int count = 10}) {
    return List<ApplySettingsIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ApplySettingsIntentWireFixtures {
  ApplySettingsIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ApplySettingsIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('settingsJson'));
    maps.add(Map<String, Object?>.of(base)..['settingsJson'] = 12345);
    return maps;
  }
}

final class ApplySettingsIntentWireCodecs {
  ApplySettingsIntentWireCodecs._();

  static final ZorphyWireCodecTable<ApplySettingsIntent> table =
      ZorphyWireCodecTable<ApplySettingsIntent>(
        <ZorphyWireCodecEntry<ApplySettingsIntent>>[
          ZorphyWireCodecEntry<ApplySettingsIntent>(
            typeName: 'apply_settings_intent',
            matches: (Object? value) => value is ApplySettingsIntent,
            encode: (ApplySettingsIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                ApplySettingsIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
