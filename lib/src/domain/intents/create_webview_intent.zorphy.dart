// dart format width=80
part of 'create_webview_intent.dart';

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

class CreateWebViewIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CreateWebViewIntent({
    required this.profileId,
    this.initialUrl,
    required this.settingsJson,
    this.instanceId,
  });

  final String profileId;

  final String? initialUrl;

  final String settingsJson;

  final String? instanceId;

  static const ZorphyIntentDescriptor<CreateWebViewIntent> descriptor =
      _CreateWebViewIntentDescriptor._();

  static ZorphyBoundaryResult<CreateWebViewIntent> fromWire(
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
      return BoundaryErr<CreateWebViewIntent>(
        targetType: 'CreateWebViewIntent',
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
          'profileId',
          'initialUrl',
          'settingsJson',
          'instanceId',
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
    final Object? raw_profileId = rawMap['profileId'];
    final String? _profileId = _boundaryAs<String>(
      raw_profileId,
      '/profileId',
      violations,
    );
    final Object? raw_initialUrl = rawMap['initialUrl'];
    String? _initialUrl;
    if (raw_initialUrl != null) {
      _initialUrl = _boundaryAs<String>(
        raw_initialUrl,
        '/initialUrl',
        violations,
      );
    }
    final Object? raw_settingsJson = rawMap['settingsJson'];
    final String? _settingsJson = _boundaryAs<String>(
      raw_settingsJson,
      '/settingsJson',
      violations,
    );
    final Object? raw_instanceId = rawMap['instanceId'];
    String? _instanceId;
    if (raw_instanceId != null) {
      _instanceId = _boundaryAs<String>(
        raw_instanceId,
        '/instanceId',
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CreateWebViewIntent>(
        targetType: 'CreateWebViewIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CreateWebViewIntent>(
      CreateWebViewIntent(
        profileId: _profileId!,
        initialUrl: _initialUrl,
        settingsJson: _settingsJson!,
        instanceId: _instanceId,
      ),
    );
  }

  String get intentName => r'CreateWebViewIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'create_web_view_intent',
      'profileId': this.profileId,
      'initialUrl': (() {
        final _initialUrl = this.initialUrl;
        return _initialUrl == null ? null : _initialUrl;
      })(),
      'settingsJson': this.settingsJson,
      'instanceId': (() {
        final _instanceId = this.instanceId;
        return _instanceId == null ? null : _instanceId;
      })(),
    };
  }

  String intentDigest() => ZorphyIntentDigest.compute(intentName, {
    'profileId': this.profileId,
    'initialUrl': (() {
      final _initialUrl = this.initialUrl;
      return _initialUrl == null ? null : _initialUrl;
    })(),
    'settingsJson': this.settingsJson,
    'instanceId': (() {
      final _instanceId = this.instanceId;
      return _instanceId == null ? null : _instanceId;
    })(),
  });
}

class _CreateWebViewIntentDescriptor
    implements ZorphyIntentDescriptor<CreateWebViewIntent> {
  const _CreateWebViewIntentDescriptor._();

  String get intentName => r'CreateWebViewIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CreateWebViewIntent> fromWire(Map<String, Object?> raw) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CreateWebViewIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CreateWebViewIntent.fromWire(raw);
  }
}

class CreateWebViewIntentMockData {
  CreateWebViewIntentMockData._();

  static CreateWebViewIntent single({int seed = 0, int depth = 0}) {
    return CreateWebViewIntent(
      profileId: 'profileid-${seed}',
      initialUrl: 'initialurl-${seed}',
      settingsJson: 'settingsjson-${seed}',
      instanceId: 'instanceid-${seed}',
    );
  }

  static CreateWebViewIntent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CreateWebViewIntent> list({int count = 10}) {
    return List<CreateWebViewIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CreateWebViewIntentWireFixtures {
  CreateWebViewIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CreateWebViewIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('profileId'));
    maps.add(Map<String, Object?>.of(base)..['profileId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['initialUrl'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('settingsJson'));
    maps.add(Map<String, Object?>.of(base)..['settingsJson'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['instanceId'] = 12345);
    return maps;
  }
}
