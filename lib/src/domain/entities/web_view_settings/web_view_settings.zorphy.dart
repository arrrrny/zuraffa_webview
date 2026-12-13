// dart format width=80
part of 'web_view_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewSettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  WebViewSettings.fromTrusted({
    required this.javaScriptEnabled,
    required this.domStorageEnabled,
    this.userAgent,
    required this.mediaPlaybackRequiresUserGesture,
    required this.mixedContentMode,
    required this.supportZoom,
    required this.backgroundColor,
    required this.debuggingEnabled,
    required this.bridgeEnabled,
    required List<String> bridgeAllowedOrigins,
    required this.captureEnabled,
  }) : bridgeAllowedOrigins = List<String>.unmodifiable(bridgeAllowedOrigins);

  final bool javaScriptEnabled;

  final bool domStorageEnabled;

  final String? userAgent;

  final bool mediaPlaybackRequiresUserGesture;

  final MixedContentMode mixedContentMode;

  final bool supportZoom;

  final int backgroundColor;

  final bool debuggingEnabled;

  final bool bridgeEnabled;

  final List<String> bridgeAllowedOrigins;

  final bool captureEnabled;

  static const WebViewSettingsLenses lenses = WebViewSettingsLenses();

  static const String javaScriptEnabledPointer = '/javaScriptEnabled';

  static const String domStorageEnabledPointer = '/domStorageEnabled';

  static const String userAgentPointer = '/userAgent';

  static const String mediaPlaybackRequiresUserGesturePointer =
      '/mediaPlaybackRequiresUserGesture';

  static const String mixedContentModePointer = '/mixedContentMode';

  static const String supportZoomPointer = '/supportZoom';

  static const String backgroundColorPointer = '/backgroundColor';

  static const String debuggingEnabledPointer = '/debuggingEnabled';

  static const String bridgeEnabledPointer = '/bridgeEnabled';

  static const String bridgeAllowedOriginsPointer = '/bridgeAllowedOrigins';

  static const String captureEnabledPointer = '/captureEnabled';

  WebViewSettingsCopyWith get copyWith => _WebViewSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewSettings &&
        this.javaScriptEnabled == other.javaScriptEnabled &&
        this.domStorageEnabled == other.domStorageEnabled &&
        this.userAgent == other.userAgent &&
        this.mediaPlaybackRequiresUserGesture ==
            other.mediaPlaybackRequiresUserGesture &&
        this.mixedContentMode == other.mixedContentMode &&
        this.supportZoom == other.supportZoom &&
        this.backgroundColor == other.backgroundColor &&
        this.debuggingEnabled == other.debuggingEnabled &&
        this.bridgeEnabled == other.bridgeEnabled &&
        ZorphyCollections.equals(
          this.bridgeAllowedOrigins,
          other.bridgeAllowedOrigins,
        ) &&
        this.captureEnabled == other.captureEnabled;
  }

  @override
  int get hashCode => Object.hashAll([
    javaScriptEnabled,
    domStorageEnabled,
    userAgent,
    mediaPlaybackRequiresUserGesture,
    mixedContentMode,
    supportZoom,
    backgroundColor,
    debuggingEnabled,
    bridgeEnabled,
    ZorphyCollections.hash(bridgeAllowedOrigins),
    captureEnabled,
  ]);

  @override
  String toString() =>
      'WebViewSettings(javaScriptEnabled: ${javaScriptEnabled}, domStorageEnabled: ${domStorageEnabled}, userAgent: ${userAgent}, mediaPlaybackRequiresUserGesture: ${mediaPlaybackRequiresUserGesture}, mixedContentMode: ${mixedContentMode}, supportZoom: ${supportZoom}, backgroundColor: ${backgroundColor}, debuggingEnabled: ${debuggingEnabled}, bridgeEnabled: ${bridgeEnabled}, bridgeAllowedOrigins: ${bridgeAllowedOrigins}, captureEnabled: ${captureEnabled})';

  static ZorphyBoundaryResult<WebViewSettings> fromWire(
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
      return BoundaryErr<WebViewSettings>(
        targetType: 'WebViewSettings',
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
          'javaScriptEnabled',
          'domStorageEnabled',
          'userAgent',
          'mediaPlaybackRequiresUserGesture',
          'mixedContentMode',
          'supportZoom',
          'backgroundColor',
          'debuggingEnabled',
          'bridgeEnabled',
          'bridgeAllowedOrigins',
          'captureEnabled',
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
    final Object? raw_javaScriptEnabled = rawMap['javaScriptEnabled'];
    final bool? _javaScriptEnabled = _boundaryAs<bool>(
      raw_javaScriptEnabled,
      javaScriptEnabledPointer,
      violations,
    );
    final Object? raw_domStorageEnabled = rawMap['domStorageEnabled'];
    final bool? _domStorageEnabled = _boundaryAs<bool>(
      raw_domStorageEnabled,
      domStorageEnabledPointer,
      violations,
    );
    final Object? raw_userAgent = rawMap['userAgent'];
    String? _userAgent;
    if (raw_userAgent != null) {
      _userAgent = _boundaryAs<String>(
        raw_userAgent,
        userAgentPointer,
        violations,
      );
    }
    final Object? raw_mediaPlaybackRequiresUserGesture =
        rawMap['mediaPlaybackRequiresUserGesture'];
    final bool? _mediaPlaybackRequiresUserGesture = _boundaryAs<bool>(
      raw_mediaPlaybackRequiresUserGesture,
      mediaPlaybackRequiresUserGesturePointer,
      violations,
    );
    final Object? raw_mixedContentMode = rawMap['mixedContentMode'];
    MixedContentMode? _mixedContentMode;
    final map_mixedContentMode = _boundaryObject(
      raw_mixedContentMode,
      mixedContentModePointer,
      violations,
    );
    if (map_mixedContentMode != null) {
      MixedContentMode.fromWire(
        map_mixedContentMode,
        mode: mode,
        depth: depth + 1,
        maxDepth: maxDepth,
      ).fold(
        (value) {
          _mixedContentMode = value;
        },
        (error) => violations.addAll(
          _boundaryPrefix(error.violations, mixedContentModePointer),
        ),
      );
    }
    final Object? raw_supportZoom = rawMap['supportZoom'];
    final bool? _supportZoom = _boundaryAs<bool>(
      raw_supportZoom,
      supportZoomPointer,
      violations,
    );
    final Object? raw_backgroundColor = rawMap['backgroundColor'];
    final int? _backgroundColor = _boundaryAs<int>(
      raw_backgroundColor,
      backgroundColorPointer,
      violations,
    );
    final Object? raw_debuggingEnabled = rawMap['debuggingEnabled'];
    final bool? _debuggingEnabled = _boundaryAs<bool>(
      raw_debuggingEnabled,
      debuggingEnabledPointer,
      violations,
    );
    final Object? raw_bridgeEnabled = rawMap['bridgeEnabled'];
    final bool? _bridgeEnabled = _boundaryAs<bool>(
      raw_bridgeEnabled,
      bridgeEnabledPointer,
      violations,
    );
    final Object? raw_bridgeAllowedOrigins = rawMap['bridgeAllowedOrigins'];
    List<String>? _bridgeAllowedOrigins;
    final list_bridgeAllowedOrigins = _boundaryList(
      raw_bridgeAllowedOrigins,
      bridgeAllowedOriginsPointer,
      violations,
    );
    if (list_bridgeAllowedOrigins != null) {
      final decoded_bridgeAllowedOrigins = <String>[];
      for (var i = 0; i < list_bridgeAllowedOrigins.length; i++) {
        final path_bridgeAllowedOrigins = bridgeAllowedOriginsPointer + '[$i]';
        final element_bridgeAllowedOrigins = _boundaryAs<String>(
          list_bridgeAllowedOrigins[i],
          path_bridgeAllowedOrigins,
          violations,
        );
        if (element_bridgeAllowedOrigins != null) {
          decoded_bridgeAllowedOrigins.add(element_bridgeAllowedOrigins);
        }
      }
      _bridgeAllowedOrigins = decoded_bridgeAllowedOrigins;
    }
    final Object? raw_captureEnabled = rawMap['captureEnabled'];
    final bool? _captureEnabled = _boundaryAs<bool>(
      raw_captureEnabled,
      captureEnabledPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewSettings>(
        targetType: 'WebViewSettings',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewSettings>(
      WebViewSettings.fromTrusted(
        javaScriptEnabled: _javaScriptEnabled!,
        domStorageEnabled: _domStorageEnabled!,
        userAgent: _userAgent,
        mediaPlaybackRequiresUserGesture: _mediaPlaybackRequiresUserGesture!,
        mixedContentMode: _mixedContentMode!,
        supportZoom: _supportZoom!,
        backgroundColor: _backgroundColor!,
        debuggingEnabled: _debuggingEnabled!,
        bridgeEnabled: _bridgeEnabled!,
        bridgeAllowedOrigins: _bridgeAllowedOrigins!,
        captureEnabled: _captureEnabled!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewSettings',
      );
    }
    final map = <String, Object?>{};
    map['javaScriptEnabled'] = this.javaScriptEnabled;
    map['domStorageEnabled'] = this.domStorageEnabled;
    final _userAgent = this.userAgent;
    if (_userAgent != null) {
      map['userAgent'] = _userAgent;
    }
    map['mediaPlaybackRequiresUserGesture'] =
        this.mediaPlaybackRequiresUserGesture;
    map['mixedContentMode'] = this.mixedContentMode.toWire(
      depth: depth + 1,
      maxDepth: maxDepth,
    );
    map['supportZoom'] = this.supportZoom;
    map['backgroundColor'] = this.backgroundColor;
    map['debuggingEnabled'] = this.debuggingEnabled;
    map['bridgeEnabled'] = this.bridgeEnabled;
    map['bridgeAllowedOrigins'] = this.bridgeAllowedOrigins;
    map['captureEnabled'] = this.captureEnabled;
    return map;
  }

  static ZorphyBoundaryResult<WebViewSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewSettings, Object?>? resolvePath(String pointer) {
    final separator = pointer.indexOf('/', 1);
    if (separator > 0) {
      final remainder = pointer.substring(separator);
      if (pointer.startsWith('/mixedContentMode/')) {
        final nested = MixedContentMode.resolvePath(remainder);
        if (nested == null) return null;
        return ZorphyLens<WebViewSettings, MixedContentMode>(
          path: mixedContentModePointer,
          get: (root) => root.mixedContentMode,
          set: (root, value) =>
              root.copyWith(mixedContentMode: value as MixedContentMode),
        ).then(nested);
      }
    }
    return switch (pointer) {
      javaScriptEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: javaScriptEnabledPointer,
        get: (root) => root.javaScriptEnabled,
        set: (root, value) => root.copyWith(javaScriptEnabled: value as bool),
      ),
      domStorageEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: domStorageEnabledPointer,
        get: (root) => root.domStorageEnabled,
        set: (root, value) => root.copyWith(domStorageEnabled: value as bool),
      ),
      userAgentPointer => ZorphyLens<WebViewSettings, Object?>(
        path: userAgentPointer,
        get: (root) => root.userAgent,
        set: (root, value) => root.copyWith(userAgent: value as String?),
      ),
      mediaPlaybackRequiresUserGesturePointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: mediaPlaybackRequiresUserGesturePointer,
          get: (root) => root.mediaPlaybackRequiresUserGesture,
          set: (root, value) =>
              root.copyWith(mediaPlaybackRequiresUserGesture: value as bool),
        ),
      mixedContentModePointer => ZorphyLens<WebViewSettings, Object?>(
        path: mixedContentModePointer,
        get: (root) => root.mixedContentMode,
        set: (root, value) =>
            root.copyWith(mixedContentMode: value as MixedContentMode),
      ),
      supportZoomPointer => ZorphyLens<WebViewSettings, Object?>(
        path: supportZoomPointer,
        get: (root) => root.supportZoom,
        set: (root, value) => root.copyWith(supportZoom: value as bool),
      ),
      backgroundColorPointer => ZorphyLens<WebViewSettings, Object?>(
        path: backgroundColorPointer,
        get: (root) => root.backgroundColor,
        set: (root, value) => root.copyWith(backgroundColor: value as int),
      ),
      debuggingEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: debuggingEnabledPointer,
        get: (root) => root.debuggingEnabled,
        set: (root, value) => root.copyWith(debuggingEnabled: value as bool),
      ),
      bridgeEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: bridgeEnabledPointer,
        get: (root) => root.bridgeEnabled,
        set: (root, value) => root.copyWith(bridgeEnabled: value as bool),
      ),
      bridgeAllowedOriginsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: bridgeAllowedOriginsPointer,
        get: (root) => root.bridgeAllowedOrigins,
        set: (root, value) =>
            root.copyWith(bridgeAllowedOrigins: value as List<String>),
      ),
      captureEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: captureEnabledPointer,
        get: (root) => root.captureEnabled,
        set: (root, value) => root.copyWith(captureEnabled: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewSettingsCopyWith {
  WebViewSettings call({
    bool? javaScriptEnabled,
    bool? domStorageEnabled,
    String? userAgent,
    bool? mediaPlaybackRequiresUserGesture,
    MixedContentMode? mixedContentMode,
    bool? supportZoom,
    int? backgroundColor,
    bool? debuggingEnabled,
    bool? bridgeEnabled,
    List<String>? bridgeAllowedOrigins,
    bool? captureEnabled,
  });
}

final class _WebViewSettingsCopyWith implements WebViewSettingsCopyWith {
  const _WebViewSettingsCopyWith(this._value);

  final WebViewSettings _value;

  @override
  WebViewSettings call({
    Object? javaScriptEnabled,
    Object? domStorageEnabled,
    Object? userAgent = _sentinel,
    Object? mediaPlaybackRequiresUserGesture,
    Object? mixedContentMode,
    Object? supportZoom,
    Object? backgroundColor,
    Object? debuggingEnabled,
    Object? bridgeEnabled,
    Object? bridgeAllowedOrigins,
    Object? captureEnabled,
  }) {
    _value;
    return WebViewSettings.fromTrusted(
      javaScriptEnabled: javaScriptEnabled == null
          ? _value.javaScriptEnabled
          : javaScriptEnabled as bool,
      domStorageEnabled: domStorageEnabled == null
          ? _value.domStorageEnabled
          : domStorageEnabled as bool,
      userAgent: _zorphyCopyWithIdentical(userAgent, _sentinel)
          ? _value.userAgent
          : userAgent as String?,
      mediaPlaybackRequiresUserGesture: mediaPlaybackRequiresUserGesture == null
          ? _value.mediaPlaybackRequiresUserGesture
          : mediaPlaybackRequiresUserGesture as bool,
      mixedContentMode: mixedContentMode == null
          ? _value.mixedContentMode
          : mixedContentMode as MixedContentMode,
      supportZoom: supportZoom == null
          ? _value.supportZoom
          : supportZoom as bool,
      backgroundColor: backgroundColor == null
          ? _value.backgroundColor
          : backgroundColor as int,
      debuggingEnabled: debuggingEnabled == null
          ? _value.debuggingEnabled
          : debuggingEnabled as bool,
      bridgeEnabled: bridgeEnabled == null
          ? _value.bridgeEnabled
          : bridgeEnabled as bool,
      bridgeAllowedOrigins: bridgeAllowedOrigins == null
          ? _value.bridgeAllowedOrigins
          : bridgeAllowedOrigins as List<String>,
      captureEnabled: captureEnabled == null
          ? _value.captureEnabled
          : captureEnabled as bool,
    );
  }
}

class WebViewSettingsMockData {
  WebViewSettingsMockData._();

  static WebViewSettings single({int seed = 0, int depth = 0}) {
    throw UnsupportedError(
      'WebViewSettingsMockData has no seedable value: mixedContentMode is MixedContentMode, which this emitter cannot seed',
    );
  }

  static WebViewSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewSettings> list({int count = 10}) {
    return List<WebViewSettings>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebViewSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewSettingsLenses {
  const WebViewSettingsLenses();

  ZorphyLens<WebViewSettings, bool> get javaScriptEnabled =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.javaScriptEnabledPointer,
        get: _getJavaScriptEnabled,
        set: _setJavaScriptEnabled,
      );

  static bool _getJavaScriptEnabled(WebViewSettings root) =>
      root.javaScriptEnabled;

  static WebViewSettings _setJavaScriptEnabled(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(javaScriptEnabled: value);

  ZorphyLens<WebViewSettings, bool> get domStorageEnabled =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.domStorageEnabledPointer,
        get: _getDomStorageEnabled,
        set: _setDomStorageEnabled,
      );

  static bool _getDomStorageEnabled(WebViewSettings root) =>
      root.domStorageEnabled;

  static WebViewSettings _setDomStorageEnabled(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(domStorageEnabled: value);

  ZorphyLens<WebViewSettings, String?> get userAgent =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static String? _getUserAgent(WebViewSettings root) => root.userAgent;

  static WebViewSettings _setUserAgent(WebViewSettings root, String? value) =>
      root.copyWith(userAgent: value);

  ZorphyLens<WebViewSettings, bool> get mediaPlaybackRequiresUserGesture =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.mediaPlaybackRequiresUserGesturePointer,
        get: _getMediaPlaybackRequiresUserGesture,
        set: _setMediaPlaybackRequiresUserGesture,
      );

  static bool _getMediaPlaybackRequiresUserGesture(WebViewSettings root) =>
      root.mediaPlaybackRequiresUserGesture;

  static WebViewSettings _setMediaPlaybackRequiresUserGesture(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(mediaPlaybackRequiresUserGesture: value);

  ZorphyLens<WebViewSettings, MixedContentMode> get mixedContentMode =>
      const ZorphyLens<WebViewSettings, MixedContentMode>(
        path: WebViewSettings.mixedContentModePointer,
        get: _getMixedContentMode,
        set: _setMixedContentMode,
      );

  static MixedContentMode _getMixedContentMode(WebViewSettings root) =>
      root.mixedContentMode;

  static WebViewSettings _setMixedContentMode(
    WebViewSettings root,
    MixedContentMode value,
  ) => root.copyWith(mixedContentMode: value);

  ZorphyLens<WebViewSettings, bool> get supportZoom =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.supportZoomPointer,
        get: _getSupportZoom,
        set: _setSupportZoom,
      );

  static bool _getSupportZoom(WebViewSettings root) => root.supportZoom;

  static WebViewSettings _setSupportZoom(WebViewSettings root, bool value) =>
      root.copyWith(supportZoom: value);

  ZorphyLens<WebViewSettings, int> get backgroundColor =>
      const ZorphyLens<WebViewSettings, int>(
        path: WebViewSettings.backgroundColorPointer,
        get: _getBackgroundColor,
        set: _setBackgroundColor,
      );

  static int _getBackgroundColor(WebViewSettings root) => root.backgroundColor;

  static WebViewSettings _setBackgroundColor(WebViewSettings root, int value) =>
      root.copyWith(backgroundColor: value);

  ZorphyLens<WebViewSettings, bool> get debuggingEnabled =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.debuggingEnabledPointer,
        get: _getDebuggingEnabled,
        set: _setDebuggingEnabled,
      );

  static bool _getDebuggingEnabled(WebViewSettings root) =>
      root.debuggingEnabled;

  static WebViewSettings _setDebuggingEnabled(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(debuggingEnabled: value);

  ZorphyLens<WebViewSettings, bool> get bridgeEnabled =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.bridgeEnabledPointer,
        get: _getBridgeEnabled,
        set: _setBridgeEnabled,
      );

  static bool _getBridgeEnabled(WebViewSettings root) => root.bridgeEnabled;

  static WebViewSettings _setBridgeEnabled(WebViewSettings root, bool value) =>
      root.copyWith(bridgeEnabled: value);

  ZorphyLens<WebViewSettings, List<String>> get bridgeAllowedOrigins =>
      const ZorphyLens<WebViewSettings, List<String>>(
        path: WebViewSettings.bridgeAllowedOriginsPointer,
        get: _getBridgeAllowedOrigins,
        set: _setBridgeAllowedOrigins,
      );

  static List<String> _getBridgeAllowedOrigins(WebViewSettings root) =>
      root.bridgeAllowedOrigins;

  static WebViewSettings _setBridgeAllowedOrigins(
    WebViewSettings root,
    List<String> value,
  ) => root.copyWith(bridgeAllowedOrigins: value);

  ZorphyLens<WebViewSettings, bool> get captureEnabled =>
      const ZorphyLens<WebViewSettings, bool>(
        path: WebViewSettings.captureEnabledPointer,
        get: _getCaptureEnabled,
        set: _setCaptureEnabled,
      );

  static bool _getCaptureEnabled(WebViewSettings root) => root.captureEnabled;

  static WebViewSettings _setCaptureEnabled(WebViewSettings root, bool value) =>
      root.copyWith(captureEnabled: value);
}

/// Typed field descriptors over [WebViewSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewSettingsFields.all`.
abstract final class WebViewSettingsFields {
  static const ZorphyField<WebViewSettings, bool> javaScriptEnabled =
      ZorphyField<WebViewSettings, bool>(
        name: 'javaScriptEnabled',
        jsonKey: 'javaScriptEnabled',
        pointer: WebViewSettings.javaScriptEnabledPointer,
        get: _getJavaScriptEnabled,
        set: _setJavaScriptEnabled,
      );

  static const ZorphyField<WebViewSettings, bool> domStorageEnabled =
      ZorphyField<WebViewSettings, bool>(
        name: 'domStorageEnabled',
        jsonKey: 'domStorageEnabled',
        pointer: WebViewSettings.domStorageEnabledPointer,
        get: _getDomStorageEnabled,
        set: _setDomStorageEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> userAgent =
      ZorphyField<WebViewSettings, String?>(
        name: 'userAgent',
        jsonKey: 'userAgent',
        pointer: WebViewSettings.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static const ZorphyField<WebViewSettings, bool>
  mediaPlaybackRequiresUserGesture = ZorphyField<WebViewSettings, bool>(
    name: 'mediaPlaybackRequiresUserGesture',
    jsonKey: 'mediaPlaybackRequiresUserGesture',
    pointer: WebViewSettings.mediaPlaybackRequiresUserGesturePointer,
    get: _getMediaPlaybackRequiresUserGesture,
    set: _setMediaPlaybackRequiresUserGesture,
  );

  static const ZorphyField<WebViewSettings, MixedContentMode> mixedContentMode =
      ZorphyField<WebViewSettings, MixedContentMode>(
        name: 'mixedContentMode',
        jsonKey: 'mixedContentMode',
        pointer: WebViewSettings.mixedContentModePointer,
        get: _getMixedContentMode,
        set: _setMixedContentMode,
      );

  static const ZorphyField<WebViewSettings, bool> supportZoom =
      ZorphyField<WebViewSettings, bool>(
        name: 'supportZoom',
        jsonKey: 'supportZoom',
        pointer: WebViewSettings.supportZoomPointer,
        get: _getSupportZoom,
        set: _setSupportZoom,
      );

  static const ZorphyField<WebViewSettings, int> backgroundColor =
      ZorphyField<WebViewSettings, int>(
        name: 'backgroundColor',
        jsonKey: 'backgroundColor',
        pointer: WebViewSettings.backgroundColorPointer,
        get: _getBackgroundColor,
        set: _setBackgroundColor,
      );

  static const ZorphyField<WebViewSettings, bool> debuggingEnabled =
      ZorphyField<WebViewSettings, bool>(
        name: 'debuggingEnabled',
        jsonKey: 'debuggingEnabled',
        pointer: WebViewSettings.debuggingEnabledPointer,
        get: _getDebuggingEnabled,
        set: _setDebuggingEnabled,
      );

  static const ZorphyField<WebViewSettings, bool> bridgeEnabled =
      ZorphyField<WebViewSettings, bool>(
        name: 'bridgeEnabled',
        jsonKey: 'bridgeEnabled',
        pointer: WebViewSettings.bridgeEnabledPointer,
        get: _getBridgeEnabled,
        set: _setBridgeEnabled,
      );

  static const ZorphyField<WebViewSettings, List<String>> bridgeAllowedOrigins =
      ZorphyField<WebViewSettings, List<String>>(
        name: 'bridgeAllowedOrigins',
        jsonKey: 'bridgeAllowedOrigins',
        pointer: WebViewSettings.bridgeAllowedOriginsPointer,
        get: _getBridgeAllowedOrigins,
        set: _setBridgeAllowedOrigins,
      );

  static const ZorphyField<WebViewSettings, bool> captureEnabled =
      ZorphyField<WebViewSettings, bool>(
        name: 'captureEnabled',
        jsonKey: 'captureEnabled',
        pointer: WebViewSettings.captureEnabledPointer,
        get: _getCaptureEnabled,
        set: _setCaptureEnabled,
      );

  static final List<ZorphyField<WebViewSettings, Object?>> all =
      List.unmodifiable([
        javaScriptEnabled.asObject,
        domStorageEnabled.asObject,
        userAgent.asObject,
        mediaPlaybackRequiresUserGesture.asObject,
        mixedContentMode.asObject,
        supportZoom.asObject,
        backgroundColor.asObject,
        debuggingEnabled.asObject,
        bridgeEnabled.asObject,
        bridgeAllowedOrigins.asObject,
        captureEnabled.asObject,
      ]);

  static bool _getJavaScriptEnabled(WebViewSettings root) =>
      root.javaScriptEnabled;

  static WebViewSettings _setJavaScriptEnabled(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(javaScriptEnabled: value);

  static bool _getDomStorageEnabled(WebViewSettings root) =>
      root.domStorageEnabled;

  static WebViewSettings _setDomStorageEnabled(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(domStorageEnabled: value);

  static String? _getUserAgent(WebViewSettings root) => root.userAgent;

  static WebViewSettings _setUserAgent(WebViewSettings root, String? value) =>
      root.copyWith(userAgent: value);

  static bool _getMediaPlaybackRequiresUserGesture(WebViewSettings root) =>
      root.mediaPlaybackRequiresUserGesture;

  static WebViewSettings _setMediaPlaybackRequiresUserGesture(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(mediaPlaybackRequiresUserGesture: value);

  static MixedContentMode _getMixedContentMode(WebViewSettings root) =>
      root.mixedContentMode;

  static WebViewSettings _setMixedContentMode(
    WebViewSettings root,
    MixedContentMode value,
  ) => root.copyWith(mixedContentMode: value);

  static bool _getSupportZoom(WebViewSettings root) => root.supportZoom;

  static WebViewSettings _setSupportZoom(WebViewSettings root, bool value) =>
      root.copyWith(supportZoom: value);

  static int _getBackgroundColor(WebViewSettings root) => root.backgroundColor;

  static WebViewSettings _setBackgroundColor(WebViewSettings root, int value) =>
      root.copyWith(backgroundColor: value);

  static bool _getDebuggingEnabled(WebViewSettings root) =>
      root.debuggingEnabled;

  static WebViewSettings _setDebuggingEnabled(
    WebViewSettings root,
    bool value,
  ) => root.copyWith(debuggingEnabled: value);

  static bool _getBridgeEnabled(WebViewSettings root) => root.bridgeEnabled;

  static WebViewSettings _setBridgeEnabled(WebViewSettings root, bool value) =>
      root.copyWith(bridgeEnabled: value);

  static List<String> _getBridgeAllowedOrigins(WebViewSettings root) =>
      root.bridgeAllowedOrigins;

  static WebViewSettings _setBridgeAllowedOrigins(
    WebViewSettings root,
    List<String> value,
  ) => root.copyWith(bridgeAllowedOrigins: value);

  static bool _getCaptureEnabled(WebViewSettings root) => root.captureEnabled;

  static WebViewSettings _setCaptureEnabled(WebViewSettings root, bool value) =>
      root.copyWith(captureEnabled: value);
}
