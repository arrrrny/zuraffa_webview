// Settings metadata shared by the settings policy and the platform hosts.
//
// The field set mirrors the reference shared settings model
// (InAppWebViewSettings, 153 fields) plus the five fields this package's
// legacy 11-field model adds (backgroundColor, debuggingEnabled,
// bridgeEnabled, bridgeAllowedOrigins, captureEnabled). Each entry records
// the documented default, the accepted range or wire names, whether macOS
// honors it, and whether it may change after creation (FR-001..FR-014).
//
// The macOS support and mutability columns are derived from the keys the
// macOS host actually reads (`configure` and `applyLive` in
// macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+ProfilesAndStorage.swift,
// `createView`'s bridge check in
// macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost.swift):
// a field the host applies is honored, and a field its runtime update path
// applies is mutable. Everything else is creation-only or unsupported and
// is reported by name instead of being dropped silently.

import 'package:zorphy_annotation/zorphy_annotation.dart';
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
    this.overriddenBy,
    this.dominatesWhen,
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
  ///
  /// Derived from the keys the Swift host applies, so the report never claims
  /// delivery the host does not perform.
  SettingSupport get support =>
      WebViewSettingsCatalog.macosAppliedSettings.contains(name)
      ? SettingSupport.honored
      : SettingSupport.unsupported;

  /// Whether a live view can change this setting (FR-005, FR-006).
  SettingMutability get mutability =>
      WebViewSettingsCatalog.macosRuntimeSettings.contains(name)
      ? SettingMutability.runtime
      : SettingMutability.creationOnly;

  /// The setting whose value wins when this one conflicts with it (FR-014).
  final String? overriddenBy;

  /// The winning value of [overriddenBy] that makes it override this setting.
  ///
  /// It belongs on the winning descriptor: a setting with [overriddenBy] set
  /// names a winner, and that winner declares here the value that dominates.
  final Object? dominatesWhen;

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
  /// The settings the macOS host applies to a live view.
  ///
  /// These are the keys `applyLive` reads in
  /// `macos/zuraffa_webview/Sources/zuraffa_webview/WebViewHost+ProfilesAndStorage.swift`;
  /// `applyLive` also runs at creation, so they are mutable.
  static const Set<String> macosRuntimeSettings = <String>{
    'userAgent',
    'allowsBackForwardNavigationGestures',
    'allowsLinkPreview',
    'transparentBackground',
    'underPageBackgroundColor',
    'pageZoom',
    'mediaType',
    'isInspectable',
  };

  /// The settings the macOS host applies only while creating the view.
  ///
  /// These are the keys `configure` reads in the same Swift file; they cannot
  /// change on a live `WKWebView`. `createView` also reads `bridgeEnabled` to
  /// install the message handler, so it is creation-only as well.
  static const Set<String> macosCreationSettings = <String>{
    'javaScriptEnabled',
    'javaScriptCanOpenWindowsAutomatically',
    'mediaPlaybackRequiresUserGesture',
    'allowsAirPlayForMediaPlayback',
    'suppressesIncrementalRendering',
    'minimumFontSize',
    'applicationNameForUserAgent',
    'allowUniversalAccessFromFileURLs',
    'allowFileAccessFromFileURLs',
    'incognito',
    'bridgeEnabled',
    'limitsNavigationsToAppBoundDomains',
    'isTextInteractionEnabled',
    'upgradeKnownHostsToHTTPS',
    'shouldPrintBackgrounds',
  };

  /// Every setting the macOS host applies, at creation or on a live view.
  static Set<String> get macosAppliedSettings => <String>{
    ...macosCreationSettings,
    ...macosRuntimeSettings,
  };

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
    ),
    SettingDescriptor(
      name: 'useOnLoadResource',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'useOnDownloadStart',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'userAgent',
      kind: SettingKind.text,
      group: 'userAgent',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'applicationNameForUserAgent',
      kind: SettingKind.text,
      group: 'userAgent',
      defaultValue: '',
    ),
    SettingDescriptor(
      name: 'javaScriptEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
      dominatesWhen: false,
    ),
    SettingDescriptor(
      name: 'javaScriptCanOpenWindowsAutomatically',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: false,
      overriddenBy: 'javaScriptEnabled',
    ),
    SettingDescriptor(
      name: 'mediaPlaybackRequiresUserGesture',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'minimumFontSize',
      kind: SettingKind.integer,
      group: 'platform',
      defaultValue: 0,
      minimum: 0,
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
    ),
    SettingDescriptor(
      name: 'contentBlockers',
      kind: SettingKind.stringList,
      group: 'contentBlockers',
      defaultValue: <String>[],
    ),
    SettingDescriptor(
      name: 'preferredContentMode',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: 'RECOMMENDED',
      allowedValues: <String>['RECOMMENDED', 'MOBILE', 'DESKTOP'],
    ),
    SettingDescriptor(
      name: 'useShouldInterceptAjaxRequest',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'interceptOnlyAsyncAjaxRequests',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'useShouldInterceptFetchRequest',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'incognito',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
      dominatesWhen: true,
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
      dominatesWhen: false,
    ),
    SettingDescriptor(
      name: 'transparentBackground',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'disableVerticalScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'disableHorizontalScroll',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'disableContextMenu',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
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
    ),
    SettingDescriptor(
      name: 'allowFileAccessFromFileURLs',
      kind: SettingKind.boolean,
      group: 'fileAccess',
      defaultValue: false,
      overriddenBy: 'mixedContentMode',
    ),
    SettingDescriptor(
      name: 'allowUniversalAccessFromFileURLs',
      kind: SettingKind.boolean,
      group: 'fileAccess',
      defaultValue: false,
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
      dominatesWhen: 'neverAllow',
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
    ),
    SettingDescriptor(
      name: 'enableViewportScale',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'suppressesIncrementalRendering',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsAirPlayForMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'allowsBackForwardNavigationGestures',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'allowsLinkPreview',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'ignoresViewportScaleLimits',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsInlineMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowsPictureInPictureMediaPlayback',
      kind: SettingKind.boolean,
      group: 'media',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isFraudulentWebsiteWarningEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'selectionGranularity',
      kind: SettingKind.text,
      group: 'appearance',
      defaultValue: 'DYNAMIC',
      allowedValues: <String>['DYNAMIC', 'CHARACTER'],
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
    ),
    SettingDescriptor(
      name: 'sharedCookiesEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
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
    ),
    SettingDescriptor(
      name: 'alwaysBounceHorizontal',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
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
    ),
    SettingDescriptor(
      name: 'maximumZoomScale',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.0,
    ),
    SettingDescriptor(
      name: 'minimumZoomScale',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.0,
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
    ),
    SettingDescriptor(
      name: 'isDirectionalLockEnabled',
      kind: SettingKind.boolean,
      group: 'scrolling',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'mediaType',
      kind: SettingKind.text,
      group: 'media',
      defaultValue: null,
    ),
    SettingDescriptor(
      name: 'pageZoom',
      kind: SettingKind.decimal,
      group: 'scrolling',
      defaultValue: 1.0,
      minimum: 0.1,
      maximum: 10.0,
    ),
    SettingDescriptor(
      name: 'limitsNavigationsToAppBoundDomains',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
      dominatesWhen: true,
    ),
    SettingDescriptor(
      name: 'useOnNavigationResponse',
      kind: SettingKind.boolean,
      group: 'contentBlockers',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'applePayAPIEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'allowingReadAccessTo',
      kind: SettingKind.text,
      group: 'fileAccess',
      defaultValue: null,
      overriddenBy: 'limitsNavigationsToAppBoundDomains',
    ),
    SettingDescriptor(
      name: 'disableLongPressContextMenuOnLinks',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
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
    ),
    SettingDescriptor(
      name: 'isTextInteractionEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isSiteSpecificQuirksModeEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'upgradeKnownHostsToHTTPS',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isElementFullscreenEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'isFindInteractionEnabled',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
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
    ),
    SettingDescriptor(
      name: 'shouldPrintBackgrounds',
      kind: SettingKind.boolean,
      group: 'appearance',
      defaultValue: false,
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
    ),
    SettingDescriptor(
      name: 'consoleLogEnabled',
      kind: SettingKind.boolean,
      group: 'javascript',
      defaultValue: true,
    ),
    SettingDescriptor(
      name: 'passkeyBridgeEnabled',
      kind: SettingKind.boolean,
      group: 'security',
      defaultValue: true,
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
    ),
    SettingDescriptor(
      name: 'debuggingEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
    ),
    SettingDescriptor(
      name: 'bridgeEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
      overriddenBy: 'javaScriptEnabled',
    ),
    SettingDescriptor(
      name: 'bridgeAllowedOrigins',
      kind: SettingKind.stringList,
      group: 'platform',
      defaultValue: <String>[],
    ),
    SettingDescriptor(
      name: 'captureEnabled',
      kind: SettingKind.boolean,
      group: 'platform',
      defaultValue: false,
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
      WebViewSettingsProfile.fromWire(<String, Object?>{
        for (final entry in defaults.entries)
          if (entry.value != null) entry.key: entry.value,
      }, mode: ZorphyWireMode.tolerant).getOrThrow();
}
