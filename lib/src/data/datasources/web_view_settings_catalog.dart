// Settings metadata shared by the settings policy and the platform hosts.
//
// The field set mirrors the reference shared settings model
// (InAppWebViewSettings, 153 fields) plus the five fields this package's
// legacy 11-field model adds (backgroundColor, debuggingEnabled,
// bridgeEnabled, bridgeAllowedOrigins, captureEnabled). Each entry records
// the documented default, the accepted range or wire names, whether macOS
// honors it, and whether it may change after creation (FR-001..FR-014).
//
// The macOS support and mutability columns follow the reference macOS host:
// a field it declares is honored, and a field its runtime update path
// touches is mutable. Everything else is creation-only or unsupported and
// is reported by name instead of being dropped silently.

import 'package:zuraffa_webview/src/domain/entities/web_view_settings_profile/web_view_settings_profile.dart';

/// The shape of a setting's value.
enum SettingKind { boolean, integer, decimal, text, stringList, numberList }

/// Whether a platform can honor a setting at all.
enum SettingSupport { honored, unsupported }

/// When a setting may change: only at creation, or on a live view too.
enum SettingMutability { creationOnly, runtime }

/// One setting's contract.
final class SettingDescriptor {
  const SettingDescriptor({
    required this.name,
    required this.kind,
    required this.group,
    required this.defaultValue,
    this.minimum,
    this.maximum,
    this.allowedValues = const <String>[],
    this.support = SettingSupport.unsupported,
    this.mutability = SettingMutability.creationOnly,
    this.overriddenBy,
  });

  /// The wire name, identical to the profile field.
  final String name;

  /// The value shape.
  final SettingKind kind;

  /// The concern this setting belongs to (FR-001).
  final String group;

  /// The documented default (FR-002).
  final Object? defaultValue;

  /// The inclusive lower bound of a numeric value, when bounded.
  final num? minimum;

  /// The inclusive upper bound of a numeric value, when bounded.
  final num? maximum;

  /// The accepted wire names of an enumeration, when closed.
  final List<String> allowedValues;

  /// Whether the macOS host can honor this setting (FR-003, FR-004).
  final SettingSupport support;

  /// Whether a live view can change this setting (FR-005, FR-006).
  final SettingMutability mutability;

  /// The setting whose value wins when this one conflicts with it (FR-014).
  final String? overriddenBy;

  /// Whether macOS applies this setting at creation or at runtime.
  bool get mutableOnMacos =>
      support == SettingSupport.honored &&
      mutability == SettingMutability.runtime;

  /// Returns the validation message for [value], or null when it is valid
  /// (FR-008).
  String? validate(Object? value) {
    if (value == null) return null;
    final kindError = switch (kind) {
      SettingKind.boolean => value is bool ? null : 'must be a boolean',
      SettingKind.integer => value is int ? null : 'must be an integer',
      SettingKind.decimal => value is num ? null : 'must be a number',
      SettingKind.text => value is String ? null : 'must be a string',
      SettingKind.stringList =>
        value is List && value.every((e) => e is String)
            ? null
            : 'must be a list of strings',
      SettingKind.numberList =>
        value is List && value.every((e) => e is num)
            ? null
            : 'must be a list of numbers',
    };
    if (kindError != null) return kindError;
    if (minimum != null || maximum != null) {
      if (value is! num) return 'must be a number';
      if (minimum != null && value < minimum!) {
        return 'must be at least $minimum';
      }
      if (maximum != null && value > maximum!) {
        return 'must be at most $maximum';
      }
    }
    if (allowedValues.isNotEmpty) {
      final values = value is List ? value : <Object?>[value];
      for (final element in values) {
        if (element is! String || !allowedValues.contains(element)) {
          return 'must be one of ${allowedValues.join(', ')}';
        }
      }
    }
    return null;
  }
}

/// Every setting in the shared profile, in declaration order.
abstract final class WebViewSettingsCatalog {
  /// The names the legacy 11-field [WebViewSettings] carries (FR-011).
  static const Set<String> legacyNames = <String>{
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
  };

  /// Every setting descriptor.
  static final List<SettingDescriptor> fields = <SettingDescriptor>[
    SettingDescriptor(
      name: 'useShouldOverrideUrlLoading',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'useOnLoadResource',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'useOnDownloadStart',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'userAgent',
      kind: SettingKind.text,
      group: 'userAgent',
      defaultValue: null,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'applicationNameForUserAgent',
      kind: SettingKind.text,
      group: 'userAgent',
      defaultValue: '',
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'javaScriptEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'javaScriptCanOpenWindowsAutomatically',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
      overriddenBy: 'javaScriptEnabled',
    ),
    SettingDescriptor(
      name: 'mediaPlaybackRequiresUserGesture',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'minimumFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
      minimum: 0,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'verticalScrollBarEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'horizontalScrollBarEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'resourceCustomSchemes',
      kind: SettingKind.stringList,
      group: 'contentBlockers',
      defaultValue: <String>[],
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'contentBlockers',
      kind: SettingKind.stringList,
      group: 'contentBlockers',
      defaultValue: <String>[],
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'preferredContentMode',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: 'RECOMMENDED',
      allowedValues: <String>['RECOMMENDED', 'MOBILE', 'DESKTOP'],
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'useShouldInterceptAjaxRequest',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'interceptOnlyAsyncAjaxRequests',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'useShouldInterceptFetchRequest',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'incognito',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'persistentStoreIdentifier',
      kind: SettingKind.text,
      group: 'security',
      defaultValue: null,
      overriddenBy: 'incognito',
    ),
    SettingDescriptor(
      name: 'cacheEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'transparentBackground',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'disableVerticalScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'disableHorizontalScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'disableContextMenu',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'stylusHandwritingEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'supportZoom',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'allowFileAccessFromFileURLs',
      kind: SettingKind.boolean,
      group: 'fileAccess',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
      overriddenBy: 'mixedContentMode',
    ),
    SettingDescriptor(
      name: 'allowUniversalAccessFromFileURLs',
      kind: SettingKind.boolean,
      group: 'fileAccess',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
      overriddenBy: 'mixedContentMode',
    ),
    SettingDescriptor(
      name: 'builtInZoomControls',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'displayZoomControls',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'databaseEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'domStorageEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'useWideViewPort',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'safeBrowsingEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'mixedContentMode',
      kind: SettingKind.text,
      group: 'security',
      defaultValue: 'neverAllow',
      allowedValues: <String>['neverAllow', 'alwaysAllow', 'compatibilityMode'],
    ),
    SettingDescriptor(
      name: 'allowContentAccess',
      kind: SettingKind.boolean,
      group: 'fileAccess',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'allowFileAccess',
      kind: SettingKind.boolean,
      group: 'fileAccess',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'blockNetworkImage',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'blockNetworkLoads',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'cacheMode',
      kind: SettingKind.text,
      group: 'security',
      defaultValue: 'LOAD_DEFAULT',
      allowedValues: <String>[
        'LOAD_DEFAULT',
        'LOAD_NO_CACHE',
        'LOAD_CACHE_ELSE_NETWORK',
        'LOAD_CACHE_ONLY',
      ],
      overriddenBy: 'cacheEnabled',
    ),
    SettingDescriptor(
      name: 'cursiveFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'defaultFixedFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 16,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'defaultFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 16,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'defaultTextEncodingName',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'disabledActionModeMenuItems',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'fantasyFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'fixedFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'forceDark',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: null,
      allowedValues: <String>['AUTO', 'FORCE_DARK_ON', 'FORCE_DARK_OFF'],
    ),
    SettingDescriptor(
      name: 'forceDarkStrategy',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: null,
      allowedValues: <String>[
        'WEB_CONTENT_ONLY',
        'USER_AGENT_DARKENING_ONLY',
        'ALL',
      ],
    ),
    SettingDescriptor(
      name: 'geolocationEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'layoutAlgorithm',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
      allowedValues: <String>[
        'NORMAL',
        'SINGLE_COLUMN',
        'NARROW_COLUMNS',
        'TEXT_AUTOSIZING',
      ],
    ),
    SettingDescriptor(
      name: 'loadWithOverviewMode',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'loadsImagesAutomatically',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'minimumLogicalFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 8,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'needInitialFocus',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'offscreenPreRaster',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'sansSerifFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'serifFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'standardFontFamily',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'saveFormData',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'thirdPartyCookiesEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'hardwareAcceleration',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'initialScale',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
      minimum: 0,
      maximum: 100,
    ),
    SettingDescriptor(
      name: 'supportMultipleWindows',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'regexToCancelSubFramesLoading',
      kind: SettingKind.text,
      group: 'contentBlockers',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'regexToCancelOverrideUrlLoading',
      kind: SettingKind.text,
      group: 'contentBlockers',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'useHybridComposition',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useShouldInterceptRequest',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useOnRenderProcessGone',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'overScrollMode',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: 'ALWAYS',
      allowedValues: <String>['ALWAYS', 'IF_CONTENT_SCROLLS', 'NEVER'],
    ),
    SettingDescriptor(
      name: 'networkAvailable',
      kind: SettingKind.boolean,
      group: 'networkCapture',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'scrollBarStyle',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: null,
      allowedValues: <String>[
        'INSIDE_OVERLAY',
        'INSIDE_INSET',
        'OUTSIDE_OVERLAY',
        'OUTSIDE_INSET',
      ],
    ),
    SettingDescriptor(
      name: 'verticalScrollbarPosition',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: null,
      allowedValues: <String>[
        'POSITION_UNSPECIFIED',
        'POSITION_LEFT',
        'POSITION_RIGHT',
      ],
    ),
    SettingDescriptor(
      name: 'scrollBarDefaultDelayBeforeFade',
      kind: SettingKind.integer,
      group: 'scrolling',
      defaultValue: 0,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'scrollbarFadingEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'scrollBarFadeDuration',
      kind: SettingKind.integer,
      group: 'scrolling',
      defaultValue: 0,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'rendererPriorityPolicy',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'disableDefaultErrorPage',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'verticalScrollbarThumbColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'verticalScrollbarTrackColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'horizontalScrollbarThumbColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'horizontalScrollbarTrackColor',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
    ),
    SettingDescriptor(
      name: 'algorithmicDarkeningAllowed',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'paymentRequestEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'webAuthenticationSupport',
      kind: SettingKind.text,
      group: 'security',
      defaultValue: 'NONE',
      allowedValues: <String>['NONE', 'FOR_APP', 'FOR_BROWSER'],
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'enterpriseAuthenticationAppLinkPolicyEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'defaultVideoPoster',
      kind: SettingKind.text,
      group: 'media',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'requestedWithHeaderOriginAllowList',
      kind: SettingKind.stringList,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'disallowOverScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'enableViewportScale',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'suppressesIncrementalRendering',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'allowsAirPlayForMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'allowsBackForwardNavigationGestures',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'allowsLinkPreview',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'ignoresViewportScaleLimits',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'allowsInlineMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'allowsPictureInPictureMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'isFraudulentWebsiteWarningEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'selectionGranularity',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: 'DYNAMIC',
      allowedValues: <String>['DYNAMIC', 'CHARACTER'],
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'dataDetectorTypes',
      kind: SettingKind.stringList,
      group: 'appearance',
      defaultValue: <String>['NONE'],
      allowedValues: <String>[
        'NONE',
        'PHONE_NUMBER',
        'LINK',
        'ADDRESS',
        'CALENDAR_EVENT',
        'TRACKING_NUMBER',
        'LOOKUP_SUGGESTION',
        'ALL',
      ],
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'sharedCookiesEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'automaticallyAdjustsScrollIndicatorInsets',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'accessibilityIgnoresInvertColors',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'decelerationRate',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: 'NORMAL',
      allowedValues: <String>['NORMAL', 'FAST'],
    ),
    SettingDescriptor(
      name: 'alwaysBounceVertical',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'alwaysBounceHorizontal',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'bouncesHorizontally',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'bouncesVertically',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'scrollsToTop',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isPagingEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'maximumZoomScale',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.0,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'minimumZoomScale',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.0,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'contentInsetAdjustmentBehavior',
      kind: SettingKind.text,
      group: 'scrolling',
      defaultValue: 'NEVER',
      allowedValues: <String>[
        'AUTOMATIC',
        'SCROLLABLE_AXES',
        'NEVER',
        'ALWAYS',
      ],
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'isDirectionalLockEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'mediaType',
      kind: SettingKind.text,
      group: 'media',
      defaultValue: null,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'pageZoom',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.1,
      maximum: 10.0,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'limitsNavigationsToAppBoundDomains',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'useOnNavigationResponse',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'applePayAPIEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'allowingReadAccessTo',
      kind: SettingKind.text,
      group: 'fileAccess',
      defaultValue: null,
      support: SettingSupport.honored,
      overriddenBy: 'limitsNavigationsToAppBoundDomains',
    ),
    SettingDescriptor(
      name: 'disableLongPressContextMenuOnLinks',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'disableInputAccessoryView',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'underPageBackgroundColor',
      kind: SettingKind.integer,
      group: 'appearance',
      defaultValue: null,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'isTextInteractionEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'isSiteSpecificQuirksModeEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'upgradeKnownHostsToHTTPS',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'isElementFullscreenEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'isFindInteractionEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'minimumViewportInset',
      kind: SettingKind.numberList,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'maximumViewportInset',
      kind: SettingKind.numberList,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'isInspectable',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'shouldPrintBackgrounds',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'allowBackgroundAudioPlaying',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'webViewAssetLoader',
      kind: SettingKind.text,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'iframeAllow',
      kind: SettingKind.text,
      group: 'iframe',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'iframeAllowFullscreen',
      kind: SettingKind.boolean,
      group: 'iframe',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'iframeSandbox',
      kind: SettingKind.stringList,
      group: 'iframe',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'iframeReferrerPolicy',
      kind: SettingKind.text,
      group: 'iframe',
      defaultValue: null,
      allowedValues: <String>['NO_REFERRER', 'ORIGIN', 'UNSAFE_URL'],
    ),
    SettingDescriptor(
      name: 'iframeName',
      kind: SettingKind.text,
      group: 'iframe',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'iframeCsp',
      kind: SettingKind.text,
      group: 'iframe',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'dismissDialogues',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'consoleLogEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'passkeyBridgeEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'insetsForWebContentToIgnore',
      kind: SettingKind.stringList,
      group: 'platform',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'useNetworkCapture',
      kind: SettingKind.boolean,
      group: 'networkCapture',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'networkCaptureMaxBodySize',
      kind: SettingKind.integer,
      group: 'networkCapture',
      defaultValue: 0,
      minimum: 0,
    ),
    SettingDescriptor(
      name: 'networkCaptureBodies',
      kind: SettingKind.boolean,
      group: 'networkCapture',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'networkCaptureBinaryBodies',
      kind: SettingKind.boolean,
      group: 'networkCapture',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'networkCaptureUrlPatterns',
      kind: SettingKind.stringList,
      group: 'networkCapture',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'networkCaptureUrlPatternType',
      kind: SettingKind.text,
      group: 'networkCapture',
      defaultValue: null,
      allowedValues: <String>['WILDCARD', 'REGEXP'],
    ),
    SettingDescriptor(
      name: 'networkCaptureResourceTypes',
      kind: SettingKind.stringList,
      group: 'networkCapture',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'networkCaptureMimeTypes',
      kind: SettingKind.stringList,
      group: 'networkCapture',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'networkCapture',
      kind: SettingKind.text,
      group: 'networkCapture',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'backgroundColor',
      kind: SettingKind.integer,
      group: 'appearance',
      defaultValue: 0,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'debuggingEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
      support: SettingSupport.honored,
      mutability: SettingMutability.runtime,
    ),
    SettingDescriptor(
      name: 'bridgeEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
      support: SettingSupport.honored,
      overriddenBy: 'javaScriptEnabled',
    ),
    SettingDescriptor(
      name: 'bridgeAllowedOrigins',
      kind: SettingKind.stringList,
      group: 'platform',
      defaultValue: <String>[],
      support: SettingSupport.honored,
    ),
    SettingDescriptor(
      name: 'captureEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
      support: SettingSupport.honored,
    ),
  ];

  /// The descriptors by wire name.
  static final Map<String, SettingDescriptor> byName =
      <String, SettingDescriptor>{
        for (final field in fields) field.name: field,
      };

  /// The documented defaults, by wire name (FR-002).
  static final Map<String, Object?> defaults = <String, Object?>{
    for (final field in fields) field.name: field.defaultValue,
  };

  /// The names of every represented setting.
  static List<String> get names => <String>[
    for (final field in fields) field.name,
  ];

  /// A profile with every documented default applied.
  static WebViewSettingsProfile get defaultProfile =>
      WebViewSettingsProfile.fromTrusted(
        useShouldOverrideUrlLoading: false,
        useOnLoadResource: false,
        useOnDownloadStart: false,
        applicationNameForUserAgent: '',
        javaScriptEnabled: true,
        javaScriptCanOpenWindowsAutomatically: false,
        mediaPlaybackRequiresUserGesture: true,
        minimumFontSize: 0,
        verticalScrollBarEnabled: true,
        horizontalScrollBarEnabled: true,
        resourceCustomSchemes: <String>[],
        contentBlockers: <String>[],
        preferredContentMode: 'RECOMMENDED',
        useShouldInterceptAjaxRequest: false,
        interceptOnlyAsyncAjaxRequests: true,
        useShouldInterceptFetchRequest: false,
        incognito: false,
        cacheEnabled: true,
        transparentBackground: false,
        disableVerticalScroll: false,
        disableHorizontalScroll: false,
        disableContextMenu: false,
        stylusHandwritingEnabled: false,
        supportZoom: true,
        allowFileAccessFromFileURLs: false,
        allowUniversalAccessFromFileURLs: false,
        builtInZoomControls: false,
        displayZoomControls: true,
        databaseEnabled: false,
        domStorageEnabled: true,
        useWideViewPort: false,
        safeBrowsingEnabled: true,
        mixedContentMode: 'neverAllow',
        allowContentAccess: true,
        allowFileAccess: true,
        blockNetworkImage: false,
        blockNetworkLoads: false,
        cacheMode: 'LOAD_DEFAULT',
        defaultFixedFontSize: 16,
        defaultFontSize: 16,
        geolocationEnabled: true,
        loadWithOverviewMode: false,
        loadsImagesAutomatically: true,
        minimumLogicalFontSize: 8,
        needInitialFocus: true,
        offscreenPreRaster: false,
        saveFormData: true,
        thirdPartyCookiesEnabled: false,
        hardwareAcceleration: false,
        initialScale: 0,
        supportMultipleWindows: false,
        useHybridComposition: false,
        useShouldInterceptRequest: false,
        useOnRenderProcessGone: false,
        overScrollMode: 'ALWAYS',
        networkAvailable: false,
        scrollBarDefaultDelayBeforeFade: 0,
        scrollbarFadingEnabled: true,
        scrollBarFadeDuration: 0,
        disableDefaultErrorPage: false,
        verticalScrollbarThumbColor: 0,
        verticalScrollbarTrackColor: 0,
        horizontalScrollbarThumbColor: 0,
        horizontalScrollbarTrackColor: 0,
        algorithmicDarkeningAllowed: false,
        paymentRequestEnabled: false,
        webAuthenticationSupport: 'NONE',
        enterpriseAuthenticationAppLinkPolicyEnabled: false,
        disallowOverScroll: false,
        enableViewportScale: false,
        suppressesIncrementalRendering: false,
        allowsAirPlayForMediaPlayback: true,
        allowsBackForwardNavigationGestures: true,
        allowsLinkPreview: true,
        ignoresViewportScaleLimits: false,
        allowsInlineMediaPlayback: false,
        allowsPictureInPictureMediaPlayback: true,
        isFraudulentWebsiteWarningEnabled: true,
        selectionGranularity: 'DYNAMIC',
        dataDetectorTypes: <String>['NONE'],
        sharedCookiesEnabled: false,
        automaticallyAdjustsScrollIndicatorInsets: false,
        accessibilityIgnoresInvertColors: false,
        decelerationRate: 'NORMAL',
        alwaysBounceVertical: false,
        alwaysBounceHorizontal: false,
        bouncesHorizontally: true,
        bouncesVertically: true,
        scrollsToTop: true,
        isPagingEnabled: false,
        maximumZoomScale: 1.0,
        minimumZoomScale: 1.0,
        contentInsetAdjustmentBehavior: 'NEVER',
        isDirectionalLockEnabled: false,
        pageZoom: 1.0,
        limitsNavigationsToAppBoundDomains: false,
        useOnNavigationResponse: false,
        applePayAPIEnabled: false,
        disableLongPressContextMenuOnLinks: false,
        disableInputAccessoryView: false,
        isTextInteractionEnabled: true,
        isSiteSpecificQuirksModeEnabled: true,
        upgradeKnownHostsToHTTPS: true,
        isElementFullscreenEnabled: true,
        isFindInteractionEnabled: false,
        isInspectable: false,
        shouldPrintBackgrounds: false,
        allowBackgroundAudioPlaying: false,
        iframeAllowFullscreen: false,
        dismissDialogues: true,
        consoleLogEnabled: true,
        passkeyBridgeEnabled: true,
        useNetworkCapture: false,
        networkCaptureMaxBodySize: 0,
        networkCaptureBodies: false,
        networkCaptureBinaryBodies: false,
        backgroundColor: 0,
        debuggingEnabled: false,
        bridgeEnabled: false,
        bridgeAllowedOrigins: <String>[],
        captureEnabled: false,
      );
}
