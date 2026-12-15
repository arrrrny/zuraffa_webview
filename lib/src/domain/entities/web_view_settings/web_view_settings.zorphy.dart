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
    implements ZorphyStateBase, ZorphyBoundedWireEncodable {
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
  }) : bridgeAllowedOrigins = List<String>.of(bridgeAllowedOrigins);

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

final class WebViewSettingsPatch implements ZorphyPatch<WebViewSettings> {
  WebViewSettingsPatch({
    PatchValue<bool> javaScriptEnabled = const PatchValue.unchanged(),
    PatchValue<bool> domStorageEnabled = const PatchValue.unchanged(),
    PatchValue<String?> userAgent = const PatchValue.unchanged(),
    PatchValue<bool> mediaPlaybackRequiresUserGesture =
        const PatchValue.unchanged(),
    PatchValue<MixedContentMode> mixedContentMode =
        const PatchValue.unchanged(),
    PatchValue<bool> supportZoom = const PatchValue.unchanged(),
    PatchValue<int> backgroundColor = const PatchValue.unchanged(),
    PatchValue<bool> debuggingEnabled = const PatchValue.unchanged(),
    PatchValue<bool> bridgeEnabled = const PatchValue.unchanged(),
    PatchValue<List<String>> bridgeAllowedOrigins =
        const PatchValue.unchanged(),
    PatchValue<bool> captureEnabled = const PatchValue.unchanged(),
  }) : javaScriptEnabled = javaScriptEnabled,
       domStorageEnabled = domStorageEnabled,
       userAgent = userAgent,
       mediaPlaybackRequiresUserGesture = mediaPlaybackRequiresUserGesture,
       mixedContentMode = mixedContentMode,
       supportZoom = supportZoom,
       backgroundColor = backgroundColor,
       debuggingEnabled = debuggingEnabled,
       bridgeEnabled = bridgeEnabled,
       bridgeAllowedOrigins = bridgeAllowedOrigins,
       captureEnabled = captureEnabled;

  final PatchValue<bool> javaScriptEnabled;

  final PatchValue<bool> domStorageEnabled;

  final PatchValue<String?> userAgent;

  final PatchValue<bool> mediaPlaybackRequiresUserGesture;

  final PatchValue<MixedContentMode> mixedContentMode;

  final PatchValue<bool> supportZoom;

  final PatchValue<int> backgroundColor;

  final PatchValue<bool> debuggingEnabled;

  final PatchValue<bool> bridgeEnabled;

  final PatchValue<List<String>> bridgeAllowedOrigins;

  final PatchValue<bool> captureEnabled;

  WebViewSettingsPatch withJavaScriptEnabled(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: PatchValue.set(value),
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withDomStorageEnabled(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: PatchValue.set(value),
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withUserAgent(String? value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: PatchValue.set(value),
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withMediaPlaybackRequiresUserGesture(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: PatchValue.set(value),
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withMixedContentMode(MixedContentMode value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: PatchValue.set(value),
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withSupportZoom(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: PatchValue.set(value),
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withBackgroundColor(int value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: PatchValue.set(value),
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withDebuggingEnabled(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: PatchValue.set(value),
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withBridgeEnabled(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: PatchValue.set(value),
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withBridgeAllowedOrigins(List<String> value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: PatchValue.set(value),
      captureEnabled: this.captureEnabled,
    );
  }

  WebViewSettingsPatch withCaptureEnabled(bool value) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled,
      domStorageEnabled: this.domStorageEnabled,
      userAgent: this.userAgent,
      mediaPlaybackRequiresUserGesture: this.mediaPlaybackRequiresUserGesture,
      mixedContentMode: this.mixedContentMode,
      supportZoom: this.supportZoom,
      backgroundColor: this.backgroundColor,
      debuggingEnabled: this.debuggingEnabled,
      bridgeEnabled: this.bridgeEnabled,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins,
      captureEnabled: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return javaScriptEnabled.isUnchanged &&
        domStorageEnabled.isUnchanged &&
        userAgent.isUnchanged &&
        mediaPlaybackRequiresUserGesture.isUnchanged &&
        mixedContentMode.isUnchanged &&
        supportZoom.isUnchanged &&
        backgroundColor.isUnchanged &&
        debuggingEnabled.isUnchanged &&
        bridgeEnabled.isUnchanged &&
        bridgeAllowedOrigins.isUnchanged &&
        captureEnabled.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.javaScriptEnabled.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.javaScriptEnabledPointer
            : '${WebViewSettings.javaScriptEnabledPointer}$pointer',
      );
    }
    for (final pointer in this.domStorageEnabled.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.domStorageEnabledPointer
            : '${WebViewSettings.domStorageEnabledPointer}$pointer',
      );
    }
    for (final pointer in this.userAgent.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.userAgentPointer
            : '${WebViewSettings.userAgentPointer}$pointer',
      );
    }
    for (final pointer in this.mediaPlaybackRequiresUserGesture.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.mediaPlaybackRequiresUserGesturePointer
            : '${WebViewSettings.mediaPlaybackRequiresUserGesturePointer}$pointer',
      );
    }
    for (final pointer in this.mixedContentMode.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.mixedContentModePointer
            : '${WebViewSettings.mixedContentModePointer}$pointer',
      );
    }
    for (final pointer in this.supportZoom.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.supportZoomPointer
            : '${WebViewSettings.supportZoomPointer}$pointer',
      );
    }
    for (final pointer in this.backgroundColor.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.backgroundColorPointer
            : '${WebViewSettings.backgroundColorPointer}$pointer',
      );
    }
    for (final pointer in this.debuggingEnabled.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.debuggingEnabledPointer
            : '${WebViewSettings.debuggingEnabledPointer}$pointer',
      );
    }
    for (final pointer in this.bridgeEnabled.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.bridgeEnabledPointer
            : '${WebViewSettings.bridgeEnabledPointer}$pointer',
      );
    }
    for (final pointer in this.bridgeAllowedOrigins.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.bridgeAllowedOriginsPointer
            : '${WebViewSettings.bridgeAllowedOriginsPointer}$pointer',
      );
    }
    for (final pointer in this.captureEnabled.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? WebViewSettings.captureEnabledPointer
            : '${WebViewSettings.captureEnabledPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  WebViewSettings apply(covariant WebViewSettings target) {
    if (isEmpty) return target;
    return target.copyWith(
      javaScriptEnabled: this.javaScriptEnabled.isUnchanged
          ? target.javaScriptEnabled
          : this.javaScriptEnabled.valueOrNull,
      domStorageEnabled: this.domStorageEnabled.isUnchanged
          ? target.domStorageEnabled
          : this.domStorageEnabled.valueOrNull,
      userAgent: this.userAgent.isUnchanged
          ? target.userAgent
          : this.userAgent.valueOrNull,
      mediaPlaybackRequiresUserGesture:
          this.mediaPlaybackRequiresUserGesture.isUnchanged
          ? target.mediaPlaybackRequiresUserGesture
          : this.mediaPlaybackRequiresUserGesture.valueOrNull,
      mixedContentMode: this.mixedContentMode.isUnchanged
          ? target.mixedContentMode
          : this.mixedContentMode.valueOrNull,
      supportZoom: this.supportZoom.isUnchanged
          ? target.supportZoom
          : this.supportZoom.valueOrNull,
      backgroundColor: this.backgroundColor.isUnchanged
          ? target.backgroundColor
          : this.backgroundColor.valueOrNull,
      debuggingEnabled: this.debuggingEnabled.isUnchanged
          ? target.debuggingEnabled
          : this.debuggingEnabled.valueOrNull,
      bridgeEnabled: this.bridgeEnabled.isUnchanged
          ? target.bridgeEnabled
          : this.bridgeEnabled.valueOrNull,
      bridgeAllowedOrigins: this.bridgeAllowedOrigins.isUnchanged
          ? target.bridgeAllowedOrigins
          : this.bridgeAllowedOrigins.valueOrNull,
      captureEnabled: this.captureEnabled.isUnchanged
          ? target.captureEnabled
          : this.captureEnabled.valueOrNull,
    );
  }

  @override
  WebViewSettingsPatch compose(ZorphyPatch<WebViewSettings> next) {
    if (next.isEmpty) return this;
    if (next is! WebViewSettingsPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'WebViewSettingsPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return WebViewSettingsPatch(
      javaScriptEnabled: next.javaScriptEnabled.isUnchanged
          ? this.javaScriptEnabled
          : next.javaScriptEnabled,
      domStorageEnabled: next.domStorageEnabled.isUnchanged
          ? this.domStorageEnabled
          : next.domStorageEnabled,
      userAgent: next.userAgent.isUnchanged ? this.userAgent : next.userAgent,
      mediaPlaybackRequiresUserGesture:
          next.mediaPlaybackRequiresUserGesture.isUnchanged
          ? this.mediaPlaybackRequiresUserGesture
          : next.mediaPlaybackRequiresUserGesture,
      mixedContentMode: next.mixedContentMode.isUnchanged
          ? this.mixedContentMode
          : next.mixedContentMode,
      supportZoom: next.supportZoom.isUnchanged
          ? this.supportZoom
          : next.supportZoom,
      backgroundColor: next.backgroundColor.isUnchanged
          ? this.backgroundColor
          : next.backgroundColor,
      debuggingEnabled: next.debuggingEnabled.isUnchanged
          ? this.debuggingEnabled
          : next.debuggingEnabled,
      bridgeEnabled: next.bridgeEnabled.isUnchanged
          ? this.bridgeEnabled
          : next.bridgeEnabled,
      bridgeAllowedOrigins: next.bridgeAllowedOrigins.isUnchanged
          ? this.bridgeAllowedOrigins
          : next.bridgeAllowedOrigins,
      captureEnabled: next.captureEnabled.isUnchanged
          ? this.captureEnabled
          : next.captureEnabled,
    );
  }

  @override
  WebViewSettingsPatch invert(WebViewSettings before) {
    return WebViewSettingsPatch(
      javaScriptEnabled: this.javaScriptEnabled.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.javaScriptEnabled),
      domStorageEnabled: this.domStorageEnabled.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.domStorageEnabled),
      userAgent: this.userAgent.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.userAgent),
      mediaPlaybackRequiresUserGesture:
          this.mediaPlaybackRequiresUserGesture.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.mediaPlaybackRequiresUserGesture),
      mixedContentMode: this.mixedContentMode.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.mixedContentMode),
      supportZoom: this.supportZoom.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.supportZoom),
      backgroundColor: this.backgroundColor.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.backgroundColor),
      debuggingEnabled: this.debuggingEnabled.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.debuggingEnabled),
      bridgeEnabled: this.bridgeEnabled.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.bridgeEnabled),
      bridgeAllowedOrigins: this.bridgeAllowedOrigins.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.bridgeAllowedOrigins),
      captureEnabled: this.captureEnabled.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.captureEnabled),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.javaScriptEnabled.isSet)
      wire['javaScriptEnabled'] = this.javaScriptEnabled.valueOrNull;
    if (this.domStorageEnabled.isSet)
      wire['domStorageEnabled'] = this.domStorageEnabled.valueOrNull;
    if (this.userAgent.isSet) wire['userAgent'] = this.userAgent.valueOrNull;
    if (this.mediaPlaybackRequiresUserGesture.isSet)
      wire['mediaPlaybackRequiresUserGesture'] =
          this.mediaPlaybackRequiresUserGesture.valueOrNull;
    if (this.mixedContentMode.isSet)
      wire['mixedContentMode'] = this.mixedContentMode.valueOrNull?.toWire();
    if (this.supportZoom.isSet)
      wire['supportZoom'] = this.supportZoom.valueOrNull;
    if (this.backgroundColor.isSet)
      wire['backgroundColor'] = this.backgroundColor.valueOrNull;
    if (this.debuggingEnabled.isSet)
      wire['debuggingEnabled'] = this.debuggingEnabled.valueOrNull;
    if (this.bridgeEnabled.isSet)
      wire['bridgeEnabled'] = this.bridgeEnabled.valueOrNull;
    if (this.bridgeAllowedOrigins.isSet)
      wire['bridgeAllowedOrigins'] = this.bridgeAllowedOrigins.valueOrNull
          ?.map((element) => element)
          .toList();
    if (this.captureEnabled.isSet)
      wire['captureEnabled'] = this.captureEnabled.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'WebViewSettings',
      'patchKind': 'WebViewSettings',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static WebViewSettingsPatch diff(
    WebViewSettings previous,
    WebViewSettings next,
  ) {
    if (identical(previous, next)) return WebViewSettingsPatch();
    final patch_javaScriptEnabled =
        previous.javaScriptEnabled != next.javaScriptEnabled
        ? PatchValue<bool>.set(next.javaScriptEnabled)
        : const PatchValue<bool>.unchanged();
    final patch_domStorageEnabled =
        previous.domStorageEnabled != next.domStorageEnabled
        ? PatchValue<bool>.set(next.domStorageEnabled)
        : const PatchValue<bool>.unchanged();
    final patch_userAgent = previous.userAgent != next.userAgent
        ? PatchValue<String?>.set(next.userAgent)
        : const PatchValue<String?>.unchanged();
    final patch_mediaPlaybackRequiresUserGesture =
        previous.mediaPlaybackRequiresUserGesture !=
            next.mediaPlaybackRequiresUserGesture
        ? PatchValue<bool>.set(next.mediaPlaybackRequiresUserGesture)
        : const PatchValue<bool>.unchanged();
    final patch_mixedContentMode =
        previous.mixedContentMode != next.mixedContentMode
        ? PatchValue<MixedContentMode>.set(next.mixedContentMode)
        : const PatchValue<MixedContentMode>.unchanged();
    final patch_supportZoom = previous.supportZoom != next.supportZoom
        ? PatchValue<bool>.set(next.supportZoom)
        : const PatchValue<bool>.unchanged();
    final patch_backgroundColor =
        previous.backgroundColor != next.backgroundColor
        ? PatchValue<int>.set(next.backgroundColor)
        : const PatchValue<int>.unchanged();
    final patch_debuggingEnabled =
        previous.debuggingEnabled != next.debuggingEnabled
        ? PatchValue<bool>.set(next.debuggingEnabled)
        : const PatchValue<bool>.unchanged();
    final patch_bridgeEnabled = previous.bridgeEnabled != next.bridgeEnabled
        ? PatchValue<bool>.set(next.bridgeEnabled)
        : const PatchValue<bool>.unchanged();
    final patch_bridgeAllowedOrigins =
        !zorphyCollectionEquals(
          previous.bridgeAllowedOrigins,
          next.bridgeAllowedOrigins,
        )
        ? PatchValue<List<String>>.set(next.bridgeAllowedOrigins)
        : const PatchValue<List<String>>.unchanged();
    final patch_captureEnabled = previous.captureEnabled != next.captureEnabled
        ? PatchValue<bool>.set(next.captureEnabled)
        : const PatchValue<bool>.unchanged();
    return WebViewSettingsPatch(
      javaScriptEnabled: patch_javaScriptEnabled,
      domStorageEnabled: patch_domStorageEnabled,
      userAgent: patch_userAgent,
      mediaPlaybackRequiresUserGesture: patch_mediaPlaybackRequiresUserGesture,
      mixedContentMode: patch_mixedContentMode,
      supportZoom: patch_supportZoom,
      backgroundColor: patch_backgroundColor,
      debuggingEnabled: patch_debuggingEnabled,
      bridgeEnabled: patch_bridgeEnabled,
      bridgeAllowedOrigins: patch_bridgeAllowedOrigins,
      captureEnabled: patch_captureEnabled,
    );
  }

  static ZorphyBoundaryResult<WebViewSettingsPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<bool>? javaScriptEnabledValue;
    if (ops != null && ops.containsKey('javaScriptEnabled')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['javaScriptEnabled'],
        '$prefix/javaScriptEnabled',
        violations,
      );
      javaScriptEnabledValue = (() {
        final javaScriptEnabledDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/javaScriptEnabled',
          violations,
        );
        return javaScriptEnabledDecoded == null
            ? null
            : PatchValue<bool>.set(javaScriptEnabledDecoded);
      })();
    }
    PatchValue<bool>? domStorageEnabledValue;
    if (ops != null && ops.containsKey('domStorageEnabled')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['domStorageEnabled'],
        '$prefix/domStorageEnabled',
        violations,
      );
      domStorageEnabledValue = (() {
        final domStorageEnabledDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/domStorageEnabled',
          violations,
        );
        return domStorageEnabledDecoded == null
            ? null
            : PatchValue<bool>.set(domStorageEnabledDecoded);
      })();
    }
    PatchValue<String?>? userAgentValue;
    if (ops != null && ops.containsKey('userAgent')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['userAgent'],
        '$prefix/userAgent',
        violations,
      );
      userAgentValue = (() {
        if (rawValue == null) return PatchValue<String?>.set(null);
        final userAgentDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/userAgent',
          violations,
        );
        return userAgentDecoded == null
            ? null
            : PatchValue<String?>.set(userAgentDecoded);
      })();
    }
    PatchValue<bool>? mediaPlaybackRequiresUserGestureValue;
    if (ops != null && ops.containsKey('mediaPlaybackRequiresUserGesture')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['mediaPlaybackRequiresUserGesture'],
        '$prefix/mediaPlaybackRequiresUserGesture',
        violations,
      );
      mediaPlaybackRequiresUserGestureValue = (() {
        final mediaPlaybackRequiresUserGestureDecoded =
            ZorphyPatchWire.as<bool>(
              rawValue,
              '$prefix/mediaPlaybackRequiresUserGesture',
              violations,
            );
        return mediaPlaybackRequiresUserGestureDecoded == null
            ? null
            : PatchValue<bool>.set(mediaPlaybackRequiresUserGestureDecoded);
      })();
    }
    PatchValue<MixedContentMode>? mixedContentModeValue;
    if (ops != null && ops.containsKey('mixedContentMode')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['mixedContentMode'],
        '$prefix/mixedContentMode',
        violations,
      );
      mixedContentModeValue = (() {
        final mixedContentModeDecoded = (() {
          final map = ZorphyPatchWire.asObject(
            rawValue,
            '$prefix/mixedContentMode',
            violations,
          );
          return map == null
              ? null
              : MixedContentMode.fromWire(map)
                    .fold<MixedContentMode?>((decoded) => decoded, (error) {
                      violations.addAll(
                        ZorphyPatchWire.prefix(
                          error.violations,
                          '$prefix/mixedContentMode',
                        ),
                      );
                      return null;
                    });
        })();
        return mixedContentModeDecoded == null
            ? null
            : PatchValue<MixedContentMode>.set(mixedContentModeDecoded);
      })();
    }
    PatchValue<bool>? supportZoomValue;
    if (ops != null && ops.containsKey('supportZoom')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['supportZoom'],
        '$prefix/supportZoom',
        violations,
      );
      supportZoomValue = (() {
        final supportZoomDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/supportZoom',
          violations,
        );
        return supportZoomDecoded == null
            ? null
            : PatchValue<bool>.set(supportZoomDecoded);
      })();
    }
    PatchValue<int>? backgroundColorValue;
    if (ops != null && ops.containsKey('backgroundColor')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['backgroundColor'],
        '$prefix/backgroundColor',
        violations,
      );
      backgroundColorValue = (() {
        final backgroundColorDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/backgroundColor',
          violations,
        );
        return backgroundColorDecoded == null
            ? null
            : PatchValue<int>.set(backgroundColorDecoded);
      })();
    }
    PatchValue<bool>? debuggingEnabledValue;
    if (ops != null && ops.containsKey('debuggingEnabled')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['debuggingEnabled'],
        '$prefix/debuggingEnabled',
        violations,
      );
      debuggingEnabledValue = (() {
        final debuggingEnabledDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/debuggingEnabled',
          violations,
        );
        return debuggingEnabledDecoded == null
            ? null
            : PatchValue<bool>.set(debuggingEnabledDecoded);
      })();
    }
    PatchValue<bool>? bridgeEnabledValue;
    if (ops != null && ops.containsKey('bridgeEnabled')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['bridgeEnabled'],
        '$prefix/bridgeEnabled',
        violations,
      );
      bridgeEnabledValue = (() {
        final bridgeEnabledDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/bridgeEnabled',
          violations,
        );
        return bridgeEnabledDecoded == null
            ? null
            : PatchValue<bool>.set(bridgeEnabledDecoded);
      })();
    }
    PatchValue<List<String>>? bridgeAllowedOriginsValue;
    if (ops != null && ops.containsKey('bridgeAllowedOrigins')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['bridgeAllowedOrigins'],
        '$prefix/bridgeAllowedOrigins',
        violations,
      );
      bridgeAllowedOriginsValue = (() {
        final bridgeAllowedOriginsDecoded = ZorphyPatchWire.listValue<String>(
          rawValue,
          '$prefix/bridgeAllowedOrigins',
          violations,
          (element, elementPath, violations) =>
              ZorphyPatchWire.as<String>(element, elementPath, violations),
        );
        return bridgeAllowedOriginsDecoded == null
            ? null
            : PatchValue<List<String>>.set(bridgeAllowedOriginsDecoded);
      })();
    }
    PatchValue<bool>? captureEnabledValue;
    if (ops != null && ops.containsKey('captureEnabled')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['captureEnabled'],
        '$prefix/captureEnabled',
        violations,
      );
      captureEnabledValue = (() {
        final captureEnabledDecoded = ZorphyPatchWire.as<bool>(
          rawValue,
          '$prefix/captureEnabled',
          violations,
        );
        return captureEnabledDecoded == null
            ? null
            : PatchValue<bool>.set(captureEnabledDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewSettingsPatch>(
        targetType: 'WebViewSettingsPatch',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewSettingsPatch>(
      WebViewSettingsPatch(
        javaScriptEnabled:
            javaScriptEnabledValue ?? const PatchValue<bool>.unchanged(),
        domStorageEnabled:
            domStorageEnabledValue ?? const PatchValue<bool>.unchanged(),
        userAgent: userAgentValue ?? const PatchValue<String?>.unchanged(),
        mediaPlaybackRequiresUserGesture:
            mediaPlaybackRequiresUserGestureValue ??
            const PatchValue<bool>.unchanged(),
        mixedContentMode:
            mixedContentModeValue ??
            const PatchValue<MixedContentMode>.unchanged(),
        supportZoom: supportZoomValue ?? const PatchValue<bool>.unchanged(),
        backgroundColor:
            backgroundColorValue ?? const PatchValue<int>.unchanged(),
        debuggingEnabled:
            debuggingEnabledValue ?? const PatchValue<bool>.unchanged(),
        bridgeEnabled: bridgeEnabledValue ?? const PatchValue<bool>.unchanged(),
        bridgeAllowedOrigins:
            bridgeAllowedOriginsValue ??
            const PatchValue<List<String>>.unchanged(),
        captureEnabled:
            captureEnabledValue ?? const PatchValue<bool>.unchanged(),
      ),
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
