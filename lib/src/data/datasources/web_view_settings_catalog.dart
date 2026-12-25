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
//
// The descriptor list is split by concern under settings/; this library keeps
// the descriptor model, the macOS support matrix and the unified catalog.
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings_profile/web_view_settings_profile.dart';

import 'settings/settings_catalog_media_and_rendering.dart';
import 'settings/settings_catalog_navigation.dart';
import 'settings/settings_catalog_platform_and_bridge.dart';
import 'settings/settings_catalog_security_and_storage.dart';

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
    this.darwinMinimumOs,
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

  /// The Darwin OS floor below which the host cannot apply this setting.
  ///
  /// The Swift hosts guard some WebKit preferences with `#available`; a key
  /// whose floor is not met is a no-op on that OS, so the floor is recorded
  /// here instead of the catalog claiming unconditional delivery.
  final String? darwinMinimumOs;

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

/// Every setting in the shared profile.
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
    'useShouldOverrideUrlLoading',
  };

  /// The settings the macOS host applies only while creating the view.
  ///
  /// These are the keys `configure` reads in the same Swift file; they cannot
  /// change on a live `WKWebView`. `createView` also reads `bridgeEnabled` to
  /// install the message handler and `webAuthenticationSupport` to select the
  /// passkey owner (native ceremony or app-delegated transport), so they are
  /// creation-only as well.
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
    // Dart-enforced on macOS (origin allow-list in BridgeProtocol, capture
    // orchestration in host_webview_media.dart), so the host reports them
    // applied too; the Swift host records them in createView (issue 254).
    'bridgeAllowedOrigins',
    'captureEnabled',
    'limitsNavigationsToAppBoundDomains',
    'isTextInteractionEnabled',
    'isElementFullscreenEnabled',
    'upgradeKnownHostsToHTTPS',
    'shouldPrintBackgrounds',
    'webAuthenticationSupport',
  };

  /// Every setting the macOS host applies, at creation or on a live view.
  static Set<String> get macosAppliedSettings => <String>{
    ...macosCreationSettings,
    ...macosRuntimeSettings,
  };

  /// The catalog settings the Darwin hosts accept but never read (#172).
  ///
  /// A create carrying one of them with a non-default value is refused with
  /// `webview.unsupported` instead of being silently dropped. Each key has a
  /// real capability elsewhere, but no route from a settings payload:
  ///
  /// - `contentBlockers` is served by `addContentBlockerRules`, which must
  ///   run before the first load, while `createView` loads `initialUrl`
  ///   immediately;
  /// - `persistentStoreIdentifier` duplicates the create `profileId`, which
  ///   already selects the `WKWebsiteDataStore`;
  /// - `isFindInteractionEnabled` and `consoleLogEnabled` have no host
  ///   mapping at all (`findInPage` is an operation, not a setting).
  static const Set<String> darwinRefusedSettings = <String>{
    'contentBlockers',
    'persistentStoreIdentifier',
    'isFindInteractionEnabled',
    'consoleLogEnabled',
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

  /// Every setting descriptor, grouped by concern.
  static final List<SettingDescriptor> fields = <SettingDescriptor>[
    ...SettingsCatalogNavigation.descriptors,
    ...SettingsCatalogSecurityAndStorage.descriptors,
    ...SettingsCatalogMediaAndRendering.descriptors,
    ...SettingsCatalogPlatformAndBridge.descriptors,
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
