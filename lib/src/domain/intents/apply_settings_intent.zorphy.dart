// dart format width=80
part of 'apply_settings_intent.dart';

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

class ApplySettingsIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  ApplySettingsIntent({
    required this.webViewId,
    required this.settingsJson,
    this.requestNonce,
  });

  final String webViewId;

  final String settingsJson;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<ApplySettingsIntent> descriptor =
      _ApplySettingsIntentDescriptor._();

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
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'webViewId',
          'settingsJson',
          'requestNonce',
          'kind',
        }.contains(key)) {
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
    final Object? raw_requestNonce = rawMap['requestNonce'];
    String? _requestNonce;
    if (raw_requestNonce != null) {
      _requestNonce = _boundaryAs<String>(
        raw_requestNonce,
        '/requestNonce',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ApplySettingsIntent>(
        targetType: 'ApplySettingsIntent',
        violations: violations,
      );
    }
    return BoundaryOk<ApplySettingsIntent>(
      ApplySettingsIntent(
        webViewId: _webViewId!,
        settingsJson: _settingsJson!,
        requestNonce: _requestNonce,
      ),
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
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'webViewId': this.webViewId,
    'settingsJson': this.settingsJson,
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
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

class ApplySettingsIntentMockData {
  ApplySettingsIntentMockData._();

  static ApplySettingsIntent single({int seed = 0, int depth = 0}) {
    return ApplySettingsIntent(
      webViewId: 'webviewid-${seed}',
      settingsJson: 'settingsjson-${seed}',
      requestNonce: 'requestnonce-${seed}',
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
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
