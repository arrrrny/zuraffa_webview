// dart format width=80
part of 'create_webview_intent.dart';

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

/// Typed lenses over [CreateWebViewIntent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CreateWebViewIntent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CreateWebViewIntentLenses {
  const CreateWebViewIntentLenses();

  ZorphyLens<CreateWebViewIntent, String> get profileId =>
      const ZorphyLens<CreateWebViewIntent, String>(
        path: CreateWebViewIntent.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static String _getProfileId(CreateWebViewIntent root) => root.profileId;

  static CreateWebViewIntent _setProfileId(
    CreateWebViewIntent root,
    String value,
  ) => root.copyWith(profileId: value);

  ZorphyLens<CreateWebViewIntent, String?> get initialUrl =>
      const ZorphyLens<CreateWebViewIntent, String?>(
        path: CreateWebViewIntent.initialUrlPointer,
        get: _getInitialUrl,
        set: _setInitialUrl,
      );

  static String? _getInitialUrl(CreateWebViewIntent root) => root.initialUrl;

  static CreateWebViewIntent _setInitialUrl(
    CreateWebViewIntent root,
    String? value,
  ) => root.copyWith(initialUrl: value);

  ZorphyLens<CreateWebViewIntent, String> get settingsJson =>
      const ZorphyLens<CreateWebViewIntent, String>(
        path: CreateWebViewIntent.settingsJsonPointer,
        get: _getSettingsJson,
        set: _setSettingsJson,
      );

  static String _getSettingsJson(CreateWebViewIntent root) => root.settingsJson;

  static CreateWebViewIntent _setSettingsJson(
    CreateWebViewIntent root,
    String value,
  ) => root.copyWith(settingsJson: value);

  ZorphyLens<CreateWebViewIntent, String?> get instanceId =>
      const ZorphyLens<CreateWebViewIntent, String?>(
        path: CreateWebViewIntent.instanceIdPointer,
        get: _getInstanceId,
        set: _setInstanceId,
      );

  static String? _getInstanceId(CreateWebViewIntent root) => root.instanceId;

  static CreateWebViewIntent _setInstanceId(
    CreateWebViewIntent root,
    String? value,
  ) => root.copyWith(instanceId: value);
}

final class CreateWebViewIntent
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

  static const CreateWebViewIntentLenses lenses = CreateWebViewIntentLenses();

  static const String profileIdPointer = '/profileId';

  static const String initialUrlPointer = '/initialUrl';

  static const String settingsJsonPointer = '/settingsJson';

  static const String instanceIdPointer = '/instanceId';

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
    final Object? tag = rawMap['kind'];
    if (tag != 'create_web_view_intent') {
      violations.add(
        FieldViolation(
          path: '/kind',
          expected: 'create_web_view_intent',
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

  CreateWebViewIntentCopyWith get copyWith =>
      _CreateWebViewIntentCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (_zorphyIntentIdentical(this, other)) return true;
    return other is CreateWebViewIntent &&
        this.profileId == other.profileId &&
        this.initialUrl == other.initialUrl &&
        this.settingsJson == other.settingsJson &&
        this.instanceId == other.instanceId;
  }

  @override
  int get hashCode =>
      Object.hashAll([profileId, initialUrl, settingsJson, instanceId]);

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CreateWebViewIntent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CreateWebViewIntent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      profileIdPointer => ZorphyLens<CreateWebViewIntent, Object?>(
        path: profileIdPointer,
        get: (root) => root.profileId,
        set: (root, value) => root.copyWith(profileId: value as String),
      ),
      initialUrlPointer => ZorphyLens<CreateWebViewIntent, Object?>(
        path: initialUrlPointer,
        get: (root) => root.initialUrl,
        set: (root, value) => root.copyWith(initialUrl: value as String?),
      ),
      settingsJsonPointer => ZorphyLens<CreateWebViewIntent, Object?>(
        path: settingsJsonPointer,
        get: (root) => root.settingsJson,
        set: (root, value) => root.copyWith(settingsJson: value as String),
      ),
      instanceIdPointer => ZorphyLens<CreateWebViewIntent, Object?>(
        path: instanceIdPointer,
        get: (root) => root.instanceId,
        set: (root, value) => root.copyWith(instanceId: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class CreateWebViewIntentCopyWith {
  CreateWebViewIntent call({
    String? profileId,
    String? initialUrl,
    String? settingsJson,
    String? instanceId,
  });
}

final class _CreateWebViewIntentCopyWith
    implements CreateWebViewIntentCopyWith {
  const _CreateWebViewIntentCopyWith(this._value);

  final CreateWebViewIntent _value;

  @override
  CreateWebViewIntent call({
    Object? profileId,
    Object? initialUrl = _sentinel,
    Object? settingsJson,
    Object? instanceId = _sentinel,
  }) {
    _value;
    return CreateWebViewIntent(
      profileId: profileId == null ? _value.profileId : profileId as String,
      initialUrl: _zorphyCopyWithIdentical(initialUrl, _sentinel)
          ? _value.initialUrl
          : initialUrl as String?,
      settingsJson: settingsJson == null
          ? _value.settingsJson
          : settingsJson as String,
      instanceId: _zorphyCopyWithIdentical(instanceId, _sentinel)
          ? _value.instanceId
          : instanceId as String?,
    );
  }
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

bool _zorphyIntentIdentical(Object? a, Object? b) {
  return identical(a, b);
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

final class CreateWebViewIntentWireCodecs {
  CreateWebViewIntentWireCodecs._();

  static final ZorphyWireCodecTable<CreateWebViewIntent> table =
      ZorphyWireCodecTable<CreateWebViewIntent>(
        <ZorphyWireCodecEntry<CreateWebViewIntent>>[
          ZorphyWireCodecEntry<CreateWebViewIntent>(
            typeName: 'create_web_view_intent',
            matches: (Object? value) => value is CreateWebViewIntent,
            encode: (CreateWebViewIntent value) => value.toWire(),
            decode: (Map<String, Object?> wire) =>
                CreateWebViewIntent.fromWire(wire).valueOrNull,
          ),
        ],
      );
}
