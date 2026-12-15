// dart format width=80
part of 'read_effective_settings_intent.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

class ReadEffectiveSettingsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ReadEffectiveSettingsIntent({required this.webViewId});

  final String webViewId;

  static const ZorphyIntentDescriptor<ReadEffectiveSettingsIntent> descriptor =
      _ReadEffectiveSettingsIntentDescriptor._();

  static ZorphyBoundaryResult<ReadEffectiveSettingsIntent> fromWire(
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
      return BoundaryErr<ReadEffectiveSettingsIntent>(
        targetType: 'ReadEffectiveSettingsIntent',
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
    if (tag != 'read_effective_settings_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'read_effective_settings_intent',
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
      return BoundaryErr<ReadEffectiveSettingsIntent>(
        targetType: 'ReadEffectiveSettingsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ReadEffectiveSettingsIntent>(
      ReadEffectiveSettingsIntent(webViewId: _webViewId!),
    );
  }

  String get intentName => r'ReadEffectiveSettingsIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'read_effective_settings_intent',
      'webViewId': this.webViewId,
    };
  }

  String intentDigest() =>
      ZorphyIntentDigest.compute(intentName, {'webViewId': this.webViewId});
}

class _ReadEffectiveSettingsIntentDescriptor
    implements ZorphyIntentDescriptor<ReadEffectiveSettingsIntent> {
  const _ReadEffectiveSettingsIntentDescriptor._();

  String get intentName => r'ReadEffectiveSettingsIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<ReadEffectiveSettingsIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<ReadEffectiveSettingsIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return ReadEffectiveSettingsIntent.fromWire(raw);
  }
}

class ReadEffectiveSettingsIntentMockData {
  ReadEffectiveSettingsIntentMockData._();

  static ReadEffectiveSettingsIntent single({int seed = 0, int depth = 0}) {
    return ReadEffectiveSettingsIntent(webViewId: 'webviewid-${seed}');
  }

  static ReadEffectiveSettingsIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ReadEffectiveSettingsIntent> list({int count = 10}) {
    return List<ReadEffectiveSettingsIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class ReadEffectiveSettingsIntentWireFixtures {
  ReadEffectiveSettingsIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return ReadEffectiveSettingsIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('webViewId'));
    maps.add(Map<String, Object?>.of(base)..['webViewId'] = 12345);
    return maps;
  }
}
