// dart format width=80
part of 'create_headless_webview_intent.dart';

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

class CreateHeadlessWebViewIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CreateHeadlessWebViewIntent({
    required this.profileId,
    this.initialUrl,
    required this.settingsJson,
    this.maxLiveInstances,
    this.requestNonce,
  });

  final String profileId;

  final String? initialUrl;

  final String settingsJson;

  final int? maxLiveInstances;

  final String? requestNonce;

  static const ZorphyIntentDescriptor<CreateHeadlessWebViewIntent> descriptor =
      _CreateHeadlessWebViewIntentDescriptor._();

  static ZorphyBoundaryResult<CreateHeadlessWebViewIntent> fromWire(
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
      return BoundaryErr<CreateHeadlessWebViewIntent>(
        targetType: 'CreateHeadlessWebViewIntent',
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
          'maxLiveInstances',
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
    final Object? raw_maxLiveInstances = rawMap['maxLiveInstances'];
    int? _maxLiveInstances;
    if (raw_maxLiveInstances != null) {
      _maxLiveInstances = _boundaryAs<int>(
        raw_maxLiveInstances,
        '/maxLiveInstances',
        violations,
      );
    }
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
      return BoundaryErr<CreateHeadlessWebViewIntent>(
        targetType: 'CreateHeadlessWebViewIntent',
        violations: violations,
      );
    }
    return BoundaryOk<CreateHeadlessWebViewIntent>(
      CreateHeadlessWebViewIntent(
        profileId: _profileId!,
        initialUrl: _initialUrl,
        settingsJson: _settingsJson!,
        maxLiveInstances: _maxLiveInstances,
        requestNonce: _requestNonce,
      ),
    );
  }

  String get intentName => r'CreateHeadlessWebViewIntent';

  bool get replaySafe => false;

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding $intentName',
      );
    }
    return <String, Object?>{
      'kind': 'create_headless_web_view_intent',
      'profileId': this.profileId,
      'initialUrl': (() {
        final _initialUrl = this.initialUrl;
        return _initialUrl == null ? null : _initialUrl;
      })(),
      'settingsJson': this.settingsJson,
      'maxLiveInstances': (() {
        final _maxLiveInstances = this.maxLiveInstances;
        return _maxLiveInstances == null ? null : _maxLiveInstances;
      })(),
      'requestNonce': (() {
        final _requestNonce = this.requestNonce;
        return _requestNonce == null ? null : _requestNonce;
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
    'maxLiveInstances': (() {
      final _maxLiveInstances = this.maxLiveInstances;
      return _maxLiveInstances == null ? null : _maxLiveInstances;
    })(),
    'requestNonce': (() {
      final _requestNonce = this.requestNonce;
      return _requestNonce == null ? null : _requestNonce;
    })(),
  });
}

class _CreateHeadlessWebViewIntentDescriptor
    implements ZorphyIntentDescriptor<CreateHeadlessWebViewIntent> {
  const _CreateHeadlessWebViewIntentDescriptor._();

  String get intentName => r'CreateHeadlessWebViewIntent';

  bool get replaySafe => false;

  String get discriminator => r'kind';

  ZorphyBoundaryResult<CreateHeadlessWebViewIntent> fromWire(
    Map<String, Object?> raw,
  ) {
    return fromWireWith(raw, const <Type, Object? Function(Object?)>{});
  }

  ZorphyBoundaryResult<CreateHeadlessWebViewIntent> fromWireWith(
    Map<String, Object?> raw,
    Map<Type, Object? Function(Object?)> decoders,
  ) {
    return CreateHeadlessWebViewIntent.fromWire(raw);
  }
}

class CreateHeadlessWebViewIntentMockData {
  CreateHeadlessWebViewIntentMockData._();

  static CreateHeadlessWebViewIntent single({int seed = 0, int depth = 0}) {
    return CreateHeadlessWebViewIntent(
      profileId: 'profileid-${seed}',
      initialUrl: 'initialurl-${seed}',
      settingsJson: 'settingsjson-${seed}',
      maxLiveInstances: seed % 97 + 262,
      requestNonce: 'requestnonce-${seed}',
    );
  }

  static CreateHeadlessWebViewIntent? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CreateHeadlessWebViewIntent> list({int count = 10}) {
    return List<CreateHeadlessWebViewIntent>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

class CreateHeadlessWebViewIntentWireFixtures {
  CreateHeadlessWebViewIntentWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return CreateHeadlessWebViewIntentMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('profileId'));
    maps.add(Map<String, Object?>.of(base)..['profileId'] = 12345);
    maps.add(Map<String, Object?>.of(base)..['initialUrl'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('settingsJson'));
    maps.add(Map<String, Object?>.of(base)..['settingsJson'] = 12345);
    maps.add(
      Map<String, Object?>.of(base)..['maxLiveInstances'] = 'not-an-int',
    );
    maps.add(Map<String, Object?>.of(base)..['requestNonce'] = 12345);
    return maps;
  }
}
