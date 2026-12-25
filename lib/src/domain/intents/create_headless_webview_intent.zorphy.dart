// dart format width=80
part of 'create_headless_webview_intent.dart';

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

/// Typed lenses over [CreateHeadlessWebViewIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CreateHeadlessWebViewIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CreateHeadlessWebViewIntentLenses {
  const CreateHeadlessWebViewIntentLenses();

  ZorphyLens<CreateHeadlessWebViewIntent, String> get profileId =>
      const ZorphyLens<CreateHeadlessWebViewIntent, String>(
        path: CreateHeadlessWebViewIntent.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static String _getProfileId(CreateHeadlessWebViewIntent root) =>
      root.profileId;

  static CreateHeadlessWebViewIntent _setProfileId(
    CreateHeadlessWebViewIntent root,
    String value,
  ) => root.copyWith(profileId: value);

  ZorphyLens<CreateHeadlessWebViewIntent, String?> get initialUrl =>
      const ZorphyLens<CreateHeadlessWebViewIntent, String?>(
        path: CreateHeadlessWebViewIntent.initialUrlPointer,
        get: _getInitialUrl,
        set: _setInitialUrl,
      );

  static String? _getInitialUrl(CreateHeadlessWebViewIntent root) =>
      root.initialUrl;

  static CreateHeadlessWebViewIntent _setInitialUrl(
    CreateHeadlessWebViewIntent root,
    String? value,
  ) => root.copyWith(initialUrl: value);

  ZorphyLens<CreateHeadlessWebViewIntent, String> get settingsJson =>
      const ZorphyLens<CreateHeadlessWebViewIntent, String>(
        path: CreateHeadlessWebViewIntent.settingsJsonPointer,
        get: _getSettingsJson,
        set: _setSettingsJson,
      );

  static String _getSettingsJson(CreateHeadlessWebViewIntent root) =>
      root.settingsJson;

  static CreateHeadlessWebViewIntent _setSettingsJson(
    CreateHeadlessWebViewIntent root,
    String value,
  ) => root.copyWith(settingsJson: value);

  ZorphyLens<CreateHeadlessWebViewIntent, int?> get maxLiveInstances =>
      const ZorphyLens<CreateHeadlessWebViewIntent, int?>(
        path: CreateHeadlessWebViewIntent.maxLiveInstancesPointer,
        get: _getMaxLiveInstances,
        set: _setMaxLiveInstances,
      );

  static int? _getMaxLiveInstances(CreateHeadlessWebViewIntent root) =>
      root.maxLiveInstances;

  static CreateHeadlessWebViewIntent _setMaxLiveInstances(
    CreateHeadlessWebViewIntent root,
    int? value,
  ) => root.copyWith(maxLiveInstances: value);
}

final class CreateHeadlessWebViewIntent
    implements
        ZorphyIntentBase,
        ZorphyBoundedWireEncodable,
        ZorphyIntentDigestible {
  CreateHeadlessWebViewIntent({
    required this.profileId,
    this.initialUrl,
    required this.settingsJson,
    this.maxLiveInstances,
  });

  final String profileId;

  final String? initialUrl;

  final String settingsJson;

  final int? maxLiveInstances;

  static const ZorphyIntentDescriptor<CreateHeadlessWebViewIntent> descriptor =
      _CreateHeadlessWebViewIntentDescriptor._();

  static const CreateHeadlessWebViewIntentLenses lenses =
      CreateHeadlessWebViewIntentLenses();

  static const String profileIdPointer = '/profileId';

  static const String initialUrlPointer = '/initialUrl';

  static const String settingsJsonPointer = '/settingsJson';

  static const String maxLiveInstancesPointer = '/maxLiveInstances';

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
    final Object? tag = rawMap['kind'];
    if (tag != 'create_headless_web_view_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'create_headless_web_view_intent',
          actual: _boundaryDescribe(tag),
        ),
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'profileId',
          'initialUrl',
          'settingsJson',
          'maxLiveInstances',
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
  });

  CreateHeadlessWebViewIntentCopyWith get copyWith =>
      _CreateHeadlessWebViewIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is CreateHeadlessWebViewIntent &&
        this.profileId == other.profileId &&
        this.initialUrl == other.initialUrl &&
        this.settingsJson == other.settingsJson &&
        this.maxLiveInstances == other.maxLiveInstances;
  }

  @override
  int get hashCode =>
      Object.hashAll([profileId, initialUrl, settingsJson, maxLiveInstances]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CreateHeadlessWebViewIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CreateHeadlessWebViewIntent, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      profileIdPointer => ZorphyLens<CreateHeadlessWebViewIntent, Object?>(
        path: profileIdPointer,
        get: (root) => root.profileId,
        set: (root, value) => root.copyWith(profileId: value as String),
      ),
      initialUrlPointer => ZorphyLens<CreateHeadlessWebViewIntent, Object?>(
        path: initialUrlPointer,
        get: (root) => root.initialUrl,
        set: (root, value) => root.copyWith(initialUrl: value as String?),
      ),
      settingsJsonPointer => ZorphyLens<CreateHeadlessWebViewIntent, Object?>(
        path: settingsJsonPointer,
        get: (root) => root.settingsJson,
        set: (root, value) => root.copyWith(settingsJson: value as String),
      ),
      maxLiveInstancesPointer =>
        ZorphyLens<CreateHeadlessWebViewIntent, Object?>(
          path: maxLiveInstancesPointer,
          get: (root) => root.maxLiveInstances,
          set: (root, value) => root.copyWith(maxLiveInstances: value as int?),
        ),
      _ => null,
    };
  }
}

abstract interface class CreateHeadlessWebViewIntentCopyWith {
  CreateHeadlessWebViewIntent call({
    String? profileId,
    String? initialUrl,
    String? settingsJson,
    int? maxLiveInstances,
  });
}

final class _CreateHeadlessWebViewIntentCopyWith
    implements CreateHeadlessWebViewIntentCopyWith {
  const _CreateHeadlessWebViewIntentCopyWith(this._value);

  final CreateHeadlessWebViewIntent _value;

  @override
  CreateHeadlessWebViewIntent call({
    Object? profileId,
    Object? initialUrl = _sentinel,
    Object? settingsJson,
    Object? maxLiveInstances = _sentinel,
  }) {
    _value;
    return CreateHeadlessWebViewIntent(
      profileId: profileId == null ? _value.profileId : profileId as String,
      initialUrl: _zorphyCopyWithIdentical(initialUrl, _sentinel)
          ? _value.initialUrl
          : initialUrl as String?,
      settingsJson: settingsJson == null
          ? _value.settingsJson
          : settingsJson as String,
      maxLiveInstances: _zorphyCopyWithIdentical(maxLiveInstances, _sentinel)
          ? _value.maxLiveInstances
          : maxLiveInstances as int?,
    );
  }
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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
}

class CreateHeadlessWebViewIntentMockData {
  CreateHeadlessWebViewIntentMockData._();

  static CreateHeadlessWebViewIntent single({int seed = 0, int depth = 0}) {
    return CreateHeadlessWebViewIntent(
      profileId: 'profileid-${seed}',
      initialUrl: 'initialurl-${seed}',
      settingsJson: 'settingsjson-${seed}',
      maxLiveInstances: seed % 97 + 262,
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
    return maps;
  }
}

final class CreateHeadlessWebViewIntentWireCodecs {
  CreateHeadlessWebViewIntentWireCodecs._();

  static final ZorphyWireCodecTable<CreateHeadlessWebViewIntent> table =
      ZorphyWireCodecTable<CreateHeadlessWebViewIntent>(
        <ZorphyWireCodecEntry<CreateHeadlessWebViewIntent>>[
          ZorphyWireCodecEntry<CreateHeadlessWebViewIntent>(
            typeName: 'create_headless_web_view_intent',
            matches: (Object? value) => value is CreateHeadlessWebViewIntent,
            encode: (CreateHeadlessWebViewIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CreateHeadlessWebViewIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
