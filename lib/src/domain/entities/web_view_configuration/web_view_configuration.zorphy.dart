// dart format width=80
part of 'web_view_configuration.dart';

// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewConfiguration
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebViewConfiguration.fromTrusted({
    required this.settings,
    this.initialRequest,
    required this.profileId,
  });

  final WebViewSettings settings;

  final WebViewRequest? initialRequest;

  final String profileId;

  static const WebViewConfigurationLenses lenses = WebViewConfigurationLenses();

  static const ZorphyValueDescriptor<WebViewConfiguration> descriptor =
      _WebViewConfigurationDescriptor._();

  static const String settingsPointer = '/settings';

  static const String initialRequestPointer = '/initialRequest';

  static const String profileIdPointer = '/profileId';

  WebViewConfigurationCopyWith get copyWith =>
      _WebViewConfigurationCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewConfiguration &&
        this.settings == other.settings &&
        this.initialRequest == other.initialRequest &&
        this.profileId == other.profileId;
  }

  @override
  int get hashCode => Object.hashAll([settings, initialRequest, profileId]);

  @override
  String toString() =>
      'WebViewConfiguration(settings: ${settings}, initialRequest: ${initialRequest}, profileId: ${profileId})';

  static ZorphyBoundaryResult<WebViewConfiguration> fromWire(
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
      return BoundaryErr<WebViewConfiguration>(
        targetType: 'WebViewConfiguration',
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
          'settings',
          'initialRequest',
          'profileId',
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
    final Object? raw_settings = rawMap['settings'];
    WebViewSettings? _settings;
    final map_settings = _boundaryObject(
      raw_settings,
      settingsPointer,
      violations,
    );
    if (map_settings != null) {
      WebViewSettings.fromWire(
        map_settings,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _settings = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, settingsPointer),
        ),
      );
    }
    final Object? raw_initialRequest = rawMap['initialRequest'];
    WebViewRequest? _initialRequest;
    if (raw_initialRequest != null) {
      final map_initialRequest = _boundaryObject(
        raw_initialRequest,
        initialRequestPointer,
        violations,
      );
      if (map_initialRequest != null) {
        WebViewRequest.fromWire(
          map_initialRequest,
          mode: mode,
          depth: depth + 1,
          maxDepth: maxDepth,
        ).fold(
          (value) {
            _initialRequest = value;
          },
          (error) => violations.addAll(
            _boundaryPrefix(error.violations, initialRequestPointer),
          ),
        );
      }
    }
    final Object? raw_profileId = rawMap['profileId'];
    final String? _profileId = _boundaryAs<String>(
      raw_profileId,
      profileIdPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewConfiguration>(
        targetType: 'WebViewConfiguration',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewConfiguration>(
      WebViewConfiguration.fromTrusted(
        settings: _settings!,
        initialRequest: _initialRequest,
        profileId: _profileId!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewConfiguration',
      );
    }
    final map = <String, Object?>{};
    map['settings'] = this.settings.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    final _initialRequest = this.initialRequest;
    if (_initialRequest != null) {
      map['initialRequest'] = _initialRequest.toWire(
        depth: depth + 1,
        maxDepth: maxDepth,
      );
    }
    map['profileId'] = this.profileId;
    return map;
  }

  static ZorphyBoundaryResult<WebViewConfiguration> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewConfiguration.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewConfiguration].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewConfiguration, Object?>? resolvePath(
    String pointer,
  ) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/settings/')) {
        final nested = WebViewSettings.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<WebViewConfiguration, WebViewSettings>(
          path: settingsPointer,
          get: (root) => root.settings,
          set: (root, value) => root.copyWith(settings: value),
        ).then(nested);
      }
    }
    return switch (pointer) {
      settingsPointer => ZorphyLens<WebViewConfiguration, Object?>(
        path: settingsPointer,
        get: (root) => root.settings,
        set: (root, value) => root.copyWith(settings: value as WebViewSettings),
      ),
      initialRequestPointer => ZorphyLens<WebViewConfiguration, Object?>(
        path: initialRequestPointer,
        get: (root) => root.initialRequest,
        set: (root, value) =>
            root.copyWith(initialRequest: value as WebViewRequest?),
      ),
      profileIdPointer => ZorphyLens<WebViewConfiguration, Object?>(
        path: profileIdPointer,
        get: (root) => root.profileId,
        set: (root, value) => root.copyWith(profileId: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewConfigurationCopyWith {
  WebViewConfiguration call({
    WebViewSettings? settings,
    Object? initialRequest = _sentinel,
    String? profileId,
  });
}

final class _WebViewConfigurationCopyWith
    implements WebViewConfigurationCopyWith {
  const _WebViewConfigurationCopyWith(this._value);

  final WebViewConfiguration _value;

  @override
  WebViewConfiguration call({
    Object? settings,
    Object? initialRequest = _sentinel,
    Object? profileId,
  }) {
    _value;
    return WebViewConfiguration.fromTrusted(
      settings: settings == null
          ? _value.settings
          : settings as WebViewSettings,
      initialRequest: _zorphyCopyWithIdentical(initialRequest, _sentinel)
          ? _value.initialRequest
          : initialRequest as WebViewRequest?,
      profileId: profileId == null ? _value.profileId : profileId as String,
    );
  }
}

class WebViewConfigurationMockData {
  WebViewConfigurationMockData._();

  static WebViewConfiguration single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebViewConfigurationMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebViewConfiguration.fromTrusted(
      settings: WebViewSettingsMockData.single(seed: seed, depth: depth + 1),
      initialRequest: WebViewRequestMockData.maybeSingle(
        seed: seed,
        depth: depth + 1,
      ),
      profileId: 'profileid-${seed}',
    );
  }

  static WebViewConfiguration? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewConfiguration> list({int count = 10}) {
    return List<WebViewConfiguration>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) {
    return 'null';
  }
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) {
    return value;
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebViewConfiguration] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewConfiguration.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewConfigurationLenses {
  const WebViewConfigurationLenses();

  ZorphyLens<WebViewConfiguration, WebViewSettings> get settings =>
      const ZorphyLens<WebViewConfiguration, WebViewSettings>(
        path: WebViewConfiguration.settingsPointer,
        get: _getSettings,
        set: _setSettings,
      );

  static WebViewSettings _getSettings(WebViewConfiguration root) =>
      root.settings;

  static WebViewConfiguration _setSettings(
    WebViewConfiguration root,
    WebViewSettings value,
  ) => root.copyWith(settings: value);

  ZorphyLens<WebViewConfiguration, WebViewRequest?> get initialRequest =>
      const ZorphyLens<WebViewConfiguration, WebViewRequest?>(
        path: WebViewConfiguration.initialRequestPointer,
        get: _getInitialRequest,
        set: _setInitialRequest,
      );

  static WebViewRequest? _getInitialRequest(WebViewConfiguration root) =>
      root.initialRequest;

  static WebViewConfiguration _setInitialRequest(
    WebViewConfiguration root,
    WebViewRequest? value,
  ) => root.copyWith(initialRequest: value);

  ZorphyLens<WebViewConfiguration, String> get profileId =>
      const ZorphyLens<WebViewConfiguration, String>(
        path: WebViewConfiguration.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static String _getProfileId(WebViewConfiguration root) => root.profileId;

  static WebViewConfiguration _setProfileId(
    WebViewConfiguration root,
    String value,
  ) => root.copyWith(profileId: value);
}

/// Typed field descriptors over [WebViewConfiguration] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewConfigurationFields.all`.
abstract final class WebViewConfigurationFields {
  static const ZorphyField<WebViewConfiguration, WebViewSettings> settings =
      ZorphyField<WebViewConfiguration, WebViewSettings>(
        name: 'settings',
        jsonKey: 'settings',
        pointer: WebViewConfiguration.settingsPointer,
        get: _getSettings,
        set: _setSettings,
      );

  static const ZorphyField<WebViewConfiguration, WebViewRequest?>
  initialRequest = ZorphyField<WebViewConfiguration, WebViewRequest?>(
    name: 'initialRequest',
    jsonKey: 'initialRequest',
    pointer: WebViewConfiguration.initialRequestPointer,
    get: _getInitialRequest,
    set: _setInitialRequest,
  );

  static const ZorphyField<WebViewConfiguration, String> profileId =
      ZorphyField<WebViewConfiguration, String>(
        name: 'profileId',
        jsonKey: 'profileId',
        pointer: WebViewConfiguration.profileIdPointer,
        get: _getProfileId,
        set: _setProfileId,
      );

  static final List<ZorphyField<WebViewConfiguration, Object?>> all =
      List.unmodifiable([
        settings.asObject,
        initialRequest.asObject,
        profileId.asObject,
      ]);

  static WebViewSettings _getSettings(WebViewConfiguration root) =>
      root.settings;

  static WebViewConfiguration _setSettings(
    WebViewConfiguration root,
    WebViewSettings value,
  ) => root.copyWith(settings: value);

  static WebViewRequest? _getInitialRequest(WebViewConfiguration root) =>
      root.initialRequest;

  static WebViewConfiguration _setInitialRequest(
    WebViewConfiguration root,
    WebViewRequest? value,
  ) => root.copyWith(initialRequest: value);

  static String _getProfileId(WebViewConfiguration root) => root.profileId;

  static WebViewConfiguration _setProfileId(
    WebViewConfiguration root,
    String value,
  ) => root.copyWith(profileId: value);
}

/// The reflection-free value descriptor for [WebViewConfiguration] (arrrrny/zorphy#1167).
final class _WebViewConfigurationDescriptor
    implements ZorphyValueDescriptor<WebViewConfiguration> {
  const _WebViewConfigurationDescriptor._();

  String get typeName {
    return 'WebViewConfiguration';
  }

  List<Field<WebViewConfiguration, Object?>> get fields {
    return [
      Field<WebViewConfiguration, Object?>(
        'settings',
        (entity) => entity.settings,
        (entity, value) => entity.copyWith(settings: value as WebViewSettings),
      ),
      Field<WebViewConfiguration, Object?>(
        'initialRequest',
        (entity) => entity.initialRequest,
        (entity, value) =>
            entity.copyWith(initialRequest: value as WebViewRequest?),
      ),
      Field<WebViewConfiguration, Object?>(
        'profileId',
        (entity) => entity.profileId,
        (entity, value) => entity.copyWith(profileId: value as String),
      ),
    ];
  }

  Map<String, Object?> toWire(WebViewConfiguration entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebViewConfiguration> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebViewConfiguration.fromWire(raw, mode: mode);
  }

  Field<WebViewConfiguration, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
