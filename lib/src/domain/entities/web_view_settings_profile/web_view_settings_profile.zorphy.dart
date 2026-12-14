// dart format width=80
part of 'web_view_settings_profile.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewSettingsProfile
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  WebViewSettingsProfile.fromTrusted({
    this.useShouldOverrideUrlLoading,
    this.useOnLoadResource,
    this.useOnDownloadStart,
    this.userAgent,
    this.applicationNameForUserAgent,
    this.javaScriptEnabled,
    this.javaScriptCanOpenWindowsAutomatically,
    this.mediaPlaybackRequiresUserGesture,
    this.minimumFontSize,
    this.verticalScrollBarEnabled,
    this.horizontalScrollBarEnabled,
    List<String>? resourceCustomSchemes,
    List<String>? contentBlockers,
    this.preferredContentMode,
    this.useShouldInterceptAjaxRequest,
    this.interceptOnlyAsyncAjaxRequests,
    this.useShouldInterceptFetchRequest,
    this.incognito,
    this.persistentStoreIdentifier,
    this.cacheEnabled,
    this.transparentBackground,
    this.disableVerticalScroll,
    this.disableHorizontalScroll,
    this.disableContextMenu,
    this.stylusHandwritingEnabled,
    this.supportZoom,
    this.allowFileAccessFromFileURLs,
    this.allowUniversalAccessFromFileURLs,
    this.builtInZoomControls,
    this.displayZoomControls,
    this.databaseEnabled,
    this.domStorageEnabled,
    this.useWideViewPort,
    this.safeBrowsingEnabled,
    this.mixedContentMode,
    this.allowContentAccess,
    this.allowFileAccess,
    this.blockNetworkImage,
    this.blockNetworkLoads,
    this.cacheMode,
    this.cursiveFontFamily,
    this.defaultFixedFontSize,
    this.defaultFontSize,
    this.defaultTextEncodingName,
    this.disabledActionModeMenuItems,
    this.fantasyFontFamily,
    this.fixedFontFamily,
    this.forceDark,
    this.forceDarkStrategy,
    this.geolocationEnabled,
    this.layoutAlgorithm,
    this.loadWithOverviewMode,
    this.loadsImagesAutomatically,
    this.minimumLogicalFontSize,
    this.needInitialFocus,
    this.offscreenPreRaster,
    this.sansSerifFontFamily,
    this.serifFontFamily,
    this.standardFontFamily,
    this.saveFormData,
    this.thirdPartyCookiesEnabled,
    this.hardwareAcceleration,
    this.initialScale,
    this.supportMultipleWindows,
    this.regexToCancelSubFramesLoading,
    this.regexToCancelOverrideUrlLoading,
    this.useHybridComposition,
    this.useShouldInterceptRequest,
    this.useOnRenderProcessGone,
    this.overScrollMode,
    this.networkAvailable,
    this.scrollBarStyle,
    this.verticalScrollbarPosition,
    this.scrollBarDefaultDelayBeforeFade,
    this.scrollbarFadingEnabled,
    this.scrollBarFadeDuration,
    this.rendererPriorityPolicy,
    this.disableDefaultErrorPage,
    this.verticalScrollbarThumbColor,
    this.verticalScrollbarTrackColor,
    this.horizontalScrollbarThumbColor,
    this.horizontalScrollbarTrackColor,
    this.algorithmicDarkeningAllowed,
    this.paymentRequestEnabled,
    this.webAuthenticationSupport,
    this.enterpriseAuthenticationAppLinkPolicyEnabled,
    this.defaultVideoPoster,
    List<String>? requestedWithHeaderOriginAllowList,
    this.disallowOverScroll,
    this.enableViewportScale,
    this.suppressesIncrementalRendering,
    this.allowsAirPlayForMediaPlayback,
    this.allowsBackForwardNavigationGestures,
    this.allowsLinkPreview,
    this.ignoresViewportScaleLimits,
    this.allowsInlineMediaPlayback,
    this.allowsPictureInPictureMediaPlayback,
    this.isFraudulentWebsiteWarningEnabled,
    this.selectionGranularity,
    List<String>? dataDetectorTypes,
    this.sharedCookiesEnabled,
    this.automaticallyAdjustsScrollIndicatorInsets,
    this.accessibilityIgnoresInvertColors,
    this.decelerationRate,
    this.alwaysBounceVertical,
    this.alwaysBounceHorizontal,
    this.bouncesHorizontally,
    this.bouncesVertically,
    this.scrollsToTop,
    this.isPagingEnabled,
    this.maximumZoomScale,
    this.minimumZoomScale,
    this.contentInsetAdjustmentBehavior,
    this.isDirectionalLockEnabled,
    this.mediaType,
    this.pageZoom,
    this.limitsNavigationsToAppBoundDomains,
    this.useOnNavigationResponse,
    this.applePayAPIEnabled,
    this.allowingReadAccessTo,
    this.disableLongPressContextMenuOnLinks,
    this.disableInputAccessoryView,
    this.underPageBackgroundColor,
    this.isTextInteractionEnabled,
    this.isSiteSpecificQuirksModeEnabled,
    this.upgradeKnownHostsToHTTPS,
    this.isElementFullscreenEnabled,
    this.isFindInteractionEnabled,
    List<double>? minimumViewportInset,
    List<double>? maximumViewportInset,
    this.isInspectable,
    this.shouldPrintBackgrounds,
    this.allowBackgroundAudioPlaying,
    this.webViewAssetLoader,
    this.iframeAllow,
    this.iframeAllowFullscreen,
    List<String>? iframeSandbox,
    this.iframeReferrerPolicy,
    this.iframeName,
    this.iframeCsp,
    this.dismissDialogues,
    this.consoleLogEnabled,
    this.passkeyBridgeEnabled,
    List<String>? insetsForWebContentToIgnore,
    this.useNetworkCapture,
    this.networkCaptureMaxBodySize,
    this.networkCaptureBodies,
    this.networkCaptureBinaryBodies,
    List<String>? networkCaptureUrlPatterns,
    this.networkCaptureUrlPatternType,
    List<String>? networkCaptureResourceTypes,
    List<String>? networkCaptureMimeTypes,
    this.networkCapture,
    this.backgroundColor,
    this.debuggingEnabled,
    this.bridgeEnabled,
    List<String>? bridgeAllowedOrigins,
    this.captureEnabled,
  }) : resourceCustomSchemes = resourceCustomSchemes == null
           ? null
           : List<String>.unmodifiable(resourceCustomSchemes),
       contentBlockers = contentBlockers == null
           ? null
           : List<String>.unmodifiable(contentBlockers),
       requestedWithHeaderOriginAllowList =
           requestedWithHeaderOriginAllowList == null
           ? null
           : List<String>.unmodifiable(requestedWithHeaderOriginAllowList),
       dataDetectorTypes = dataDetectorTypes == null
           ? null
           : List<String>.unmodifiable(dataDetectorTypes),
       minimumViewportInset = minimumViewportInset == null
           ? null
           : List<double>.unmodifiable(minimumViewportInset),
       maximumViewportInset = maximumViewportInset == null
           ? null
           : List<double>.unmodifiable(maximumViewportInset),
       iframeSandbox = iframeSandbox == null
           ? null
           : List<String>.unmodifiable(iframeSandbox),
       insetsForWebContentToIgnore = insetsForWebContentToIgnore == null
           ? null
           : List<String>.unmodifiable(insetsForWebContentToIgnore),
       networkCaptureUrlPatterns = networkCaptureUrlPatterns == null
           ? null
           : List<String>.unmodifiable(networkCaptureUrlPatterns),
       networkCaptureResourceTypes = networkCaptureResourceTypes == null
           ? null
           : List<String>.unmodifiable(networkCaptureResourceTypes),
       networkCaptureMimeTypes = networkCaptureMimeTypes == null
           ? null
           : List<String>.unmodifiable(networkCaptureMimeTypes),
       bridgeAllowedOrigins = bridgeAllowedOrigins == null
           ? null
           : List<String>.unmodifiable(bridgeAllowedOrigins);

  final bool? useShouldOverrideUrlLoading;

  final bool? useOnLoadResource;

  final bool? useOnDownloadStart;

  final String? userAgent;

  final String? applicationNameForUserAgent;

  final bool? javaScriptEnabled;

  final bool? javaScriptCanOpenWindowsAutomatically;

  final bool? mediaPlaybackRequiresUserGesture;

  final int? minimumFontSize;

  final bool? verticalScrollBarEnabled;

  final bool? horizontalScrollBarEnabled;

  final List<String>? resourceCustomSchemes;

  final List<String>? contentBlockers;

  final String? preferredContentMode;

  final bool? useShouldInterceptAjaxRequest;

  final bool? interceptOnlyAsyncAjaxRequests;

  final bool? useShouldInterceptFetchRequest;

  final bool? incognito;

  final String? persistentStoreIdentifier;

  final bool? cacheEnabled;

  final bool? transparentBackground;

  final bool? disableVerticalScroll;

  final bool? disableHorizontalScroll;

  final bool? disableContextMenu;

  final bool? stylusHandwritingEnabled;

  final bool? supportZoom;

  final bool? allowFileAccessFromFileURLs;

  final bool? allowUniversalAccessFromFileURLs;

  final bool? builtInZoomControls;

  final bool? displayZoomControls;

  final bool? databaseEnabled;

  final bool? domStorageEnabled;

  final bool? useWideViewPort;

  final bool? safeBrowsingEnabled;

  final String? mixedContentMode;

  final bool? allowContentAccess;

  final bool? allowFileAccess;

  final bool? blockNetworkImage;

  final bool? blockNetworkLoads;

  final String? cacheMode;

  final String? cursiveFontFamily;

  final int? defaultFixedFontSize;

  final int? defaultFontSize;

  final String? defaultTextEncodingName;

  final String? disabledActionModeMenuItems;

  final String? fantasyFontFamily;

  final String? fixedFontFamily;

  final String? forceDark;

  final String? forceDarkStrategy;

  final bool? geolocationEnabled;

  final String? layoutAlgorithm;

  final bool? loadWithOverviewMode;

  final bool? loadsImagesAutomatically;

  final int? minimumLogicalFontSize;

  final bool? needInitialFocus;

  final bool? offscreenPreRaster;

  final String? sansSerifFontFamily;

  final String? serifFontFamily;

  final String? standardFontFamily;

  final bool? saveFormData;

  final bool? thirdPartyCookiesEnabled;

  final bool? hardwareAcceleration;

  final int? initialScale;

  final bool? supportMultipleWindows;

  final String? regexToCancelSubFramesLoading;

  final String? regexToCancelOverrideUrlLoading;

  final bool? useHybridComposition;

  final bool? useShouldInterceptRequest;

  final bool? useOnRenderProcessGone;

  final String? overScrollMode;

  final bool? networkAvailable;

  final String? scrollBarStyle;

  final String? verticalScrollbarPosition;

  final int? scrollBarDefaultDelayBeforeFade;

  final bool? scrollbarFadingEnabled;

  final int? scrollBarFadeDuration;

  final String? rendererPriorityPolicy;

  final bool? disableDefaultErrorPage;

  final int? verticalScrollbarThumbColor;

  final int? verticalScrollbarTrackColor;

  final int? horizontalScrollbarThumbColor;

  final int? horizontalScrollbarTrackColor;

  final bool? algorithmicDarkeningAllowed;

  final bool? paymentRequestEnabled;

  final String? webAuthenticationSupport;

  final bool? enterpriseAuthenticationAppLinkPolicyEnabled;

  final String? defaultVideoPoster;

  final List<String>? requestedWithHeaderOriginAllowList;

  final bool? disallowOverScroll;

  final bool? enableViewportScale;

  final bool? suppressesIncrementalRendering;

  final bool? allowsAirPlayForMediaPlayback;

  final bool? allowsBackForwardNavigationGestures;

  final bool? allowsLinkPreview;

  final bool? ignoresViewportScaleLimits;

  final bool? allowsInlineMediaPlayback;

  final bool? allowsPictureInPictureMediaPlayback;

  final bool? isFraudulentWebsiteWarningEnabled;

  final String? selectionGranularity;

  final List<String>? dataDetectorTypes;

  final bool? sharedCookiesEnabled;

  final bool? automaticallyAdjustsScrollIndicatorInsets;

  final bool? accessibilityIgnoresInvertColors;

  final String? decelerationRate;

  final bool? alwaysBounceVertical;

  final bool? alwaysBounceHorizontal;

  final bool? bouncesHorizontally;

  final bool? bouncesVertically;

  final bool? scrollsToTop;

  final bool? isPagingEnabled;

  final double? maximumZoomScale;

  final double? minimumZoomScale;

  final String? contentInsetAdjustmentBehavior;

  final bool? isDirectionalLockEnabled;

  final String? mediaType;

  final double? pageZoom;

  final bool? limitsNavigationsToAppBoundDomains;

  final bool? useOnNavigationResponse;

  final bool? applePayAPIEnabled;

  final String? allowingReadAccessTo;

  final bool? disableLongPressContextMenuOnLinks;

  final bool? disableInputAccessoryView;

  final int? underPageBackgroundColor;

  final bool? isTextInteractionEnabled;

  final bool? isSiteSpecificQuirksModeEnabled;

  final bool? upgradeKnownHostsToHTTPS;

  final bool? isElementFullscreenEnabled;

  final bool? isFindInteractionEnabled;

  final List<double>? minimumViewportInset;

  final List<double>? maximumViewportInset;

  final bool? isInspectable;

  final bool? shouldPrintBackgrounds;

  final bool? allowBackgroundAudioPlaying;

  final String? webViewAssetLoader;

  final String? iframeAllow;

  final bool? iframeAllowFullscreen;

  final List<String>? iframeSandbox;

  final String? iframeReferrerPolicy;

  final String? iframeName;

  final String? iframeCsp;

  final bool? dismissDialogues;

  final bool? consoleLogEnabled;

  final bool? passkeyBridgeEnabled;

  final List<String>? insetsForWebContentToIgnore;

  final bool? useNetworkCapture;

  final int? networkCaptureMaxBodySize;

  final bool? networkCaptureBodies;

  final bool? networkCaptureBinaryBodies;

  final List<String>? networkCaptureUrlPatterns;

  final String? networkCaptureUrlPatternType;

  final List<String>? networkCaptureResourceTypes;

  final List<String>? networkCaptureMimeTypes;

  final String? networkCapture;

  final int? backgroundColor;

  final bool? debuggingEnabled;

  final bool? bridgeEnabled;

  final List<String>? bridgeAllowedOrigins;

  final bool? captureEnabled;

  static const WebViewSettingsProfileLenses lenses =
      WebViewSettingsProfileLenses();

  static const String useShouldOverrideUrlLoadingPointer =
      '/useShouldOverrideUrlLoading';

  static const String useOnLoadResourcePointer = '/useOnLoadResource';

  static const String useOnDownloadStartPointer = '/useOnDownloadStart';

  static const String userAgentPointer = '/userAgent';

  static const String applicationNameForUserAgentPointer =
      '/applicationNameForUserAgent';

  static const String javaScriptEnabledPointer = '/javaScriptEnabled';

  static const String javaScriptCanOpenWindowsAutomaticallyPointer =
      '/javaScriptCanOpenWindowsAutomatically';

  static const String mediaPlaybackRequiresUserGesturePointer =
      '/mediaPlaybackRequiresUserGesture';

  static const String minimumFontSizePointer = '/minimumFontSize';

  static const String verticalScrollBarEnabledPointer =
      '/verticalScrollBarEnabled';

  static const String horizontalScrollBarEnabledPointer =
      '/horizontalScrollBarEnabled';

  static const String resourceCustomSchemesPointer = '/resourceCustomSchemes';

  static const String contentBlockersPointer = '/contentBlockers';

  static const String preferredContentModePointer = '/preferredContentMode';

  static const String useShouldInterceptAjaxRequestPointer =
      '/useShouldInterceptAjaxRequest';

  static const String interceptOnlyAsyncAjaxRequestsPointer =
      '/interceptOnlyAsyncAjaxRequests';

  static const String useShouldInterceptFetchRequestPointer =
      '/useShouldInterceptFetchRequest';

  static const String incognitoPointer = '/incognito';

  static const String persistentStoreIdentifierPointer =
      '/persistentStoreIdentifier';

  static const String cacheEnabledPointer = '/cacheEnabled';

  static const String transparentBackgroundPointer = '/transparentBackground';

  static const String disableVerticalScrollPointer = '/disableVerticalScroll';

  static const String disableHorizontalScrollPointer =
      '/disableHorizontalScroll';

  static const String disableContextMenuPointer = '/disableContextMenu';

  static const String stylusHandwritingEnabledPointer =
      '/stylusHandwritingEnabled';

  static const String supportZoomPointer = '/supportZoom';

  static const String allowFileAccessFromFileURLsPointer =
      '/allowFileAccessFromFileURLs';

  static const String allowUniversalAccessFromFileURLsPointer =
      '/allowUniversalAccessFromFileURLs';

  static const String builtInZoomControlsPointer = '/builtInZoomControls';

  static const String displayZoomControlsPointer = '/displayZoomControls';

  static const String databaseEnabledPointer = '/databaseEnabled';

  static const String domStorageEnabledPointer = '/domStorageEnabled';

  static const String useWideViewPortPointer = '/useWideViewPort';

  static const String safeBrowsingEnabledPointer = '/safeBrowsingEnabled';

  static const String mixedContentModePointer = '/mixedContentMode';

  static const String allowContentAccessPointer = '/allowContentAccess';

  static const String allowFileAccessPointer = '/allowFileAccess';

  static const String blockNetworkImagePointer = '/blockNetworkImage';

  static const String blockNetworkLoadsPointer = '/blockNetworkLoads';

  static const String cacheModePointer = '/cacheMode';

  static const String cursiveFontFamilyPointer = '/cursiveFontFamily';

  static const String defaultFixedFontSizePointer = '/defaultFixedFontSize';

  static const String defaultFontSizePointer = '/defaultFontSize';

  static const String defaultTextEncodingNamePointer =
      '/defaultTextEncodingName';

  static const String disabledActionModeMenuItemsPointer =
      '/disabledActionModeMenuItems';

  static const String fantasyFontFamilyPointer = '/fantasyFontFamily';

  static const String fixedFontFamilyPointer = '/fixedFontFamily';

  static const String forceDarkPointer = '/forceDark';

  static const String forceDarkStrategyPointer = '/forceDarkStrategy';

  static const String geolocationEnabledPointer = '/geolocationEnabled';

  static const String layoutAlgorithmPointer = '/layoutAlgorithm';

  static const String loadWithOverviewModePointer = '/loadWithOverviewMode';

  static const String loadsImagesAutomaticallyPointer =
      '/loadsImagesAutomatically';

  static const String minimumLogicalFontSizePointer = '/minimumLogicalFontSize';

  static const String needInitialFocusPointer = '/needInitialFocus';

  static const String offscreenPreRasterPointer = '/offscreenPreRaster';

  static const String sansSerifFontFamilyPointer = '/sansSerifFontFamily';

  static const String serifFontFamilyPointer = '/serifFontFamily';

  static const String standardFontFamilyPointer = '/standardFontFamily';

  static const String saveFormDataPointer = '/saveFormData';

  static const String thirdPartyCookiesEnabledPointer =
      '/thirdPartyCookiesEnabled';

  static const String hardwareAccelerationPointer = '/hardwareAcceleration';

  static const String initialScalePointer = '/initialScale';

  static const String supportMultipleWindowsPointer = '/supportMultipleWindows';

  static const String regexToCancelSubFramesLoadingPointer =
      '/regexToCancelSubFramesLoading';

  static const String regexToCancelOverrideUrlLoadingPointer =
      '/regexToCancelOverrideUrlLoading';

  static const String useHybridCompositionPointer = '/useHybridComposition';

  static const String useShouldInterceptRequestPointer =
      '/useShouldInterceptRequest';

  static const String useOnRenderProcessGonePointer = '/useOnRenderProcessGone';

  static const String overScrollModePointer = '/overScrollMode';

  static const String networkAvailablePointer = '/networkAvailable';

  static const String scrollBarStylePointer = '/scrollBarStyle';

  static const String verticalScrollbarPositionPointer =
      '/verticalScrollbarPosition';

  static const String scrollBarDefaultDelayBeforeFadePointer =
      '/scrollBarDefaultDelayBeforeFade';

  static const String scrollbarFadingEnabledPointer = '/scrollbarFadingEnabled';

  static const String scrollBarFadeDurationPointer = '/scrollBarFadeDuration';

  static const String rendererPriorityPolicyPointer = '/rendererPriorityPolicy';

  static const String disableDefaultErrorPagePointer =
      '/disableDefaultErrorPage';

  static const String verticalScrollbarThumbColorPointer =
      '/verticalScrollbarThumbColor';

  static const String verticalScrollbarTrackColorPointer =
      '/verticalScrollbarTrackColor';

  static const String horizontalScrollbarThumbColorPointer =
      '/horizontalScrollbarThumbColor';

  static const String horizontalScrollbarTrackColorPointer =
      '/horizontalScrollbarTrackColor';

  static const String algorithmicDarkeningAllowedPointer =
      '/algorithmicDarkeningAllowed';

  static const String paymentRequestEnabledPointer = '/paymentRequestEnabled';

  static const String webAuthenticationSupportPointer =
      '/webAuthenticationSupport';

  static const String enterpriseAuthenticationAppLinkPolicyEnabledPointer =
      '/enterpriseAuthenticationAppLinkPolicyEnabled';

  static const String defaultVideoPosterPointer = '/defaultVideoPoster';

  static const String requestedWithHeaderOriginAllowListPointer =
      '/requestedWithHeaderOriginAllowList';

  static const String disallowOverScrollPointer = '/disallowOverScroll';

  static const String enableViewportScalePointer = '/enableViewportScale';

  static const String suppressesIncrementalRenderingPointer =
      '/suppressesIncrementalRendering';

  static const String allowsAirPlayForMediaPlaybackPointer =
      '/allowsAirPlayForMediaPlayback';

  static const String allowsBackForwardNavigationGesturesPointer =
      '/allowsBackForwardNavigationGestures';

  static const String allowsLinkPreviewPointer = '/allowsLinkPreview';

  static const String ignoresViewportScaleLimitsPointer =
      '/ignoresViewportScaleLimits';

  static const String allowsInlineMediaPlaybackPointer =
      '/allowsInlineMediaPlayback';

  static const String allowsPictureInPictureMediaPlaybackPointer =
      '/allowsPictureInPictureMediaPlayback';

  static const String isFraudulentWebsiteWarningEnabledPointer =
      '/isFraudulentWebsiteWarningEnabled';

  static const String selectionGranularityPointer = '/selectionGranularity';

  static const String dataDetectorTypesPointer = '/dataDetectorTypes';

  static const String sharedCookiesEnabledPointer = '/sharedCookiesEnabled';

  static const String automaticallyAdjustsScrollIndicatorInsetsPointer =
      '/automaticallyAdjustsScrollIndicatorInsets';

  static const String accessibilityIgnoresInvertColorsPointer =
      '/accessibilityIgnoresInvertColors';

  static const String decelerationRatePointer = '/decelerationRate';

  static const String alwaysBounceVerticalPointer = '/alwaysBounceVertical';

  static const String alwaysBounceHorizontalPointer = '/alwaysBounceHorizontal';

  static const String bouncesHorizontallyPointer = '/bouncesHorizontally';

  static const String bouncesVerticallyPointer = '/bouncesVertically';

  static const String scrollsToTopPointer = '/scrollsToTop';

  static const String isPagingEnabledPointer = '/isPagingEnabled';

  static const String maximumZoomScalePointer = '/maximumZoomScale';

  static const String minimumZoomScalePointer = '/minimumZoomScale';

  static const String contentInsetAdjustmentBehaviorPointer =
      '/contentInsetAdjustmentBehavior';

  static const String isDirectionalLockEnabledPointer =
      '/isDirectionalLockEnabled';

  static const String mediaTypePointer = '/mediaType';

  static const String pageZoomPointer = '/pageZoom';

  static const String limitsNavigationsToAppBoundDomainsPointer =
      '/limitsNavigationsToAppBoundDomains';

  static const String useOnNavigationResponsePointer =
      '/useOnNavigationResponse';

  static const String applePayAPIEnabledPointer = '/applePayAPIEnabled';

  static const String allowingReadAccessToPointer = '/allowingReadAccessTo';

  static const String disableLongPressContextMenuOnLinksPointer =
      '/disableLongPressContextMenuOnLinks';

  static const String disableInputAccessoryViewPointer =
      '/disableInputAccessoryView';

  static const String underPageBackgroundColorPointer =
      '/underPageBackgroundColor';

  static const String isTextInteractionEnabledPointer =
      '/isTextInteractionEnabled';

  static const String isSiteSpecificQuirksModeEnabledPointer =
      '/isSiteSpecificQuirksModeEnabled';

  static const String upgradeKnownHostsToHTTPSPointer =
      '/upgradeKnownHostsToHTTPS';

  static const String isElementFullscreenEnabledPointer =
      '/isElementFullscreenEnabled';

  static const String isFindInteractionEnabledPointer =
      '/isFindInteractionEnabled';

  static const String minimumViewportInsetPointer = '/minimumViewportInset';

  static const String maximumViewportInsetPointer = '/maximumViewportInset';

  static const String isInspectablePointer = '/isInspectable';

  static const String shouldPrintBackgroundsPointer = '/shouldPrintBackgrounds';

  static const String allowBackgroundAudioPlayingPointer =
      '/allowBackgroundAudioPlaying';

  static const String webViewAssetLoaderPointer = '/webViewAssetLoader';

  static const String iframeAllowPointer = '/iframeAllow';

  static const String iframeAllowFullscreenPointer = '/iframeAllowFullscreen';

  static const String iframeSandboxPointer = '/iframeSandbox';

  static const String iframeReferrerPolicyPointer = '/iframeReferrerPolicy';

  static const String iframeNamePointer = '/iframeName';

  static const String iframeCspPointer = '/iframeCsp';

  static const String dismissDialoguesPointer = '/dismissDialogues';

  static const String consoleLogEnabledPointer = '/consoleLogEnabled';

  static const String passkeyBridgeEnabledPointer = '/passkeyBridgeEnabled';

  static const String insetsForWebContentToIgnorePointer =
      '/insetsForWebContentToIgnore';

  static const String useNetworkCapturePointer = '/useNetworkCapture';

  static const String networkCaptureMaxBodySizePointer =
      '/networkCaptureMaxBodySize';

  static const String networkCaptureBodiesPointer = '/networkCaptureBodies';

  static const String networkCaptureBinaryBodiesPointer =
      '/networkCaptureBinaryBodies';

  static const String networkCaptureUrlPatternsPointer =
      '/networkCaptureUrlPatterns';

  static const String networkCaptureUrlPatternTypePointer =
      '/networkCaptureUrlPatternType';

  static const String networkCaptureResourceTypesPointer =
      '/networkCaptureResourceTypes';

  static const String networkCaptureMimeTypesPointer =
      '/networkCaptureMimeTypes';

  static const String networkCapturePointer = '/networkCapture';

  static const String backgroundColorPointer = '/backgroundColor';

  static const String debuggingEnabledPointer = '/debuggingEnabled';

  static const String bridgeEnabledPointer = '/bridgeEnabled';

  static const String bridgeAllowedOriginsPointer = '/bridgeAllowedOrigins';

  static const String captureEnabledPointer = '/captureEnabled';

  WebViewSettingsProfileCopyWith get copyWith =>
      _WebViewSettingsProfileCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewSettingsProfile &&
        this.useShouldOverrideUrlLoading == other.useShouldOverrideUrlLoading &&
        this.useOnLoadResource == other.useOnLoadResource &&
        this.useOnDownloadStart == other.useOnDownloadStart &&
        this.userAgent == other.userAgent &&
        this.applicationNameForUserAgent == other.applicationNameForUserAgent &&
        this.javaScriptEnabled == other.javaScriptEnabled &&
        this.javaScriptCanOpenWindowsAutomatically ==
            other.javaScriptCanOpenWindowsAutomatically &&
        this.mediaPlaybackRequiresUserGesture ==
            other.mediaPlaybackRequiresUserGesture &&
        this.minimumFontSize == other.minimumFontSize &&
        this.verticalScrollBarEnabled == other.verticalScrollBarEnabled &&
        this.horizontalScrollBarEnabled == other.horizontalScrollBarEnabled &&
        ZorphyCollections.equals(
          this.resourceCustomSchemes,
          other.resourceCustomSchemes,
        ) &&
        ZorphyCollections.equals(this.contentBlockers, other.contentBlockers) &&
        this.preferredContentMode == other.preferredContentMode &&
        this.useShouldInterceptAjaxRequest ==
            other.useShouldInterceptAjaxRequest &&
        this.interceptOnlyAsyncAjaxRequests ==
            other.interceptOnlyAsyncAjaxRequests &&
        this.useShouldInterceptFetchRequest ==
            other.useShouldInterceptFetchRequest &&
        this.incognito == other.incognito &&
        this.persistentStoreIdentifier == other.persistentStoreIdentifier &&
        this.cacheEnabled == other.cacheEnabled &&
        this.transparentBackground == other.transparentBackground &&
        this.disableVerticalScroll == other.disableVerticalScroll &&
        this.disableHorizontalScroll == other.disableHorizontalScroll &&
        this.disableContextMenu == other.disableContextMenu &&
        this.stylusHandwritingEnabled == other.stylusHandwritingEnabled &&
        this.supportZoom == other.supportZoom &&
        this.allowFileAccessFromFileURLs == other.allowFileAccessFromFileURLs &&
        this.allowUniversalAccessFromFileURLs ==
            other.allowUniversalAccessFromFileURLs &&
        this.builtInZoomControls == other.builtInZoomControls &&
        this.displayZoomControls == other.displayZoomControls &&
        this.databaseEnabled == other.databaseEnabled &&
        this.domStorageEnabled == other.domStorageEnabled &&
        this.useWideViewPort == other.useWideViewPort &&
        this.safeBrowsingEnabled == other.safeBrowsingEnabled &&
        this.mixedContentMode == other.mixedContentMode &&
        this.allowContentAccess == other.allowContentAccess &&
        this.allowFileAccess == other.allowFileAccess &&
        this.blockNetworkImage == other.blockNetworkImage &&
        this.blockNetworkLoads == other.blockNetworkLoads &&
        this.cacheMode == other.cacheMode &&
        this.cursiveFontFamily == other.cursiveFontFamily &&
        this.defaultFixedFontSize == other.defaultFixedFontSize &&
        this.defaultFontSize == other.defaultFontSize &&
        this.defaultTextEncodingName == other.defaultTextEncodingName &&
        this.disabledActionModeMenuItems == other.disabledActionModeMenuItems &&
        this.fantasyFontFamily == other.fantasyFontFamily &&
        this.fixedFontFamily == other.fixedFontFamily &&
        this.forceDark == other.forceDark &&
        this.forceDarkStrategy == other.forceDarkStrategy &&
        this.geolocationEnabled == other.geolocationEnabled &&
        this.layoutAlgorithm == other.layoutAlgorithm &&
        this.loadWithOverviewMode == other.loadWithOverviewMode &&
        this.loadsImagesAutomatically == other.loadsImagesAutomatically &&
        this.minimumLogicalFontSize == other.minimumLogicalFontSize &&
        this.needInitialFocus == other.needInitialFocus &&
        this.offscreenPreRaster == other.offscreenPreRaster &&
        this.sansSerifFontFamily == other.sansSerifFontFamily &&
        this.serifFontFamily == other.serifFontFamily &&
        this.standardFontFamily == other.standardFontFamily &&
        this.saveFormData == other.saveFormData &&
        this.thirdPartyCookiesEnabled == other.thirdPartyCookiesEnabled &&
        this.hardwareAcceleration == other.hardwareAcceleration &&
        this.initialScale == other.initialScale &&
        this.supportMultipleWindows == other.supportMultipleWindows &&
        this.regexToCancelSubFramesLoading ==
            other.regexToCancelSubFramesLoading &&
        this.regexToCancelOverrideUrlLoading ==
            other.regexToCancelOverrideUrlLoading &&
        this.useHybridComposition == other.useHybridComposition &&
        this.useShouldInterceptRequest == other.useShouldInterceptRequest &&
        this.useOnRenderProcessGone == other.useOnRenderProcessGone &&
        this.overScrollMode == other.overScrollMode &&
        this.networkAvailable == other.networkAvailable &&
        this.scrollBarStyle == other.scrollBarStyle &&
        this.verticalScrollbarPosition == other.verticalScrollbarPosition &&
        this.scrollBarDefaultDelayBeforeFade ==
            other.scrollBarDefaultDelayBeforeFade &&
        this.scrollbarFadingEnabled == other.scrollbarFadingEnabled &&
        this.scrollBarFadeDuration == other.scrollBarFadeDuration &&
        this.rendererPriorityPolicy == other.rendererPriorityPolicy &&
        this.disableDefaultErrorPage == other.disableDefaultErrorPage &&
        this.verticalScrollbarThumbColor == other.verticalScrollbarThumbColor &&
        this.verticalScrollbarTrackColor == other.verticalScrollbarTrackColor &&
        this.horizontalScrollbarThumbColor ==
            other.horizontalScrollbarThumbColor &&
        this.horizontalScrollbarTrackColor ==
            other.horizontalScrollbarTrackColor &&
        this.algorithmicDarkeningAllowed == other.algorithmicDarkeningAllowed &&
        this.paymentRequestEnabled == other.paymentRequestEnabled &&
        this.webAuthenticationSupport == other.webAuthenticationSupport &&
        this.enterpriseAuthenticationAppLinkPolicyEnabled ==
            other.enterpriseAuthenticationAppLinkPolicyEnabled &&
        this.defaultVideoPoster == other.defaultVideoPoster &&
        ZorphyCollections.equals(
          this.requestedWithHeaderOriginAllowList,
          other.requestedWithHeaderOriginAllowList,
        ) &&
        this.disallowOverScroll == other.disallowOverScroll &&
        this.enableViewportScale == other.enableViewportScale &&
        this.suppressesIncrementalRendering ==
            other.suppressesIncrementalRendering &&
        this.allowsAirPlayForMediaPlayback ==
            other.allowsAirPlayForMediaPlayback &&
        this.allowsBackForwardNavigationGestures ==
            other.allowsBackForwardNavigationGestures &&
        this.allowsLinkPreview == other.allowsLinkPreview &&
        this.ignoresViewportScaleLimits == other.ignoresViewportScaleLimits &&
        this.allowsInlineMediaPlayback == other.allowsInlineMediaPlayback &&
        this.allowsPictureInPictureMediaPlayback ==
            other.allowsPictureInPictureMediaPlayback &&
        this.isFraudulentWebsiteWarningEnabled ==
            other.isFraudulentWebsiteWarningEnabled &&
        this.selectionGranularity == other.selectionGranularity &&
        ZorphyCollections.equals(
          this.dataDetectorTypes,
          other.dataDetectorTypes,
        ) &&
        this.sharedCookiesEnabled == other.sharedCookiesEnabled &&
        this.automaticallyAdjustsScrollIndicatorInsets ==
            other.automaticallyAdjustsScrollIndicatorInsets &&
        this.accessibilityIgnoresInvertColors ==
            other.accessibilityIgnoresInvertColors &&
        this.decelerationRate == other.decelerationRate &&
        this.alwaysBounceVertical == other.alwaysBounceVertical &&
        this.alwaysBounceHorizontal == other.alwaysBounceHorizontal &&
        this.bouncesHorizontally == other.bouncesHorizontally &&
        this.bouncesVertically == other.bouncesVertically &&
        this.scrollsToTop == other.scrollsToTop &&
        this.isPagingEnabled == other.isPagingEnabled &&
        this.maximumZoomScale == other.maximumZoomScale &&
        this.minimumZoomScale == other.minimumZoomScale &&
        this.contentInsetAdjustmentBehavior ==
            other.contentInsetAdjustmentBehavior &&
        this.isDirectionalLockEnabled == other.isDirectionalLockEnabled &&
        this.mediaType == other.mediaType &&
        this.pageZoom == other.pageZoom &&
        this.limitsNavigationsToAppBoundDomains ==
            other.limitsNavigationsToAppBoundDomains &&
        this.useOnNavigationResponse == other.useOnNavigationResponse &&
        this.applePayAPIEnabled == other.applePayAPIEnabled &&
        this.allowingReadAccessTo == other.allowingReadAccessTo &&
        this.disableLongPressContextMenuOnLinks ==
            other.disableLongPressContextMenuOnLinks &&
        this.disableInputAccessoryView == other.disableInputAccessoryView &&
        this.underPageBackgroundColor == other.underPageBackgroundColor &&
        this.isTextInteractionEnabled == other.isTextInteractionEnabled &&
        this.isSiteSpecificQuirksModeEnabled ==
            other.isSiteSpecificQuirksModeEnabled &&
        this.upgradeKnownHostsToHTTPS == other.upgradeKnownHostsToHTTPS &&
        this.isElementFullscreenEnabled == other.isElementFullscreenEnabled &&
        this.isFindInteractionEnabled == other.isFindInteractionEnabled &&
        ZorphyCollections.equals(
          this.minimumViewportInset,
          other.minimumViewportInset,
        ) &&
        ZorphyCollections.equals(
          this.maximumViewportInset,
          other.maximumViewportInset,
        ) &&
        this.isInspectable == other.isInspectable &&
        this.shouldPrintBackgrounds == other.shouldPrintBackgrounds &&
        this.allowBackgroundAudioPlaying == other.allowBackgroundAudioPlaying &&
        this.webViewAssetLoader == other.webViewAssetLoader &&
        this.iframeAllow == other.iframeAllow &&
        this.iframeAllowFullscreen == other.iframeAllowFullscreen &&
        ZorphyCollections.equals(this.iframeSandbox, other.iframeSandbox) &&
        this.iframeReferrerPolicy == other.iframeReferrerPolicy &&
        this.iframeName == other.iframeName &&
        this.iframeCsp == other.iframeCsp &&
        this.dismissDialogues == other.dismissDialogues &&
        this.consoleLogEnabled == other.consoleLogEnabled &&
        this.passkeyBridgeEnabled == other.passkeyBridgeEnabled &&
        ZorphyCollections.equals(
          this.insetsForWebContentToIgnore,
          other.insetsForWebContentToIgnore,
        ) &&
        this.useNetworkCapture == other.useNetworkCapture &&
        this.networkCaptureMaxBodySize == other.networkCaptureMaxBodySize &&
        this.networkCaptureBodies == other.networkCaptureBodies &&
        this.networkCaptureBinaryBodies == other.networkCaptureBinaryBodies &&
        ZorphyCollections.equals(
          this.networkCaptureUrlPatterns,
          other.networkCaptureUrlPatterns,
        ) &&
        this.networkCaptureUrlPatternType ==
            other.networkCaptureUrlPatternType &&
        ZorphyCollections.equals(
          this.networkCaptureResourceTypes,
          other.networkCaptureResourceTypes,
        ) &&
        ZorphyCollections.equals(
          this.networkCaptureMimeTypes,
          other.networkCaptureMimeTypes,
        ) &&
        this.networkCapture == other.networkCapture &&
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
    useShouldOverrideUrlLoading,
    useOnLoadResource,
    useOnDownloadStart,
    userAgent,
    applicationNameForUserAgent,
    javaScriptEnabled,
    javaScriptCanOpenWindowsAutomatically,
    mediaPlaybackRequiresUserGesture,
    minimumFontSize,
    verticalScrollBarEnabled,
    horizontalScrollBarEnabled,
    ZorphyCollections.hash(resourceCustomSchemes),
    ZorphyCollections.hash(contentBlockers),
    preferredContentMode,
    useShouldInterceptAjaxRequest,
    interceptOnlyAsyncAjaxRequests,
    useShouldInterceptFetchRequest,
    incognito,
    persistentStoreIdentifier,
    cacheEnabled,
    transparentBackground,
    disableVerticalScroll,
    disableHorizontalScroll,
    disableContextMenu,
    stylusHandwritingEnabled,
    supportZoom,
    allowFileAccessFromFileURLs,
    allowUniversalAccessFromFileURLs,
    builtInZoomControls,
    displayZoomControls,
    databaseEnabled,
    domStorageEnabled,
    useWideViewPort,
    safeBrowsingEnabled,
    mixedContentMode,
    allowContentAccess,
    allowFileAccess,
    blockNetworkImage,
    blockNetworkLoads,
    cacheMode,
    cursiveFontFamily,
    defaultFixedFontSize,
    defaultFontSize,
    defaultTextEncodingName,
    disabledActionModeMenuItems,
    fantasyFontFamily,
    fixedFontFamily,
    forceDark,
    forceDarkStrategy,
    geolocationEnabled,
    layoutAlgorithm,
    loadWithOverviewMode,
    loadsImagesAutomatically,
    minimumLogicalFontSize,
    needInitialFocus,
    offscreenPreRaster,
    sansSerifFontFamily,
    serifFontFamily,
    standardFontFamily,
    saveFormData,
    thirdPartyCookiesEnabled,
    hardwareAcceleration,
    initialScale,
    supportMultipleWindows,
    regexToCancelSubFramesLoading,
    regexToCancelOverrideUrlLoading,
    useHybridComposition,
    useShouldInterceptRequest,
    useOnRenderProcessGone,
    overScrollMode,
    networkAvailable,
    scrollBarStyle,
    verticalScrollbarPosition,
    scrollBarDefaultDelayBeforeFade,
    scrollbarFadingEnabled,
    scrollBarFadeDuration,
    rendererPriorityPolicy,
    disableDefaultErrorPage,
    verticalScrollbarThumbColor,
    verticalScrollbarTrackColor,
    horizontalScrollbarThumbColor,
    horizontalScrollbarTrackColor,
    algorithmicDarkeningAllowed,
    paymentRequestEnabled,
    webAuthenticationSupport,
    enterpriseAuthenticationAppLinkPolicyEnabled,
    defaultVideoPoster,
    ZorphyCollections.hash(requestedWithHeaderOriginAllowList),
    disallowOverScroll,
    enableViewportScale,
    suppressesIncrementalRendering,
    allowsAirPlayForMediaPlayback,
    allowsBackForwardNavigationGestures,
    allowsLinkPreview,
    ignoresViewportScaleLimits,
    allowsInlineMediaPlayback,
    allowsPictureInPictureMediaPlayback,
    isFraudulentWebsiteWarningEnabled,
    selectionGranularity,
    ZorphyCollections.hash(dataDetectorTypes),
    sharedCookiesEnabled,
    automaticallyAdjustsScrollIndicatorInsets,
    accessibilityIgnoresInvertColors,
    decelerationRate,
    alwaysBounceVertical,
    alwaysBounceHorizontal,
    bouncesHorizontally,
    bouncesVertically,
    scrollsToTop,
    isPagingEnabled,
    maximumZoomScale,
    minimumZoomScale,
    contentInsetAdjustmentBehavior,
    isDirectionalLockEnabled,
    mediaType,
    pageZoom,
    limitsNavigationsToAppBoundDomains,
    useOnNavigationResponse,
    applePayAPIEnabled,
    allowingReadAccessTo,
    disableLongPressContextMenuOnLinks,
    disableInputAccessoryView,
    underPageBackgroundColor,
    isTextInteractionEnabled,
    isSiteSpecificQuirksModeEnabled,
    upgradeKnownHostsToHTTPS,
    isElementFullscreenEnabled,
    isFindInteractionEnabled,
    ZorphyCollections.hash(minimumViewportInset),
    ZorphyCollections.hash(maximumViewportInset),
    isInspectable,
    shouldPrintBackgrounds,
    allowBackgroundAudioPlaying,
    webViewAssetLoader,
    iframeAllow,
    iframeAllowFullscreen,
    ZorphyCollections.hash(iframeSandbox),
    iframeReferrerPolicy,
    iframeName,
    iframeCsp,
    dismissDialogues,
    consoleLogEnabled,
    passkeyBridgeEnabled,
    ZorphyCollections.hash(insetsForWebContentToIgnore),
    useNetworkCapture,
    networkCaptureMaxBodySize,
    networkCaptureBodies,
    networkCaptureBinaryBodies,
    ZorphyCollections.hash(networkCaptureUrlPatterns),
    networkCaptureUrlPatternType,
    ZorphyCollections.hash(networkCaptureResourceTypes),
    ZorphyCollections.hash(networkCaptureMimeTypes),
    networkCapture,
    backgroundColor,
    debuggingEnabled,
    bridgeEnabled,
    ZorphyCollections.hash(bridgeAllowedOrigins),
    captureEnabled,
  ]);

  @override
  String toString() =>
      'WebViewSettingsProfile(useShouldOverrideUrlLoading: ${useShouldOverrideUrlLoading}, useOnLoadResource: ${useOnLoadResource}, useOnDownloadStart: ${useOnDownloadStart}, userAgent: ${userAgent}, applicationNameForUserAgent: ${applicationNameForUserAgent}, javaScriptEnabled: ${javaScriptEnabled}, javaScriptCanOpenWindowsAutomatically: ${javaScriptCanOpenWindowsAutomatically}, mediaPlaybackRequiresUserGesture: ${mediaPlaybackRequiresUserGesture}, minimumFontSize: ${minimumFontSize}, verticalScrollBarEnabled: ${verticalScrollBarEnabled}, horizontalScrollBarEnabled: ${horizontalScrollBarEnabled}, resourceCustomSchemes: ${resourceCustomSchemes}, contentBlockers: ${contentBlockers}, preferredContentMode: ${preferredContentMode}, useShouldInterceptAjaxRequest: ${useShouldInterceptAjaxRequest}, interceptOnlyAsyncAjaxRequests: ${interceptOnlyAsyncAjaxRequests}, useShouldInterceptFetchRequest: ${useShouldInterceptFetchRequest}, incognito: ${incognito}, persistentStoreIdentifier: ${persistentStoreIdentifier}, cacheEnabled: ${cacheEnabled}, transparentBackground: ${transparentBackground}, disableVerticalScroll: ${disableVerticalScroll}, disableHorizontalScroll: ${disableHorizontalScroll}, disableContextMenu: ${disableContextMenu}, stylusHandwritingEnabled: ${stylusHandwritingEnabled}, supportZoom: ${supportZoom}, allowFileAccessFromFileURLs: ${allowFileAccessFromFileURLs}, allowUniversalAccessFromFileURLs: ${allowUniversalAccessFromFileURLs}, builtInZoomControls: ${builtInZoomControls}, displayZoomControls: ${displayZoomControls}, databaseEnabled: ${databaseEnabled}, domStorageEnabled: ${domStorageEnabled}, useWideViewPort: ${useWideViewPort}, safeBrowsingEnabled: ${safeBrowsingEnabled}, mixedContentMode: ${mixedContentMode}, allowContentAccess: ${allowContentAccess}, allowFileAccess: ${allowFileAccess}, blockNetworkImage: ${blockNetworkImage}, blockNetworkLoads: ${blockNetworkLoads}, cacheMode: ${cacheMode}, cursiveFontFamily: ${cursiveFontFamily}, defaultFixedFontSize: ${defaultFixedFontSize}, defaultFontSize: ${defaultFontSize}, defaultTextEncodingName: ${defaultTextEncodingName}, disabledActionModeMenuItems: ${disabledActionModeMenuItems}, fantasyFontFamily: ${fantasyFontFamily}, fixedFontFamily: ${fixedFontFamily}, forceDark: ${forceDark}, forceDarkStrategy: ${forceDarkStrategy}, geolocationEnabled: ${geolocationEnabled}, layoutAlgorithm: ${layoutAlgorithm}, loadWithOverviewMode: ${loadWithOverviewMode}, loadsImagesAutomatically: ${loadsImagesAutomatically}, minimumLogicalFontSize: ${minimumLogicalFontSize}, needInitialFocus: ${needInitialFocus}, offscreenPreRaster: ${offscreenPreRaster}, sansSerifFontFamily: ${sansSerifFontFamily}, serifFontFamily: ${serifFontFamily}, standardFontFamily: ${standardFontFamily}, saveFormData: ${saveFormData}, thirdPartyCookiesEnabled: ${thirdPartyCookiesEnabled}, hardwareAcceleration: ${hardwareAcceleration}, initialScale: ${initialScale}, supportMultipleWindows: ${supportMultipleWindows}, regexToCancelSubFramesLoading: ${regexToCancelSubFramesLoading}, regexToCancelOverrideUrlLoading: ${regexToCancelOverrideUrlLoading}, useHybridComposition: ${useHybridComposition}, useShouldInterceptRequest: ${useShouldInterceptRequest}, useOnRenderProcessGone: ${useOnRenderProcessGone}, overScrollMode: ${overScrollMode}, networkAvailable: ${networkAvailable}, scrollBarStyle: ${scrollBarStyle}, verticalScrollbarPosition: ${verticalScrollbarPosition}, scrollBarDefaultDelayBeforeFade: ${scrollBarDefaultDelayBeforeFade}, scrollbarFadingEnabled: ${scrollbarFadingEnabled}, scrollBarFadeDuration: ${scrollBarFadeDuration}, rendererPriorityPolicy: ${rendererPriorityPolicy}, disableDefaultErrorPage: ${disableDefaultErrorPage}, verticalScrollbarThumbColor: ${verticalScrollbarThumbColor}, verticalScrollbarTrackColor: ${verticalScrollbarTrackColor}, horizontalScrollbarThumbColor: ${horizontalScrollbarThumbColor}, horizontalScrollbarTrackColor: ${horizontalScrollbarTrackColor}, algorithmicDarkeningAllowed: ${algorithmicDarkeningAllowed}, paymentRequestEnabled: ${paymentRequestEnabled}, webAuthenticationSupport: ${webAuthenticationSupport}, enterpriseAuthenticationAppLinkPolicyEnabled: ${enterpriseAuthenticationAppLinkPolicyEnabled}, defaultVideoPoster: ${defaultVideoPoster}, requestedWithHeaderOriginAllowList: ${requestedWithHeaderOriginAllowList}, disallowOverScroll: ${disallowOverScroll}, enableViewportScale: ${enableViewportScale}, suppressesIncrementalRendering: ${suppressesIncrementalRendering}, allowsAirPlayForMediaPlayback: ${allowsAirPlayForMediaPlayback}, allowsBackForwardNavigationGestures: ${allowsBackForwardNavigationGestures}, allowsLinkPreview: ${allowsLinkPreview}, ignoresViewportScaleLimits: ${ignoresViewportScaleLimits}, allowsInlineMediaPlayback: ${allowsInlineMediaPlayback}, allowsPictureInPictureMediaPlayback: ${allowsPictureInPictureMediaPlayback}, isFraudulentWebsiteWarningEnabled: ${isFraudulentWebsiteWarningEnabled}, selectionGranularity: ${selectionGranularity}, dataDetectorTypes: ${dataDetectorTypes}, sharedCookiesEnabled: ${sharedCookiesEnabled}, automaticallyAdjustsScrollIndicatorInsets: ${automaticallyAdjustsScrollIndicatorInsets}, accessibilityIgnoresInvertColors: ${accessibilityIgnoresInvertColors}, decelerationRate: ${decelerationRate}, alwaysBounceVertical: ${alwaysBounceVertical}, alwaysBounceHorizontal: ${alwaysBounceHorizontal}, bouncesHorizontally: ${bouncesHorizontally}, bouncesVertically: ${bouncesVertically}, scrollsToTop: ${scrollsToTop}, isPagingEnabled: ${isPagingEnabled}, maximumZoomScale: ${maximumZoomScale}, minimumZoomScale: ${minimumZoomScale}, contentInsetAdjustmentBehavior: ${contentInsetAdjustmentBehavior}, isDirectionalLockEnabled: ${isDirectionalLockEnabled}, mediaType: ${mediaType}, pageZoom: ${pageZoom}, limitsNavigationsToAppBoundDomains: ${limitsNavigationsToAppBoundDomains}, useOnNavigationResponse: ${useOnNavigationResponse}, applePayAPIEnabled: ${applePayAPIEnabled}, allowingReadAccessTo: ${allowingReadAccessTo}, disableLongPressContextMenuOnLinks: ${disableLongPressContextMenuOnLinks}, disableInputAccessoryView: ${disableInputAccessoryView}, underPageBackgroundColor: ${underPageBackgroundColor}, isTextInteractionEnabled: ${isTextInteractionEnabled}, isSiteSpecificQuirksModeEnabled: ${isSiteSpecificQuirksModeEnabled}, upgradeKnownHostsToHTTPS: ${upgradeKnownHostsToHTTPS}, isElementFullscreenEnabled: ${isElementFullscreenEnabled}, isFindInteractionEnabled: ${isFindInteractionEnabled}, minimumViewportInset: ${minimumViewportInset}, maximumViewportInset: ${maximumViewportInset}, isInspectable: ${isInspectable}, shouldPrintBackgrounds: ${shouldPrintBackgrounds}, allowBackgroundAudioPlaying: ${allowBackgroundAudioPlaying}, webViewAssetLoader: ${webViewAssetLoader}, iframeAllow: ${iframeAllow}, iframeAllowFullscreen: ${iframeAllowFullscreen}, iframeSandbox: ${iframeSandbox}, iframeReferrerPolicy: ${iframeReferrerPolicy}, iframeName: ${iframeName}, iframeCsp: ${iframeCsp}, dismissDialogues: ${dismissDialogues}, consoleLogEnabled: ${consoleLogEnabled}, passkeyBridgeEnabled: ${passkeyBridgeEnabled}, insetsForWebContentToIgnore: ${insetsForWebContentToIgnore}, useNetworkCapture: ${useNetworkCapture}, networkCaptureMaxBodySize: ${networkCaptureMaxBodySize}, networkCaptureBodies: ${networkCaptureBodies}, networkCaptureBinaryBodies: ${networkCaptureBinaryBodies}, networkCaptureUrlPatterns: ${networkCaptureUrlPatterns}, networkCaptureUrlPatternType: ${networkCaptureUrlPatternType}, networkCaptureResourceTypes: ${networkCaptureResourceTypes}, networkCaptureMimeTypes: ${networkCaptureMimeTypes}, networkCapture: ${networkCapture}, backgroundColor: ${backgroundColor}, debuggingEnabled: ${debuggingEnabled}, bridgeEnabled: ${bridgeEnabled}, bridgeAllowedOrigins: ${bridgeAllowedOrigins}, captureEnabled: ${captureEnabled})';

  static ZorphyBoundaryResult<WebViewSettingsProfile> fromWire(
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
      return BoundaryErr<WebViewSettingsProfile>(
        targetType: 'WebViewSettingsProfile',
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
          'useShouldOverrideUrlLoading',
          'useOnLoadResource',
          'useOnDownloadStart',
          'userAgent',
          'applicationNameForUserAgent',
          'javaScriptEnabled',
          'javaScriptCanOpenWindowsAutomatically',
          'mediaPlaybackRequiresUserGesture',
          'minimumFontSize',
          'verticalScrollBarEnabled',
          'horizontalScrollBarEnabled',
          'resourceCustomSchemes',
          'contentBlockers',
          'preferredContentMode',
          'useShouldInterceptAjaxRequest',
          'interceptOnlyAsyncAjaxRequests',
          'useShouldInterceptFetchRequest',
          'incognito',
          'persistentStoreIdentifier',
          'cacheEnabled',
          'transparentBackground',
          'disableVerticalScroll',
          'disableHorizontalScroll',
          'disableContextMenu',
          'stylusHandwritingEnabled',
          'supportZoom',
          'allowFileAccessFromFileURLs',
          'allowUniversalAccessFromFileURLs',
          'builtInZoomControls',
          'displayZoomControls',
          'databaseEnabled',
          'domStorageEnabled',
          'useWideViewPort',
          'safeBrowsingEnabled',
          'mixedContentMode',
          'allowContentAccess',
          'allowFileAccess',
          'blockNetworkImage',
          'blockNetworkLoads',
          'cacheMode',
          'cursiveFontFamily',
          'defaultFixedFontSize',
          'defaultFontSize',
          'defaultTextEncodingName',
          'disabledActionModeMenuItems',
          'fantasyFontFamily',
          'fixedFontFamily',
          'forceDark',
          'forceDarkStrategy',
          'geolocationEnabled',
          'layoutAlgorithm',
          'loadWithOverviewMode',
          'loadsImagesAutomatically',
          'minimumLogicalFontSize',
          'needInitialFocus',
          'offscreenPreRaster',
          'sansSerifFontFamily',
          'serifFontFamily',
          'standardFontFamily',
          'saveFormData',
          'thirdPartyCookiesEnabled',
          'hardwareAcceleration',
          'initialScale',
          'supportMultipleWindows',
          'regexToCancelSubFramesLoading',
          'regexToCancelOverrideUrlLoading',
          'useHybridComposition',
          'useShouldInterceptRequest',
          'useOnRenderProcessGone',
          'overScrollMode',
          'networkAvailable',
          'scrollBarStyle',
          'verticalScrollbarPosition',
          'scrollBarDefaultDelayBeforeFade',
          'scrollbarFadingEnabled',
          'scrollBarFadeDuration',
          'rendererPriorityPolicy',
          'disableDefaultErrorPage',
          'verticalScrollbarThumbColor',
          'verticalScrollbarTrackColor',
          'horizontalScrollbarThumbColor',
          'horizontalScrollbarTrackColor',
          'algorithmicDarkeningAllowed',
          'paymentRequestEnabled',
          'webAuthenticationSupport',
          'enterpriseAuthenticationAppLinkPolicyEnabled',
          'defaultVideoPoster',
          'requestedWithHeaderOriginAllowList',
          'disallowOverScroll',
          'enableViewportScale',
          'suppressesIncrementalRendering',
          'allowsAirPlayForMediaPlayback',
          'allowsBackForwardNavigationGestures',
          'allowsLinkPreview',
          'ignoresViewportScaleLimits',
          'allowsInlineMediaPlayback',
          'allowsPictureInPictureMediaPlayback',
          'isFraudulentWebsiteWarningEnabled',
          'selectionGranularity',
          'dataDetectorTypes',
          'sharedCookiesEnabled',
          'automaticallyAdjustsScrollIndicatorInsets',
          'accessibilityIgnoresInvertColors',
          'decelerationRate',
          'alwaysBounceVertical',
          'alwaysBounceHorizontal',
          'bouncesHorizontally',
          'bouncesVertically',
          'scrollsToTop',
          'isPagingEnabled',
          'maximumZoomScale',
          'minimumZoomScale',
          'contentInsetAdjustmentBehavior',
          'isDirectionalLockEnabled',
          'mediaType',
          'pageZoom',
          'limitsNavigationsToAppBoundDomains',
          'useOnNavigationResponse',
          'applePayAPIEnabled',
          'allowingReadAccessTo',
          'disableLongPressContextMenuOnLinks',
          'disableInputAccessoryView',
          'underPageBackgroundColor',
          'isTextInteractionEnabled',
          'isSiteSpecificQuirksModeEnabled',
          'upgradeKnownHostsToHTTPS',
          'isElementFullscreenEnabled',
          'isFindInteractionEnabled',
          'minimumViewportInset',
          'maximumViewportInset',
          'isInspectable',
          'shouldPrintBackgrounds',
          'allowBackgroundAudioPlaying',
          'webViewAssetLoader',
          'iframeAllow',
          'iframeAllowFullscreen',
          'iframeSandbox',
          'iframeReferrerPolicy',
          'iframeName',
          'iframeCsp',
          'dismissDialogues',
          'consoleLogEnabled',
          'passkeyBridgeEnabled',
          'insetsForWebContentToIgnore',
          'useNetworkCapture',
          'networkCaptureMaxBodySize',
          'networkCaptureBodies',
          'networkCaptureBinaryBodies',
          'networkCaptureUrlPatterns',
          'networkCaptureUrlPatternType',
          'networkCaptureResourceTypes',
          'networkCaptureMimeTypes',
          'networkCapture',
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
    final Object? raw_useShouldOverrideUrlLoading =
        rawMap['useShouldOverrideUrlLoading'];
    bool? _useShouldOverrideUrlLoading;
    if (raw_useShouldOverrideUrlLoading != null) {
      _useShouldOverrideUrlLoading = _boundaryAs<bool>(
        raw_useShouldOverrideUrlLoading,
        useShouldOverrideUrlLoadingPointer,
        violations,
      );
    }
    final Object? raw_useOnLoadResource = rawMap['useOnLoadResource'];
    bool? _useOnLoadResource;
    if (raw_useOnLoadResource != null) {
      _useOnLoadResource = _boundaryAs<bool>(
        raw_useOnLoadResource,
        useOnLoadResourcePointer,
        violations,
      );
    }
    final Object? raw_useOnDownloadStart = rawMap['useOnDownloadStart'];
    bool? _useOnDownloadStart;
    if (raw_useOnDownloadStart != null) {
      _useOnDownloadStart = _boundaryAs<bool>(
        raw_useOnDownloadStart,
        useOnDownloadStartPointer,
        violations,
      );
    }
    final Object? raw_userAgent = rawMap['userAgent'];
    String? _userAgent;
    if (raw_userAgent != null) {
      _userAgent = _boundaryAs<String>(
        raw_userAgent,
        userAgentPointer,
        violations,
      );
    }
    final Object? raw_applicationNameForUserAgent =
        rawMap['applicationNameForUserAgent'];
    String? _applicationNameForUserAgent;
    if (raw_applicationNameForUserAgent != null) {
      _applicationNameForUserAgent = _boundaryAs<String>(
        raw_applicationNameForUserAgent,
        applicationNameForUserAgentPointer,
        violations,
      );
    }
    final Object? raw_javaScriptEnabled = rawMap['javaScriptEnabled'];
    bool? _javaScriptEnabled;
    if (raw_javaScriptEnabled != null) {
      _javaScriptEnabled = _boundaryAs<bool>(
        raw_javaScriptEnabled,
        javaScriptEnabledPointer,
        violations,
      );
    }
    final Object? raw_javaScriptCanOpenWindowsAutomatically =
        rawMap['javaScriptCanOpenWindowsAutomatically'];
    bool? _javaScriptCanOpenWindowsAutomatically;
    if (raw_javaScriptCanOpenWindowsAutomatically != null) {
      _javaScriptCanOpenWindowsAutomatically = _boundaryAs<bool>(
        raw_javaScriptCanOpenWindowsAutomatically,
        javaScriptCanOpenWindowsAutomaticallyPointer,
        violations,
      );
    }
    final Object? raw_mediaPlaybackRequiresUserGesture =
        rawMap['mediaPlaybackRequiresUserGesture'];
    bool? _mediaPlaybackRequiresUserGesture;
    if (raw_mediaPlaybackRequiresUserGesture != null) {
      _mediaPlaybackRequiresUserGesture = _boundaryAs<bool>(
        raw_mediaPlaybackRequiresUserGesture,
        mediaPlaybackRequiresUserGesturePointer,
        violations,
      );
    }
    final Object? raw_minimumFontSize = rawMap['minimumFontSize'];
    int? _minimumFontSize;
    if (raw_minimumFontSize != null) {
      _minimumFontSize = _boundaryAs<int>(
        raw_minimumFontSize,
        minimumFontSizePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollBarEnabled =
        rawMap['verticalScrollBarEnabled'];
    bool? _verticalScrollBarEnabled;
    if (raw_verticalScrollBarEnabled != null) {
      _verticalScrollBarEnabled = _boundaryAs<bool>(
        raw_verticalScrollBarEnabled,
        verticalScrollBarEnabledPointer,
        violations,
      );
    }
    final Object? raw_horizontalScrollBarEnabled =
        rawMap['horizontalScrollBarEnabled'];
    bool? _horizontalScrollBarEnabled;
    if (raw_horizontalScrollBarEnabled != null) {
      _horizontalScrollBarEnabled = _boundaryAs<bool>(
        raw_horizontalScrollBarEnabled,
        horizontalScrollBarEnabledPointer,
        violations,
      );
    }
    final Object? raw_resourceCustomSchemes = rawMap['resourceCustomSchemes'];
    List<String>? _resourceCustomSchemes;
    if (raw_resourceCustomSchemes != null) {
      final list_resourceCustomSchemes = _boundaryList(
        raw_resourceCustomSchemes,
        resourceCustomSchemesPointer,
        violations,
      );
      if (list_resourceCustomSchemes != null) {
        final decoded_resourceCustomSchemes = <String>[];
        for (var i = 0; i < list_resourceCustomSchemes.length; i++) {
          final path_resourceCustomSchemes =
              resourceCustomSchemesPointer + '[$i]';
          final element_resourceCustomSchemes = _boundaryAs<String>(
            list_resourceCustomSchemes[i],
            path_resourceCustomSchemes,
            violations,
          );
          if (element_resourceCustomSchemes != null) {
            decoded_resourceCustomSchemes.add(element_resourceCustomSchemes);
          }
        }
        _resourceCustomSchemes = decoded_resourceCustomSchemes;
      }
    }
    final Object? raw_contentBlockers = rawMap['contentBlockers'];
    List<String>? _contentBlockers;
    if (raw_contentBlockers != null) {
      final list_contentBlockers = _boundaryList(
        raw_contentBlockers,
        contentBlockersPointer,
        violations,
      );
      if (list_contentBlockers != null) {
        final decoded_contentBlockers = <String>[];
        for (var i = 0; i < list_contentBlockers.length; i++) {
          final path_contentBlockers = contentBlockersPointer + '[$i]';
          final element_contentBlockers = _boundaryAs<String>(
            list_contentBlockers[i],
            path_contentBlockers,
            violations,
          );
          if (element_contentBlockers != null) {
            decoded_contentBlockers.add(element_contentBlockers);
          }
        }
        _contentBlockers = decoded_contentBlockers;
      }
    }
    final Object? raw_preferredContentMode = rawMap['preferredContentMode'];
    String? _preferredContentMode;
    if (raw_preferredContentMode != null) {
      _preferredContentMode = _boundaryAs<String>(
        raw_preferredContentMode,
        preferredContentModePointer,
        violations,
      );
    }
    final Object? raw_useShouldInterceptAjaxRequest =
        rawMap['useShouldInterceptAjaxRequest'];
    bool? _useShouldInterceptAjaxRequest;
    if (raw_useShouldInterceptAjaxRequest != null) {
      _useShouldInterceptAjaxRequest = _boundaryAs<bool>(
        raw_useShouldInterceptAjaxRequest,
        useShouldInterceptAjaxRequestPointer,
        violations,
      );
    }
    final Object? raw_interceptOnlyAsyncAjaxRequests =
        rawMap['interceptOnlyAsyncAjaxRequests'];
    bool? _interceptOnlyAsyncAjaxRequests;
    if (raw_interceptOnlyAsyncAjaxRequests != null) {
      _interceptOnlyAsyncAjaxRequests = _boundaryAs<bool>(
        raw_interceptOnlyAsyncAjaxRequests,
        interceptOnlyAsyncAjaxRequestsPointer,
        violations,
      );
    }
    final Object? raw_useShouldInterceptFetchRequest =
        rawMap['useShouldInterceptFetchRequest'];
    bool? _useShouldInterceptFetchRequest;
    if (raw_useShouldInterceptFetchRequest != null) {
      _useShouldInterceptFetchRequest = _boundaryAs<bool>(
        raw_useShouldInterceptFetchRequest,
        useShouldInterceptFetchRequestPointer,
        violations,
      );
    }
    final Object? raw_incognito = rawMap['incognito'];
    bool? _incognito;
    if (raw_incognito != null) {
      _incognito = _boundaryAs<bool>(
        raw_incognito,
        incognitoPointer,
        violations,
      );
    }
    final Object? raw_persistentStoreIdentifier =
        rawMap['persistentStoreIdentifier'];
    String? _persistentStoreIdentifier;
    if (raw_persistentStoreIdentifier != null) {
      _persistentStoreIdentifier = _boundaryAs<String>(
        raw_persistentStoreIdentifier,
        persistentStoreIdentifierPointer,
        violations,
      );
    }
    final Object? raw_cacheEnabled = rawMap['cacheEnabled'];
    bool? _cacheEnabled;
    if (raw_cacheEnabled != null) {
      _cacheEnabled = _boundaryAs<bool>(
        raw_cacheEnabled,
        cacheEnabledPointer,
        violations,
      );
    }
    final Object? raw_transparentBackground = rawMap['transparentBackground'];
    bool? _transparentBackground;
    if (raw_transparentBackground != null) {
      _transparentBackground = _boundaryAs<bool>(
        raw_transparentBackground,
        transparentBackgroundPointer,
        violations,
      );
    }
    final Object? raw_disableVerticalScroll = rawMap['disableVerticalScroll'];
    bool? _disableVerticalScroll;
    if (raw_disableVerticalScroll != null) {
      _disableVerticalScroll = _boundaryAs<bool>(
        raw_disableVerticalScroll,
        disableVerticalScrollPointer,
        violations,
      );
    }
    final Object? raw_disableHorizontalScroll =
        rawMap['disableHorizontalScroll'];
    bool? _disableHorizontalScroll;
    if (raw_disableHorizontalScroll != null) {
      _disableHorizontalScroll = _boundaryAs<bool>(
        raw_disableHorizontalScroll,
        disableHorizontalScrollPointer,
        violations,
      );
    }
    final Object? raw_disableContextMenu = rawMap['disableContextMenu'];
    bool? _disableContextMenu;
    if (raw_disableContextMenu != null) {
      _disableContextMenu = _boundaryAs<bool>(
        raw_disableContextMenu,
        disableContextMenuPointer,
        violations,
      );
    }
    final Object? raw_stylusHandwritingEnabled =
        rawMap['stylusHandwritingEnabled'];
    bool? _stylusHandwritingEnabled;
    if (raw_stylusHandwritingEnabled != null) {
      _stylusHandwritingEnabled = _boundaryAs<bool>(
        raw_stylusHandwritingEnabled,
        stylusHandwritingEnabledPointer,
        violations,
      );
    }
    final Object? raw_supportZoom = rawMap['supportZoom'];
    bool? _supportZoom;
    if (raw_supportZoom != null) {
      _supportZoom = _boundaryAs<bool>(
        raw_supportZoom,
        supportZoomPointer,
        violations,
      );
    }
    final Object? raw_allowFileAccessFromFileURLs =
        rawMap['allowFileAccessFromFileURLs'];
    bool? _allowFileAccessFromFileURLs;
    if (raw_allowFileAccessFromFileURLs != null) {
      _allowFileAccessFromFileURLs = _boundaryAs<bool>(
        raw_allowFileAccessFromFileURLs,
        allowFileAccessFromFileURLsPointer,
        violations,
      );
    }
    final Object? raw_allowUniversalAccessFromFileURLs =
        rawMap['allowUniversalAccessFromFileURLs'];
    bool? _allowUniversalAccessFromFileURLs;
    if (raw_allowUniversalAccessFromFileURLs != null) {
      _allowUniversalAccessFromFileURLs = _boundaryAs<bool>(
        raw_allowUniversalAccessFromFileURLs,
        allowUniversalAccessFromFileURLsPointer,
        violations,
      );
    }
    final Object? raw_builtInZoomControls = rawMap['builtInZoomControls'];
    bool? _builtInZoomControls;
    if (raw_builtInZoomControls != null) {
      _builtInZoomControls = _boundaryAs<bool>(
        raw_builtInZoomControls,
        builtInZoomControlsPointer,
        violations,
      );
    }
    final Object? raw_displayZoomControls = rawMap['displayZoomControls'];
    bool? _displayZoomControls;
    if (raw_displayZoomControls != null) {
      _displayZoomControls = _boundaryAs<bool>(
        raw_displayZoomControls,
        displayZoomControlsPointer,
        violations,
      );
    }
    final Object? raw_databaseEnabled = rawMap['databaseEnabled'];
    bool? _databaseEnabled;
    if (raw_databaseEnabled != null) {
      _databaseEnabled = _boundaryAs<bool>(
        raw_databaseEnabled,
        databaseEnabledPointer,
        violations,
      );
    }
    final Object? raw_domStorageEnabled = rawMap['domStorageEnabled'];
    bool? _domStorageEnabled;
    if (raw_domStorageEnabled != null) {
      _domStorageEnabled = _boundaryAs<bool>(
        raw_domStorageEnabled,
        domStorageEnabledPointer,
        violations,
      );
    }
    final Object? raw_useWideViewPort = rawMap['useWideViewPort'];
    bool? _useWideViewPort;
    if (raw_useWideViewPort != null) {
      _useWideViewPort = _boundaryAs<bool>(
        raw_useWideViewPort,
        useWideViewPortPointer,
        violations,
      );
    }
    final Object? raw_safeBrowsingEnabled = rawMap['safeBrowsingEnabled'];
    bool? _safeBrowsingEnabled;
    if (raw_safeBrowsingEnabled != null) {
      _safeBrowsingEnabled = _boundaryAs<bool>(
        raw_safeBrowsingEnabled,
        safeBrowsingEnabledPointer,
        violations,
      );
    }
    final Object? raw_mixedContentMode = rawMap['mixedContentMode'];
    String? _mixedContentMode;
    if (raw_mixedContentMode != null) {
      _mixedContentMode = _boundaryAs<String>(
        raw_mixedContentMode,
        mixedContentModePointer,
        violations,
      );
    }
    final Object? raw_allowContentAccess = rawMap['allowContentAccess'];
    bool? _allowContentAccess;
    if (raw_allowContentAccess != null) {
      _allowContentAccess = _boundaryAs<bool>(
        raw_allowContentAccess,
        allowContentAccessPointer,
        violations,
      );
    }
    final Object? raw_allowFileAccess = rawMap['allowFileAccess'];
    bool? _allowFileAccess;
    if (raw_allowFileAccess != null) {
      _allowFileAccess = _boundaryAs<bool>(
        raw_allowFileAccess,
        allowFileAccessPointer,
        violations,
      );
    }
    final Object? raw_blockNetworkImage = rawMap['blockNetworkImage'];
    bool? _blockNetworkImage;
    if (raw_blockNetworkImage != null) {
      _blockNetworkImage = _boundaryAs<bool>(
        raw_blockNetworkImage,
        blockNetworkImagePointer,
        violations,
      );
    }
    final Object? raw_blockNetworkLoads = rawMap['blockNetworkLoads'];
    bool? _blockNetworkLoads;
    if (raw_blockNetworkLoads != null) {
      _blockNetworkLoads = _boundaryAs<bool>(
        raw_blockNetworkLoads,
        blockNetworkLoadsPointer,
        violations,
      );
    }
    final Object? raw_cacheMode = rawMap['cacheMode'];
    String? _cacheMode;
    if (raw_cacheMode != null) {
      _cacheMode = _boundaryAs<String>(
        raw_cacheMode,
        cacheModePointer,
        violations,
      );
    }
    final Object? raw_cursiveFontFamily = rawMap['cursiveFontFamily'];
    String? _cursiveFontFamily;
    if (raw_cursiveFontFamily != null) {
      _cursiveFontFamily = _boundaryAs<String>(
        raw_cursiveFontFamily,
        cursiveFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_defaultFixedFontSize = rawMap['defaultFixedFontSize'];
    int? _defaultFixedFontSize;
    if (raw_defaultFixedFontSize != null) {
      _defaultFixedFontSize = _boundaryAs<int>(
        raw_defaultFixedFontSize,
        defaultFixedFontSizePointer,
        violations,
      );
    }
    final Object? raw_defaultFontSize = rawMap['defaultFontSize'];
    int? _defaultFontSize;
    if (raw_defaultFontSize != null) {
      _defaultFontSize = _boundaryAs<int>(
        raw_defaultFontSize,
        defaultFontSizePointer,
        violations,
      );
    }
    final Object? raw_defaultTextEncodingName =
        rawMap['defaultTextEncodingName'];
    String? _defaultTextEncodingName;
    if (raw_defaultTextEncodingName != null) {
      _defaultTextEncodingName = _boundaryAs<String>(
        raw_defaultTextEncodingName,
        defaultTextEncodingNamePointer,
        violations,
      );
    }
    final Object? raw_disabledActionModeMenuItems =
        rawMap['disabledActionModeMenuItems'];
    String? _disabledActionModeMenuItems;
    if (raw_disabledActionModeMenuItems != null) {
      _disabledActionModeMenuItems = _boundaryAs<String>(
        raw_disabledActionModeMenuItems,
        disabledActionModeMenuItemsPointer,
        violations,
      );
    }
    final Object? raw_fantasyFontFamily = rawMap['fantasyFontFamily'];
    String? _fantasyFontFamily;
    if (raw_fantasyFontFamily != null) {
      _fantasyFontFamily = _boundaryAs<String>(
        raw_fantasyFontFamily,
        fantasyFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_fixedFontFamily = rawMap['fixedFontFamily'];
    String? _fixedFontFamily;
    if (raw_fixedFontFamily != null) {
      _fixedFontFamily = _boundaryAs<String>(
        raw_fixedFontFamily,
        fixedFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_forceDark = rawMap['forceDark'];
    String? _forceDark;
    if (raw_forceDark != null) {
      _forceDark = _boundaryAs<String>(
        raw_forceDark,
        forceDarkPointer,
        violations,
      );
    }
    final Object? raw_forceDarkStrategy = rawMap['forceDarkStrategy'];
    String? _forceDarkStrategy;
    if (raw_forceDarkStrategy != null) {
      _forceDarkStrategy = _boundaryAs<String>(
        raw_forceDarkStrategy,
        forceDarkStrategyPointer,
        violations,
      );
    }
    final Object? raw_geolocationEnabled = rawMap['geolocationEnabled'];
    bool? _geolocationEnabled;
    if (raw_geolocationEnabled != null) {
      _geolocationEnabled = _boundaryAs<bool>(
        raw_geolocationEnabled,
        geolocationEnabledPointer,
        violations,
      );
    }
    final Object? raw_layoutAlgorithm = rawMap['layoutAlgorithm'];
    String? _layoutAlgorithm;
    if (raw_layoutAlgorithm != null) {
      _layoutAlgorithm = _boundaryAs<String>(
        raw_layoutAlgorithm,
        layoutAlgorithmPointer,
        violations,
      );
    }
    final Object? raw_loadWithOverviewMode = rawMap['loadWithOverviewMode'];
    bool? _loadWithOverviewMode;
    if (raw_loadWithOverviewMode != null) {
      _loadWithOverviewMode = _boundaryAs<bool>(
        raw_loadWithOverviewMode,
        loadWithOverviewModePointer,
        violations,
      );
    }
    final Object? raw_loadsImagesAutomatically =
        rawMap['loadsImagesAutomatically'];
    bool? _loadsImagesAutomatically;
    if (raw_loadsImagesAutomatically != null) {
      _loadsImagesAutomatically = _boundaryAs<bool>(
        raw_loadsImagesAutomatically,
        loadsImagesAutomaticallyPointer,
        violations,
      );
    }
    final Object? raw_minimumLogicalFontSize = rawMap['minimumLogicalFontSize'];
    int? _minimumLogicalFontSize;
    if (raw_minimumLogicalFontSize != null) {
      _minimumLogicalFontSize = _boundaryAs<int>(
        raw_minimumLogicalFontSize,
        minimumLogicalFontSizePointer,
        violations,
      );
    }
    final Object? raw_needInitialFocus = rawMap['needInitialFocus'];
    bool? _needInitialFocus;
    if (raw_needInitialFocus != null) {
      _needInitialFocus = _boundaryAs<bool>(
        raw_needInitialFocus,
        needInitialFocusPointer,
        violations,
      );
    }
    final Object? raw_offscreenPreRaster = rawMap['offscreenPreRaster'];
    bool? _offscreenPreRaster;
    if (raw_offscreenPreRaster != null) {
      _offscreenPreRaster = _boundaryAs<bool>(
        raw_offscreenPreRaster,
        offscreenPreRasterPointer,
        violations,
      );
    }
    final Object? raw_sansSerifFontFamily = rawMap['sansSerifFontFamily'];
    String? _sansSerifFontFamily;
    if (raw_sansSerifFontFamily != null) {
      _sansSerifFontFamily = _boundaryAs<String>(
        raw_sansSerifFontFamily,
        sansSerifFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_serifFontFamily = rawMap['serifFontFamily'];
    String? _serifFontFamily;
    if (raw_serifFontFamily != null) {
      _serifFontFamily = _boundaryAs<String>(
        raw_serifFontFamily,
        serifFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_standardFontFamily = rawMap['standardFontFamily'];
    String? _standardFontFamily;
    if (raw_standardFontFamily != null) {
      _standardFontFamily = _boundaryAs<String>(
        raw_standardFontFamily,
        standardFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_saveFormData = rawMap['saveFormData'];
    bool? _saveFormData;
    if (raw_saveFormData != null) {
      _saveFormData = _boundaryAs<bool>(
        raw_saveFormData,
        saveFormDataPointer,
        violations,
      );
    }
    final Object? raw_thirdPartyCookiesEnabled =
        rawMap['thirdPartyCookiesEnabled'];
    bool? _thirdPartyCookiesEnabled;
    if (raw_thirdPartyCookiesEnabled != null) {
      _thirdPartyCookiesEnabled = _boundaryAs<bool>(
        raw_thirdPartyCookiesEnabled,
        thirdPartyCookiesEnabledPointer,
        violations,
      );
    }
    final Object? raw_hardwareAcceleration = rawMap['hardwareAcceleration'];
    bool? _hardwareAcceleration;
    if (raw_hardwareAcceleration != null) {
      _hardwareAcceleration = _boundaryAs<bool>(
        raw_hardwareAcceleration,
        hardwareAccelerationPointer,
        violations,
      );
    }
    final Object? raw_initialScale = rawMap['initialScale'];
    int? _initialScale;
    if (raw_initialScale != null) {
      _initialScale = _boundaryAs<int>(
        raw_initialScale,
        initialScalePointer,
        violations,
      );
    }
    final Object? raw_supportMultipleWindows = rawMap['supportMultipleWindows'];
    bool? _supportMultipleWindows;
    if (raw_supportMultipleWindows != null) {
      _supportMultipleWindows = _boundaryAs<bool>(
        raw_supportMultipleWindows,
        supportMultipleWindowsPointer,
        violations,
      );
    }
    final Object? raw_regexToCancelSubFramesLoading =
        rawMap['regexToCancelSubFramesLoading'];
    String? _regexToCancelSubFramesLoading;
    if (raw_regexToCancelSubFramesLoading != null) {
      _regexToCancelSubFramesLoading = _boundaryAs<String>(
        raw_regexToCancelSubFramesLoading,
        regexToCancelSubFramesLoadingPointer,
        violations,
      );
    }
    final Object? raw_regexToCancelOverrideUrlLoading =
        rawMap['regexToCancelOverrideUrlLoading'];
    String? _regexToCancelOverrideUrlLoading;
    if (raw_regexToCancelOverrideUrlLoading != null) {
      _regexToCancelOverrideUrlLoading = _boundaryAs<String>(
        raw_regexToCancelOverrideUrlLoading,
        regexToCancelOverrideUrlLoadingPointer,
        violations,
      );
    }
    final Object? raw_useHybridComposition = rawMap['useHybridComposition'];
    bool? _useHybridComposition;
    if (raw_useHybridComposition != null) {
      _useHybridComposition = _boundaryAs<bool>(
        raw_useHybridComposition,
        useHybridCompositionPointer,
        violations,
      );
    }
    final Object? raw_useShouldInterceptRequest =
        rawMap['useShouldInterceptRequest'];
    bool? _useShouldInterceptRequest;
    if (raw_useShouldInterceptRequest != null) {
      _useShouldInterceptRequest = _boundaryAs<bool>(
        raw_useShouldInterceptRequest,
        useShouldInterceptRequestPointer,
        violations,
      );
    }
    final Object? raw_useOnRenderProcessGone = rawMap['useOnRenderProcessGone'];
    bool? _useOnRenderProcessGone;
    if (raw_useOnRenderProcessGone != null) {
      _useOnRenderProcessGone = _boundaryAs<bool>(
        raw_useOnRenderProcessGone,
        useOnRenderProcessGonePointer,
        violations,
      );
    }
    final Object? raw_overScrollMode = rawMap['overScrollMode'];
    String? _overScrollMode;
    if (raw_overScrollMode != null) {
      _overScrollMode = _boundaryAs<String>(
        raw_overScrollMode,
        overScrollModePointer,
        violations,
      );
    }
    final Object? raw_networkAvailable = rawMap['networkAvailable'];
    bool? _networkAvailable;
    if (raw_networkAvailable != null) {
      _networkAvailable = _boundaryAs<bool>(
        raw_networkAvailable,
        networkAvailablePointer,
        violations,
      );
    }
    final Object? raw_scrollBarStyle = rawMap['scrollBarStyle'];
    String? _scrollBarStyle;
    if (raw_scrollBarStyle != null) {
      _scrollBarStyle = _boundaryAs<String>(
        raw_scrollBarStyle,
        scrollBarStylePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollbarPosition =
        rawMap['verticalScrollbarPosition'];
    String? _verticalScrollbarPosition;
    if (raw_verticalScrollbarPosition != null) {
      _verticalScrollbarPosition = _boundaryAs<String>(
        raw_verticalScrollbarPosition,
        verticalScrollbarPositionPointer,
        violations,
      );
    }
    final Object? raw_scrollBarDefaultDelayBeforeFade =
        rawMap['scrollBarDefaultDelayBeforeFade'];
    int? _scrollBarDefaultDelayBeforeFade;
    if (raw_scrollBarDefaultDelayBeforeFade != null) {
      _scrollBarDefaultDelayBeforeFade = _boundaryAs<int>(
        raw_scrollBarDefaultDelayBeforeFade,
        scrollBarDefaultDelayBeforeFadePointer,
        violations,
      );
    }
    final Object? raw_scrollbarFadingEnabled = rawMap['scrollbarFadingEnabled'];
    bool? _scrollbarFadingEnabled;
    if (raw_scrollbarFadingEnabled != null) {
      _scrollbarFadingEnabled = _boundaryAs<bool>(
        raw_scrollbarFadingEnabled,
        scrollbarFadingEnabledPointer,
        violations,
      );
    }
    final Object? raw_scrollBarFadeDuration = rawMap['scrollBarFadeDuration'];
    int? _scrollBarFadeDuration;
    if (raw_scrollBarFadeDuration != null) {
      _scrollBarFadeDuration = _boundaryAs<int>(
        raw_scrollBarFadeDuration,
        scrollBarFadeDurationPointer,
        violations,
      );
    }
    final Object? raw_rendererPriorityPolicy = rawMap['rendererPriorityPolicy'];
    String? _rendererPriorityPolicy;
    if (raw_rendererPriorityPolicy != null) {
      _rendererPriorityPolicy = _boundaryAs<String>(
        raw_rendererPriorityPolicy,
        rendererPriorityPolicyPointer,
        violations,
      );
    }
    final Object? raw_disableDefaultErrorPage =
        rawMap['disableDefaultErrorPage'];
    bool? _disableDefaultErrorPage;
    if (raw_disableDefaultErrorPage != null) {
      _disableDefaultErrorPage = _boundaryAs<bool>(
        raw_disableDefaultErrorPage,
        disableDefaultErrorPagePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollbarThumbColor =
        rawMap['verticalScrollbarThumbColor'];
    int? _verticalScrollbarThumbColor;
    if (raw_verticalScrollbarThumbColor != null) {
      _verticalScrollbarThumbColor = _boundaryAs<int>(
        raw_verticalScrollbarThumbColor,
        verticalScrollbarThumbColorPointer,
        violations,
      );
    }
    final Object? raw_verticalScrollbarTrackColor =
        rawMap['verticalScrollbarTrackColor'];
    int? _verticalScrollbarTrackColor;
    if (raw_verticalScrollbarTrackColor != null) {
      _verticalScrollbarTrackColor = _boundaryAs<int>(
        raw_verticalScrollbarTrackColor,
        verticalScrollbarTrackColorPointer,
        violations,
      );
    }
    final Object? raw_horizontalScrollbarThumbColor =
        rawMap['horizontalScrollbarThumbColor'];
    int? _horizontalScrollbarThumbColor;
    if (raw_horizontalScrollbarThumbColor != null) {
      _horizontalScrollbarThumbColor = _boundaryAs<int>(
        raw_horizontalScrollbarThumbColor,
        horizontalScrollbarThumbColorPointer,
        violations,
      );
    }
    final Object? raw_horizontalScrollbarTrackColor =
        rawMap['horizontalScrollbarTrackColor'];
    int? _horizontalScrollbarTrackColor;
    if (raw_horizontalScrollbarTrackColor != null) {
      _horizontalScrollbarTrackColor = _boundaryAs<int>(
        raw_horizontalScrollbarTrackColor,
        horizontalScrollbarTrackColorPointer,
        violations,
      );
    }
    final Object? raw_algorithmicDarkeningAllowed =
        rawMap['algorithmicDarkeningAllowed'];
    bool? _algorithmicDarkeningAllowed;
    if (raw_algorithmicDarkeningAllowed != null) {
      _algorithmicDarkeningAllowed = _boundaryAs<bool>(
        raw_algorithmicDarkeningAllowed,
        algorithmicDarkeningAllowedPointer,
        violations,
      );
    }
    final Object? raw_paymentRequestEnabled = rawMap['paymentRequestEnabled'];
    bool? _paymentRequestEnabled;
    if (raw_paymentRequestEnabled != null) {
      _paymentRequestEnabled = _boundaryAs<bool>(
        raw_paymentRequestEnabled,
        paymentRequestEnabledPointer,
        violations,
      );
    }
    final Object? raw_webAuthenticationSupport =
        rawMap['webAuthenticationSupport'];
    String? _webAuthenticationSupport;
    if (raw_webAuthenticationSupport != null) {
      _webAuthenticationSupport = _boundaryAs<String>(
        raw_webAuthenticationSupport,
        webAuthenticationSupportPointer,
        violations,
      );
    }
    final Object? raw_enterpriseAuthenticationAppLinkPolicyEnabled =
        rawMap['enterpriseAuthenticationAppLinkPolicyEnabled'];
    bool? _enterpriseAuthenticationAppLinkPolicyEnabled;
    if (raw_enterpriseAuthenticationAppLinkPolicyEnabled != null) {
      _enterpriseAuthenticationAppLinkPolicyEnabled = _boundaryAs<bool>(
        raw_enterpriseAuthenticationAppLinkPolicyEnabled,
        enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        violations,
      );
    }
    final Object? raw_defaultVideoPoster = rawMap['defaultVideoPoster'];
    String? _defaultVideoPoster;
    if (raw_defaultVideoPoster != null) {
      _defaultVideoPoster = _boundaryAs<String>(
        raw_defaultVideoPoster,
        defaultVideoPosterPointer,
        violations,
      );
    }
    final Object? raw_requestedWithHeaderOriginAllowList =
        rawMap['requestedWithHeaderOriginAllowList'];
    List<String>? _requestedWithHeaderOriginAllowList;
    if (raw_requestedWithHeaderOriginAllowList != null) {
      final list_requestedWithHeaderOriginAllowList = _boundaryList(
        raw_requestedWithHeaderOriginAllowList,
        requestedWithHeaderOriginAllowListPointer,
        violations,
      );
      if (list_requestedWithHeaderOriginAllowList != null) {
        final decoded_requestedWithHeaderOriginAllowList = <String>[];
        for (
          var i = 0;
          i < list_requestedWithHeaderOriginAllowList.length;
          i++
        ) {
          final path_requestedWithHeaderOriginAllowList =
              requestedWithHeaderOriginAllowListPointer + '[$i]';
          final element_requestedWithHeaderOriginAllowList =
              _boundaryAs<String>(
                list_requestedWithHeaderOriginAllowList[i],
                path_requestedWithHeaderOriginAllowList,
                violations,
              );
          if (element_requestedWithHeaderOriginAllowList != null) {
            decoded_requestedWithHeaderOriginAllowList.add(
              element_requestedWithHeaderOriginAllowList,
            );
          }
        }
        _requestedWithHeaderOriginAllowList =
            decoded_requestedWithHeaderOriginAllowList;
      }
    }
    final Object? raw_disallowOverScroll = rawMap['disallowOverScroll'];
    bool? _disallowOverScroll;
    if (raw_disallowOverScroll != null) {
      _disallowOverScroll = _boundaryAs<bool>(
        raw_disallowOverScroll,
        disallowOverScrollPointer,
        violations,
      );
    }
    final Object? raw_enableViewportScale = rawMap['enableViewportScale'];
    bool? _enableViewportScale;
    if (raw_enableViewportScale != null) {
      _enableViewportScale = _boundaryAs<bool>(
        raw_enableViewportScale,
        enableViewportScalePointer,
        violations,
      );
    }
    final Object? raw_suppressesIncrementalRendering =
        rawMap['suppressesIncrementalRendering'];
    bool? _suppressesIncrementalRendering;
    if (raw_suppressesIncrementalRendering != null) {
      _suppressesIncrementalRendering = _boundaryAs<bool>(
        raw_suppressesIncrementalRendering,
        suppressesIncrementalRenderingPointer,
        violations,
      );
    }
    final Object? raw_allowsAirPlayForMediaPlayback =
        rawMap['allowsAirPlayForMediaPlayback'];
    bool? _allowsAirPlayForMediaPlayback;
    if (raw_allowsAirPlayForMediaPlayback != null) {
      _allowsAirPlayForMediaPlayback = _boundaryAs<bool>(
        raw_allowsAirPlayForMediaPlayback,
        allowsAirPlayForMediaPlaybackPointer,
        violations,
      );
    }
    final Object? raw_allowsBackForwardNavigationGestures =
        rawMap['allowsBackForwardNavigationGestures'];
    bool? _allowsBackForwardNavigationGestures;
    if (raw_allowsBackForwardNavigationGestures != null) {
      _allowsBackForwardNavigationGestures = _boundaryAs<bool>(
        raw_allowsBackForwardNavigationGestures,
        allowsBackForwardNavigationGesturesPointer,
        violations,
      );
    }
    final Object? raw_allowsLinkPreview = rawMap['allowsLinkPreview'];
    bool? _allowsLinkPreview;
    if (raw_allowsLinkPreview != null) {
      _allowsLinkPreview = _boundaryAs<bool>(
        raw_allowsLinkPreview,
        allowsLinkPreviewPointer,
        violations,
      );
    }
    final Object? raw_ignoresViewportScaleLimits =
        rawMap['ignoresViewportScaleLimits'];
    bool? _ignoresViewportScaleLimits;
    if (raw_ignoresViewportScaleLimits != null) {
      _ignoresViewportScaleLimits = _boundaryAs<bool>(
        raw_ignoresViewportScaleLimits,
        ignoresViewportScaleLimitsPointer,
        violations,
      );
    }
    final Object? raw_allowsInlineMediaPlayback =
        rawMap['allowsInlineMediaPlayback'];
    bool? _allowsInlineMediaPlayback;
    if (raw_allowsInlineMediaPlayback != null) {
      _allowsInlineMediaPlayback = _boundaryAs<bool>(
        raw_allowsInlineMediaPlayback,
        allowsInlineMediaPlaybackPointer,
        violations,
      );
    }
    final Object? raw_allowsPictureInPictureMediaPlayback =
        rawMap['allowsPictureInPictureMediaPlayback'];
    bool? _allowsPictureInPictureMediaPlayback;
    if (raw_allowsPictureInPictureMediaPlayback != null) {
      _allowsPictureInPictureMediaPlayback = _boundaryAs<bool>(
        raw_allowsPictureInPictureMediaPlayback,
        allowsPictureInPictureMediaPlaybackPointer,
        violations,
      );
    }
    final Object? raw_isFraudulentWebsiteWarningEnabled =
        rawMap['isFraudulentWebsiteWarningEnabled'];
    bool? _isFraudulentWebsiteWarningEnabled;
    if (raw_isFraudulentWebsiteWarningEnabled != null) {
      _isFraudulentWebsiteWarningEnabled = _boundaryAs<bool>(
        raw_isFraudulentWebsiteWarningEnabled,
        isFraudulentWebsiteWarningEnabledPointer,
        violations,
      );
    }
    final Object? raw_selectionGranularity = rawMap['selectionGranularity'];
    String? _selectionGranularity;
    if (raw_selectionGranularity != null) {
      _selectionGranularity = _boundaryAs<String>(
        raw_selectionGranularity,
        selectionGranularityPointer,
        violations,
      );
    }
    final Object? raw_dataDetectorTypes = rawMap['dataDetectorTypes'];
    List<String>? _dataDetectorTypes;
    if (raw_dataDetectorTypes != null) {
      final list_dataDetectorTypes = _boundaryList(
        raw_dataDetectorTypes,
        dataDetectorTypesPointer,
        violations,
      );
      if (list_dataDetectorTypes != null) {
        final decoded_dataDetectorTypes = <String>[];
        for (var i = 0; i < list_dataDetectorTypes.length; i++) {
          final path_dataDetectorTypes = dataDetectorTypesPointer + '[$i]';
          final element_dataDetectorTypes = _boundaryAs<String>(
            list_dataDetectorTypes[i],
            path_dataDetectorTypes,
            violations,
          );
          if (element_dataDetectorTypes != null) {
            decoded_dataDetectorTypes.add(element_dataDetectorTypes);
          }
        }
        _dataDetectorTypes = decoded_dataDetectorTypes;
      }
    }
    final Object? raw_sharedCookiesEnabled = rawMap['sharedCookiesEnabled'];
    bool? _sharedCookiesEnabled;
    if (raw_sharedCookiesEnabled != null) {
      _sharedCookiesEnabled = _boundaryAs<bool>(
        raw_sharedCookiesEnabled,
        sharedCookiesEnabledPointer,
        violations,
      );
    }
    final Object? raw_automaticallyAdjustsScrollIndicatorInsets =
        rawMap['automaticallyAdjustsScrollIndicatorInsets'];
    bool? _automaticallyAdjustsScrollIndicatorInsets;
    if (raw_automaticallyAdjustsScrollIndicatorInsets != null) {
      _automaticallyAdjustsScrollIndicatorInsets = _boundaryAs<bool>(
        raw_automaticallyAdjustsScrollIndicatorInsets,
        automaticallyAdjustsScrollIndicatorInsetsPointer,
        violations,
      );
    }
    final Object? raw_accessibilityIgnoresInvertColors =
        rawMap['accessibilityIgnoresInvertColors'];
    bool? _accessibilityIgnoresInvertColors;
    if (raw_accessibilityIgnoresInvertColors != null) {
      _accessibilityIgnoresInvertColors = _boundaryAs<bool>(
        raw_accessibilityIgnoresInvertColors,
        accessibilityIgnoresInvertColorsPointer,
        violations,
      );
    }
    final Object? raw_decelerationRate = rawMap['decelerationRate'];
    String? _decelerationRate;
    if (raw_decelerationRate != null) {
      _decelerationRate = _boundaryAs<String>(
        raw_decelerationRate,
        decelerationRatePointer,
        violations,
      );
    }
    final Object? raw_alwaysBounceVertical = rawMap['alwaysBounceVertical'];
    bool? _alwaysBounceVertical;
    if (raw_alwaysBounceVertical != null) {
      _alwaysBounceVertical = _boundaryAs<bool>(
        raw_alwaysBounceVertical,
        alwaysBounceVerticalPointer,
        violations,
      );
    }
    final Object? raw_alwaysBounceHorizontal = rawMap['alwaysBounceHorizontal'];
    bool? _alwaysBounceHorizontal;
    if (raw_alwaysBounceHorizontal != null) {
      _alwaysBounceHorizontal = _boundaryAs<bool>(
        raw_alwaysBounceHorizontal,
        alwaysBounceHorizontalPointer,
        violations,
      );
    }
    final Object? raw_bouncesHorizontally = rawMap['bouncesHorizontally'];
    bool? _bouncesHorizontally;
    if (raw_bouncesHorizontally != null) {
      _bouncesHorizontally = _boundaryAs<bool>(
        raw_bouncesHorizontally,
        bouncesHorizontallyPointer,
        violations,
      );
    }
    final Object? raw_bouncesVertically = rawMap['bouncesVertically'];
    bool? _bouncesVertically;
    if (raw_bouncesVertically != null) {
      _bouncesVertically = _boundaryAs<bool>(
        raw_bouncesVertically,
        bouncesVerticallyPointer,
        violations,
      );
    }
    final Object? raw_scrollsToTop = rawMap['scrollsToTop'];
    bool? _scrollsToTop;
    if (raw_scrollsToTop != null) {
      _scrollsToTop = _boundaryAs<bool>(
        raw_scrollsToTop,
        scrollsToTopPointer,
        violations,
      );
    }
    final Object? raw_isPagingEnabled = rawMap['isPagingEnabled'];
    bool? _isPagingEnabled;
    if (raw_isPagingEnabled != null) {
      _isPagingEnabled = _boundaryAs<bool>(
        raw_isPagingEnabled,
        isPagingEnabledPointer,
        violations,
      );
    }
    final Object? raw_maximumZoomScale = rawMap['maximumZoomScale'];
    double? _maximumZoomScale;
    if (raw_maximumZoomScale != null) {
      _maximumZoomScale = _boundaryDouble(
        raw_maximumZoomScale,
        maximumZoomScalePointer,
        violations,
      );
    }
    final Object? raw_minimumZoomScale = rawMap['minimumZoomScale'];
    double? _minimumZoomScale;
    if (raw_minimumZoomScale != null) {
      _minimumZoomScale = _boundaryDouble(
        raw_minimumZoomScale,
        minimumZoomScalePointer,
        violations,
      );
    }
    final Object? raw_contentInsetAdjustmentBehavior =
        rawMap['contentInsetAdjustmentBehavior'];
    String? _contentInsetAdjustmentBehavior;
    if (raw_contentInsetAdjustmentBehavior != null) {
      _contentInsetAdjustmentBehavior = _boundaryAs<String>(
        raw_contentInsetAdjustmentBehavior,
        contentInsetAdjustmentBehaviorPointer,
        violations,
      );
    }
    final Object? raw_isDirectionalLockEnabled =
        rawMap['isDirectionalLockEnabled'];
    bool? _isDirectionalLockEnabled;
    if (raw_isDirectionalLockEnabled != null) {
      _isDirectionalLockEnabled = _boundaryAs<bool>(
        raw_isDirectionalLockEnabled,
        isDirectionalLockEnabledPointer,
        violations,
      );
    }
    final Object? raw_mediaType = rawMap['mediaType'];
    String? _mediaType;
    if (raw_mediaType != null) {
      _mediaType = _boundaryAs<String>(
        raw_mediaType,
        mediaTypePointer,
        violations,
      );
    }
    final Object? raw_pageZoom = rawMap['pageZoom'];
    double? _pageZoom;
    if (raw_pageZoom != null) {
      _pageZoom = _boundaryDouble(raw_pageZoom, pageZoomPointer, violations);
    }
    final Object? raw_limitsNavigationsToAppBoundDomains =
        rawMap['limitsNavigationsToAppBoundDomains'];
    bool? _limitsNavigationsToAppBoundDomains;
    if (raw_limitsNavigationsToAppBoundDomains != null) {
      _limitsNavigationsToAppBoundDomains = _boundaryAs<bool>(
        raw_limitsNavigationsToAppBoundDomains,
        limitsNavigationsToAppBoundDomainsPointer,
        violations,
      );
    }
    final Object? raw_useOnNavigationResponse =
        rawMap['useOnNavigationResponse'];
    bool? _useOnNavigationResponse;
    if (raw_useOnNavigationResponse != null) {
      _useOnNavigationResponse = _boundaryAs<bool>(
        raw_useOnNavigationResponse,
        useOnNavigationResponsePointer,
        violations,
      );
    }
    final Object? raw_applePayAPIEnabled = rawMap['applePayAPIEnabled'];
    bool? _applePayAPIEnabled;
    if (raw_applePayAPIEnabled != null) {
      _applePayAPIEnabled = _boundaryAs<bool>(
        raw_applePayAPIEnabled,
        applePayAPIEnabledPointer,
        violations,
      );
    }
    final Object? raw_allowingReadAccessTo = rawMap['allowingReadAccessTo'];
    String? _allowingReadAccessTo;
    if (raw_allowingReadAccessTo != null) {
      _allowingReadAccessTo = _boundaryAs<String>(
        raw_allowingReadAccessTo,
        allowingReadAccessToPointer,
        violations,
      );
    }
    final Object? raw_disableLongPressContextMenuOnLinks =
        rawMap['disableLongPressContextMenuOnLinks'];
    bool? _disableLongPressContextMenuOnLinks;
    if (raw_disableLongPressContextMenuOnLinks != null) {
      _disableLongPressContextMenuOnLinks = _boundaryAs<bool>(
        raw_disableLongPressContextMenuOnLinks,
        disableLongPressContextMenuOnLinksPointer,
        violations,
      );
    }
    final Object? raw_disableInputAccessoryView =
        rawMap['disableInputAccessoryView'];
    bool? _disableInputAccessoryView;
    if (raw_disableInputAccessoryView != null) {
      _disableInputAccessoryView = _boundaryAs<bool>(
        raw_disableInputAccessoryView,
        disableInputAccessoryViewPointer,
        violations,
      );
    }
    final Object? raw_underPageBackgroundColor =
        rawMap['underPageBackgroundColor'];
    int? _underPageBackgroundColor;
    if (raw_underPageBackgroundColor != null) {
      _underPageBackgroundColor = _boundaryAs<int>(
        raw_underPageBackgroundColor,
        underPageBackgroundColorPointer,
        violations,
      );
    }
    final Object? raw_isTextInteractionEnabled =
        rawMap['isTextInteractionEnabled'];
    bool? _isTextInteractionEnabled;
    if (raw_isTextInteractionEnabled != null) {
      _isTextInteractionEnabled = _boundaryAs<bool>(
        raw_isTextInteractionEnabled,
        isTextInteractionEnabledPointer,
        violations,
      );
    }
    final Object? raw_isSiteSpecificQuirksModeEnabled =
        rawMap['isSiteSpecificQuirksModeEnabled'];
    bool? _isSiteSpecificQuirksModeEnabled;
    if (raw_isSiteSpecificQuirksModeEnabled != null) {
      _isSiteSpecificQuirksModeEnabled = _boundaryAs<bool>(
        raw_isSiteSpecificQuirksModeEnabled,
        isSiteSpecificQuirksModeEnabledPointer,
        violations,
      );
    }
    final Object? raw_upgradeKnownHostsToHTTPS =
        rawMap['upgradeKnownHostsToHTTPS'];
    bool? _upgradeKnownHostsToHTTPS;
    if (raw_upgradeKnownHostsToHTTPS != null) {
      _upgradeKnownHostsToHTTPS = _boundaryAs<bool>(
        raw_upgradeKnownHostsToHTTPS,
        upgradeKnownHostsToHTTPSPointer,
        violations,
      );
    }
    final Object? raw_isElementFullscreenEnabled =
        rawMap['isElementFullscreenEnabled'];
    bool? _isElementFullscreenEnabled;
    if (raw_isElementFullscreenEnabled != null) {
      _isElementFullscreenEnabled = _boundaryAs<bool>(
        raw_isElementFullscreenEnabled,
        isElementFullscreenEnabledPointer,
        violations,
      );
    }
    final Object? raw_isFindInteractionEnabled =
        rawMap['isFindInteractionEnabled'];
    bool? _isFindInteractionEnabled;
    if (raw_isFindInteractionEnabled != null) {
      _isFindInteractionEnabled = _boundaryAs<bool>(
        raw_isFindInteractionEnabled,
        isFindInteractionEnabledPointer,
        violations,
      );
    }
    final Object? raw_minimumViewportInset = rawMap['minimumViewportInset'];
    List<double>? _minimumViewportInset;
    if (raw_minimumViewportInset != null) {
      final list_minimumViewportInset = _boundaryList(
        raw_minimumViewportInset,
        minimumViewportInsetPointer,
        violations,
      );
      if (list_minimumViewportInset != null) {
        final decoded_minimumViewportInset = <double>[];
        for (var i = 0; i < list_minimumViewportInset.length; i++) {
          final path_minimumViewportInset =
              minimumViewportInsetPointer + '[$i]';
          final element_minimumViewportInset = _boundaryDouble(
            list_minimumViewportInset[i],
            path_minimumViewportInset,
            violations,
          );
          if (element_minimumViewportInset != null) {
            decoded_minimumViewportInset.add(element_minimumViewportInset);
          }
        }
        _minimumViewportInset = decoded_minimumViewportInset;
      }
    }
    final Object? raw_maximumViewportInset = rawMap['maximumViewportInset'];
    List<double>? _maximumViewportInset;
    if (raw_maximumViewportInset != null) {
      final list_maximumViewportInset = _boundaryList(
        raw_maximumViewportInset,
        maximumViewportInsetPointer,
        violations,
      );
      if (list_maximumViewportInset != null) {
        final decoded_maximumViewportInset = <double>[];
        for (var i = 0; i < list_maximumViewportInset.length; i++) {
          final path_maximumViewportInset =
              maximumViewportInsetPointer + '[$i]';
          final element_maximumViewportInset = _boundaryDouble(
            list_maximumViewportInset[i],
            path_maximumViewportInset,
            violations,
          );
          if (element_maximumViewportInset != null) {
            decoded_maximumViewportInset.add(element_maximumViewportInset);
          }
        }
        _maximumViewportInset = decoded_maximumViewportInset;
      }
    }
    final Object? raw_isInspectable = rawMap['isInspectable'];
    bool? _isInspectable;
    if (raw_isInspectable != null) {
      _isInspectable = _boundaryAs<bool>(
        raw_isInspectable,
        isInspectablePointer,
        violations,
      );
    }
    final Object? raw_shouldPrintBackgrounds = rawMap['shouldPrintBackgrounds'];
    bool? _shouldPrintBackgrounds;
    if (raw_shouldPrintBackgrounds != null) {
      _shouldPrintBackgrounds = _boundaryAs<bool>(
        raw_shouldPrintBackgrounds,
        shouldPrintBackgroundsPointer,
        violations,
      );
    }
    final Object? raw_allowBackgroundAudioPlaying =
        rawMap['allowBackgroundAudioPlaying'];
    bool? _allowBackgroundAudioPlaying;
    if (raw_allowBackgroundAudioPlaying != null) {
      _allowBackgroundAudioPlaying = _boundaryAs<bool>(
        raw_allowBackgroundAudioPlaying,
        allowBackgroundAudioPlayingPointer,
        violations,
      );
    }
    final Object? raw_webViewAssetLoader = rawMap['webViewAssetLoader'];
    String? _webViewAssetLoader;
    if (raw_webViewAssetLoader != null) {
      _webViewAssetLoader = _boundaryAs<String>(
        raw_webViewAssetLoader,
        webViewAssetLoaderPointer,
        violations,
      );
    }
    final Object? raw_iframeAllow = rawMap['iframeAllow'];
    String? _iframeAllow;
    if (raw_iframeAllow != null) {
      _iframeAllow = _boundaryAs<String>(
        raw_iframeAllow,
        iframeAllowPointer,
        violations,
      );
    }
    final Object? raw_iframeAllowFullscreen = rawMap['iframeAllowFullscreen'];
    bool? _iframeAllowFullscreen;
    if (raw_iframeAllowFullscreen != null) {
      _iframeAllowFullscreen = _boundaryAs<bool>(
        raw_iframeAllowFullscreen,
        iframeAllowFullscreenPointer,
        violations,
      );
    }
    final Object? raw_iframeSandbox = rawMap['iframeSandbox'];
    List<String>? _iframeSandbox;
    if (raw_iframeSandbox != null) {
      final list_iframeSandbox = _boundaryList(
        raw_iframeSandbox,
        iframeSandboxPointer,
        violations,
      );
      if (list_iframeSandbox != null) {
        final decoded_iframeSandbox = <String>[];
        for (var i = 0; i < list_iframeSandbox.length; i++) {
          final path_iframeSandbox = iframeSandboxPointer + '[$i]';
          final element_iframeSandbox = _boundaryAs<String>(
            list_iframeSandbox[i],
            path_iframeSandbox,
            violations,
          );
          if (element_iframeSandbox != null) {
            decoded_iframeSandbox.add(element_iframeSandbox);
          }
        }
        _iframeSandbox = decoded_iframeSandbox;
      }
    }
    final Object? raw_iframeReferrerPolicy = rawMap['iframeReferrerPolicy'];
    String? _iframeReferrerPolicy;
    if (raw_iframeReferrerPolicy != null) {
      _iframeReferrerPolicy = _boundaryAs<String>(
        raw_iframeReferrerPolicy,
        iframeReferrerPolicyPointer,
        violations,
      );
    }
    final Object? raw_iframeName = rawMap['iframeName'];
    String? _iframeName;
    if (raw_iframeName != null) {
      _iframeName = _boundaryAs<String>(
        raw_iframeName,
        iframeNamePointer,
        violations,
      );
    }
    final Object? raw_iframeCsp = rawMap['iframeCsp'];
    String? _iframeCsp;
    if (raw_iframeCsp != null) {
      _iframeCsp = _boundaryAs<String>(
        raw_iframeCsp,
        iframeCspPointer,
        violations,
      );
    }
    final Object? raw_dismissDialogues = rawMap['dismissDialogues'];
    bool? _dismissDialogues;
    if (raw_dismissDialogues != null) {
      _dismissDialogues = _boundaryAs<bool>(
        raw_dismissDialogues,
        dismissDialoguesPointer,
        violations,
      );
    }
    final Object? raw_consoleLogEnabled = rawMap['consoleLogEnabled'];
    bool? _consoleLogEnabled;
    if (raw_consoleLogEnabled != null) {
      _consoleLogEnabled = _boundaryAs<bool>(
        raw_consoleLogEnabled,
        consoleLogEnabledPointer,
        violations,
      );
    }
    final Object? raw_passkeyBridgeEnabled = rawMap['passkeyBridgeEnabled'];
    bool? _passkeyBridgeEnabled;
    if (raw_passkeyBridgeEnabled != null) {
      _passkeyBridgeEnabled = _boundaryAs<bool>(
        raw_passkeyBridgeEnabled,
        passkeyBridgeEnabledPointer,
        violations,
      );
    }
    final Object? raw_insetsForWebContentToIgnore =
        rawMap['insetsForWebContentToIgnore'];
    List<String>? _insetsForWebContentToIgnore;
    if (raw_insetsForWebContentToIgnore != null) {
      final list_insetsForWebContentToIgnore = _boundaryList(
        raw_insetsForWebContentToIgnore,
        insetsForWebContentToIgnorePointer,
        violations,
      );
      if (list_insetsForWebContentToIgnore != null) {
        final decoded_insetsForWebContentToIgnore = <String>[];
        for (var i = 0; i < list_insetsForWebContentToIgnore.length; i++) {
          final path_insetsForWebContentToIgnore =
              insetsForWebContentToIgnorePointer + '[$i]';
          final element_insetsForWebContentToIgnore = _boundaryAs<String>(
            list_insetsForWebContentToIgnore[i],
            path_insetsForWebContentToIgnore,
            violations,
          );
          if (element_insetsForWebContentToIgnore != null) {
            decoded_insetsForWebContentToIgnore.add(
              element_insetsForWebContentToIgnore,
            );
          }
        }
        _insetsForWebContentToIgnore = decoded_insetsForWebContentToIgnore;
      }
    }
    final Object? raw_useNetworkCapture = rawMap['useNetworkCapture'];
    bool? _useNetworkCapture;
    if (raw_useNetworkCapture != null) {
      _useNetworkCapture = _boundaryAs<bool>(
        raw_useNetworkCapture,
        useNetworkCapturePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureMaxBodySize =
        rawMap['networkCaptureMaxBodySize'];
    int? _networkCaptureMaxBodySize;
    if (raw_networkCaptureMaxBodySize != null) {
      _networkCaptureMaxBodySize = _boundaryAs<int>(
        raw_networkCaptureMaxBodySize,
        networkCaptureMaxBodySizePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureBodies = rawMap['networkCaptureBodies'];
    bool? _networkCaptureBodies;
    if (raw_networkCaptureBodies != null) {
      _networkCaptureBodies = _boundaryAs<bool>(
        raw_networkCaptureBodies,
        networkCaptureBodiesPointer,
        violations,
      );
    }
    final Object? raw_networkCaptureBinaryBodies =
        rawMap['networkCaptureBinaryBodies'];
    bool? _networkCaptureBinaryBodies;
    if (raw_networkCaptureBinaryBodies != null) {
      _networkCaptureBinaryBodies = _boundaryAs<bool>(
        raw_networkCaptureBinaryBodies,
        networkCaptureBinaryBodiesPointer,
        violations,
      );
    }
    final Object? raw_networkCaptureUrlPatterns =
        rawMap['networkCaptureUrlPatterns'];
    List<String>? _networkCaptureUrlPatterns;
    if (raw_networkCaptureUrlPatterns != null) {
      final list_networkCaptureUrlPatterns = _boundaryList(
        raw_networkCaptureUrlPatterns,
        networkCaptureUrlPatternsPointer,
        violations,
      );
      if (list_networkCaptureUrlPatterns != null) {
        final decoded_networkCaptureUrlPatterns = <String>[];
        for (var i = 0; i < list_networkCaptureUrlPatterns.length; i++) {
          final path_networkCaptureUrlPatterns =
              networkCaptureUrlPatternsPointer + '[$i]';
          final element_networkCaptureUrlPatterns = _boundaryAs<String>(
            list_networkCaptureUrlPatterns[i],
            path_networkCaptureUrlPatterns,
            violations,
          );
          if (element_networkCaptureUrlPatterns != null) {
            decoded_networkCaptureUrlPatterns.add(
              element_networkCaptureUrlPatterns,
            );
          }
        }
        _networkCaptureUrlPatterns = decoded_networkCaptureUrlPatterns;
      }
    }
    final Object? raw_networkCaptureUrlPatternType =
        rawMap['networkCaptureUrlPatternType'];
    String? _networkCaptureUrlPatternType;
    if (raw_networkCaptureUrlPatternType != null) {
      _networkCaptureUrlPatternType = _boundaryAs<String>(
        raw_networkCaptureUrlPatternType,
        networkCaptureUrlPatternTypePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureResourceTypes =
        rawMap['networkCaptureResourceTypes'];
    List<String>? _networkCaptureResourceTypes;
    if (raw_networkCaptureResourceTypes != null) {
      final list_networkCaptureResourceTypes = _boundaryList(
        raw_networkCaptureResourceTypes,
        networkCaptureResourceTypesPointer,
        violations,
      );
      if (list_networkCaptureResourceTypes != null) {
        final decoded_networkCaptureResourceTypes = <String>[];
        for (var i = 0; i < list_networkCaptureResourceTypes.length; i++) {
          final path_networkCaptureResourceTypes =
              networkCaptureResourceTypesPointer + '[$i]';
          final element_networkCaptureResourceTypes = _boundaryAs<String>(
            list_networkCaptureResourceTypes[i],
            path_networkCaptureResourceTypes,
            violations,
          );
          if (element_networkCaptureResourceTypes != null) {
            decoded_networkCaptureResourceTypes.add(
              element_networkCaptureResourceTypes,
            );
          }
        }
        _networkCaptureResourceTypes = decoded_networkCaptureResourceTypes;
      }
    }
    final Object? raw_networkCaptureMimeTypes =
        rawMap['networkCaptureMimeTypes'];
    List<String>? _networkCaptureMimeTypes;
    if (raw_networkCaptureMimeTypes != null) {
      final list_networkCaptureMimeTypes = _boundaryList(
        raw_networkCaptureMimeTypes,
        networkCaptureMimeTypesPointer,
        violations,
      );
      if (list_networkCaptureMimeTypes != null) {
        final decoded_networkCaptureMimeTypes = <String>[];
        for (var i = 0; i < list_networkCaptureMimeTypes.length; i++) {
          final path_networkCaptureMimeTypes =
              networkCaptureMimeTypesPointer + '[$i]';
          final element_networkCaptureMimeTypes = _boundaryAs<String>(
            list_networkCaptureMimeTypes[i],
            path_networkCaptureMimeTypes,
            violations,
          );
          if (element_networkCaptureMimeTypes != null) {
            decoded_networkCaptureMimeTypes.add(
              element_networkCaptureMimeTypes,
            );
          }
        }
        _networkCaptureMimeTypes = decoded_networkCaptureMimeTypes;
      }
    }
    final Object? raw_networkCapture = rawMap['networkCapture'];
    String? _networkCapture;
    if (raw_networkCapture != null) {
      _networkCapture = _boundaryAs<String>(
        raw_networkCapture,
        networkCapturePointer,
        violations,
      );
    }
    final Object? raw_backgroundColor = rawMap['backgroundColor'];
    int? _backgroundColor;
    if (raw_backgroundColor != null) {
      _backgroundColor = _boundaryAs<int>(
        raw_backgroundColor,
        backgroundColorPointer,
        violations,
      );
    }
    final Object? raw_debuggingEnabled = rawMap['debuggingEnabled'];
    bool? _debuggingEnabled;
    if (raw_debuggingEnabled != null) {
      _debuggingEnabled = _boundaryAs<bool>(
        raw_debuggingEnabled,
        debuggingEnabledPointer,
        violations,
      );
    }
    final Object? raw_bridgeEnabled = rawMap['bridgeEnabled'];
    bool? _bridgeEnabled;
    if (raw_bridgeEnabled != null) {
      _bridgeEnabled = _boundaryAs<bool>(
        raw_bridgeEnabled,
        bridgeEnabledPointer,
        violations,
      );
    }
    final Object? raw_bridgeAllowedOrigins = rawMap['bridgeAllowedOrigins'];
    List<String>? _bridgeAllowedOrigins;
    if (raw_bridgeAllowedOrigins != null) {
      final list_bridgeAllowedOrigins = _boundaryList(
        raw_bridgeAllowedOrigins,
        bridgeAllowedOriginsPointer,
        violations,
      );
      if (list_bridgeAllowedOrigins != null) {
        final decoded_bridgeAllowedOrigins = <String>[];
        for (var i = 0; i < list_bridgeAllowedOrigins.length; i++) {
          final path_bridgeAllowedOrigins =
              bridgeAllowedOriginsPointer + '[$i]';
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
    }
    final Object? raw_captureEnabled = rawMap['captureEnabled'];
    bool? _captureEnabled;
    if (raw_captureEnabled != null) {
      _captureEnabled = _boundaryAs<bool>(
        raw_captureEnabled,
        captureEnabledPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewSettingsProfile>(
        targetType: 'WebViewSettingsProfile',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewSettingsProfile>(
      WebViewSettingsProfile.fromTrusted(
        useShouldOverrideUrlLoading: _useShouldOverrideUrlLoading,
        useOnLoadResource: _useOnLoadResource,
        useOnDownloadStart: _useOnDownloadStart,
        userAgent: _userAgent,
        applicationNameForUserAgent: _applicationNameForUserAgent,
        javaScriptEnabled: _javaScriptEnabled,
        javaScriptCanOpenWindowsAutomatically:
            _javaScriptCanOpenWindowsAutomatically,
        mediaPlaybackRequiresUserGesture: _mediaPlaybackRequiresUserGesture,
        minimumFontSize: _minimumFontSize,
        verticalScrollBarEnabled: _verticalScrollBarEnabled,
        horizontalScrollBarEnabled: _horizontalScrollBarEnabled,
        resourceCustomSchemes: _resourceCustomSchemes,
        contentBlockers: _contentBlockers,
        preferredContentMode: _preferredContentMode,
        useShouldInterceptAjaxRequest: _useShouldInterceptAjaxRequest,
        interceptOnlyAsyncAjaxRequests: _interceptOnlyAsyncAjaxRequests,
        useShouldInterceptFetchRequest: _useShouldInterceptFetchRequest,
        incognito: _incognito,
        persistentStoreIdentifier: _persistentStoreIdentifier,
        cacheEnabled: _cacheEnabled,
        transparentBackground: _transparentBackground,
        disableVerticalScroll: _disableVerticalScroll,
        disableHorizontalScroll: _disableHorizontalScroll,
        disableContextMenu: _disableContextMenu,
        stylusHandwritingEnabled: _stylusHandwritingEnabled,
        supportZoom: _supportZoom,
        allowFileAccessFromFileURLs: _allowFileAccessFromFileURLs,
        allowUniversalAccessFromFileURLs: _allowUniversalAccessFromFileURLs,
        builtInZoomControls: _builtInZoomControls,
        displayZoomControls: _displayZoomControls,
        databaseEnabled: _databaseEnabled,
        domStorageEnabled: _domStorageEnabled,
        useWideViewPort: _useWideViewPort,
        safeBrowsingEnabled: _safeBrowsingEnabled,
        mixedContentMode: _mixedContentMode,
        allowContentAccess: _allowContentAccess,
        allowFileAccess: _allowFileAccess,
        blockNetworkImage: _blockNetworkImage,
        blockNetworkLoads: _blockNetworkLoads,
        cacheMode: _cacheMode,
        cursiveFontFamily: _cursiveFontFamily,
        defaultFixedFontSize: _defaultFixedFontSize,
        defaultFontSize: _defaultFontSize,
        defaultTextEncodingName: _defaultTextEncodingName,
        disabledActionModeMenuItems: _disabledActionModeMenuItems,
        fantasyFontFamily: _fantasyFontFamily,
        fixedFontFamily: _fixedFontFamily,
        forceDark: _forceDark,
        forceDarkStrategy: _forceDarkStrategy,
        geolocationEnabled: _geolocationEnabled,
        layoutAlgorithm: _layoutAlgorithm,
        loadWithOverviewMode: _loadWithOverviewMode,
        loadsImagesAutomatically: _loadsImagesAutomatically,
        minimumLogicalFontSize: _minimumLogicalFontSize,
        needInitialFocus: _needInitialFocus,
        offscreenPreRaster: _offscreenPreRaster,
        sansSerifFontFamily: _sansSerifFontFamily,
        serifFontFamily: _serifFontFamily,
        standardFontFamily: _standardFontFamily,
        saveFormData: _saveFormData,
        thirdPartyCookiesEnabled: _thirdPartyCookiesEnabled,
        hardwareAcceleration: _hardwareAcceleration,
        initialScale: _initialScale,
        supportMultipleWindows: _supportMultipleWindows,
        regexToCancelSubFramesLoading: _regexToCancelSubFramesLoading,
        regexToCancelOverrideUrlLoading: _regexToCancelOverrideUrlLoading,
        useHybridComposition: _useHybridComposition,
        useShouldInterceptRequest: _useShouldInterceptRequest,
        useOnRenderProcessGone: _useOnRenderProcessGone,
        overScrollMode: _overScrollMode,
        networkAvailable: _networkAvailable,
        scrollBarStyle: _scrollBarStyle,
        verticalScrollbarPosition: _verticalScrollbarPosition,
        scrollBarDefaultDelayBeforeFade: _scrollBarDefaultDelayBeforeFade,
        scrollbarFadingEnabled: _scrollbarFadingEnabled,
        scrollBarFadeDuration: _scrollBarFadeDuration,
        rendererPriorityPolicy: _rendererPriorityPolicy,
        disableDefaultErrorPage: _disableDefaultErrorPage,
        verticalScrollbarThumbColor: _verticalScrollbarThumbColor,
        verticalScrollbarTrackColor: _verticalScrollbarTrackColor,
        horizontalScrollbarThumbColor: _horizontalScrollbarThumbColor,
        horizontalScrollbarTrackColor: _horizontalScrollbarTrackColor,
        algorithmicDarkeningAllowed: _algorithmicDarkeningAllowed,
        paymentRequestEnabled: _paymentRequestEnabled,
        webAuthenticationSupport: _webAuthenticationSupport,
        enterpriseAuthenticationAppLinkPolicyEnabled:
            _enterpriseAuthenticationAppLinkPolicyEnabled,
        defaultVideoPoster: _defaultVideoPoster,
        requestedWithHeaderOriginAllowList: _requestedWithHeaderOriginAllowList,
        disallowOverScroll: _disallowOverScroll,
        enableViewportScale: _enableViewportScale,
        suppressesIncrementalRendering: _suppressesIncrementalRendering,
        allowsAirPlayForMediaPlayback: _allowsAirPlayForMediaPlayback,
        allowsBackForwardNavigationGestures:
            _allowsBackForwardNavigationGestures,
        allowsLinkPreview: _allowsLinkPreview,
        ignoresViewportScaleLimits: _ignoresViewportScaleLimits,
        allowsInlineMediaPlayback: _allowsInlineMediaPlayback,
        allowsPictureInPictureMediaPlayback:
            _allowsPictureInPictureMediaPlayback,
        isFraudulentWebsiteWarningEnabled: _isFraudulentWebsiteWarningEnabled,
        selectionGranularity: _selectionGranularity,
        dataDetectorTypes: _dataDetectorTypes,
        sharedCookiesEnabled: _sharedCookiesEnabled,
        automaticallyAdjustsScrollIndicatorInsets:
            _automaticallyAdjustsScrollIndicatorInsets,
        accessibilityIgnoresInvertColors: _accessibilityIgnoresInvertColors,
        decelerationRate: _decelerationRate,
        alwaysBounceVertical: _alwaysBounceVertical,
        alwaysBounceHorizontal: _alwaysBounceHorizontal,
        bouncesHorizontally: _bouncesHorizontally,
        bouncesVertically: _bouncesVertically,
        scrollsToTop: _scrollsToTop,
        isPagingEnabled: _isPagingEnabled,
        maximumZoomScale: _maximumZoomScale,
        minimumZoomScale: _minimumZoomScale,
        contentInsetAdjustmentBehavior: _contentInsetAdjustmentBehavior,
        isDirectionalLockEnabled: _isDirectionalLockEnabled,
        mediaType: _mediaType,
        pageZoom: _pageZoom,
        limitsNavigationsToAppBoundDomains: _limitsNavigationsToAppBoundDomains,
        useOnNavigationResponse: _useOnNavigationResponse,
        applePayAPIEnabled: _applePayAPIEnabled,
        allowingReadAccessTo: _allowingReadAccessTo,
        disableLongPressContextMenuOnLinks: _disableLongPressContextMenuOnLinks,
        disableInputAccessoryView: _disableInputAccessoryView,
        underPageBackgroundColor: _underPageBackgroundColor,
        isTextInteractionEnabled: _isTextInteractionEnabled,
        isSiteSpecificQuirksModeEnabled: _isSiteSpecificQuirksModeEnabled,
        upgradeKnownHostsToHTTPS: _upgradeKnownHostsToHTTPS,
        isElementFullscreenEnabled: _isElementFullscreenEnabled,
        isFindInteractionEnabled: _isFindInteractionEnabled,
        minimumViewportInset: _minimumViewportInset,
        maximumViewportInset: _maximumViewportInset,
        isInspectable: _isInspectable,
        shouldPrintBackgrounds: _shouldPrintBackgrounds,
        allowBackgroundAudioPlaying: _allowBackgroundAudioPlaying,
        webViewAssetLoader: _webViewAssetLoader,
        iframeAllow: _iframeAllow,
        iframeAllowFullscreen: _iframeAllowFullscreen,
        iframeSandbox: _iframeSandbox,
        iframeReferrerPolicy: _iframeReferrerPolicy,
        iframeName: _iframeName,
        iframeCsp: _iframeCsp,
        dismissDialogues: _dismissDialogues,
        consoleLogEnabled: _consoleLogEnabled,
        passkeyBridgeEnabled: _passkeyBridgeEnabled,
        insetsForWebContentToIgnore: _insetsForWebContentToIgnore,
        useNetworkCapture: _useNetworkCapture,
        networkCaptureMaxBodySize: _networkCaptureMaxBodySize,
        networkCaptureBodies: _networkCaptureBodies,
        networkCaptureBinaryBodies: _networkCaptureBinaryBodies,
        networkCaptureUrlPatterns: _networkCaptureUrlPatterns,
        networkCaptureUrlPatternType: _networkCaptureUrlPatternType,
        networkCaptureResourceTypes: _networkCaptureResourceTypes,
        networkCaptureMimeTypes: _networkCaptureMimeTypes,
        networkCapture: _networkCapture,
        backgroundColor: _backgroundColor,
        debuggingEnabled: _debuggingEnabled,
        bridgeEnabled: _bridgeEnabled,
        bridgeAllowedOrigins: _bridgeAllowedOrigins,
        captureEnabled: _captureEnabled,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewSettingsProfile',
      );
    }
    final map = <String, Object?>{};
    final _useShouldOverrideUrlLoading = this.useShouldOverrideUrlLoading;
    if (_useShouldOverrideUrlLoading != null) {
      map['useShouldOverrideUrlLoading'] = _useShouldOverrideUrlLoading;
    }
    final _useOnLoadResource = this.useOnLoadResource;
    if (_useOnLoadResource != null) {
      map['useOnLoadResource'] = _useOnLoadResource;
    }
    final _useOnDownloadStart = this.useOnDownloadStart;
    if (_useOnDownloadStart != null) {
      map['useOnDownloadStart'] = _useOnDownloadStart;
    }
    final _userAgent = this.userAgent;
    if (_userAgent != null) {
      map['userAgent'] = _userAgent;
    }
    final _applicationNameForUserAgent = this.applicationNameForUserAgent;
    if (_applicationNameForUserAgent != null) {
      map['applicationNameForUserAgent'] = _applicationNameForUserAgent;
    }
    final _javaScriptEnabled = this.javaScriptEnabled;
    if (_javaScriptEnabled != null) {
      map['javaScriptEnabled'] = _javaScriptEnabled;
    }
    final _javaScriptCanOpenWindowsAutomatically =
        this.javaScriptCanOpenWindowsAutomatically;
    if (_javaScriptCanOpenWindowsAutomatically != null) {
      map['javaScriptCanOpenWindowsAutomatically'] =
          _javaScriptCanOpenWindowsAutomatically;
    }
    final _mediaPlaybackRequiresUserGesture =
        this.mediaPlaybackRequiresUserGesture;
    if (_mediaPlaybackRequiresUserGesture != null) {
      map['mediaPlaybackRequiresUserGesture'] =
          _mediaPlaybackRequiresUserGesture;
    }
    final _minimumFontSize = this.minimumFontSize;
    if (_minimumFontSize != null) {
      map['minimumFontSize'] = _minimumFontSize;
    }
    final _verticalScrollBarEnabled = this.verticalScrollBarEnabled;
    if (_verticalScrollBarEnabled != null) {
      map['verticalScrollBarEnabled'] = _verticalScrollBarEnabled;
    }
    final _horizontalScrollBarEnabled = this.horizontalScrollBarEnabled;
    if (_horizontalScrollBarEnabled != null) {
      map['horizontalScrollBarEnabled'] = _horizontalScrollBarEnabled;
    }
    final _resourceCustomSchemes = this.resourceCustomSchemes;
    if (_resourceCustomSchemes != null) {
      map['resourceCustomSchemes'] = _resourceCustomSchemes;
    }
    final _contentBlockers = this.contentBlockers;
    if (_contentBlockers != null) {
      map['contentBlockers'] = _contentBlockers;
    }
    final _preferredContentMode = this.preferredContentMode;
    if (_preferredContentMode != null) {
      map['preferredContentMode'] = _preferredContentMode;
    }
    final _useShouldInterceptAjaxRequest = this.useShouldInterceptAjaxRequest;
    if (_useShouldInterceptAjaxRequest != null) {
      map['useShouldInterceptAjaxRequest'] = _useShouldInterceptAjaxRequest;
    }
    final _interceptOnlyAsyncAjaxRequests = this.interceptOnlyAsyncAjaxRequests;
    if (_interceptOnlyAsyncAjaxRequests != null) {
      map['interceptOnlyAsyncAjaxRequests'] = _interceptOnlyAsyncAjaxRequests;
    }
    final _useShouldInterceptFetchRequest = this.useShouldInterceptFetchRequest;
    if (_useShouldInterceptFetchRequest != null) {
      map['useShouldInterceptFetchRequest'] = _useShouldInterceptFetchRequest;
    }
    final _incognito = this.incognito;
    if (_incognito != null) {
      map['incognito'] = _incognito;
    }
    final _persistentStoreIdentifier = this.persistentStoreIdentifier;
    if (_persistentStoreIdentifier != null) {
      map['persistentStoreIdentifier'] = _persistentStoreIdentifier;
    }
    final _cacheEnabled = this.cacheEnabled;
    if (_cacheEnabled != null) {
      map['cacheEnabled'] = _cacheEnabled;
    }
    final _transparentBackground = this.transparentBackground;
    if (_transparentBackground != null) {
      map['transparentBackground'] = _transparentBackground;
    }
    final _disableVerticalScroll = this.disableVerticalScroll;
    if (_disableVerticalScroll != null) {
      map['disableVerticalScroll'] = _disableVerticalScroll;
    }
    final _disableHorizontalScroll = this.disableHorizontalScroll;
    if (_disableHorizontalScroll != null) {
      map['disableHorizontalScroll'] = _disableHorizontalScroll;
    }
    final _disableContextMenu = this.disableContextMenu;
    if (_disableContextMenu != null) {
      map['disableContextMenu'] = _disableContextMenu;
    }
    final _stylusHandwritingEnabled = this.stylusHandwritingEnabled;
    if (_stylusHandwritingEnabled != null) {
      map['stylusHandwritingEnabled'] = _stylusHandwritingEnabled;
    }
    final _supportZoom = this.supportZoom;
    if (_supportZoom != null) {
      map['supportZoom'] = _supportZoom;
    }
    final _allowFileAccessFromFileURLs = this.allowFileAccessFromFileURLs;
    if (_allowFileAccessFromFileURLs != null) {
      map['allowFileAccessFromFileURLs'] = _allowFileAccessFromFileURLs;
    }
    final _allowUniversalAccessFromFileURLs =
        this.allowUniversalAccessFromFileURLs;
    if (_allowUniversalAccessFromFileURLs != null) {
      map['allowUniversalAccessFromFileURLs'] =
          _allowUniversalAccessFromFileURLs;
    }
    final _builtInZoomControls = this.builtInZoomControls;
    if (_builtInZoomControls != null) {
      map['builtInZoomControls'] = _builtInZoomControls;
    }
    final _displayZoomControls = this.displayZoomControls;
    if (_displayZoomControls != null) {
      map['displayZoomControls'] = _displayZoomControls;
    }
    final _databaseEnabled = this.databaseEnabled;
    if (_databaseEnabled != null) {
      map['databaseEnabled'] = _databaseEnabled;
    }
    final _domStorageEnabled = this.domStorageEnabled;
    if (_domStorageEnabled != null) {
      map['domStorageEnabled'] = _domStorageEnabled;
    }
    final _useWideViewPort = this.useWideViewPort;
    if (_useWideViewPort != null) {
      map['useWideViewPort'] = _useWideViewPort;
    }
    final _safeBrowsingEnabled = this.safeBrowsingEnabled;
    if (_safeBrowsingEnabled != null) {
      map['safeBrowsingEnabled'] = _safeBrowsingEnabled;
    }
    final _mixedContentMode = this.mixedContentMode;
    if (_mixedContentMode != null) {
      map['mixedContentMode'] = _mixedContentMode;
    }
    final _allowContentAccess = this.allowContentAccess;
    if (_allowContentAccess != null) {
      map['allowContentAccess'] = _allowContentAccess;
    }
    final _allowFileAccess = this.allowFileAccess;
    if (_allowFileAccess != null) {
      map['allowFileAccess'] = _allowFileAccess;
    }
    final _blockNetworkImage = this.blockNetworkImage;
    if (_blockNetworkImage != null) {
      map['blockNetworkImage'] = _blockNetworkImage;
    }
    final _blockNetworkLoads = this.blockNetworkLoads;
    if (_blockNetworkLoads != null) {
      map['blockNetworkLoads'] = _blockNetworkLoads;
    }
    final _cacheMode = this.cacheMode;
    if (_cacheMode != null) {
      map['cacheMode'] = _cacheMode;
    }
    final _cursiveFontFamily = this.cursiveFontFamily;
    if (_cursiveFontFamily != null) {
      map['cursiveFontFamily'] = _cursiveFontFamily;
    }
    final _defaultFixedFontSize = this.defaultFixedFontSize;
    if (_defaultFixedFontSize != null) {
      map['defaultFixedFontSize'] = _defaultFixedFontSize;
    }
    final _defaultFontSize = this.defaultFontSize;
    if (_defaultFontSize != null) {
      map['defaultFontSize'] = _defaultFontSize;
    }
    final _defaultTextEncodingName = this.defaultTextEncodingName;
    if (_defaultTextEncodingName != null) {
      map['defaultTextEncodingName'] = _defaultTextEncodingName;
    }
    final _disabledActionModeMenuItems = this.disabledActionModeMenuItems;
    if (_disabledActionModeMenuItems != null) {
      map['disabledActionModeMenuItems'] = _disabledActionModeMenuItems;
    }
    final _fantasyFontFamily = this.fantasyFontFamily;
    if (_fantasyFontFamily != null) {
      map['fantasyFontFamily'] = _fantasyFontFamily;
    }
    final _fixedFontFamily = this.fixedFontFamily;
    if (_fixedFontFamily != null) {
      map['fixedFontFamily'] = _fixedFontFamily;
    }
    final _forceDark = this.forceDark;
    if (_forceDark != null) {
      map['forceDark'] = _forceDark;
    }
    final _forceDarkStrategy = this.forceDarkStrategy;
    if (_forceDarkStrategy != null) {
      map['forceDarkStrategy'] = _forceDarkStrategy;
    }
    final _geolocationEnabled = this.geolocationEnabled;
    if (_geolocationEnabled != null) {
      map['geolocationEnabled'] = _geolocationEnabled;
    }
    final _layoutAlgorithm = this.layoutAlgorithm;
    if (_layoutAlgorithm != null) {
      map['layoutAlgorithm'] = _layoutAlgorithm;
    }
    final _loadWithOverviewMode = this.loadWithOverviewMode;
    if (_loadWithOverviewMode != null) {
      map['loadWithOverviewMode'] = _loadWithOverviewMode;
    }
    final _loadsImagesAutomatically = this.loadsImagesAutomatically;
    if (_loadsImagesAutomatically != null) {
      map['loadsImagesAutomatically'] = _loadsImagesAutomatically;
    }
    final _minimumLogicalFontSize = this.minimumLogicalFontSize;
    if (_minimumLogicalFontSize != null) {
      map['minimumLogicalFontSize'] = _minimumLogicalFontSize;
    }
    final _needInitialFocus = this.needInitialFocus;
    if (_needInitialFocus != null) {
      map['needInitialFocus'] = _needInitialFocus;
    }
    final _offscreenPreRaster = this.offscreenPreRaster;
    if (_offscreenPreRaster != null) {
      map['offscreenPreRaster'] = _offscreenPreRaster;
    }
    final _sansSerifFontFamily = this.sansSerifFontFamily;
    if (_sansSerifFontFamily != null) {
      map['sansSerifFontFamily'] = _sansSerifFontFamily;
    }
    final _serifFontFamily = this.serifFontFamily;
    if (_serifFontFamily != null) {
      map['serifFontFamily'] = _serifFontFamily;
    }
    final _standardFontFamily = this.standardFontFamily;
    if (_standardFontFamily != null) {
      map['standardFontFamily'] = _standardFontFamily;
    }
    final _saveFormData = this.saveFormData;
    if (_saveFormData != null) {
      map['saveFormData'] = _saveFormData;
    }
    final _thirdPartyCookiesEnabled = this.thirdPartyCookiesEnabled;
    if (_thirdPartyCookiesEnabled != null) {
      map['thirdPartyCookiesEnabled'] = _thirdPartyCookiesEnabled;
    }
    final _hardwareAcceleration = this.hardwareAcceleration;
    if (_hardwareAcceleration != null) {
      map['hardwareAcceleration'] = _hardwareAcceleration;
    }
    final _initialScale = this.initialScale;
    if (_initialScale != null) {
      map['initialScale'] = _initialScale;
    }
    final _supportMultipleWindows = this.supportMultipleWindows;
    if (_supportMultipleWindows != null) {
      map['supportMultipleWindows'] = _supportMultipleWindows;
    }
    final _regexToCancelSubFramesLoading = this.regexToCancelSubFramesLoading;
    if (_regexToCancelSubFramesLoading != null) {
      map['regexToCancelSubFramesLoading'] = _regexToCancelSubFramesLoading;
    }
    final _regexToCancelOverrideUrlLoading =
        this.regexToCancelOverrideUrlLoading;
    if (_regexToCancelOverrideUrlLoading != null) {
      map['regexToCancelOverrideUrlLoading'] = _regexToCancelOverrideUrlLoading;
    }
    final _useHybridComposition = this.useHybridComposition;
    if (_useHybridComposition != null) {
      map['useHybridComposition'] = _useHybridComposition;
    }
    final _useShouldInterceptRequest = this.useShouldInterceptRequest;
    if (_useShouldInterceptRequest != null) {
      map['useShouldInterceptRequest'] = _useShouldInterceptRequest;
    }
    final _useOnRenderProcessGone = this.useOnRenderProcessGone;
    if (_useOnRenderProcessGone != null) {
      map['useOnRenderProcessGone'] = _useOnRenderProcessGone;
    }
    final _overScrollMode = this.overScrollMode;
    if (_overScrollMode != null) {
      map['overScrollMode'] = _overScrollMode;
    }
    final _networkAvailable = this.networkAvailable;
    if (_networkAvailable != null) {
      map['networkAvailable'] = _networkAvailable;
    }
    final _scrollBarStyle = this.scrollBarStyle;
    if (_scrollBarStyle != null) {
      map['scrollBarStyle'] = _scrollBarStyle;
    }
    final _verticalScrollbarPosition = this.verticalScrollbarPosition;
    if (_verticalScrollbarPosition != null) {
      map['verticalScrollbarPosition'] = _verticalScrollbarPosition;
    }
    final _scrollBarDefaultDelayBeforeFade =
        this.scrollBarDefaultDelayBeforeFade;
    if (_scrollBarDefaultDelayBeforeFade != null) {
      map['scrollBarDefaultDelayBeforeFade'] = _scrollBarDefaultDelayBeforeFade;
    }
    final _scrollbarFadingEnabled = this.scrollbarFadingEnabled;
    if (_scrollbarFadingEnabled != null) {
      map['scrollbarFadingEnabled'] = _scrollbarFadingEnabled;
    }
    final _scrollBarFadeDuration = this.scrollBarFadeDuration;
    if (_scrollBarFadeDuration != null) {
      map['scrollBarFadeDuration'] = _scrollBarFadeDuration;
    }
    final _rendererPriorityPolicy = this.rendererPriorityPolicy;
    if (_rendererPriorityPolicy != null) {
      map['rendererPriorityPolicy'] = _rendererPriorityPolicy;
    }
    final _disableDefaultErrorPage = this.disableDefaultErrorPage;
    if (_disableDefaultErrorPage != null) {
      map['disableDefaultErrorPage'] = _disableDefaultErrorPage;
    }
    final _verticalScrollbarThumbColor = this.verticalScrollbarThumbColor;
    if (_verticalScrollbarThumbColor != null) {
      map['verticalScrollbarThumbColor'] = _verticalScrollbarThumbColor;
    }
    final _verticalScrollbarTrackColor = this.verticalScrollbarTrackColor;
    if (_verticalScrollbarTrackColor != null) {
      map['verticalScrollbarTrackColor'] = _verticalScrollbarTrackColor;
    }
    final _horizontalScrollbarThumbColor = this.horizontalScrollbarThumbColor;
    if (_horizontalScrollbarThumbColor != null) {
      map['horizontalScrollbarThumbColor'] = _horizontalScrollbarThumbColor;
    }
    final _horizontalScrollbarTrackColor = this.horizontalScrollbarTrackColor;
    if (_horizontalScrollbarTrackColor != null) {
      map['horizontalScrollbarTrackColor'] = _horizontalScrollbarTrackColor;
    }
    final _algorithmicDarkeningAllowed = this.algorithmicDarkeningAllowed;
    if (_algorithmicDarkeningAllowed != null) {
      map['algorithmicDarkeningAllowed'] = _algorithmicDarkeningAllowed;
    }
    final _paymentRequestEnabled = this.paymentRequestEnabled;
    if (_paymentRequestEnabled != null) {
      map['paymentRequestEnabled'] = _paymentRequestEnabled;
    }
    final _webAuthenticationSupport = this.webAuthenticationSupport;
    if (_webAuthenticationSupport != null) {
      map['webAuthenticationSupport'] = _webAuthenticationSupport;
    }
    final _enterpriseAuthenticationAppLinkPolicyEnabled =
        this.enterpriseAuthenticationAppLinkPolicyEnabled;
    if (_enterpriseAuthenticationAppLinkPolicyEnabled != null) {
      map['enterpriseAuthenticationAppLinkPolicyEnabled'] =
          _enterpriseAuthenticationAppLinkPolicyEnabled;
    }
    final _defaultVideoPoster = this.defaultVideoPoster;
    if (_defaultVideoPoster != null) {
      map['defaultVideoPoster'] = _defaultVideoPoster;
    }
    final _requestedWithHeaderOriginAllowList =
        this.requestedWithHeaderOriginAllowList;
    if (_requestedWithHeaderOriginAllowList != null) {
      map['requestedWithHeaderOriginAllowList'] =
          _requestedWithHeaderOriginAllowList;
    }
    final _disallowOverScroll = this.disallowOverScroll;
    if (_disallowOverScroll != null) {
      map['disallowOverScroll'] = _disallowOverScroll;
    }
    final _enableViewportScale = this.enableViewportScale;
    if (_enableViewportScale != null) {
      map['enableViewportScale'] = _enableViewportScale;
    }
    final _suppressesIncrementalRendering = this.suppressesIncrementalRendering;
    if (_suppressesIncrementalRendering != null) {
      map['suppressesIncrementalRendering'] = _suppressesIncrementalRendering;
    }
    final _allowsAirPlayForMediaPlayback = this.allowsAirPlayForMediaPlayback;
    if (_allowsAirPlayForMediaPlayback != null) {
      map['allowsAirPlayForMediaPlayback'] = _allowsAirPlayForMediaPlayback;
    }
    final _allowsBackForwardNavigationGestures =
        this.allowsBackForwardNavigationGestures;
    if (_allowsBackForwardNavigationGestures != null) {
      map['allowsBackForwardNavigationGestures'] =
          _allowsBackForwardNavigationGestures;
    }
    final _allowsLinkPreview = this.allowsLinkPreview;
    if (_allowsLinkPreview != null) {
      map['allowsLinkPreview'] = _allowsLinkPreview;
    }
    final _ignoresViewportScaleLimits = this.ignoresViewportScaleLimits;
    if (_ignoresViewportScaleLimits != null) {
      map['ignoresViewportScaleLimits'] = _ignoresViewportScaleLimits;
    }
    final _allowsInlineMediaPlayback = this.allowsInlineMediaPlayback;
    if (_allowsInlineMediaPlayback != null) {
      map['allowsInlineMediaPlayback'] = _allowsInlineMediaPlayback;
    }
    final _allowsPictureInPictureMediaPlayback =
        this.allowsPictureInPictureMediaPlayback;
    if (_allowsPictureInPictureMediaPlayback != null) {
      map['allowsPictureInPictureMediaPlayback'] =
          _allowsPictureInPictureMediaPlayback;
    }
    final _isFraudulentWebsiteWarningEnabled =
        this.isFraudulentWebsiteWarningEnabled;
    if (_isFraudulentWebsiteWarningEnabled != null) {
      map['isFraudulentWebsiteWarningEnabled'] =
          _isFraudulentWebsiteWarningEnabled;
    }
    final _selectionGranularity = this.selectionGranularity;
    if (_selectionGranularity != null) {
      map['selectionGranularity'] = _selectionGranularity;
    }
    final _dataDetectorTypes = this.dataDetectorTypes;
    if (_dataDetectorTypes != null) {
      map['dataDetectorTypes'] = _dataDetectorTypes;
    }
    final _sharedCookiesEnabled = this.sharedCookiesEnabled;
    if (_sharedCookiesEnabled != null) {
      map['sharedCookiesEnabled'] = _sharedCookiesEnabled;
    }
    final _automaticallyAdjustsScrollIndicatorInsets =
        this.automaticallyAdjustsScrollIndicatorInsets;
    if (_automaticallyAdjustsScrollIndicatorInsets != null) {
      map['automaticallyAdjustsScrollIndicatorInsets'] =
          _automaticallyAdjustsScrollIndicatorInsets;
    }
    final _accessibilityIgnoresInvertColors =
        this.accessibilityIgnoresInvertColors;
    if (_accessibilityIgnoresInvertColors != null) {
      map['accessibilityIgnoresInvertColors'] =
          _accessibilityIgnoresInvertColors;
    }
    final _decelerationRate = this.decelerationRate;
    if (_decelerationRate != null) {
      map['decelerationRate'] = _decelerationRate;
    }
    final _alwaysBounceVertical = this.alwaysBounceVertical;
    if (_alwaysBounceVertical != null) {
      map['alwaysBounceVertical'] = _alwaysBounceVertical;
    }
    final _alwaysBounceHorizontal = this.alwaysBounceHorizontal;
    if (_alwaysBounceHorizontal != null) {
      map['alwaysBounceHorizontal'] = _alwaysBounceHorizontal;
    }
    final _bouncesHorizontally = this.bouncesHorizontally;
    if (_bouncesHorizontally != null) {
      map['bouncesHorizontally'] = _bouncesHorizontally;
    }
    final _bouncesVertically = this.bouncesVertically;
    if (_bouncesVertically != null) {
      map['bouncesVertically'] = _bouncesVertically;
    }
    final _scrollsToTop = this.scrollsToTop;
    if (_scrollsToTop != null) {
      map['scrollsToTop'] = _scrollsToTop;
    }
    final _isPagingEnabled = this.isPagingEnabled;
    if (_isPagingEnabled != null) {
      map['isPagingEnabled'] = _isPagingEnabled;
    }
    final _maximumZoomScale = this.maximumZoomScale;
    if (_maximumZoomScale != null) {
      map['maximumZoomScale'] = _maximumZoomScale;
    }
    final _minimumZoomScale = this.minimumZoomScale;
    if (_minimumZoomScale != null) {
      map['minimumZoomScale'] = _minimumZoomScale;
    }
    final _contentInsetAdjustmentBehavior = this.contentInsetAdjustmentBehavior;
    if (_contentInsetAdjustmentBehavior != null) {
      map['contentInsetAdjustmentBehavior'] = _contentInsetAdjustmentBehavior;
    }
    final _isDirectionalLockEnabled = this.isDirectionalLockEnabled;
    if (_isDirectionalLockEnabled != null) {
      map['isDirectionalLockEnabled'] = _isDirectionalLockEnabled;
    }
    final _mediaType = this.mediaType;
    if (_mediaType != null) {
      map['mediaType'] = _mediaType;
    }
    final _pageZoom = this.pageZoom;
    if (_pageZoom != null) {
      map['pageZoom'] = _pageZoom;
    }
    final _limitsNavigationsToAppBoundDomains =
        this.limitsNavigationsToAppBoundDomains;
    if (_limitsNavigationsToAppBoundDomains != null) {
      map['limitsNavigationsToAppBoundDomains'] =
          _limitsNavigationsToAppBoundDomains;
    }
    final _useOnNavigationResponse = this.useOnNavigationResponse;
    if (_useOnNavigationResponse != null) {
      map['useOnNavigationResponse'] = _useOnNavigationResponse;
    }
    final _applePayAPIEnabled = this.applePayAPIEnabled;
    if (_applePayAPIEnabled != null) {
      map['applePayAPIEnabled'] = _applePayAPIEnabled;
    }
    final _allowingReadAccessTo = this.allowingReadAccessTo;
    if (_allowingReadAccessTo != null) {
      map['allowingReadAccessTo'] = _allowingReadAccessTo;
    }
    final _disableLongPressContextMenuOnLinks =
        this.disableLongPressContextMenuOnLinks;
    if (_disableLongPressContextMenuOnLinks != null) {
      map['disableLongPressContextMenuOnLinks'] =
          _disableLongPressContextMenuOnLinks;
    }
    final _disableInputAccessoryView = this.disableInputAccessoryView;
    if (_disableInputAccessoryView != null) {
      map['disableInputAccessoryView'] = _disableInputAccessoryView;
    }
    final _underPageBackgroundColor = this.underPageBackgroundColor;
    if (_underPageBackgroundColor != null) {
      map['underPageBackgroundColor'] = _underPageBackgroundColor;
    }
    final _isTextInteractionEnabled = this.isTextInteractionEnabled;
    if (_isTextInteractionEnabled != null) {
      map['isTextInteractionEnabled'] = _isTextInteractionEnabled;
    }
    final _isSiteSpecificQuirksModeEnabled =
        this.isSiteSpecificQuirksModeEnabled;
    if (_isSiteSpecificQuirksModeEnabled != null) {
      map['isSiteSpecificQuirksModeEnabled'] = _isSiteSpecificQuirksModeEnabled;
    }
    final _upgradeKnownHostsToHTTPS = this.upgradeKnownHostsToHTTPS;
    if (_upgradeKnownHostsToHTTPS != null) {
      map['upgradeKnownHostsToHTTPS'] = _upgradeKnownHostsToHTTPS;
    }
    final _isElementFullscreenEnabled = this.isElementFullscreenEnabled;
    if (_isElementFullscreenEnabled != null) {
      map['isElementFullscreenEnabled'] = _isElementFullscreenEnabled;
    }
    final _isFindInteractionEnabled = this.isFindInteractionEnabled;
    if (_isFindInteractionEnabled != null) {
      map['isFindInteractionEnabled'] = _isFindInteractionEnabled;
    }
    final _minimumViewportInset = this.minimumViewportInset;
    if (_minimumViewportInset != null) {
      map['minimumViewportInset'] = _minimumViewportInset;
    }
    final _maximumViewportInset = this.maximumViewportInset;
    if (_maximumViewportInset != null) {
      map['maximumViewportInset'] = _maximumViewportInset;
    }
    final _isInspectable = this.isInspectable;
    if (_isInspectable != null) {
      map['isInspectable'] = _isInspectable;
    }
    final _shouldPrintBackgrounds = this.shouldPrintBackgrounds;
    if (_shouldPrintBackgrounds != null) {
      map['shouldPrintBackgrounds'] = _shouldPrintBackgrounds;
    }
    final _allowBackgroundAudioPlaying = this.allowBackgroundAudioPlaying;
    if (_allowBackgroundAudioPlaying != null) {
      map['allowBackgroundAudioPlaying'] = _allowBackgroundAudioPlaying;
    }
    final _webViewAssetLoader = this.webViewAssetLoader;
    if (_webViewAssetLoader != null) {
      map['webViewAssetLoader'] = _webViewAssetLoader;
    }
    final _iframeAllow = this.iframeAllow;
    if (_iframeAllow != null) {
      map['iframeAllow'] = _iframeAllow;
    }
    final _iframeAllowFullscreen = this.iframeAllowFullscreen;
    if (_iframeAllowFullscreen != null) {
      map['iframeAllowFullscreen'] = _iframeAllowFullscreen;
    }
    final _iframeSandbox = this.iframeSandbox;
    if (_iframeSandbox != null) {
      map['iframeSandbox'] = _iframeSandbox;
    }
    final _iframeReferrerPolicy = this.iframeReferrerPolicy;
    if (_iframeReferrerPolicy != null) {
      map['iframeReferrerPolicy'] = _iframeReferrerPolicy;
    }
    final _iframeName = this.iframeName;
    if (_iframeName != null) {
      map['iframeName'] = _iframeName;
    }
    final _iframeCsp = this.iframeCsp;
    if (_iframeCsp != null) {
      map['iframeCsp'] = _iframeCsp;
    }
    final _dismissDialogues = this.dismissDialogues;
    if (_dismissDialogues != null) {
      map['dismissDialogues'] = _dismissDialogues;
    }
    final _consoleLogEnabled = this.consoleLogEnabled;
    if (_consoleLogEnabled != null) {
      map['consoleLogEnabled'] = _consoleLogEnabled;
    }
    final _passkeyBridgeEnabled = this.passkeyBridgeEnabled;
    if (_passkeyBridgeEnabled != null) {
      map['passkeyBridgeEnabled'] = _passkeyBridgeEnabled;
    }
    final _insetsForWebContentToIgnore = this.insetsForWebContentToIgnore;
    if (_insetsForWebContentToIgnore != null) {
      map['insetsForWebContentToIgnore'] = _insetsForWebContentToIgnore;
    }
    final _useNetworkCapture = this.useNetworkCapture;
    if (_useNetworkCapture != null) {
      map['useNetworkCapture'] = _useNetworkCapture;
    }
    final _networkCaptureMaxBodySize = this.networkCaptureMaxBodySize;
    if (_networkCaptureMaxBodySize != null) {
      map['networkCaptureMaxBodySize'] = _networkCaptureMaxBodySize;
    }
    final _networkCaptureBodies = this.networkCaptureBodies;
    if (_networkCaptureBodies != null) {
      map['networkCaptureBodies'] = _networkCaptureBodies;
    }
    final _networkCaptureBinaryBodies = this.networkCaptureBinaryBodies;
    if (_networkCaptureBinaryBodies != null) {
      map['networkCaptureBinaryBodies'] = _networkCaptureBinaryBodies;
    }
    final _networkCaptureUrlPatterns = this.networkCaptureUrlPatterns;
    if (_networkCaptureUrlPatterns != null) {
      map['networkCaptureUrlPatterns'] = _networkCaptureUrlPatterns;
    }
    final _networkCaptureUrlPatternType = this.networkCaptureUrlPatternType;
    if (_networkCaptureUrlPatternType != null) {
      map['networkCaptureUrlPatternType'] = _networkCaptureUrlPatternType;
    }
    final _networkCaptureResourceTypes = this.networkCaptureResourceTypes;
    if (_networkCaptureResourceTypes != null) {
      map['networkCaptureResourceTypes'] = _networkCaptureResourceTypes;
    }
    final _networkCaptureMimeTypes = this.networkCaptureMimeTypes;
    if (_networkCaptureMimeTypes != null) {
      map['networkCaptureMimeTypes'] = _networkCaptureMimeTypes;
    }
    final _networkCapture = this.networkCapture;
    if (_networkCapture != null) {
      map['networkCapture'] = _networkCapture;
    }
    final _backgroundColor = this.backgroundColor;
    if (_backgroundColor != null) {
      map['backgroundColor'] = _backgroundColor;
    }
    final _debuggingEnabled = this.debuggingEnabled;
    if (_debuggingEnabled != null) {
      map['debuggingEnabled'] = _debuggingEnabled;
    }
    final _bridgeEnabled = this.bridgeEnabled;
    if (_bridgeEnabled != null) {
      map['bridgeEnabled'] = _bridgeEnabled;
    }
    final _bridgeAllowedOrigins = this.bridgeAllowedOrigins;
    if (_bridgeAllowedOrigins != null) {
      map['bridgeAllowedOrigins'] = _bridgeAllowedOrigins;
    }
    final _captureEnabled = this.captureEnabled;
    if (_captureEnabled != null) {
      map['captureEnabled'] = _captureEnabled;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebViewSettingsProfile> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewSettingsProfile.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewSettingsProfile].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewSettingsProfile, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      useShouldOverrideUrlLoadingPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useShouldOverrideUrlLoadingPointer,
          get: (root) => root.useShouldOverrideUrlLoading,
          set: (root, value) =>
              root.copyWith(useShouldOverrideUrlLoading: value as bool?),
        ),
      useOnLoadResourcePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: useOnLoadResourcePointer,
        get: (root) => root.useOnLoadResource,
        set: (root, value) => root.copyWith(useOnLoadResource: value as bool?),
      ),
      useOnDownloadStartPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: useOnDownloadStartPointer,
        get: (root) => root.useOnDownloadStart,
        set: (root, value) => root.copyWith(useOnDownloadStart: value as bool?),
      ),
      userAgentPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: userAgentPointer,
        get: (root) => root.userAgent,
        set: (root, value) => root.copyWith(userAgent: value as String?),
      ),
      applicationNameForUserAgentPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: applicationNameForUserAgentPointer,
          get: (root) => root.applicationNameForUserAgent,
          set: (root, value) =>
              root.copyWith(applicationNameForUserAgent: value as String?),
        ),
      javaScriptEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: javaScriptEnabledPointer,
        get: (root) => root.javaScriptEnabled,
        set: (root, value) => root.copyWith(javaScriptEnabled: value as bool?),
      ),
      javaScriptCanOpenWindowsAutomaticallyPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: javaScriptCanOpenWindowsAutomaticallyPointer,
          get: (root) => root.javaScriptCanOpenWindowsAutomatically,
          set: (root, value) => root.copyWith(
            javaScriptCanOpenWindowsAutomatically: value as bool?,
          ),
        ),
      mediaPlaybackRequiresUserGesturePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: mediaPlaybackRequiresUserGesturePointer,
          get: (root) => root.mediaPlaybackRequiresUserGesture,
          set: (root, value) =>
              root.copyWith(mediaPlaybackRequiresUserGesture: value as bool?),
        ),
      minimumFontSizePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: minimumFontSizePointer,
        get: (root) => root.minimumFontSize,
        set: (root, value) => root.copyWith(minimumFontSize: value as int?),
      ),
      verticalScrollBarEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: verticalScrollBarEnabledPointer,
          get: (root) => root.verticalScrollBarEnabled,
          set: (root, value) =>
              root.copyWith(verticalScrollBarEnabled: value as bool?),
        ),
      horizontalScrollBarEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: horizontalScrollBarEnabledPointer,
          get: (root) => root.horizontalScrollBarEnabled,
          set: (root, value) =>
              root.copyWith(horizontalScrollBarEnabled: value as bool?),
        ),
      resourceCustomSchemesPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: resourceCustomSchemesPointer,
          get: (root) => root.resourceCustomSchemes,
          set: (root, value) =>
              root.copyWith(resourceCustomSchemes: value as List<String>?),
        ),
      contentBlockersPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: contentBlockersPointer,
        get: (root) => root.contentBlockers,
        set: (root, value) =>
            root.copyWith(contentBlockers: value as List<String>?),
      ),
      preferredContentModePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: preferredContentModePointer,
          get: (root) => root.preferredContentMode,
          set: (root, value) =>
              root.copyWith(preferredContentMode: value as String?),
        ),
      useShouldInterceptAjaxRequestPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useShouldInterceptAjaxRequestPointer,
          get: (root) => root.useShouldInterceptAjaxRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptAjaxRequest: value as bool?),
        ),
      interceptOnlyAsyncAjaxRequestsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: interceptOnlyAsyncAjaxRequestsPointer,
          get: (root) => root.interceptOnlyAsyncAjaxRequests,
          set: (root, value) =>
              root.copyWith(interceptOnlyAsyncAjaxRequests: value as bool?),
        ),
      useShouldInterceptFetchRequestPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useShouldInterceptFetchRequestPointer,
          get: (root) => root.useShouldInterceptFetchRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptFetchRequest: value as bool?),
        ),
      incognitoPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: incognitoPointer,
        get: (root) => root.incognito,
        set: (root, value) => root.copyWith(incognito: value as bool?),
      ),
      persistentStoreIdentifierPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: persistentStoreIdentifierPointer,
          get: (root) => root.persistentStoreIdentifier,
          set: (root, value) =>
              root.copyWith(persistentStoreIdentifier: value as String?),
        ),
      cacheEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: cacheEnabledPointer,
        get: (root) => root.cacheEnabled,
        set: (root, value) => root.copyWith(cacheEnabled: value as bool?),
      ),
      transparentBackgroundPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: transparentBackgroundPointer,
          get: (root) => root.transparentBackground,
          set: (root, value) =>
              root.copyWith(transparentBackground: value as bool?),
        ),
      disableVerticalScrollPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: disableVerticalScrollPointer,
          get: (root) => root.disableVerticalScroll,
          set: (root, value) =>
              root.copyWith(disableVerticalScroll: value as bool?),
        ),
      disableHorizontalScrollPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: disableHorizontalScrollPointer,
          get: (root) => root.disableHorizontalScroll,
          set: (root, value) =>
              root.copyWith(disableHorizontalScroll: value as bool?),
        ),
      disableContextMenuPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: disableContextMenuPointer,
        get: (root) => root.disableContextMenu,
        set: (root, value) => root.copyWith(disableContextMenu: value as bool?),
      ),
      stylusHandwritingEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: stylusHandwritingEnabledPointer,
          get: (root) => root.stylusHandwritingEnabled,
          set: (root, value) =>
              root.copyWith(stylusHandwritingEnabled: value as bool?),
        ),
      supportZoomPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: supportZoomPointer,
        get: (root) => root.supportZoom,
        set: (root, value) => root.copyWith(supportZoom: value as bool?),
      ),
      allowFileAccessFromFileURLsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowFileAccessFromFileURLsPointer,
          get: (root) => root.allowFileAccessFromFileURLs,
          set: (root, value) =>
              root.copyWith(allowFileAccessFromFileURLs: value as bool?),
        ),
      allowUniversalAccessFromFileURLsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowUniversalAccessFromFileURLsPointer,
          get: (root) => root.allowUniversalAccessFromFileURLs,
          set: (root, value) =>
              root.copyWith(allowUniversalAccessFromFileURLs: value as bool?),
        ),
      builtInZoomControlsPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: builtInZoomControlsPointer,
        get: (root) => root.builtInZoomControls,
        set: (root, value) =>
            root.copyWith(builtInZoomControls: value as bool?),
      ),
      displayZoomControlsPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: displayZoomControlsPointer,
        get: (root) => root.displayZoomControls,
        set: (root, value) =>
            root.copyWith(displayZoomControls: value as bool?),
      ),
      databaseEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: databaseEnabledPointer,
        get: (root) => root.databaseEnabled,
        set: (root, value) => root.copyWith(databaseEnabled: value as bool?),
      ),
      domStorageEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: domStorageEnabledPointer,
        get: (root) => root.domStorageEnabled,
        set: (root, value) => root.copyWith(domStorageEnabled: value as bool?),
      ),
      useWideViewPortPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: useWideViewPortPointer,
        get: (root) => root.useWideViewPort,
        set: (root, value) => root.copyWith(useWideViewPort: value as bool?),
      ),
      safeBrowsingEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: safeBrowsingEnabledPointer,
        get: (root) => root.safeBrowsingEnabled,
        set: (root, value) =>
            root.copyWith(safeBrowsingEnabled: value as bool?),
      ),
      mixedContentModePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: mixedContentModePointer,
        get: (root) => root.mixedContentMode,
        set: (root, value) => root.copyWith(mixedContentMode: value as String?),
      ),
      allowContentAccessPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: allowContentAccessPointer,
        get: (root) => root.allowContentAccess,
        set: (root, value) => root.copyWith(allowContentAccess: value as bool?),
      ),
      allowFileAccessPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: allowFileAccessPointer,
        get: (root) => root.allowFileAccess,
        set: (root, value) => root.copyWith(allowFileAccess: value as bool?),
      ),
      blockNetworkImagePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: blockNetworkImagePointer,
        get: (root) => root.blockNetworkImage,
        set: (root, value) => root.copyWith(blockNetworkImage: value as bool?),
      ),
      blockNetworkLoadsPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: blockNetworkLoadsPointer,
        get: (root) => root.blockNetworkLoads,
        set: (root, value) => root.copyWith(blockNetworkLoads: value as bool?),
      ),
      cacheModePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: cacheModePointer,
        get: (root) => root.cacheMode,
        set: (root, value) => root.copyWith(cacheMode: value as String?),
      ),
      cursiveFontFamilyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: cursiveFontFamilyPointer,
        get: (root) => root.cursiveFontFamily,
        set: (root, value) =>
            root.copyWith(cursiveFontFamily: value as String?),
      ),
      defaultFixedFontSizePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: defaultFixedFontSizePointer,
          get: (root) => root.defaultFixedFontSize,
          set: (root, value) =>
              root.copyWith(defaultFixedFontSize: value as int?),
        ),
      defaultFontSizePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: defaultFontSizePointer,
        get: (root) => root.defaultFontSize,
        set: (root, value) => root.copyWith(defaultFontSize: value as int?),
      ),
      defaultTextEncodingNamePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: defaultTextEncodingNamePointer,
          get: (root) => root.defaultTextEncodingName,
          set: (root, value) =>
              root.copyWith(defaultTextEncodingName: value as String?),
        ),
      disabledActionModeMenuItemsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: disabledActionModeMenuItemsPointer,
          get: (root) => root.disabledActionModeMenuItems,
          set: (root, value) =>
              root.copyWith(disabledActionModeMenuItems: value as String?),
        ),
      fantasyFontFamilyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: fantasyFontFamilyPointer,
        get: (root) => root.fantasyFontFamily,
        set: (root, value) =>
            root.copyWith(fantasyFontFamily: value as String?),
      ),
      fixedFontFamilyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: fixedFontFamilyPointer,
        get: (root) => root.fixedFontFamily,
        set: (root, value) => root.copyWith(fixedFontFamily: value as String?),
      ),
      forceDarkPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: forceDarkPointer,
        get: (root) => root.forceDark,
        set: (root, value) => root.copyWith(forceDark: value as String?),
      ),
      forceDarkStrategyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: forceDarkStrategyPointer,
        get: (root) => root.forceDarkStrategy,
        set: (root, value) =>
            root.copyWith(forceDarkStrategy: value as String?),
      ),
      geolocationEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: geolocationEnabledPointer,
        get: (root) => root.geolocationEnabled,
        set: (root, value) => root.copyWith(geolocationEnabled: value as bool?),
      ),
      layoutAlgorithmPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: layoutAlgorithmPointer,
        get: (root) => root.layoutAlgorithm,
        set: (root, value) => root.copyWith(layoutAlgorithm: value as String?),
      ),
      loadWithOverviewModePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: loadWithOverviewModePointer,
          get: (root) => root.loadWithOverviewMode,
          set: (root, value) =>
              root.copyWith(loadWithOverviewMode: value as bool?),
        ),
      loadsImagesAutomaticallyPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: loadsImagesAutomaticallyPointer,
          get: (root) => root.loadsImagesAutomatically,
          set: (root, value) =>
              root.copyWith(loadsImagesAutomatically: value as bool?),
        ),
      minimumLogicalFontSizePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: minimumLogicalFontSizePointer,
          get: (root) => root.minimumLogicalFontSize,
          set: (root, value) =>
              root.copyWith(minimumLogicalFontSize: value as int?),
        ),
      needInitialFocusPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: needInitialFocusPointer,
        get: (root) => root.needInitialFocus,
        set: (root, value) => root.copyWith(needInitialFocus: value as bool?),
      ),
      offscreenPreRasterPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: offscreenPreRasterPointer,
        get: (root) => root.offscreenPreRaster,
        set: (root, value) => root.copyWith(offscreenPreRaster: value as bool?),
      ),
      sansSerifFontFamilyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: sansSerifFontFamilyPointer,
        get: (root) => root.sansSerifFontFamily,
        set: (root, value) =>
            root.copyWith(sansSerifFontFamily: value as String?),
      ),
      serifFontFamilyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: serifFontFamilyPointer,
        get: (root) => root.serifFontFamily,
        set: (root, value) => root.copyWith(serifFontFamily: value as String?),
      ),
      standardFontFamilyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: standardFontFamilyPointer,
        get: (root) => root.standardFontFamily,
        set: (root, value) =>
            root.copyWith(standardFontFamily: value as String?),
      ),
      saveFormDataPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: saveFormDataPointer,
        get: (root) => root.saveFormData,
        set: (root, value) => root.copyWith(saveFormData: value as bool?),
      ),
      thirdPartyCookiesEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: thirdPartyCookiesEnabledPointer,
          get: (root) => root.thirdPartyCookiesEnabled,
          set: (root, value) =>
              root.copyWith(thirdPartyCookiesEnabled: value as bool?),
        ),
      hardwareAccelerationPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: hardwareAccelerationPointer,
          get: (root) => root.hardwareAcceleration,
          set: (root, value) =>
              root.copyWith(hardwareAcceleration: value as bool?),
        ),
      initialScalePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: initialScalePointer,
        get: (root) => root.initialScale,
        set: (root, value) => root.copyWith(initialScale: value as int?),
      ),
      supportMultipleWindowsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: supportMultipleWindowsPointer,
          get: (root) => root.supportMultipleWindows,
          set: (root, value) =>
              root.copyWith(supportMultipleWindows: value as bool?),
        ),
      regexToCancelSubFramesLoadingPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: regexToCancelSubFramesLoadingPointer,
          get: (root) => root.regexToCancelSubFramesLoading,
          set: (root, value) =>
              root.copyWith(regexToCancelSubFramesLoading: value as String?),
        ),
      regexToCancelOverrideUrlLoadingPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: regexToCancelOverrideUrlLoadingPointer,
          get: (root) => root.regexToCancelOverrideUrlLoading,
          set: (root, value) =>
              root.copyWith(regexToCancelOverrideUrlLoading: value as String?),
        ),
      useHybridCompositionPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useHybridCompositionPointer,
          get: (root) => root.useHybridComposition,
          set: (root, value) =>
              root.copyWith(useHybridComposition: value as bool?),
        ),
      useShouldInterceptRequestPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useShouldInterceptRequestPointer,
          get: (root) => root.useShouldInterceptRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptRequest: value as bool?),
        ),
      useOnRenderProcessGonePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useOnRenderProcessGonePointer,
          get: (root) => root.useOnRenderProcessGone,
          set: (root, value) =>
              root.copyWith(useOnRenderProcessGone: value as bool?),
        ),
      overScrollModePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: overScrollModePointer,
        get: (root) => root.overScrollMode,
        set: (root, value) => root.copyWith(overScrollMode: value as String?),
      ),
      networkAvailablePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: networkAvailablePointer,
        get: (root) => root.networkAvailable,
        set: (root, value) => root.copyWith(networkAvailable: value as bool?),
      ),
      scrollBarStylePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: scrollBarStylePointer,
        get: (root) => root.scrollBarStyle,
        set: (root, value) => root.copyWith(scrollBarStyle: value as String?),
      ),
      verticalScrollbarPositionPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: verticalScrollbarPositionPointer,
          get: (root) => root.verticalScrollbarPosition,
          set: (root, value) =>
              root.copyWith(verticalScrollbarPosition: value as String?),
        ),
      scrollBarDefaultDelayBeforeFadePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: scrollBarDefaultDelayBeforeFadePointer,
          get: (root) => root.scrollBarDefaultDelayBeforeFade,
          set: (root, value) =>
              root.copyWith(scrollBarDefaultDelayBeforeFade: value as int?),
        ),
      scrollbarFadingEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: scrollbarFadingEnabledPointer,
          get: (root) => root.scrollbarFadingEnabled,
          set: (root, value) =>
              root.copyWith(scrollbarFadingEnabled: value as bool?),
        ),
      scrollBarFadeDurationPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: scrollBarFadeDurationPointer,
          get: (root) => root.scrollBarFadeDuration,
          set: (root, value) =>
              root.copyWith(scrollBarFadeDuration: value as int?),
        ),
      rendererPriorityPolicyPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: rendererPriorityPolicyPointer,
          get: (root) => root.rendererPriorityPolicy,
          set: (root, value) =>
              root.copyWith(rendererPriorityPolicy: value as String?),
        ),
      disableDefaultErrorPagePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: disableDefaultErrorPagePointer,
          get: (root) => root.disableDefaultErrorPage,
          set: (root, value) =>
              root.copyWith(disableDefaultErrorPage: value as bool?),
        ),
      verticalScrollbarThumbColorPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: verticalScrollbarThumbColorPointer,
          get: (root) => root.verticalScrollbarThumbColor,
          set: (root, value) =>
              root.copyWith(verticalScrollbarThumbColor: value as int?),
        ),
      verticalScrollbarTrackColorPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: verticalScrollbarTrackColorPointer,
          get: (root) => root.verticalScrollbarTrackColor,
          set: (root, value) =>
              root.copyWith(verticalScrollbarTrackColor: value as int?),
        ),
      horizontalScrollbarThumbColorPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: horizontalScrollbarThumbColorPointer,
          get: (root) => root.horizontalScrollbarThumbColor,
          set: (root, value) =>
              root.copyWith(horizontalScrollbarThumbColor: value as int?),
        ),
      horizontalScrollbarTrackColorPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: horizontalScrollbarTrackColorPointer,
          get: (root) => root.horizontalScrollbarTrackColor,
          set: (root, value) =>
              root.copyWith(horizontalScrollbarTrackColor: value as int?),
        ),
      algorithmicDarkeningAllowedPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: algorithmicDarkeningAllowedPointer,
          get: (root) => root.algorithmicDarkeningAllowed,
          set: (root, value) =>
              root.copyWith(algorithmicDarkeningAllowed: value as bool?),
        ),
      paymentRequestEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: paymentRequestEnabledPointer,
          get: (root) => root.paymentRequestEnabled,
          set: (root, value) =>
              root.copyWith(paymentRequestEnabled: value as bool?),
        ),
      webAuthenticationSupportPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: webAuthenticationSupportPointer,
          get: (root) => root.webAuthenticationSupport,
          set: (root, value) =>
              root.copyWith(webAuthenticationSupport: value as String?),
        ),
      enterpriseAuthenticationAppLinkPolicyEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: enterpriseAuthenticationAppLinkPolicyEnabledPointer,
          get: (root) => root.enterpriseAuthenticationAppLinkPolicyEnabled,
          set: (root, value) => root.copyWith(
            enterpriseAuthenticationAppLinkPolicyEnabled: value as bool?,
          ),
        ),
      defaultVideoPosterPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: defaultVideoPosterPointer,
        get: (root) => root.defaultVideoPoster,
        set: (root, value) =>
            root.copyWith(defaultVideoPoster: value as String?),
      ),
      requestedWithHeaderOriginAllowListPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: requestedWithHeaderOriginAllowListPointer,
          get: (root) => root.requestedWithHeaderOriginAllowList,
          set: (root, value) => root.copyWith(
            requestedWithHeaderOriginAllowList: value as List<String>?,
          ),
        ),
      disallowOverScrollPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: disallowOverScrollPointer,
        get: (root) => root.disallowOverScroll,
        set: (root, value) => root.copyWith(disallowOverScroll: value as bool?),
      ),
      enableViewportScalePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: enableViewportScalePointer,
        get: (root) => root.enableViewportScale,
        set: (root, value) =>
            root.copyWith(enableViewportScale: value as bool?),
      ),
      suppressesIncrementalRenderingPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: suppressesIncrementalRenderingPointer,
          get: (root) => root.suppressesIncrementalRendering,
          set: (root, value) =>
              root.copyWith(suppressesIncrementalRendering: value as bool?),
        ),
      allowsAirPlayForMediaPlaybackPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowsAirPlayForMediaPlaybackPointer,
          get: (root) => root.allowsAirPlayForMediaPlayback,
          set: (root, value) =>
              root.copyWith(allowsAirPlayForMediaPlayback: value as bool?),
        ),
      allowsBackForwardNavigationGesturesPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowsBackForwardNavigationGesturesPointer,
          get: (root) => root.allowsBackForwardNavigationGestures,
          set: (root, value) => root.copyWith(
            allowsBackForwardNavigationGestures: value as bool?,
          ),
        ),
      allowsLinkPreviewPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: allowsLinkPreviewPointer,
        get: (root) => root.allowsLinkPreview,
        set: (root, value) => root.copyWith(allowsLinkPreview: value as bool?),
      ),
      ignoresViewportScaleLimitsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: ignoresViewportScaleLimitsPointer,
          get: (root) => root.ignoresViewportScaleLimits,
          set: (root, value) =>
              root.copyWith(ignoresViewportScaleLimits: value as bool?),
        ),
      allowsInlineMediaPlaybackPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowsInlineMediaPlaybackPointer,
          get: (root) => root.allowsInlineMediaPlayback,
          set: (root, value) =>
              root.copyWith(allowsInlineMediaPlayback: value as bool?),
        ),
      allowsPictureInPictureMediaPlaybackPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowsPictureInPictureMediaPlaybackPointer,
          get: (root) => root.allowsPictureInPictureMediaPlayback,
          set: (root, value) => root.copyWith(
            allowsPictureInPictureMediaPlayback: value as bool?,
          ),
        ),
      isFraudulentWebsiteWarningEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: isFraudulentWebsiteWarningEnabledPointer,
          get: (root) => root.isFraudulentWebsiteWarningEnabled,
          set: (root, value) =>
              root.copyWith(isFraudulentWebsiteWarningEnabled: value as bool?),
        ),
      selectionGranularityPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: selectionGranularityPointer,
          get: (root) => root.selectionGranularity,
          set: (root, value) =>
              root.copyWith(selectionGranularity: value as String?),
        ),
      dataDetectorTypesPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: dataDetectorTypesPointer,
        get: (root) => root.dataDetectorTypes,
        set: (root, value) =>
            root.copyWith(dataDetectorTypes: value as List<String>?),
      ),
      sharedCookiesEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: sharedCookiesEnabledPointer,
          get: (root) => root.sharedCookiesEnabled,
          set: (root, value) =>
              root.copyWith(sharedCookiesEnabled: value as bool?),
        ),
      automaticallyAdjustsScrollIndicatorInsetsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: automaticallyAdjustsScrollIndicatorInsetsPointer,
          get: (root) => root.automaticallyAdjustsScrollIndicatorInsets,
          set: (root, value) => root.copyWith(
            automaticallyAdjustsScrollIndicatorInsets: value as bool?,
          ),
        ),
      accessibilityIgnoresInvertColorsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: accessibilityIgnoresInvertColorsPointer,
          get: (root) => root.accessibilityIgnoresInvertColors,
          set: (root, value) =>
              root.copyWith(accessibilityIgnoresInvertColors: value as bool?),
        ),
      decelerationRatePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: decelerationRatePointer,
        get: (root) => root.decelerationRate,
        set: (root, value) => root.copyWith(decelerationRate: value as String?),
      ),
      alwaysBounceVerticalPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: alwaysBounceVerticalPointer,
          get: (root) => root.alwaysBounceVertical,
          set: (root, value) =>
              root.copyWith(alwaysBounceVertical: value as bool?),
        ),
      alwaysBounceHorizontalPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: alwaysBounceHorizontalPointer,
          get: (root) => root.alwaysBounceHorizontal,
          set: (root, value) =>
              root.copyWith(alwaysBounceHorizontal: value as bool?),
        ),
      bouncesHorizontallyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: bouncesHorizontallyPointer,
        get: (root) => root.bouncesHorizontally,
        set: (root, value) =>
            root.copyWith(bouncesHorizontally: value as bool?),
      ),
      bouncesVerticallyPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: bouncesVerticallyPointer,
        get: (root) => root.bouncesVertically,
        set: (root, value) => root.copyWith(bouncesVertically: value as bool?),
      ),
      scrollsToTopPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: scrollsToTopPointer,
        get: (root) => root.scrollsToTop,
        set: (root, value) => root.copyWith(scrollsToTop: value as bool?),
      ),
      isPagingEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: isPagingEnabledPointer,
        get: (root) => root.isPagingEnabled,
        set: (root, value) => root.copyWith(isPagingEnabled: value as bool?),
      ),
      maximumZoomScalePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: maximumZoomScalePointer,
        get: (root) => root.maximumZoomScale,
        set: (root, value) => root.copyWith(maximumZoomScale: value as double?),
      ),
      minimumZoomScalePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: minimumZoomScalePointer,
        get: (root) => root.minimumZoomScale,
        set: (root, value) => root.copyWith(minimumZoomScale: value as double?),
      ),
      contentInsetAdjustmentBehaviorPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: contentInsetAdjustmentBehaviorPointer,
          get: (root) => root.contentInsetAdjustmentBehavior,
          set: (root, value) =>
              root.copyWith(contentInsetAdjustmentBehavior: value as String?),
        ),
      isDirectionalLockEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: isDirectionalLockEnabledPointer,
          get: (root) => root.isDirectionalLockEnabled,
          set: (root, value) =>
              root.copyWith(isDirectionalLockEnabled: value as bool?),
        ),
      mediaTypePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: mediaTypePointer,
        get: (root) => root.mediaType,
        set: (root, value) => root.copyWith(mediaType: value as String?),
      ),
      pageZoomPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: pageZoomPointer,
        get: (root) => root.pageZoom,
        set: (root, value) => root.copyWith(pageZoom: value as double?),
      ),
      limitsNavigationsToAppBoundDomainsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: limitsNavigationsToAppBoundDomainsPointer,
          get: (root) => root.limitsNavigationsToAppBoundDomains,
          set: (root, value) =>
              root.copyWith(limitsNavigationsToAppBoundDomains: value as bool?),
        ),
      useOnNavigationResponsePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: useOnNavigationResponsePointer,
          get: (root) => root.useOnNavigationResponse,
          set: (root, value) =>
              root.copyWith(useOnNavigationResponse: value as bool?),
        ),
      applePayAPIEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: applePayAPIEnabledPointer,
        get: (root) => root.applePayAPIEnabled,
        set: (root, value) => root.copyWith(applePayAPIEnabled: value as bool?),
      ),
      allowingReadAccessToPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowingReadAccessToPointer,
          get: (root) => root.allowingReadAccessTo,
          set: (root, value) =>
              root.copyWith(allowingReadAccessTo: value as String?),
        ),
      disableLongPressContextMenuOnLinksPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: disableLongPressContextMenuOnLinksPointer,
          get: (root) => root.disableLongPressContextMenuOnLinks,
          set: (root, value) =>
              root.copyWith(disableLongPressContextMenuOnLinks: value as bool?),
        ),
      disableInputAccessoryViewPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: disableInputAccessoryViewPointer,
          get: (root) => root.disableInputAccessoryView,
          set: (root, value) =>
              root.copyWith(disableInputAccessoryView: value as bool?),
        ),
      underPageBackgroundColorPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: underPageBackgroundColorPointer,
          get: (root) => root.underPageBackgroundColor,
          set: (root, value) =>
              root.copyWith(underPageBackgroundColor: value as int?),
        ),
      isTextInteractionEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: isTextInteractionEnabledPointer,
          get: (root) => root.isTextInteractionEnabled,
          set: (root, value) =>
              root.copyWith(isTextInteractionEnabled: value as bool?),
        ),
      isSiteSpecificQuirksModeEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: isSiteSpecificQuirksModeEnabledPointer,
          get: (root) => root.isSiteSpecificQuirksModeEnabled,
          set: (root, value) =>
              root.copyWith(isSiteSpecificQuirksModeEnabled: value as bool?),
        ),
      upgradeKnownHostsToHTTPSPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: upgradeKnownHostsToHTTPSPointer,
          get: (root) => root.upgradeKnownHostsToHTTPS,
          set: (root, value) =>
              root.copyWith(upgradeKnownHostsToHTTPS: value as bool?),
        ),
      isElementFullscreenEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: isElementFullscreenEnabledPointer,
          get: (root) => root.isElementFullscreenEnabled,
          set: (root, value) =>
              root.copyWith(isElementFullscreenEnabled: value as bool?),
        ),
      isFindInteractionEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: isFindInteractionEnabledPointer,
          get: (root) => root.isFindInteractionEnabled,
          set: (root, value) =>
              root.copyWith(isFindInteractionEnabled: value as bool?),
        ),
      minimumViewportInsetPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: minimumViewportInsetPointer,
          get: (root) => root.minimumViewportInset,
          set: (root, value) =>
              root.copyWith(minimumViewportInset: value as List<double>?),
        ),
      maximumViewportInsetPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: maximumViewportInsetPointer,
          get: (root) => root.maximumViewportInset,
          set: (root, value) =>
              root.copyWith(maximumViewportInset: value as List<double>?),
        ),
      isInspectablePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: isInspectablePointer,
        get: (root) => root.isInspectable,
        set: (root, value) => root.copyWith(isInspectable: value as bool?),
      ),
      shouldPrintBackgroundsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: shouldPrintBackgroundsPointer,
          get: (root) => root.shouldPrintBackgrounds,
          set: (root, value) =>
              root.copyWith(shouldPrintBackgrounds: value as bool?),
        ),
      allowBackgroundAudioPlayingPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: allowBackgroundAudioPlayingPointer,
          get: (root) => root.allowBackgroundAudioPlaying,
          set: (root, value) =>
              root.copyWith(allowBackgroundAudioPlaying: value as bool?),
        ),
      webViewAssetLoaderPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: webViewAssetLoaderPointer,
        get: (root) => root.webViewAssetLoader,
        set: (root, value) =>
            root.copyWith(webViewAssetLoader: value as String?),
      ),
      iframeAllowPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: iframeAllowPointer,
        get: (root) => root.iframeAllow,
        set: (root, value) => root.copyWith(iframeAllow: value as String?),
      ),
      iframeAllowFullscreenPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: iframeAllowFullscreenPointer,
          get: (root) => root.iframeAllowFullscreen,
          set: (root, value) =>
              root.copyWith(iframeAllowFullscreen: value as bool?),
        ),
      iframeSandboxPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: iframeSandboxPointer,
        get: (root) => root.iframeSandbox,
        set: (root, value) =>
            root.copyWith(iframeSandbox: value as List<String>?),
      ),
      iframeReferrerPolicyPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: iframeReferrerPolicyPointer,
          get: (root) => root.iframeReferrerPolicy,
          set: (root, value) =>
              root.copyWith(iframeReferrerPolicy: value as String?),
        ),
      iframeNamePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: iframeNamePointer,
        get: (root) => root.iframeName,
        set: (root, value) => root.copyWith(iframeName: value as String?),
      ),
      iframeCspPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: iframeCspPointer,
        get: (root) => root.iframeCsp,
        set: (root, value) => root.copyWith(iframeCsp: value as String?),
      ),
      dismissDialoguesPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: dismissDialoguesPointer,
        get: (root) => root.dismissDialogues,
        set: (root, value) => root.copyWith(dismissDialogues: value as bool?),
      ),
      consoleLogEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: consoleLogEnabledPointer,
        get: (root) => root.consoleLogEnabled,
        set: (root, value) => root.copyWith(consoleLogEnabled: value as bool?),
      ),
      passkeyBridgeEnabledPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: passkeyBridgeEnabledPointer,
          get: (root) => root.passkeyBridgeEnabled,
          set: (root, value) =>
              root.copyWith(passkeyBridgeEnabled: value as bool?),
        ),
      insetsForWebContentToIgnorePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: insetsForWebContentToIgnorePointer,
          get: (root) => root.insetsForWebContentToIgnore,
          set: (root, value) => root.copyWith(
            insetsForWebContentToIgnore: value as List<String>?,
          ),
        ),
      useNetworkCapturePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: useNetworkCapturePointer,
        get: (root) => root.useNetworkCapture,
        set: (root, value) => root.copyWith(useNetworkCapture: value as bool?),
      ),
      networkCaptureMaxBodySizePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureMaxBodySizePointer,
          get: (root) => root.networkCaptureMaxBodySize,
          set: (root, value) =>
              root.copyWith(networkCaptureMaxBodySize: value as int?),
        ),
      networkCaptureBodiesPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureBodiesPointer,
          get: (root) => root.networkCaptureBodies,
          set: (root, value) =>
              root.copyWith(networkCaptureBodies: value as bool?),
        ),
      networkCaptureBinaryBodiesPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureBinaryBodiesPointer,
          get: (root) => root.networkCaptureBinaryBodies,
          set: (root, value) =>
              root.copyWith(networkCaptureBinaryBodies: value as bool?),
        ),
      networkCaptureUrlPatternsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureUrlPatternsPointer,
          get: (root) => root.networkCaptureUrlPatterns,
          set: (root, value) =>
              root.copyWith(networkCaptureUrlPatterns: value as List<String>?),
        ),
      networkCaptureUrlPatternTypePointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureUrlPatternTypePointer,
          get: (root) => root.networkCaptureUrlPatternType,
          set: (root, value) =>
              root.copyWith(networkCaptureUrlPatternType: value as String?),
        ),
      networkCaptureResourceTypesPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureResourceTypesPointer,
          get: (root) => root.networkCaptureResourceTypes,
          set: (root, value) => root.copyWith(
            networkCaptureResourceTypes: value as List<String>?,
          ),
        ),
      networkCaptureMimeTypesPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: networkCaptureMimeTypesPointer,
          get: (root) => root.networkCaptureMimeTypes,
          set: (root, value) =>
              root.copyWith(networkCaptureMimeTypes: value as List<String>?),
        ),
      networkCapturePointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: networkCapturePointer,
        get: (root) => root.networkCapture,
        set: (root, value) => root.copyWith(networkCapture: value as String?),
      ),
      backgroundColorPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: backgroundColorPointer,
        get: (root) => root.backgroundColor,
        set: (root, value) => root.copyWith(backgroundColor: value as int?),
      ),
      debuggingEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: debuggingEnabledPointer,
        get: (root) => root.debuggingEnabled,
        set: (root, value) => root.copyWith(debuggingEnabled: value as bool?),
      ),
      bridgeEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: bridgeEnabledPointer,
        get: (root) => root.bridgeEnabled,
        set: (root, value) => root.copyWith(bridgeEnabled: value as bool?),
      ),
      bridgeAllowedOriginsPointer =>
        ZorphyLens<WebViewSettingsProfile, Object?>(
          path: bridgeAllowedOriginsPointer,
          get: (root) => root.bridgeAllowedOrigins,
          set: (root, value) =>
              root.copyWith(bridgeAllowedOrigins: value as List<String>?),
        ),
      captureEnabledPointer => ZorphyLens<WebViewSettingsProfile, Object?>(
        path: captureEnabledPointer,
        get: (root) => root.captureEnabled,
        set: (root, value) => root.copyWith(captureEnabled: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewSettingsProfileCopyWith {
  WebViewSettingsProfile call({
    bool? useShouldOverrideUrlLoading,
    bool? useOnLoadResource,
    bool? useOnDownloadStart,
    String? userAgent,
    String? applicationNameForUserAgent,
    bool? javaScriptEnabled,
    bool? javaScriptCanOpenWindowsAutomatically,
    bool? mediaPlaybackRequiresUserGesture,
    int? minimumFontSize,
    bool? verticalScrollBarEnabled,
    bool? horizontalScrollBarEnabled,
    List<String>? resourceCustomSchemes,
    List<String>? contentBlockers,
    String? preferredContentMode,
    bool? useShouldInterceptAjaxRequest,
    bool? interceptOnlyAsyncAjaxRequests,
    bool? useShouldInterceptFetchRequest,
    bool? incognito,
    String? persistentStoreIdentifier,
    bool? cacheEnabled,
    bool? transparentBackground,
    bool? disableVerticalScroll,
    bool? disableHorizontalScroll,
    bool? disableContextMenu,
    bool? stylusHandwritingEnabled,
    bool? supportZoom,
    bool? allowFileAccessFromFileURLs,
    bool? allowUniversalAccessFromFileURLs,
    bool? builtInZoomControls,
    bool? displayZoomControls,
    bool? databaseEnabled,
    bool? domStorageEnabled,
    bool? useWideViewPort,
    bool? safeBrowsingEnabled,
    String? mixedContentMode,
    bool? allowContentAccess,
    bool? allowFileAccess,
    bool? blockNetworkImage,
    bool? blockNetworkLoads,
    String? cacheMode,
    String? cursiveFontFamily,
    int? defaultFixedFontSize,
    int? defaultFontSize,
    String? defaultTextEncodingName,
    String? disabledActionModeMenuItems,
    String? fantasyFontFamily,
    String? fixedFontFamily,
    String? forceDark,
    String? forceDarkStrategy,
    bool? geolocationEnabled,
    String? layoutAlgorithm,
    bool? loadWithOverviewMode,
    bool? loadsImagesAutomatically,
    int? minimumLogicalFontSize,
    bool? needInitialFocus,
    bool? offscreenPreRaster,
    String? sansSerifFontFamily,
    String? serifFontFamily,
    String? standardFontFamily,
    bool? saveFormData,
    bool? thirdPartyCookiesEnabled,
    bool? hardwareAcceleration,
    int? initialScale,
    bool? supportMultipleWindows,
    String? regexToCancelSubFramesLoading,
    String? regexToCancelOverrideUrlLoading,
    bool? useHybridComposition,
    bool? useShouldInterceptRequest,
    bool? useOnRenderProcessGone,
    String? overScrollMode,
    bool? networkAvailable,
    String? scrollBarStyle,
    String? verticalScrollbarPosition,
    int? scrollBarDefaultDelayBeforeFade,
    bool? scrollbarFadingEnabled,
    int? scrollBarFadeDuration,
    String? rendererPriorityPolicy,
    bool? disableDefaultErrorPage,
    int? verticalScrollbarThumbColor,
    int? verticalScrollbarTrackColor,
    int? horizontalScrollbarThumbColor,
    int? horizontalScrollbarTrackColor,
    bool? algorithmicDarkeningAllowed,
    bool? paymentRequestEnabled,
    String? webAuthenticationSupport,
    bool? enterpriseAuthenticationAppLinkPolicyEnabled,
    String? defaultVideoPoster,
    List<String>? requestedWithHeaderOriginAllowList,
    bool? disallowOverScroll,
    bool? enableViewportScale,
    bool? suppressesIncrementalRendering,
    bool? allowsAirPlayForMediaPlayback,
    bool? allowsBackForwardNavigationGestures,
    bool? allowsLinkPreview,
    bool? ignoresViewportScaleLimits,
    bool? allowsInlineMediaPlayback,
    bool? allowsPictureInPictureMediaPlayback,
    bool? isFraudulentWebsiteWarningEnabled,
    String? selectionGranularity,
    List<String>? dataDetectorTypes,
    bool? sharedCookiesEnabled,
    bool? automaticallyAdjustsScrollIndicatorInsets,
    bool? accessibilityIgnoresInvertColors,
    String? decelerationRate,
    bool? alwaysBounceVertical,
    bool? alwaysBounceHorizontal,
    bool? bouncesHorizontally,
    bool? bouncesVertically,
    bool? scrollsToTop,
    bool? isPagingEnabled,
    double? maximumZoomScale,
    double? minimumZoomScale,
    String? contentInsetAdjustmentBehavior,
    bool? isDirectionalLockEnabled,
    String? mediaType,
    double? pageZoom,
    bool? limitsNavigationsToAppBoundDomains,
    bool? useOnNavigationResponse,
    bool? applePayAPIEnabled,
    String? allowingReadAccessTo,
    bool? disableLongPressContextMenuOnLinks,
    bool? disableInputAccessoryView,
    int? underPageBackgroundColor,
    bool? isTextInteractionEnabled,
    bool? isSiteSpecificQuirksModeEnabled,
    bool? upgradeKnownHostsToHTTPS,
    bool? isElementFullscreenEnabled,
    bool? isFindInteractionEnabled,
    List<double>? minimumViewportInset,
    List<double>? maximumViewportInset,
    bool? isInspectable,
    bool? shouldPrintBackgrounds,
    bool? allowBackgroundAudioPlaying,
    String? webViewAssetLoader,
    String? iframeAllow,
    bool? iframeAllowFullscreen,
    List<String>? iframeSandbox,
    String? iframeReferrerPolicy,
    String? iframeName,
    String? iframeCsp,
    bool? dismissDialogues,
    bool? consoleLogEnabled,
    bool? passkeyBridgeEnabled,
    List<String>? insetsForWebContentToIgnore,
    bool? useNetworkCapture,
    int? networkCaptureMaxBodySize,
    bool? networkCaptureBodies,
    bool? networkCaptureBinaryBodies,
    List<String>? networkCaptureUrlPatterns,
    String? networkCaptureUrlPatternType,
    List<String>? networkCaptureResourceTypes,
    List<String>? networkCaptureMimeTypes,
    String? networkCapture,
    int? backgroundColor,
    bool? debuggingEnabled,
    bool? bridgeEnabled,
    List<String>? bridgeAllowedOrigins,
    bool? captureEnabled,
  });
}

final class _WebViewSettingsProfileCopyWith
    implements WebViewSettingsProfileCopyWith {
  const _WebViewSettingsProfileCopyWith(this._value);

  final WebViewSettingsProfile _value;

  @override
  WebViewSettingsProfile call({
    Object? useShouldOverrideUrlLoading = _sentinel,
    Object? useOnLoadResource = _sentinel,
    Object? useOnDownloadStart = _sentinel,
    Object? userAgent = _sentinel,
    Object? applicationNameForUserAgent = _sentinel,
    Object? javaScriptEnabled = _sentinel,
    Object? javaScriptCanOpenWindowsAutomatically = _sentinel,
    Object? mediaPlaybackRequiresUserGesture = _sentinel,
    Object? minimumFontSize = _sentinel,
    Object? verticalScrollBarEnabled = _sentinel,
    Object? horizontalScrollBarEnabled = _sentinel,
    Object? resourceCustomSchemes = _sentinel,
    Object? contentBlockers = _sentinel,
    Object? preferredContentMode = _sentinel,
    Object? useShouldInterceptAjaxRequest = _sentinel,
    Object? interceptOnlyAsyncAjaxRequests = _sentinel,
    Object? useShouldInterceptFetchRequest = _sentinel,
    Object? incognito = _sentinel,
    Object? persistentStoreIdentifier = _sentinel,
    Object? cacheEnabled = _sentinel,
    Object? transparentBackground = _sentinel,
    Object? disableVerticalScroll = _sentinel,
    Object? disableHorizontalScroll = _sentinel,
    Object? disableContextMenu = _sentinel,
    Object? stylusHandwritingEnabled = _sentinel,
    Object? supportZoom = _sentinel,
    Object? allowFileAccessFromFileURLs = _sentinel,
    Object? allowUniversalAccessFromFileURLs = _sentinel,
    Object? builtInZoomControls = _sentinel,
    Object? displayZoomControls = _sentinel,
    Object? databaseEnabled = _sentinel,
    Object? domStorageEnabled = _sentinel,
    Object? useWideViewPort = _sentinel,
    Object? safeBrowsingEnabled = _sentinel,
    Object? mixedContentMode = _sentinel,
    Object? allowContentAccess = _sentinel,
    Object? allowFileAccess = _sentinel,
    Object? blockNetworkImage = _sentinel,
    Object? blockNetworkLoads = _sentinel,
    Object? cacheMode = _sentinel,
    Object? cursiveFontFamily = _sentinel,
    Object? defaultFixedFontSize = _sentinel,
    Object? defaultFontSize = _sentinel,
    Object? defaultTextEncodingName = _sentinel,
    Object? disabledActionModeMenuItems = _sentinel,
    Object? fantasyFontFamily = _sentinel,
    Object? fixedFontFamily = _sentinel,
    Object? forceDark = _sentinel,
    Object? forceDarkStrategy = _sentinel,
    Object? geolocationEnabled = _sentinel,
    Object? layoutAlgorithm = _sentinel,
    Object? loadWithOverviewMode = _sentinel,
    Object? loadsImagesAutomatically = _sentinel,
    Object? minimumLogicalFontSize = _sentinel,
    Object? needInitialFocus = _sentinel,
    Object? offscreenPreRaster = _sentinel,
    Object? sansSerifFontFamily = _sentinel,
    Object? serifFontFamily = _sentinel,
    Object? standardFontFamily = _sentinel,
    Object? saveFormData = _sentinel,
    Object? thirdPartyCookiesEnabled = _sentinel,
    Object? hardwareAcceleration = _sentinel,
    Object? initialScale = _sentinel,
    Object? supportMultipleWindows = _sentinel,
    Object? regexToCancelSubFramesLoading = _sentinel,
    Object? regexToCancelOverrideUrlLoading = _sentinel,
    Object? useHybridComposition = _sentinel,
    Object? useShouldInterceptRequest = _sentinel,
    Object? useOnRenderProcessGone = _sentinel,
    Object? overScrollMode = _sentinel,
    Object? networkAvailable = _sentinel,
    Object? scrollBarStyle = _sentinel,
    Object? verticalScrollbarPosition = _sentinel,
    Object? scrollBarDefaultDelayBeforeFade = _sentinel,
    Object? scrollbarFadingEnabled = _sentinel,
    Object? scrollBarFadeDuration = _sentinel,
    Object? rendererPriorityPolicy = _sentinel,
    Object? disableDefaultErrorPage = _sentinel,
    Object? verticalScrollbarThumbColor = _sentinel,
    Object? verticalScrollbarTrackColor = _sentinel,
    Object? horizontalScrollbarThumbColor = _sentinel,
    Object? horizontalScrollbarTrackColor = _sentinel,
    Object? algorithmicDarkeningAllowed = _sentinel,
    Object? paymentRequestEnabled = _sentinel,
    Object? webAuthenticationSupport = _sentinel,
    Object? enterpriseAuthenticationAppLinkPolicyEnabled = _sentinel,
    Object? defaultVideoPoster = _sentinel,
    Object? requestedWithHeaderOriginAllowList = _sentinel,
    Object? disallowOverScroll = _sentinel,
    Object? enableViewportScale = _sentinel,
    Object? suppressesIncrementalRendering = _sentinel,
    Object? allowsAirPlayForMediaPlayback = _sentinel,
    Object? allowsBackForwardNavigationGestures = _sentinel,
    Object? allowsLinkPreview = _sentinel,
    Object? ignoresViewportScaleLimits = _sentinel,
    Object? allowsInlineMediaPlayback = _sentinel,
    Object? allowsPictureInPictureMediaPlayback = _sentinel,
    Object? isFraudulentWebsiteWarningEnabled = _sentinel,
    Object? selectionGranularity = _sentinel,
    Object? dataDetectorTypes = _sentinel,
    Object? sharedCookiesEnabled = _sentinel,
    Object? automaticallyAdjustsScrollIndicatorInsets = _sentinel,
    Object? accessibilityIgnoresInvertColors = _sentinel,
    Object? decelerationRate = _sentinel,
    Object? alwaysBounceVertical = _sentinel,
    Object? alwaysBounceHorizontal = _sentinel,
    Object? bouncesHorizontally = _sentinel,
    Object? bouncesVertically = _sentinel,
    Object? scrollsToTop = _sentinel,
    Object? isPagingEnabled = _sentinel,
    Object? maximumZoomScale = _sentinel,
    Object? minimumZoomScale = _sentinel,
    Object? contentInsetAdjustmentBehavior = _sentinel,
    Object? isDirectionalLockEnabled = _sentinel,
    Object? mediaType = _sentinel,
    Object? pageZoom = _sentinel,
    Object? limitsNavigationsToAppBoundDomains = _sentinel,
    Object? useOnNavigationResponse = _sentinel,
    Object? applePayAPIEnabled = _sentinel,
    Object? allowingReadAccessTo = _sentinel,
    Object? disableLongPressContextMenuOnLinks = _sentinel,
    Object? disableInputAccessoryView = _sentinel,
    Object? underPageBackgroundColor = _sentinel,
    Object? isTextInteractionEnabled = _sentinel,
    Object? isSiteSpecificQuirksModeEnabled = _sentinel,
    Object? upgradeKnownHostsToHTTPS = _sentinel,
    Object? isElementFullscreenEnabled = _sentinel,
    Object? isFindInteractionEnabled = _sentinel,
    Object? minimumViewportInset = _sentinel,
    Object? maximumViewportInset = _sentinel,
    Object? isInspectable = _sentinel,
    Object? shouldPrintBackgrounds = _sentinel,
    Object? allowBackgroundAudioPlaying = _sentinel,
    Object? webViewAssetLoader = _sentinel,
    Object? iframeAllow = _sentinel,
    Object? iframeAllowFullscreen = _sentinel,
    Object? iframeSandbox = _sentinel,
    Object? iframeReferrerPolicy = _sentinel,
    Object? iframeName = _sentinel,
    Object? iframeCsp = _sentinel,
    Object? dismissDialogues = _sentinel,
    Object? consoleLogEnabled = _sentinel,
    Object? passkeyBridgeEnabled = _sentinel,
    Object? insetsForWebContentToIgnore = _sentinel,
    Object? useNetworkCapture = _sentinel,
    Object? networkCaptureMaxBodySize = _sentinel,
    Object? networkCaptureBodies = _sentinel,
    Object? networkCaptureBinaryBodies = _sentinel,
    Object? networkCaptureUrlPatterns = _sentinel,
    Object? networkCaptureUrlPatternType = _sentinel,
    Object? networkCaptureResourceTypes = _sentinel,
    Object? networkCaptureMimeTypes = _sentinel,
    Object? networkCapture = _sentinel,
    Object? backgroundColor = _sentinel,
    Object? debuggingEnabled = _sentinel,
    Object? bridgeEnabled = _sentinel,
    Object? bridgeAllowedOrigins = _sentinel,
    Object? captureEnabled = _sentinel,
  }) {
    _value;
    return WebViewSettingsProfile.fromTrusted(
      useShouldOverrideUrlLoading:
          _zorphyCopyWithIdentical(useShouldOverrideUrlLoading, _sentinel)
          ? _value.useShouldOverrideUrlLoading
          : useShouldOverrideUrlLoading as bool?,
      useOnLoadResource: _zorphyCopyWithIdentical(useOnLoadResource, _sentinel)
          ? _value.useOnLoadResource
          : useOnLoadResource as bool?,
      useOnDownloadStart:
          _zorphyCopyWithIdentical(useOnDownloadStart, _sentinel)
          ? _value.useOnDownloadStart
          : useOnDownloadStart as bool?,
      userAgent: _zorphyCopyWithIdentical(userAgent, _sentinel)
          ? _value.userAgent
          : userAgent as String?,
      applicationNameForUserAgent:
          _zorphyCopyWithIdentical(applicationNameForUserAgent, _sentinel)
          ? _value.applicationNameForUserAgent
          : applicationNameForUserAgent as String?,
      javaScriptEnabled: _zorphyCopyWithIdentical(javaScriptEnabled, _sentinel)
          ? _value.javaScriptEnabled
          : javaScriptEnabled as bool?,
      javaScriptCanOpenWindowsAutomatically:
          _zorphyCopyWithIdentical(
            javaScriptCanOpenWindowsAutomatically,
            _sentinel,
          )
          ? _value.javaScriptCanOpenWindowsAutomatically
          : javaScriptCanOpenWindowsAutomatically as bool?,
      mediaPlaybackRequiresUserGesture:
          _zorphyCopyWithIdentical(mediaPlaybackRequiresUserGesture, _sentinel)
          ? _value.mediaPlaybackRequiresUserGesture
          : mediaPlaybackRequiresUserGesture as bool?,
      minimumFontSize: _zorphyCopyWithIdentical(minimumFontSize, _sentinel)
          ? _value.minimumFontSize
          : minimumFontSize as int?,
      verticalScrollBarEnabled:
          _zorphyCopyWithIdentical(verticalScrollBarEnabled, _sentinel)
          ? _value.verticalScrollBarEnabled
          : verticalScrollBarEnabled as bool?,
      horizontalScrollBarEnabled:
          _zorphyCopyWithIdentical(horizontalScrollBarEnabled, _sentinel)
          ? _value.horizontalScrollBarEnabled
          : horizontalScrollBarEnabled as bool?,
      resourceCustomSchemes:
          _zorphyCopyWithIdentical(resourceCustomSchemes, _sentinel)
          ? _value.resourceCustomSchemes
          : resourceCustomSchemes as List<String>?,
      contentBlockers: _zorphyCopyWithIdentical(contentBlockers, _sentinel)
          ? _value.contentBlockers
          : contentBlockers as List<String>?,
      preferredContentMode:
          _zorphyCopyWithIdentical(preferredContentMode, _sentinel)
          ? _value.preferredContentMode
          : preferredContentMode as String?,
      useShouldInterceptAjaxRequest:
          _zorphyCopyWithIdentical(useShouldInterceptAjaxRequest, _sentinel)
          ? _value.useShouldInterceptAjaxRequest
          : useShouldInterceptAjaxRequest as bool?,
      interceptOnlyAsyncAjaxRequests:
          _zorphyCopyWithIdentical(interceptOnlyAsyncAjaxRequests, _sentinel)
          ? _value.interceptOnlyAsyncAjaxRequests
          : interceptOnlyAsyncAjaxRequests as bool?,
      useShouldInterceptFetchRequest:
          _zorphyCopyWithIdentical(useShouldInterceptFetchRequest, _sentinel)
          ? _value.useShouldInterceptFetchRequest
          : useShouldInterceptFetchRequest as bool?,
      incognito: _zorphyCopyWithIdentical(incognito, _sentinel)
          ? _value.incognito
          : incognito as bool?,
      persistentStoreIdentifier:
          _zorphyCopyWithIdentical(persistentStoreIdentifier, _sentinel)
          ? _value.persistentStoreIdentifier
          : persistentStoreIdentifier as String?,
      cacheEnabled: _zorphyCopyWithIdentical(cacheEnabled, _sentinel)
          ? _value.cacheEnabled
          : cacheEnabled as bool?,
      transparentBackground:
          _zorphyCopyWithIdentical(transparentBackground, _sentinel)
          ? _value.transparentBackground
          : transparentBackground as bool?,
      disableVerticalScroll:
          _zorphyCopyWithIdentical(disableVerticalScroll, _sentinel)
          ? _value.disableVerticalScroll
          : disableVerticalScroll as bool?,
      disableHorizontalScroll:
          _zorphyCopyWithIdentical(disableHorizontalScroll, _sentinel)
          ? _value.disableHorizontalScroll
          : disableHorizontalScroll as bool?,
      disableContextMenu:
          _zorphyCopyWithIdentical(disableContextMenu, _sentinel)
          ? _value.disableContextMenu
          : disableContextMenu as bool?,
      stylusHandwritingEnabled:
          _zorphyCopyWithIdentical(stylusHandwritingEnabled, _sentinel)
          ? _value.stylusHandwritingEnabled
          : stylusHandwritingEnabled as bool?,
      supportZoom: _zorphyCopyWithIdentical(supportZoom, _sentinel)
          ? _value.supportZoom
          : supportZoom as bool?,
      allowFileAccessFromFileURLs:
          _zorphyCopyWithIdentical(allowFileAccessFromFileURLs, _sentinel)
          ? _value.allowFileAccessFromFileURLs
          : allowFileAccessFromFileURLs as bool?,
      allowUniversalAccessFromFileURLs:
          _zorphyCopyWithIdentical(allowUniversalAccessFromFileURLs, _sentinel)
          ? _value.allowUniversalAccessFromFileURLs
          : allowUniversalAccessFromFileURLs as bool?,
      builtInZoomControls:
          _zorphyCopyWithIdentical(builtInZoomControls, _sentinel)
          ? _value.builtInZoomControls
          : builtInZoomControls as bool?,
      displayZoomControls:
          _zorphyCopyWithIdentical(displayZoomControls, _sentinel)
          ? _value.displayZoomControls
          : displayZoomControls as bool?,
      databaseEnabled: _zorphyCopyWithIdentical(databaseEnabled, _sentinel)
          ? _value.databaseEnabled
          : databaseEnabled as bool?,
      domStorageEnabled: _zorphyCopyWithIdentical(domStorageEnabled, _sentinel)
          ? _value.domStorageEnabled
          : domStorageEnabled as bool?,
      useWideViewPort: _zorphyCopyWithIdentical(useWideViewPort, _sentinel)
          ? _value.useWideViewPort
          : useWideViewPort as bool?,
      safeBrowsingEnabled:
          _zorphyCopyWithIdentical(safeBrowsingEnabled, _sentinel)
          ? _value.safeBrowsingEnabled
          : safeBrowsingEnabled as bool?,
      mixedContentMode: _zorphyCopyWithIdentical(mixedContentMode, _sentinel)
          ? _value.mixedContentMode
          : mixedContentMode as String?,
      allowContentAccess:
          _zorphyCopyWithIdentical(allowContentAccess, _sentinel)
          ? _value.allowContentAccess
          : allowContentAccess as bool?,
      allowFileAccess: _zorphyCopyWithIdentical(allowFileAccess, _sentinel)
          ? _value.allowFileAccess
          : allowFileAccess as bool?,
      blockNetworkImage: _zorphyCopyWithIdentical(blockNetworkImage, _sentinel)
          ? _value.blockNetworkImage
          : blockNetworkImage as bool?,
      blockNetworkLoads: _zorphyCopyWithIdentical(blockNetworkLoads, _sentinel)
          ? _value.blockNetworkLoads
          : blockNetworkLoads as bool?,
      cacheMode: _zorphyCopyWithIdentical(cacheMode, _sentinel)
          ? _value.cacheMode
          : cacheMode as String?,
      cursiveFontFamily: _zorphyCopyWithIdentical(cursiveFontFamily, _sentinel)
          ? _value.cursiveFontFamily
          : cursiveFontFamily as String?,
      defaultFixedFontSize:
          _zorphyCopyWithIdentical(defaultFixedFontSize, _sentinel)
          ? _value.defaultFixedFontSize
          : defaultFixedFontSize as int?,
      defaultFontSize: _zorphyCopyWithIdentical(defaultFontSize, _sentinel)
          ? _value.defaultFontSize
          : defaultFontSize as int?,
      defaultTextEncodingName:
          _zorphyCopyWithIdentical(defaultTextEncodingName, _sentinel)
          ? _value.defaultTextEncodingName
          : defaultTextEncodingName as String?,
      disabledActionModeMenuItems:
          _zorphyCopyWithIdentical(disabledActionModeMenuItems, _sentinel)
          ? _value.disabledActionModeMenuItems
          : disabledActionModeMenuItems as String?,
      fantasyFontFamily: _zorphyCopyWithIdentical(fantasyFontFamily, _sentinel)
          ? _value.fantasyFontFamily
          : fantasyFontFamily as String?,
      fixedFontFamily: _zorphyCopyWithIdentical(fixedFontFamily, _sentinel)
          ? _value.fixedFontFamily
          : fixedFontFamily as String?,
      forceDark: _zorphyCopyWithIdentical(forceDark, _sentinel)
          ? _value.forceDark
          : forceDark as String?,
      forceDarkStrategy: _zorphyCopyWithIdentical(forceDarkStrategy, _sentinel)
          ? _value.forceDarkStrategy
          : forceDarkStrategy as String?,
      geolocationEnabled:
          _zorphyCopyWithIdentical(geolocationEnabled, _sentinel)
          ? _value.geolocationEnabled
          : geolocationEnabled as bool?,
      layoutAlgorithm: _zorphyCopyWithIdentical(layoutAlgorithm, _sentinel)
          ? _value.layoutAlgorithm
          : layoutAlgorithm as String?,
      loadWithOverviewMode:
          _zorphyCopyWithIdentical(loadWithOverviewMode, _sentinel)
          ? _value.loadWithOverviewMode
          : loadWithOverviewMode as bool?,
      loadsImagesAutomatically:
          _zorphyCopyWithIdentical(loadsImagesAutomatically, _sentinel)
          ? _value.loadsImagesAutomatically
          : loadsImagesAutomatically as bool?,
      minimumLogicalFontSize:
          _zorphyCopyWithIdentical(minimumLogicalFontSize, _sentinel)
          ? _value.minimumLogicalFontSize
          : minimumLogicalFontSize as int?,
      needInitialFocus: _zorphyCopyWithIdentical(needInitialFocus, _sentinel)
          ? _value.needInitialFocus
          : needInitialFocus as bool?,
      offscreenPreRaster:
          _zorphyCopyWithIdentical(offscreenPreRaster, _sentinel)
          ? _value.offscreenPreRaster
          : offscreenPreRaster as bool?,
      sansSerifFontFamily:
          _zorphyCopyWithIdentical(sansSerifFontFamily, _sentinel)
          ? _value.sansSerifFontFamily
          : sansSerifFontFamily as String?,
      serifFontFamily: _zorphyCopyWithIdentical(serifFontFamily, _sentinel)
          ? _value.serifFontFamily
          : serifFontFamily as String?,
      standardFontFamily:
          _zorphyCopyWithIdentical(standardFontFamily, _sentinel)
          ? _value.standardFontFamily
          : standardFontFamily as String?,
      saveFormData: _zorphyCopyWithIdentical(saveFormData, _sentinel)
          ? _value.saveFormData
          : saveFormData as bool?,
      thirdPartyCookiesEnabled:
          _zorphyCopyWithIdentical(thirdPartyCookiesEnabled, _sentinel)
          ? _value.thirdPartyCookiesEnabled
          : thirdPartyCookiesEnabled as bool?,
      hardwareAcceleration:
          _zorphyCopyWithIdentical(hardwareAcceleration, _sentinel)
          ? _value.hardwareAcceleration
          : hardwareAcceleration as bool?,
      initialScale: _zorphyCopyWithIdentical(initialScale, _sentinel)
          ? _value.initialScale
          : initialScale as int?,
      supportMultipleWindows:
          _zorphyCopyWithIdentical(supportMultipleWindows, _sentinel)
          ? _value.supportMultipleWindows
          : supportMultipleWindows as bool?,
      regexToCancelSubFramesLoading:
          _zorphyCopyWithIdentical(regexToCancelSubFramesLoading, _sentinel)
          ? _value.regexToCancelSubFramesLoading
          : regexToCancelSubFramesLoading as String?,
      regexToCancelOverrideUrlLoading:
          _zorphyCopyWithIdentical(regexToCancelOverrideUrlLoading, _sentinel)
          ? _value.regexToCancelOverrideUrlLoading
          : regexToCancelOverrideUrlLoading as String?,
      useHybridComposition:
          _zorphyCopyWithIdentical(useHybridComposition, _sentinel)
          ? _value.useHybridComposition
          : useHybridComposition as bool?,
      useShouldInterceptRequest:
          _zorphyCopyWithIdentical(useShouldInterceptRequest, _sentinel)
          ? _value.useShouldInterceptRequest
          : useShouldInterceptRequest as bool?,
      useOnRenderProcessGone:
          _zorphyCopyWithIdentical(useOnRenderProcessGone, _sentinel)
          ? _value.useOnRenderProcessGone
          : useOnRenderProcessGone as bool?,
      overScrollMode: _zorphyCopyWithIdentical(overScrollMode, _sentinel)
          ? _value.overScrollMode
          : overScrollMode as String?,
      networkAvailable: _zorphyCopyWithIdentical(networkAvailable, _sentinel)
          ? _value.networkAvailable
          : networkAvailable as bool?,
      scrollBarStyle: _zorphyCopyWithIdentical(scrollBarStyle, _sentinel)
          ? _value.scrollBarStyle
          : scrollBarStyle as String?,
      verticalScrollbarPosition:
          _zorphyCopyWithIdentical(verticalScrollbarPosition, _sentinel)
          ? _value.verticalScrollbarPosition
          : verticalScrollbarPosition as String?,
      scrollBarDefaultDelayBeforeFade:
          _zorphyCopyWithIdentical(scrollBarDefaultDelayBeforeFade, _sentinel)
          ? _value.scrollBarDefaultDelayBeforeFade
          : scrollBarDefaultDelayBeforeFade as int?,
      scrollbarFadingEnabled:
          _zorphyCopyWithIdentical(scrollbarFadingEnabled, _sentinel)
          ? _value.scrollbarFadingEnabled
          : scrollbarFadingEnabled as bool?,
      scrollBarFadeDuration:
          _zorphyCopyWithIdentical(scrollBarFadeDuration, _sentinel)
          ? _value.scrollBarFadeDuration
          : scrollBarFadeDuration as int?,
      rendererPriorityPolicy:
          _zorphyCopyWithIdentical(rendererPriorityPolicy, _sentinel)
          ? _value.rendererPriorityPolicy
          : rendererPriorityPolicy as String?,
      disableDefaultErrorPage:
          _zorphyCopyWithIdentical(disableDefaultErrorPage, _sentinel)
          ? _value.disableDefaultErrorPage
          : disableDefaultErrorPage as bool?,
      verticalScrollbarThumbColor:
          _zorphyCopyWithIdentical(verticalScrollbarThumbColor, _sentinel)
          ? _value.verticalScrollbarThumbColor
          : verticalScrollbarThumbColor as int?,
      verticalScrollbarTrackColor:
          _zorphyCopyWithIdentical(verticalScrollbarTrackColor, _sentinel)
          ? _value.verticalScrollbarTrackColor
          : verticalScrollbarTrackColor as int?,
      horizontalScrollbarThumbColor:
          _zorphyCopyWithIdentical(horizontalScrollbarThumbColor, _sentinel)
          ? _value.horizontalScrollbarThumbColor
          : horizontalScrollbarThumbColor as int?,
      horizontalScrollbarTrackColor:
          _zorphyCopyWithIdentical(horizontalScrollbarTrackColor, _sentinel)
          ? _value.horizontalScrollbarTrackColor
          : horizontalScrollbarTrackColor as int?,
      algorithmicDarkeningAllowed:
          _zorphyCopyWithIdentical(algorithmicDarkeningAllowed, _sentinel)
          ? _value.algorithmicDarkeningAllowed
          : algorithmicDarkeningAllowed as bool?,
      paymentRequestEnabled:
          _zorphyCopyWithIdentical(paymentRequestEnabled, _sentinel)
          ? _value.paymentRequestEnabled
          : paymentRequestEnabled as bool?,
      webAuthenticationSupport:
          _zorphyCopyWithIdentical(webAuthenticationSupport, _sentinel)
          ? _value.webAuthenticationSupport
          : webAuthenticationSupport as String?,
      enterpriseAuthenticationAppLinkPolicyEnabled:
          _zorphyCopyWithIdentical(
            enterpriseAuthenticationAppLinkPolicyEnabled,
            _sentinel,
          )
          ? _value.enterpriseAuthenticationAppLinkPolicyEnabled
          : enterpriseAuthenticationAppLinkPolicyEnabled as bool?,
      defaultVideoPoster:
          _zorphyCopyWithIdentical(defaultVideoPoster, _sentinel)
          ? _value.defaultVideoPoster
          : defaultVideoPoster as String?,
      requestedWithHeaderOriginAllowList:
          _zorphyCopyWithIdentical(
            requestedWithHeaderOriginAllowList,
            _sentinel,
          )
          ? _value.requestedWithHeaderOriginAllowList
          : requestedWithHeaderOriginAllowList as List<String>?,
      disallowOverScroll:
          _zorphyCopyWithIdentical(disallowOverScroll, _sentinel)
          ? _value.disallowOverScroll
          : disallowOverScroll as bool?,
      enableViewportScale:
          _zorphyCopyWithIdentical(enableViewportScale, _sentinel)
          ? _value.enableViewportScale
          : enableViewportScale as bool?,
      suppressesIncrementalRendering:
          _zorphyCopyWithIdentical(suppressesIncrementalRendering, _sentinel)
          ? _value.suppressesIncrementalRendering
          : suppressesIncrementalRendering as bool?,
      allowsAirPlayForMediaPlayback:
          _zorphyCopyWithIdentical(allowsAirPlayForMediaPlayback, _sentinel)
          ? _value.allowsAirPlayForMediaPlayback
          : allowsAirPlayForMediaPlayback as bool?,
      allowsBackForwardNavigationGestures:
          _zorphyCopyWithIdentical(
            allowsBackForwardNavigationGestures,
            _sentinel,
          )
          ? _value.allowsBackForwardNavigationGestures
          : allowsBackForwardNavigationGestures as bool?,
      allowsLinkPreview: _zorphyCopyWithIdentical(allowsLinkPreview, _sentinel)
          ? _value.allowsLinkPreview
          : allowsLinkPreview as bool?,
      ignoresViewportScaleLimits:
          _zorphyCopyWithIdentical(ignoresViewportScaleLimits, _sentinel)
          ? _value.ignoresViewportScaleLimits
          : ignoresViewportScaleLimits as bool?,
      allowsInlineMediaPlayback:
          _zorphyCopyWithIdentical(allowsInlineMediaPlayback, _sentinel)
          ? _value.allowsInlineMediaPlayback
          : allowsInlineMediaPlayback as bool?,
      allowsPictureInPictureMediaPlayback:
          _zorphyCopyWithIdentical(
            allowsPictureInPictureMediaPlayback,
            _sentinel,
          )
          ? _value.allowsPictureInPictureMediaPlayback
          : allowsPictureInPictureMediaPlayback as bool?,
      isFraudulentWebsiteWarningEnabled:
          _zorphyCopyWithIdentical(isFraudulentWebsiteWarningEnabled, _sentinel)
          ? _value.isFraudulentWebsiteWarningEnabled
          : isFraudulentWebsiteWarningEnabled as bool?,
      selectionGranularity:
          _zorphyCopyWithIdentical(selectionGranularity, _sentinel)
          ? _value.selectionGranularity
          : selectionGranularity as String?,
      dataDetectorTypes: _zorphyCopyWithIdentical(dataDetectorTypes, _sentinel)
          ? _value.dataDetectorTypes
          : dataDetectorTypes as List<String>?,
      sharedCookiesEnabled:
          _zorphyCopyWithIdentical(sharedCookiesEnabled, _sentinel)
          ? _value.sharedCookiesEnabled
          : sharedCookiesEnabled as bool?,
      automaticallyAdjustsScrollIndicatorInsets:
          _zorphyCopyWithIdentical(
            automaticallyAdjustsScrollIndicatorInsets,
            _sentinel,
          )
          ? _value.automaticallyAdjustsScrollIndicatorInsets
          : automaticallyAdjustsScrollIndicatorInsets as bool?,
      accessibilityIgnoresInvertColors:
          _zorphyCopyWithIdentical(accessibilityIgnoresInvertColors, _sentinel)
          ? _value.accessibilityIgnoresInvertColors
          : accessibilityIgnoresInvertColors as bool?,
      decelerationRate: _zorphyCopyWithIdentical(decelerationRate, _sentinel)
          ? _value.decelerationRate
          : decelerationRate as String?,
      alwaysBounceVertical:
          _zorphyCopyWithIdentical(alwaysBounceVertical, _sentinel)
          ? _value.alwaysBounceVertical
          : alwaysBounceVertical as bool?,
      alwaysBounceHorizontal:
          _zorphyCopyWithIdentical(alwaysBounceHorizontal, _sentinel)
          ? _value.alwaysBounceHorizontal
          : alwaysBounceHorizontal as bool?,
      bouncesHorizontally:
          _zorphyCopyWithIdentical(bouncesHorizontally, _sentinel)
          ? _value.bouncesHorizontally
          : bouncesHorizontally as bool?,
      bouncesVertically: _zorphyCopyWithIdentical(bouncesVertically, _sentinel)
          ? _value.bouncesVertically
          : bouncesVertically as bool?,
      scrollsToTop: _zorphyCopyWithIdentical(scrollsToTop, _sentinel)
          ? _value.scrollsToTop
          : scrollsToTop as bool?,
      isPagingEnabled: _zorphyCopyWithIdentical(isPagingEnabled, _sentinel)
          ? _value.isPagingEnabled
          : isPagingEnabled as bool?,
      maximumZoomScale: _zorphyCopyWithIdentical(maximumZoomScale, _sentinel)
          ? _value.maximumZoomScale
          : maximumZoomScale as double?,
      minimumZoomScale: _zorphyCopyWithIdentical(minimumZoomScale, _sentinel)
          ? _value.minimumZoomScale
          : minimumZoomScale as double?,
      contentInsetAdjustmentBehavior:
          _zorphyCopyWithIdentical(contentInsetAdjustmentBehavior, _sentinel)
          ? _value.contentInsetAdjustmentBehavior
          : contentInsetAdjustmentBehavior as String?,
      isDirectionalLockEnabled:
          _zorphyCopyWithIdentical(isDirectionalLockEnabled, _sentinel)
          ? _value.isDirectionalLockEnabled
          : isDirectionalLockEnabled as bool?,
      mediaType: _zorphyCopyWithIdentical(mediaType, _sentinel)
          ? _value.mediaType
          : mediaType as String?,
      pageZoom: _zorphyCopyWithIdentical(pageZoom, _sentinel)
          ? _value.pageZoom
          : pageZoom as double?,
      limitsNavigationsToAppBoundDomains:
          _zorphyCopyWithIdentical(
            limitsNavigationsToAppBoundDomains,
            _sentinel,
          )
          ? _value.limitsNavigationsToAppBoundDomains
          : limitsNavigationsToAppBoundDomains as bool?,
      useOnNavigationResponse:
          _zorphyCopyWithIdentical(useOnNavigationResponse, _sentinel)
          ? _value.useOnNavigationResponse
          : useOnNavigationResponse as bool?,
      applePayAPIEnabled:
          _zorphyCopyWithIdentical(applePayAPIEnabled, _sentinel)
          ? _value.applePayAPIEnabled
          : applePayAPIEnabled as bool?,
      allowingReadAccessTo:
          _zorphyCopyWithIdentical(allowingReadAccessTo, _sentinel)
          ? _value.allowingReadAccessTo
          : allowingReadAccessTo as String?,
      disableLongPressContextMenuOnLinks:
          _zorphyCopyWithIdentical(
            disableLongPressContextMenuOnLinks,
            _sentinel,
          )
          ? _value.disableLongPressContextMenuOnLinks
          : disableLongPressContextMenuOnLinks as bool?,
      disableInputAccessoryView:
          _zorphyCopyWithIdentical(disableInputAccessoryView, _sentinel)
          ? _value.disableInputAccessoryView
          : disableInputAccessoryView as bool?,
      underPageBackgroundColor:
          _zorphyCopyWithIdentical(underPageBackgroundColor, _sentinel)
          ? _value.underPageBackgroundColor
          : underPageBackgroundColor as int?,
      isTextInteractionEnabled:
          _zorphyCopyWithIdentical(isTextInteractionEnabled, _sentinel)
          ? _value.isTextInteractionEnabled
          : isTextInteractionEnabled as bool?,
      isSiteSpecificQuirksModeEnabled:
          _zorphyCopyWithIdentical(isSiteSpecificQuirksModeEnabled, _sentinel)
          ? _value.isSiteSpecificQuirksModeEnabled
          : isSiteSpecificQuirksModeEnabled as bool?,
      upgradeKnownHostsToHTTPS:
          _zorphyCopyWithIdentical(upgradeKnownHostsToHTTPS, _sentinel)
          ? _value.upgradeKnownHostsToHTTPS
          : upgradeKnownHostsToHTTPS as bool?,
      isElementFullscreenEnabled:
          _zorphyCopyWithIdentical(isElementFullscreenEnabled, _sentinel)
          ? _value.isElementFullscreenEnabled
          : isElementFullscreenEnabled as bool?,
      isFindInteractionEnabled:
          _zorphyCopyWithIdentical(isFindInteractionEnabled, _sentinel)
          ? _value.isFindInteractionEnabled
          : isFindInteractionEnabled as bool?,
      minimumViewportInset:
          _zorphyCopyWithIdentical(minimumViewportInset, _sentinel)
          ? _value.minimumViewportInset
          : minimumViewportInset as List<double>?,
      maximumViewportInset:
          _zorphyCopyWithIdentical(maximumViewportInset, _sentinel)
          ? _value.maximumViewportInset
          : maximumViewportInset as List<double>?,
      isInspectable: _zorphyCopyWithIdentical(isInspectable, _sentinel)
          ? _value.isInspectable
          : isInspectable as bool?,
      shouldPrintBackgrounds:
          _zorphyCopyWithIdentical(shouldPrintBackgrounds, _sentinel)
          ? _value.shouldPrintBackgrounds
          : shouldPrintBackgrounds as bool?,
      allowBackgroundAudioPlaying:
          _zorphyCopyWithIdentical(allowBackgroundAudioPlaying, _sentinel)
          ? _value.allowBackgroundAudioPlaying
          : allowBackgroundAudioPlaying as bool?,
      webViewAssetLoader:
          _zorphyCopyWithIdentical(webViewAssetLoader, _sentinel)
          ? _value.webViewAssetLoader
          : webViewAssetLoader as String?,
      iframeAllow: _zorphyCopyWithIdentical(iframeAllow, _sentinel)
          ? _value.iframeAllow
          : iframeAllow as String?,
      iframeAllowFullscreen:
          _zorphyCopyWithIdentical(iframeAllowFullscreen, _sentinel)
          ? _value.iframeAllowFullscreen
          : iframeAllowFullscreen as bool?,
      iframeSandbox: _zorphyCopyWithIdentical(iframeSandbox, _sentinel)
          ? _value.iframeSandbox
          : iframeSandbox as List<String>?,
      iframeReferrerPolicy:
          _zorphyCopyWithIdentical(iframeReferrerPolicy, _sentinel)
          ? _value.iframeReferrerPolicy
          : iframeReferrerPolicy as String?,
      iframeName: _zorphyCopyWithIdentical(iframeName, _sentinel)
          ? _value.iframeName
          : iframeName as String?,
      iframeCsp: _zorphyCopyWithIdentical(iframeCsp, _sentinel)
          ? _value.iframeCsp
          : iframeCsp as String?,
      dismissDialogues: _zorphyCopyWithIdentical(dismissDialogues, _sentinel)
          ? _value.dismissDialogues
          : dismissDialogues as bool?,
      consoleLogEnabled: _zorphyCopyWithIdentical(consoleLogEnabled, _sentinel)
          ? _value.consoleLogEnabled
          : consoleLogEnabled as bool?,
      passkeyBridgeEnabled:
          _zorphyCopyWithIdentical(passkeyBridgeEnabled, _sentinel)
          ? _value.passkeyBridgeEnabled
          : passkeyBridgeEnabled as bool?,
      insetsForWebContentToIgnore:
          _zorphyCopyWithIdentical(insetsForWebContentToIgnore, _sentinel)
          ? _value.insetsForWebContentToIgnore
          : insetsForWebContentToIgnore as List<String>?,
      useNetworkCapture: _zorphyCopyWithIdentical(useNetworkCapture, _sentinel)
          ? _value.useNetworkCapture
          : useNetworkCapture as bool?,
      networkCaptureMaxBodySize:
          _zorphyCopyWithIdentical(networkCaptureMaxBodySize, _sentinel)
          ? _value.networkCaptureMaxBodySize
          : networkCaptureMaxBodySize as int?,
      networkCaptureBodies:
          _zorphyCopyWithIdentical(networkCaptureBodies, _sentinel)
          ? _value.networkCaptureBodies
          : networkCaptureBodies as bool?,
      networkCaptureBinaryBodies:
          _zorphyCopyWithIdentical(networkCaptureBinaryBodies, _sentinel)
          ? _value.networkCaptureBinaryBodies
          : networkCaptureBinaryBodies as bool?,
      networkCaptureUrlPatterns:
          _zorphyCopyWithIdentical(networkCaptureUrlPatterns, _sentinel)
          ? _value.networkCaptureUrlPatterns
          : networkCaptureUrlPatterns as List<String>?,
      networkCaptureUrlPatternType:
          _zorphyCopyWithIdentical(networkCaptureUrlPatternType, _sentinel)
          ? _value.networkCaptureUrlPatternType
          : networkCaptureUrlPatternType as String?,
      networkCaptureResourceTypes:
          _zorphyCopyWithIdentical(networkCaptureResourceTypes, _sentinel)
          ? _value.networkCaptureResourceTypes
          : networkCaptureResourceTypes as List<String>?,
      networkCaptureMimeTypes:
          _zorphyCopyWithIdentical(networkCaptureMimeTypes, _sentinel)
          ? _value.networkCaptureMimeTypes
          : networkCaptureMimeTypes as List<String>?,
      networkCapture: _zorphyCopyWithIdentical(networkCapture, _sentinel)
          ? _value.networkCapture
          : networkCapture as String?,
      backgroundColor: _zorphyCopyWithIdentical(backgroundColor, _sentinel)
          ? _value.backgroundColor
          : backgroundColor as int?,
      debuggingEnabled: _zorphyCopyWithIdentical(debuggingEnabled, _sentinel)
          ? _value.debuggingEnabled
          : debuggingEnabled as bool?,
      bridgeEnabled: _zorphyCopyWithIdentical(bridgeEnabled, _sentinel)
          ? _value.bridgeEnabled
          : bridgeEnabled as bool?,
      bridgeAllowedOrigins:
          _zorphyCopyWithIdentical(bridgeAllowedOrigins, _sentinel)
          ? _value.bridgeAllowedOrigins
          : bridgeAllowedOrigins as List<String>?,
      captureEnabled: _zorphyCopyWithIdentical(captureEnabled, _sentinel)
          ? _value.captureEnabled
          : captureEnabled as bool?,
    );
  }
}

class WebViewSettingsProfileMockData {
  WebViewSettingsProfileMockData._();

  static WebViewSettingsProfile single({int seed = 0, int depth = 0}) {
    return WebViewSettingsProfile.fromTrusted(
      useShouldOverrideUrlLoading: (seed + 107) % 2 == 0,
      useOnLoadResource: seed.isEven,
      useOnDownloadStart: seed.isEven,
      userAgent: 'useragent-${seed}',
      applicationNameForUserAgent: 'applicationnameforuseragent-${seed}',
      javaScriptEnabled: seed.isEven,
      javaScriptCanOpenWindowsAutomatically: (seed + 309) % 2 == 0,
      mediaPlaybackRequiresUserGesture: (seed + 257) % 2 == 0,
      minimumFontSize: seed % 97 + 742,
      verticalScrollBarEnabled: (seed + 281) % 2 == 0,
      horizontalScrollBarEnabled: (seed + 991) % 2 == 0,
      resourceCustomSchemes: ['resourcecustomschemes-${seed}'],
      contentBlockers: ['contentblockers-${seed}'],
      preferredContentMode: 'preferredcontentmode-${seed}',
      useShouldInterceptAjaxRequest: (seed + 351) % 2 == 0,
      interceptOnlyAsyncAjaxRequests: seed.isEven,
      useShouldInterceptFetchRequest: (seed + 413) % 2 == 0,
      incognito: seed.isEven,
      persistentStoreIdentifier: 'persistentstoreidentifier-${seed}',
      cacheEnabled: (seed + 143) % 2 == 0,
      transparentBackground: seed.isEven,
      disableVerticalScroll: (seed + 83) % 2 == 0,
      disableHorizontalScroll: (seed + 113) % 2 == 0,
      disableContextMenu: seed.isEven,
      stylusHandwritingEnabled: seed.isEven,
      supportZoom: seed.isEven,
      allowFileAccessFromFileURLs: (seed + 707) % 2 == 0,
      allowUniversalAccessFromFileURLs: seed.isEven,
      builtInZoomControls: seed.isEven,
      displayZoomControls: (seed + 291) % 2 == 0,
      databaseEnabled: seed.isEven,
      domStorageEnabled: seed.isEven,
      useWideViewPort: seed.isEven,
      safeBrowsingEnabled: (seed + 301) % 2 == 0,
      mixedContentMode: 'mixedcontentmode-${seed}',
      allowContentAccess: seed.isEven,
      allowFileAccess: (seed + 201) % 2 == 0,
      blockNetworkImage: seed.isEven,
      blockNetworkLoads: seed.isEven,
      cacheMode: 'cachemode-${seed}',
      cursiveFontFamily: 'cursivefontfamily-${seed}',
      defaultFixedFontSize: seed % 97 + 875,
      defaultFontSize: seed % 97 + 209,
      defaultTextEncodingName: 'defaulttextencodingname-${seed}',
      disabledActionModeMenuItems: 'disabledactionmodemenuitems-${seed}',
      fantasyFontFamily: 'fantasyfontfamily-${seed}',
      fixedFontFamily: 'fixedfontfamily-${seed}',
      forceDark: 'forcedark-${seed}',
      forceDarkStrategy: 'forcedarkstrategy-${seed}',
      geolocationEnabled: (seed + 395) % 2 == 0,
      layoutAlgorithm: 'layoutalgorithm-${seed}',
      loadWithOverviewMode: seed.isEven,
      loadsImagesAutomatically: seed.isEven,
      minimumLogicalFontSize: seed % 97 + 731,
      needInitialFocus: seed.isEven,
      offscreenPreRaster: (seed + 325) % 2 == 0,
      sansSerifFontFamily: 'sansseriffontfamily-${seed}',
      serifFontFamily: 'seriffontfamily-${seed}',
      standardFontFamily: 'standardfontfamily-${seed}',
      saveFormData: (seed + 43) % 2 == 0,
      thirdPartyCookiesEnabled: (seed + 657) % 2 == 0,
      hardwareAcceleration: seed.isEven,
      initialScale: seed % 97 + 214,
      supportMultipleWindows: seed.isEven,
      regexToCancelSubFramesLoading: 'regextocancelsubframesloading-${seed}',
      regexToCancelOverrideUrlLoading:
          'regextocanceloverrideurlloading-${seed}',
      useHybridComposition: (seed + 895) % 2 == 0,
      useShouldInterceptRequest: (seed + 103) % 2 == 0,
      useOnRenderProcessGone: seed.isEven,
      overScrollMode: 'overscrollmode-${seed}',
      networkAvailable: (seed + 795) % 2 == 0,
      scrollBarStyle: 'scrollbarstyle-${seed}',
      verticalScrollbarPosition: 'verticalscrollbarposition-${seed}',
      scrollBarDefaultDelayBeforeFade: seed % 97 + 339,
      scrollbarFadingEnabled: seed.isEven,
      scrollBarFadeDuration: seed % 97 + 958,
      rendererPriorityPolicy: 'rendererprioritypolicy-${seed}',
      disableDefaultErrorPage: seed.isEven,
      verticalScrollbarThumbColor: seed % 97 + 573,
      verticalScrollbarTrackColor: seed % 97 + 312,
      horizontalScrollbarThumbColor: seed % 97 + 183,
      horizontalScrollbarTrackColor: seed % 97 + 922,
      algorithmicDarkeningAllowed: seed.isEven,
      paymentRequestEnabled: seed.isEven,
      webAuthenticationSupport: 'webauthenticationsupport-${seed}',
      enterpriseAuthenticationAppLinkPolicyEnabled: (seed + 485) % 2 == 0,
      defaultVideoPoster: 'defaultvideoposter-${seed}',
      requestedWithHeaderOriginAllowList: [
        'requestedwithheaderoriginallowlist-${seed}',
      ],
      disallowOverScroll: seed.isEven,
      enableViewportScale: (seed + 297) % 2 == 0,
      suppressesIncrementalRendering: (seed + 741) % 2 == 0,
      allowsAirPlayForMediaPlayback: seed.isEven,
      allowsBackForwardNavigationGestures: seed.isEven,
      allowsLinkPreview: seed.isEven,
      ignoresViewportScaleLimits: (seed + 707) % 2 == 0,
      allowsInlineMediaPlayback: seed.isEven,
      allowsPictureInPictureMediaPlayback: seed.isEven,
      isFraudulentWebsiteWarningEnabled: seed.isEven,
      selectionGranularity: 'selectiongranularity-${seed}',
      dataDetectorTypes: ['datadetectortypes-${seed}'],
      sharedCookiesEnabled: (seed + 31) % 2 == 0,
      automaticallyAdjustsScrollIndicatorInsets: (seed + 143) % 2 == 0,
      accessibilityIgnoresInvertColors: (seed + 409) % 2 == 0,
      decelerationRate: 'decelerationrate-${seed}',
      alwaysBounceVertical: (seed + 837) % 2 == 0,
      alwaysBounceHorizontal: (seed + 787) % 2 == 0,
      bouncesHorizontally: seed.isEven,
      bouncesVertically: seed.isEven,
      scrollsToTop: seed.isEven,
      isPagingEnabled: (seed + 731) % 2 == 0,
      maximumZoomScale: (seed % 97 + 335).toDouble() + 0.5,
      minimumZoomScale: (seed % 97 + 993).toDouble() + 0.5,
      contentInsetAdjustmentBehavior: 'contentinsetadjustmentbehavior-${seed}',
      isDirectionalLockEnabled: seed.isEven,
      mediaType: 'mediatype-${seed}',
      pageZoom: (seed % 97 + 74).toDouble() + 0.5,
      limitsNavigationsToAppBoundDomains: seed.isEven,
      useOnNavigationResponse: (seed + 219) % 2 == 0,
      applePayAPIEnabled: (seed + 189) % 2 == 0,
      allowingReadAccessTo: 'allowingreadaccessto-${seed}',
      disableLongPressContextMenuOnLinks: (seed + 787) % 2 == 0,
      disableInputAccessoryView: (seed + 333) % 2 == 0,
      underPageBackgroundColor: seed % 97 + 958,
      isTextInteractionEnabled: seed.isEven,
      isSiteSpecificQuirksModeEnabled: seed.isEven,
      upgradeKnownHostsToHTTPS: seed.isEven,
      isElementFullscreenEnabled: seed.isEven,
      isFindInteractionEnabled: seed.isEven,
      minimumViewportInset: [(seed % 97 + 113).toDouble() + 0.5],
      maximumViewportInset: [(seed % 97 + 295).toDouble() + 0.5],
      isInspectable: seed.isEven,
      shouldPrintBackgrounds: (seed + 19) % 2 == 0,
      allowBackgroundAudioPlaying: (seed + 759) % 2 == 0,
      webViewAssetLoader: 'webviewassetloader-${seed}',
      iframeAllow: 'iframeallow-${seed}',
      iframeAllowFullscreen: seed.isEven,
      iframeSandbox: ['iframesandbox-${seed}'],
      iframeReferrerPolicy: 'iframereferrerpolicy-${seed}',
      iframeName: 'iframename-${seed}',
      iframeCsp: 'iframecsp-${seed}',
      dismissDialogues: (seed + 249) % 2 == 0,
      consoleLogEnabled: seed.isEven,
      passkeyBridgeEnabled: seed.isEven,
      insetsForWebContentToIgnore: ['insetsforwebcontenttoignore-${seed}'],
      useNetworkCapture: (seed + 823) % 2 == 0,
      networkCaptureMaxBodySize: seed % 97 + 615,
      networkCaptureBodies: seed.isEven,
      networkCaptureBinaryBodies: (seed + 33) % 2 == 0,
      networkCaptureUrlPatterns: ['networkcaptureurlpatterns-${seed}'],
      networkCaptureUrlPatternType: 'networkcaptureurlpatterntype-${seed}',
      networkCaptureResourceTypes: ['networkcaptureresourcetypes-${seed}'],
      networkCaptureMimeTypes: ['networkcapturemimetypes-${seed}'],
      networkCapture: 'networkcapture-${seed}',
      backgroundColor: seed % 97 + 37,
      debuggingEnabled: (seed + 643) % 2 == 0,
      bridgeEnabled: seed.isEven,
      bridgeAllowedOrigins: ['bridgeallowedorigins-${seed}'],
      captureEnabled: (seed + 979) % 2 == 0,
    );
  }

  static WebViewSettingsProfile? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewSettingsProfile> list({int count = 10}) {
    return List<WebViewSettingsProfile>.generate(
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

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WebViewSettingsProfile] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewSettingsProfile.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewSettingsProfileLenses {
  const WebViewSettingsProfileLenses();

  ZorphyLens<WebViewSettingsProfile, bool?> get useShouldOverrideUrlLoading =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useShouldOverrideUrlLoadingPointer,
        get: _getUseShouldOverrideUrlLoading,
        set: _setUseShouldOverrideUrlLoading,
      );

  static bool? _getUseShouldOverrideUrlLoading(WebViewSettingsProfile root) =>
      root.useShouldOverrideUrlLoading;

  static WebViewSettingsProfile _setUseShouldOverrideUrlLoading(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldOverrideUrlLoading: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useOnLoadResource =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useOnLoadResourcePointer,
        get: _getUseOnLoadResource,
        set: _setUseOnLoadResource,
      );

  static bool? _getUseOnLoadResource(WebViewSettingsProfile root) =>
      root.useOnLoadResource;

  static WebViewSettingsProfile _setUseOnLoadResource(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnLoadResource: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useOnDownloadStart =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useOnDownloadStartPointer,
        get: _getUseOnDownloadStart,
        set: _setUseOnDownloadStart,
      );

  static bool? _getUseOnDownloadStart(WebViewSettingsProfile root) =>
      root.useOnDownloadStart;

  static WebViewSettingsProfile _setUseOnDownloadStart(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnDownloadStart: value);

  ZorphyLens<WebViewSettingsProfile, String?> get userAgent =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static String? _getUserAgent(WebViewSettingsProfile root) => root.userAgent;

  static WebViewSettingsProfile _setUserAgent(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(userAgent: value);

  ZorphyLens<WebViewSettingsProfile, String?> get applicationNameForUserAgent =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.applicationNameForUserAgentPointer,
        get: _getApplicationNameForUserAgent,
        set: _setApplicationNameForUserAgent,
      );

  static String? _getApplicationNameForUserAgent(WebViewSettingsProfile root) =>
      root.applicationNameForUserAgent;

  static WebViewSettingsProfile _setApplicationNameForUserAgent(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(applicationNameForUserAgent: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get javaScriptEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.javaScriptEnabledPointer,
        get: _getJavaScriptEnabled,
        set: _setJavaScriptEnabled,
      );

  static bool? _getJavaScriptEnabled(WebViewSettingsProfile root) =>
      root.javaScriptEnabled;

  static WebViewSettingsProfile _setJavaScriptEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(javaScriptEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get javaScriptCanOpenWindowsAutomatically =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path:
            WebViewSettingsProfile.javaScriptCanOpenWindowsAutomaticallyPointer,
        get: _getJavaScriptCanOpenWindowsAutomatically,
        set: _setJavaScriptCanOpenWindowsAutomatically,
      );

  static bool? _getJavaScriptCanOpenWindowsAutomatically(
    WebViewSettingsProfile root,
  ) => root.javaScriptCanOpenWindowsAutomatically;

  static WebViewSettingsProfile _setJavaScriptCanOpenWindowsAutomatically(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(javaScriptCanOpenWindowsAutomatically: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get mediaPlaybackRequiresUserGesture =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.mediaPlaybackRequiresUserGesturePointer,
        get: _getMediaPlaybackRequiresUserGesture,
        set: _setMediaPlaybackRequiresUserGesture,
      );

  static bool? _getMediaPlaybackRequiresUserGesture(
    WebViewSettingsProfile root,
  ) => root.mediaPlaybackRequiresUserGesture;

  static WebViewSettingsProfile _setMediaPlaybackRequiresUserGesture(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(mediaPlaybackRequiresUserGesture: value);

  ZorphyLens<WebViewSettingsProfile, int?> get minimumFontSize =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.minimumFontSizePointer,
        get: _getMinimumFontSize,
        set: _setMinimumFontSize,
      );

  static int? _getMinimumFontSize(WebViewSettingsProfile root) =>
      root.minimumFontSize;

  static WebViewSettingsProfile _setMinimumFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(minimumFontSize: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get verticalScrollBarEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.verticalScrollBarEnabledPointer,
        get: _getVerticalScrollBarEnabled,
        set: _setVerticalScrollBarEnabled,
      );

  static bool? _getVerticalScrollBarEnabled(WebViewSettingsProfile root) =>
      root.verticalScrollBarEnabled;

  static WebViewSettingsProfile _setVerticalScrollBarEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(verticalScrollBarEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get horizontalScrollBarEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.horizontalScrollBarEnabledPointer,
        get: _getHorizontalScrollBarEnabled,
        set: _setHorizontalScrollBarEnabled,
      );

  static bool? _getHorizontalScrollBarEnabled(WebViewSettingsProfile root) =>
      root.horizontalScrollBarEnabled;

  static WebViewSettingsProfile _setHorizontalScrollBarEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(horizontalScrollBarEnabled: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?> get resourceCustomSchemes =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.resourceCustomSchemesPointer,
        get: _getResourceCustomSchemes,
        set: _setResourceCustomSchemes,
      );

  static List<String>? _getResourceCustomSchemes(WebViewSettingsProfile root) =>
      root.resourceCustomSchemes;

  static WebViewSettingsProfile _setResourceCustomSchemes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(resourceCustomSchemes: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?> get contentBlockers =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.contentBlockersPointer,
        get: _getContentBlockers,
        set: _setContentBlockers,
      );

  static List<String>? _getContentBlockers(WebViewSettingsProfile root) =>
      root.contentBlockers;

  static WebViewSettingsProfile _setContentBlockers(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(contentBlockers: value);

  ZorphyLens<WebViewSettingsProfile, String?> get preferredContentMode =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.preferredContentModePointer,
        get: _getPreferredContentMode,
        set: _setPreferredContentMode,
      );

  static String? _getPreferredContentMode(WebViewSettingsProfile root) =>
      root.preferredContentMode;

  static WebViewSettingsProfile _setPreferredContentMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(preferredContentMode: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useShouldInterceptAjaxRequest =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useShouldInterceptAjaxRequestPointer,
        get: _getUseShouldInterceptAjaxRequest,
        set: _setUseShouldInterceptAjaxRequest,
      );

  static bool? _getUseShouldInterceptAjaxRequest(WebViewSettingsProfile root) =>
      root.useShouldInterceptAjaxRequest;

  static WebViewSettingsProfile _setUseShouldInterceptAjaxRequest(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldInterceptAjaxRequest: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get interceptOnlyAsyncAjaxRequests =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.interceptOnlyAsyncAjaxRequestsPointer,
        get: _getInterceptOnlyAsyncAjaxRequests,
        set: _setInterceptOnlyAsyncAjaxRequests,
      );

  static bool? _getInterceptOnlyAsyncAjaxRequests(
    WebViewSettingsProfile root,
  ) => root.interceptOnlyAsyncAjaxRequests;

  static WebViewSettingsProfile _setInterceptOnlyAsyncAjaxRequests(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(interceptOnlyAsyncAjaxRequests: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get useShouldInterceptFetchRequest =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useShouldInterceptFetchRequestPointer,
        get: _getUseShouldInterceptFetchRequest,
        set: _setUseShouldInterceptFetchRequest,
      );

  static bool? _getUseShouldInterceptFetchRequest(
    WebViewSettingsProfile root,
  ) => root.useShouldInterceptFetchRequest;

  static WebViewSettingsProfile _setUseShouldInterceptFetchRequest(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldInterceptFetchRequest: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get incognito =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.incognitoPointer,
        get: _getIncognito,
        set: _setIncognito,
      );

  static bool? _getIncognito(WebViewSettingsProfile root) => root.incognito;

  static WebViewSettingsProfile _setIncognito(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(incognito: value);

  ZorphyLens<WebViewSettingsProfile, String?> get persistentStoreIdentifier =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.persistentStoreIdentifierPointer,
        get: _getPersistentStoreIdentifier,
        set: _setPersistentStoreIdentifier,
      );

  static String? _getPersistentStoreIdentifier(WebViewSettingsProfile root) =>
      root.persistentStoreIdentifier;

  static WebViewSettingsProfile _setPersistentStoreIdentifier(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(persistentStoreIdentifier: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get cacheEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.cacheEnabledPointer,
        get: _getCacheEnabled,
        set: _setCacheEnabled,
      );

  static bool? _getCacheEnabled(WebViewSettingsProfile root) =>
      root.cacheEnabled;

  static WebViewSettingsProfile _setCacheEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(cacheEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get transparentBackground =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.transparentBackgroundPointer,
        get: _getTransparentBackground,
        set: _setTransparentBackground,
      );

  static bool? _getTransparentBackground(WebViewSettingsProfile root) =>
      root.transparentBackground;

  static WebViewSettingsProfile _setTransparentBackground(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(transparentBackground: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get disableVerticalScroll =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disableVerticalScrollPointer,
        get: _getDisableVerticalScroll,
        set: _setDisableVerticalScroll,
      );

  static bool? _getDisableVerticalScroll(WebViewSettingsProfile root) =>
      root.disableVerticalScroll;

  static WebViewSettingsProfile _setDisableVerticalScroll(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableVerticalScroll: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get disableHorizontalScroll =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disableHorizontalScrollPointer,
        get: _getDisableHorizontalScroll,
        set: _setDisableHorizontalScroll,
      );

  static bool? _getDisableHorizontalScroll(WebViewSettingsProfile root) =>
      root.disableHorizontalScroll;

  static WebViewSettingsProfile _setDisableHorizontalScroll(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableHorizontalScroll: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get disableContextMenu =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disableContextMenuPointer,
        get: _getDisableContextMenu,
        set: _setDisableContextMenu,
      );

  static bool? _getDisableContextMenu(WebViewSettingsProfile root) =>
      root.disableContextMenu;

  static WebViewSettingsProfile _setDisableContextMenu(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableContextMenu: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get stylusHandwritingEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.stylusHandwritingEnabledPointer,
        get: _getStylusHandwritingEnabled,
        set: _setStylusHandwritingEnabled,
      );

  static bool? _getStylusHandwritingEnabled(WebViewSettingsProfile root) =>
      root.stylusHandwritingEnabled;

  static WebViewSettingsProfile _setStylusHandwritingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(stylusHandwritingEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get supportZoom =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.supportZoomPointer,
        get: _getSupportZoom,
        set: _setSupportZoom,
      );

  static bool? _getSupportZoom(WebViewSettingsProfile root) => root.supportZoom;

  static WebViewSettingsProfile _setSupportZoom(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(supportZoom: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowFileAccessFromFileURLs =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowFileAccessFromFileURLsPointer,
        get: _getAllowFileAccessFromFileURLs,
        set: _setAllowFileAccessFromFileURLs,
      );

  static bool? _getAllowFileAccessFromFileURLs(WebViewSettingsProfile root) =>
      root.allowFileAccessFromFileURLs;

  static WebViewSettingsProfile _setAllowFileAccessFromFileURLs(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowFileAccessFromFileURLs: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get allowUniversalAccessFromFileURLs =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowUniversalAccessFromFileURLsPointer,
        get: _getAllowUniversalAccessFromFileURLs,
        set: _setAllowUniversalAccessFromFileURLs,
      );

  static bool? _getAllowUniversalAccessFromFileURLs(
    WebViewSettingsProfile root,
  ) => root.allowUniversalAccessFromFileURLs;

  static WebViewSettingsProfile _setAllowUniversalAccessFromFileURLs(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowUniversalAccessFromFileURLs: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get builtInZoomControls =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.builtInZoomControlsPointer,
        get: _getBuiltInZoomControls,
        set: _setBuiltInZoomControls,
      );

  static bool? _getBuiltInZoomControls(WebViewSettingsProfile root) =>
      root.builtInZoomControls;

  static WebViewSettingsProfile _setBuiltInZoomControls(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(builtInZoomControls: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get displayZoomControls =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.displayZoomControlsPointer,
        get: _getDisplayZoomControls,
        set: _setDisplayZoomControls,
      );

  static bool? _getDisplayZoomControls(WebViewSettingsProfile root) =>
      root.displayZoomControls;

  static WebViewSettingsProfile _setDisplayZoomControls(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(displayZoomControls: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get databaseEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.databaseEnabledPointer,
        get: _getDatabaseEnabled,
        set: _setDatabaseEnabled,
      );

  static bool? _getDatabaseEnabled(WebViewSettingsProfile root) =>
      root.databaseEnabled;

  static WebViewSettingsProfile _setDatabaseEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(databaseEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get domStorageEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.domStorageEnabledPointer,
        get: _getDomStorageEnabled,
        set: _setDomStorageEnabled,
      );

  static bool? _getDomStorageEnabled(WebViewSettingsProfile root) =>
      root.domStorageEnabled;

  static WebViewSettingsProfile _setDomStorageEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(domStorageEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useWideViewPort =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useWideViewPortPointer,
        get: _getUseWideViewPort,
        set: _setUseWideViewPort,
      );

  static bool? _getUseWideViewPort(WebViewSettingsProfile root) =>
      root.useWideViewPort;

  static WebViewSettingsProfile _setUseWideViewPort(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useWideViewPort: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get safeBrowsingEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.safeBrowsingEnabledPointer,
        get: _getSafeBrowsingEnabled,
        set: _setSafeBrowsingEnabled,
      );

  static bool? _getSafeBrowsingEnabled(WebViewSettingsProfile root) =>
      root.safeBrowsingEnabled;

  static WebViewSettingsProfile _setSafeBrowsingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(safeBrowsingEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get mixedContentMode =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.mixedContentModePointer,
        get: _getMixedContentMode,
        set: _setMixedContentMode,
      );

  static String? _getMixedContentMode(WebViewSettingsProfile root) =>
      root.mixedContentMode;

  static WebViewSettingsProfile _setMixedContentMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(mixedContentMode: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowContentAccess =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowContentAccessPointer,
        get: _getAllowContentAccess,
        set: _setAllowContentAccess,
      );

  static bool? _getAllowContentAccess(WebViewSettingsProfile root) =>
      root.allowContentAccess;

  static WebViewSettingsProfile _setAllowContentAccess(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowContentAccess: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowFileAccess =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowFileAccessPointer,
        get: _getAllowFileAccess,
        set: _setAllowFileAccess,
      );

  static bool? _getAllowFileAccess(WebViewSettingsProfile root) =>
      root.allowFileAccess;

  static WebViewSettingsProfile _setAllowFileAccess(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowFileAccess: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get blockNetworkImage =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.blockNetworkImagePointer,
        get: _getBlockNetworkImage,
        set: _setBlockNetworkImage,
      );

  static bool? _getBlockNetworkImage(WebViewSettingsProfile root) =>
      root.blockNetworkImage;

  static WebViewSettingsProfile _setBlockNetworkImage(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(blockNetworkImage: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get blockNetworkLoads =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.blockNetworkLoadsPointer,
        get: _getBlockNetworkLoads,
        set: _setBlockNetworkLoads,
      );

  static bool? _getBlockNetworkLoads(WebViewSettingsProfile root) =>
      root.blockNetworkLoads;

  static WebViewSettingsProfile _setBlockNetworkLoads(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(blockNetworkLoads: value);

  ZorphyLens<WebViewSettingsProfile, String?> get cacheMode =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.cacheModePointer,
        get: _getCacheMode,
        set: _setCacheMode,
      );

  static String? _getCacheMode(WebViewSettingsProfile root) => root.cacheMode;

  static WebViewSettingsProfile _setCacheMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(cacheMode: value);

  ZorphyLens<WebViewSettingsProfile, String?> get cursiveFontFamily =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.cursiveFontFamilyPointer,
        get: _getCursiveFontFamily,
        set: _setCursiveFontFamily,
      );

  static String? _getCursiveFontFamily(WebViewSettingsProfile root) =>
      root.cursiveFontFamily;

  static WebViewSettingsProfile _setCursiveFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(cursiveFontFamily: value);

  ZorphyLens<WebViewSettingsProfile, int?> get defaultFixedFontSize =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.defaultFixedFontSizePointer,
        get: _getDefaultFixedFontSize,
        set: _setDefaultFixedFontSize,
      );

  static int? _getDefaultFixedFontSize(WebViewSettingsProfile root) =>
      root.defaultFixedFontSize;

  static WebViewSettingsProfile _setDefaultFixedFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(defaultFixedFontSize: value);

  ZorphyLens<WebViewSettingsProfile, int?> get defaultFontSize =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.defaultFontSizePointer,
        get: _getDefaultFontSize,
        set: _setDefaultFontSize,
      );

  static int? _getDefaultFontSize(WebViewSettingsProfile root) =>
      root.defaultFontSize;

  static WebViewSettingsProfile _setDefaultFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(defaultFontSize: value);

  ZorphyLens<WebViewSettingsProfile, String?> get defaultTextEncodingName =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.defaultTextEncodingNamePointer,
        get: _getDefaultTextEncodingName,
        set: _setDefaultTextEncodingName,
      );

  static String? _getDefaultTextEncodingName(WebViewSettingsProfile root) =>
      root.defaultTextEncodingName;

  static WebViewSettingsProfile _setDefaultTextEncodingName(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(defaultTextEncodingName: value);

  ZorphyLens<WebViewSettingsProfile, String?> get disabledActionModeMenuItems =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.disabledActionModeMenuItemsPointer,
        get: _getDisabledActionModeMenuItems,
        set: _setDisabledActionModeMenuItems,
      );

  static String? _getDisabledActionModeMenuItems(WebViewSettingsProfile root) =>
      root.disabledActionModeMenuItems;

  static WebViewSettingsProfile _setDisabledActionModeMenuItems(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(disabledActionModeMenuItems: value);

  ZorphyLens<WebViewSettingsProfile, String?> get fantasyFontFamily =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.fantasyFontFamilyPointer,
        get: _getFantasyFontFamily,
        set: _setFantasyFontFamily,
      );

  static String? _getFantasyFontFamily(WebViewSettingsProfile root) =>
      root.fantasyFontFamily;

  static WebViewSettingsProfile _setFantasyFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(fantasyFontFamily: value);

  ZorphyLens<WebViewSettingsProfile, String?> get fixedFontFamily =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.fixedFontFamilyPointer,
        get: _getFixedFontFamily,
        set: _setFixedFontFamily,
      );

  static String? _getFixedFontFamily(WebViewSettingsProfile root) =>
      root.fixedFontFamily;

  static WebViewSettingsProfile _setFixedFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(fixedFontFamily: value);

  ZorphyLens<WebViewSettingsProfile, String?> get forceDark =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.forceDarkPointer,
        get: _getForceDark,
        set: _setForceDark,
      );

  static String? _getForceDark(WebViewSettingsProfile root) => root.forceDark;

  static WebViewSettingsProfile _setForceDark(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(forceDark: value);

  ZorphyLens<WebViewSettingsProfile, String?> get forceDarkStrategy =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.forceDarkStrategyPointer,
        get: _getForceDarkStrategy,
        set: _setForceDarkStrategy,
      );

  static String? _getForceDarkStrategy(WebViewSettingsProfile root) =>
      root.forceDarkStrategy;

  static WebViewSettingsProfile _setForceDarkStrategy(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(forceDarkStrategy: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get geolocationEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.geolocationEnabledPointer,
        get: _getGeolocationEnabled,
        set: _setGeolocationEnabled,
      );

  static bool? _getGeolocationEnabled(WebViewSettingsProfile root) =>
      root.geolocationEnabled;

  static WebViewSettingsProfile _setGeolocationEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(geolocationEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get layoutAlgorithm =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.layoutAlgorithmPointer,
        get: _getLayoutAlgorithm,
        set: _setLayoutAlgorithm,
      );

  static String? _getLayoutAlgorithm(WebViewSettingsProfile root) =>
      root.layoutAlgorithm;

  static WebViewSettingsProfile _setLayoutAlgorithm(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(layoutAlgorithm: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get loadWithOverviewMode =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.loadWithOverviewModePointer,
        get: _getLoadWithOverviewMode,
        set: _setLoadWithOverviewMode,
      );

  static bool? _getLoadWithOverviewMode(WebViewSettingsProfile root) =>
      root.loadWithOverviewMode;

  static WebViewSettingsProfile _setLoadWithOverviewMode(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(loadWithOverviewMode: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get loadsImagesAutomatically =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.loadsImagesAutomaticallyPointer,
        get: _getLoadsImagesAutomatically,
        set: _setLoadsImagesAutomatically,
      );

  static bool? _getLoadsImagesAutomatically(WebViewSettingsProfile root) =>
      root.loadsImagesAutomatically;

  static WebViewSettingsProfile _setLoadsImagesAutomatically(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(loadsImagesAutomatically: value);

  ZorphyLens<WebViewSettingsProfile, int?> get minimumLogicalFontSize =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.minimumLogicalFontSizePointer,
        get: _getMinimumLogicalFontSize,
        set: _setMinimumLogicalFontSize,
      );

  static int? _getMinimumLogicalFontSize(WebViewSettingsProfile root) =>
      root.minimumLogicalFontSize;

  static WebViewSettingsProfile _setMinimumLogicalFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(minimumLogicalFontSize: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get needInitialFocus =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.needInitialFocusPointer,
        get: _getNeedInitialFocus,
        set: _setNeedInitialFocus,
      );

  static bool? _getNeedInitialFocus(WebViewSettingsProfile root) =>
      root.needInitialFocus;

  static WebViewSettingsProfile _setNeedInitialFocus(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(needInitialFocus: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get offscreenPreRaster =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.offscreenPreRasterPointer,
        get: _getOffscreenPreRaster,
        set: _setOffscreenPreRaster,
      );

  static bool? _getOffscreenPreRaster(WebViewSettingsProfile root) =>
      root.offscreenPreRaster;

  static WebViewSettingsProfile _setOffscreenPreRaster(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(offscreenPreRaster: value);

  ZorphyLens<WebViewSettingsProfile, String?> get sansSerifFontFamily =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.sansSerifFontFamilyPointer,
        get: _getSansSerifFontFamily,
        set: _setSansSerifFontFamily,
      );

  static String? _getSansSerifFontFamily(WebViewSettingsProfile root) =>
      root.sansSerifFontFamily;

  static WebViewSettingsProfile _setSansSerifFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(sansSerifFontFamily: value);

  ZorphyLens<WebViewSettingsProfile, String?> get serifFontFamily =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.serifFontFamilyPointer,
        get: _getSerifFontFamily,
        set: _setSerifFontFamily,
      );

  static String? _getSerifFontFamily(WebViewSettingsProfile root) =>
      root.serifFontFamily;

  static WebViewSettingsProfile _setSerifFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(serifFontFamily: value);

  ZorphyLens<WebViewSettingsProfile, String?> get standardFontFamily =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.standardFontFamilyPointer,
        get: _getStandardFontFamily,
        set: _setStandardFontFamily,
      );

  static String? _getStandardFontFamily(WebViewSettingsProfile root) =>
      root.standardFontFamily;

  static WebViewSettingsProfile _setStandardFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(standardFontFamily: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get saveFormData =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.saveFormDataPointer,
        get: _getSaveFormData,
        set: _setSaveFormData,
      );

  static bool? _getSaveFormData(WebViewSettingsProfile root) =>
      root.saveFormData;

  static WebViewSettingsProfile _setSaveFormData(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(saveFormData: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get thirdPartyCookiesEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.thirdPartyCookiesEnabledPointer,
        get: _getThirdPartyCookiesEnabled,
        set: _setThirdPartyCookiesEnabled,
      );

  static bool? _getThirdPartyCookiesEnabled(WebViewSettingsProfile root) =>
      root.thirdPartyCookiesEnabled;

  static WebViewSettingsProfile _setThirdPartyCookiesEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(thirdPartyCookiesEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get hardwareAcceleration =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.hardwareAccelerationPointer,
        get: _getHardwareAcceleration,
        set: _setHardwareAcceleration,
      );

  static bool? _getHardwareAcceleration(WebViewSettingsProfile root) =>
      root.hardwareAcceleration;

  static WebViewSettingsProfile _setHardwareAcceleration(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(hardwareAcceleration: value);

  ZorphyLens<WebViewSettingsProfile, int?> get initialScale =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.initialScalePointer,
        get: _getInitialScale,
        set: _setInitialScale,
      );

  static int? _getInitialScale(WebViewSettingsProfile root) =>
      root.initialScale;

  static WebViewSettingsProfile _setInitialScale(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(initialScale: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get supportMultipleWindows =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.supportMultipleWindowsPointer,
        get: _getSupportMultipleWindows,
        set: _setSupportMultipleWindows,
      );

  static bool? _getSupportMultipleWindows(WebViewSettingsProfile root) =>
      root.supportMultipleWindows;

  static WebViewSettingsProfile _setSupportMultipleWindows(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(supportMultipleWindows: value);

  ZorphyLens<WebViewSettingsProfile, String?>
  get regexToCancelSubFramesLoading =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.regexToCancelSubFramesLoadingPointer,
        get: _getRegexToCancelSubFramesLoading,
        set: _setRegexToCancelSubFramesLoading,
      );

  static String? _getRegexToCancelSubFramesLoading(
    WebViewSettingsProfile root,
  ) => root.regexToCancelSubFramesLoading;

  static WebViewSettingsProfile _setRegexToCancelSubFramesLoading(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(regexToCancelSubFramesLoading: value);

  ZorphyLens<WebViewSettingsProfile, String?>
  get regexToCancelOverrideUrlLoading =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.regexToCancelOverrideUrlLoadingPointer,
        get: _getRegexToCancelOverrideUrlLoading,
        set: _setRegexToCancelOverrideUrlLoading,
      );

  static String? _getRegexToCancelOverrideUrlLoading(
    WebViewSettingsProfile root,
  ) => root.regexToCancelOverrideUrlLoading;

  static WebViewSettingsProfile _setRegexToCancelOverrideUrlLoading(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(regexToCancelOverrideUrlLoading: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useHybridComposition =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useHybridCompositionPointer,
        get: _getUseHybridComposition,
        set: _setUseHybridComposition,
      );

  static bool? _getUseHybridComposition(WebViewSettingsProfile root) =>
      root.useHybridComposition;

  static WebViewSettingsProfile _setUseHybridComposition(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useHybridComposition: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useShouldInterceptRequest =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useShouldInterceptRequestPointer,
        get: _getUseShouldInterceptRequest,
        set: _setUseShouldInterceptRequest,
      );

  static bool? _getUseShouldInterceptRequest(WebViewSettingsProfile root) =>
      root.useShouldInterceptRequest;

  static WebViewSettingsProfile _setUseShouldInterceptRequest(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldInterceptRequest: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useOnRenderProcessGone =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useOnRenderProcessGonePointer,
        get: _getUseOnRenderProcessGone,
        set: _setUseOnRenderProcessGone,
      );

  static bool? _getUseOnRenderProcessGone(WebViewSettingsProfile root) =>
      root.useOnRenderProcessGone;

  static WebViewSettingsProfile _setUseOnRenderProcessGone(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnRenderProcessGone: value);

  ZorphyLens<WebViewSettingsProfile, String?> get overScrollMode =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.overScrollModePointer,
        get: _getOverScrollMode,
        set: _setOverScrollMode,
      );

  static String? _getOverScrollMode(WebViewSettingsProfile root) =>
      root.overScrollMode;

  static WebViewSettingsProfile _setOverScrollMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(overScrollMode: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get networkAvailable =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.networkAvailablePointer,
        get: _getNetworkAvailable,
        set: _setNetworkAvailable,
      );

  static bool? _getNetworkAvailable(WebViewSettingsProfile root) =>
      root.networkAvailable;

  static WebViewSettingsProfile _setNetworkAvailable(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(networkAvailable: value);

  ZorphyLens<WebViewSettingsProfile, String?> get scrollBarStyle =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.scrollBarStylePointer,
        get: _getScrollBarStyle,
        set: _setScrollBarStyle,
      );

  static String? _getScrollBarStyle(WebViewSettingsProfile root) =>
      root.scrollBarStyle;

  static WebViewSettingsProfile _setScrollBarStyle(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(scrollBarStyle: value);

  ZorphyLens<WebViewSettingsProfile, String?> get verticalScrollbarPosition =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.verticalScrollbarPositionPointer,
        get: _getVerticalScrollbarPosition,
        set: _setVerticalScrollbarPosition,
      );

  static String? _getVerticalScrollbarPosition(WebViewSettingsProfile root) =>
      root.verticalScrollbarPosition;

  static WebViewSettingsProfile _setVerticalScrollbarPosition(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(verticalScrollbarPosition: value);

  ZorphyLens<WebViewSettingsProfile, int?>
  get scrollBarDefaultDelayBeforeFade =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.scrollBarDefaultDelayBeforeFadePointer,
        get: _getScrollBarDefaultDelayBeforeFade,
        set: _setScrollBarDefaultDelayBeforeFade,
      );

  static int? _getScrollBarDefaultDelayBeforeFade(
    WebViewSettingsProfile root,
  ) => root.scrollBarDefaultDelayBeforeFade;

  static WebViewSettingsProfile _setScrollBarDefaultDelayBeforeFade(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(scrollBarDefaultDelayBeforeFade: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get scrollbarFadingEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.scrollbarFadingEnabledPointer,
        get: _getScrollbarFadingEnabled,
        set: _setScrollbarFadingEnabled,
      );

  static bool? _getScrollbarFadingEnabled(WebViewSettingsProfile root) =>
      root.scrollbarFadingEnabled;

  static WebViewSettingsProfile _setScrollbarFadingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(scrollbarFadingEnabled: value);

  ZorphyLens<WebViewSettingsProfile, int?> get scrollBarFadeDuration =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.scrollBarFadeDurationPointer,
        get: _getScrollBarFadeDuration,
        set: _setScrollBarFadeDuration,
      );

  static int? _getScrollBarFadeDuration(WebViewSettingsProfile root) =>
      root.scrollBarFadeDuration;

  static WebViewSettingsProfile _setScrollBarFadeDuration(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(scrollBarFadeDuration: value);

  ZorphyLens<WebViewSettingsProfile, String?> get rendererPriorityPolicy =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.rendererPriorityPolicyPointer,
        get: _getRendererPriorityPolicy,
        set: _setRendererPriorityPolicy,
      );

  static String? _getRendererPriorityPolicy(WebViewSettingsProfile root) =>
      root.rendererPriorityPolicy;

  static WebViewSettingsProfile _setRendererPriorityPolicy(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(rendererPriorityPolicy: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get disableDefaultErrorPage =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disableDefaultErrorPagePointer,
        get: _getDisableDefaultErrorPage,
        set: _setDisableDefaultErrorPage,
      );

  static bool? _getDisableDefaultErrorPage(WebViewSettingsProfile root) =>
      root.disableDefaultErrorPage;

  static WebViewSettingsProfile _setDisableDefaultErrorPage(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableDefaultErrorPage: value);

  ZorphyLens<WebViewSettingsProfile, int?> get verticalScrollbarThumbColor =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.verticalScrollbarThumbColorPointer,
        get: _getVerticalScrollbarThumbColor,
        set: _setVerticalScrollbarThumbColor,
      );

  static int? _getVerticalScrollbarThumbColor(WebViewSettingsProfile root) =>
      root.verticalScrollbarThumbColor;

  static WebViewSettingsProfile _setVerticalScrollbarThumbColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(verticalScrollbarThumbColor: value);

  ZorphyLens<WebViewSettingsProfile, int?> get verticalScrollbarTrackColor =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.verticalScrollbarTrackColorPointer,
        get: _getVerticalScrollbarTrackColor,
        set: _setVerticalScrollbarTrackColor,
      );

  static int? _getVerticalScrollbarTrackColor(WebViewSettingsProfile root) =>
      root.verticalScrollbarTrackColor;

  static WebViewSettingsProfile _setVerticalScrollbarTrackColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(verticalScrollbarTrackColor: value);

  ZorphyLens<WebViewSettingsProfile, int?> get horizontalScrollbarThumbColor =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.horizontalScrollbarThumbColorPointer,
        get: _getHorizontalScrollbarThumbColor,
        set: _setHorizontalScrollbarThumbColor,
      );

  static int? _getHorizontalScrollbarThumbColor(WebViewSettingsProfile root) =>
      root.horizontalScrollbarThumbColor;

  static WebViewSettingsProfile _setHorizontalScrollbarThumbColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(horizontalScrollbarThumbColor: value);

  ZorphyLens<WebViewSettingsProfile, int?> get horizontalScrollbarTrackColor =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.horizontalScrollbarTrackColorPointer,
        get: _getHorizontalScrollbarTrackColor,
        set: _setHorizontalScrollbarTrackColor,
      );

  static int? _getHorizontalScrollbarTrackColor(WebViewSettingsProfile root) =>
      root.horizontalScrollbarTrackColor;

  static WebViewSettingsProfile _setHorizontalScrollbarTrackColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(horizontalScrollbarTrackColor: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get algorithmicDarkeningAllowed =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.algorithmicDarkeningAllowedPointer,
        get: _getAlgorithmicDarkeningAllowed,
        set: _setAlgorithmicDarkeningAllowed,
      );

  static bool? _getAlgorithmicDarkeningAllowed(WebViewSettingsProfile root) =>
      root.algorithmicDarkeningAllowed;

  static WebViewSettingsProfile _setAlgorithmicDarkeningAllowed(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(algorithmicDarkeningAllowed: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get paymentRequestEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.paymentRequestEnabledPointer,
        get: _getPaymentRequestEnabled,
        set: _setPaymentRequestEnabled,
      );

  static bool? _getPaymentRequestEnabled(WebViewSettingsProfile root) =>
      root.paymentRequestEnabled;

  static WebViewSettingsProfile _setPaymentRequestEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(paymentRequestEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get webAuthenticationSupport =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.webAuthenticationSupportPointer,
        get: _getWebAuthenticationSupport,
        set: _setWebAuthenticationSupport,
      );

  static String? _getWebAuthenticationSupport(WebViewSettingsProfile root) =>
      root.webAuthenticationSupport;

  static WebViewSettingsProfile _setWebAuthenticationSupport(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(webAuthenticationSupport: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get enterpriseAuthenticationAppLinkPolicyEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile
            .enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        get: _getEnterpriseAuthenticationAppLinkPolicyEnabled,
        set: _setEnterpriseAuthenticationAppLinkPolicyEnabled,
      );

  static bool? _getEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettingsProfile root,
  ) => root.enterpriseAuthenticationAppLinkPolicyEnabled;

  static WebViewSettingsProfile
  _setEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(enterpriseAuthenticationAppLinkPolicyEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get defaultVideoPoster =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.defaultVideoPosterPointer,
        get: _getDefaultVideoPoster,
        set: _setDefaultVideoPoster,
      );

  static String? _getDefaultVideoPoster(WebViewSettingsProfile root) =>
      root.defaultVideoPoster;

  static WebViewSettingsProfile _setDefaultVideoPoster(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(defaultVideoPoster: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?>
  get requestedWithHeaderOriginAllowList =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.requestedWithHeaderOriginAllowListPointer,
        get: _getRequestedWithHeaderOriginAllowList,
        set: _setRequestedWithHeaderOriginAllowList,
      );

  static List<String>? _getRequestedWithHeaderOriginAllowList(
    WebViewSettingsProfile root,
  ) => root.requestedWithHeaderOriginAllowList;

  static WebViewSettingsProfile _setRequestedWithHeaderOriginAllowList(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(requestedWithHeaderOriginAllowList: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get disallowOverScroll =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disallowOverScrollPointer,
        get: _getDisallowOverScroll,
        set: _setDisallowOverScroll,
      );

  static bool? _getDisallowOverScroll(WebViewSettingsProfile root) =>
      root.disallowOverScroll;

  static WebViewSettingsProfile _setDisallowOverScroll(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disallowOverScroll: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get enableViewportScale =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.enableViewportScalePointer,
        get: _getEnableViewportScale,
        set: _setEnableViewportScale,
      );

  static bool? _getEnableViewportScale(WebViewSettingsProfile root) =>
      root.enableViewportScale;

  static WebViewSettingsProfile _setEnableViewportScale(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(enableViewportScale: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get suppressesIncrementalRendering =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.suppressesIncrementalRenderingPointer,
        get: _getSuppressesIncrementalRendering,
        set: _setSuppressesIncrementalRendering,
      );

  static bool? _getSuppressesIncrementalRendering(
    WebViewSettingsProfile root,
  ) => root.suppressesIncrementalRendering;

  static WebViewSettingsProfile _setSuppressesIncrementalRendering(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(suppressesIncrementalRendering: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowsAirPlayForMediaPlayback =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowsAirPlayForMediaPlaybackPointer,
        get: _getAllowsAirPlayForMediaPlayback,
        set: _setAllowsAirPlayForMediaPlayback,
      );

  static bool? _getAllowsAirPlayForMediaPlayback(WebViewSettingsProfile root) =>
      root.allowsAirPlayForMediaPlayback;

  static WebViewSettingsProfile _setAllowsAirPlayForMediaPlayback(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsAirPlayForMediaPlayback: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get allowsBackForwardNavigationGestures =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowsBackForwardNavigationGesturesPointer,
        get: _getAllowsBackForwardNavigationGestures,
        set: _setAllowsBackForwardNavigationGestures,
      );

  static bool? _getAllowsBackForwardNavigationGestures(
    WebViewSettingsProfile root,
  ) => root.allowsBackForwardNavigationGestures;

  static WebViewSettingsProfile _setAllowsBackForwardNavigationGestures(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsBackForwardNavigationGestures: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowsLinkPreview =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowsLinkPreviewPointer,
        get: _getAllowsLinkPreview,
        set: _setAllowsLinkPreview,
      );

  static bool? _getAllowsLinkPreview(WebViewSettingsProfile root) =>
      root.allowsLinkPreview;

  static WebViewSettingsProfile _setAllowsLinkPreview(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsLinkPreview: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get ignoresViewportScaleLimits =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.ignoresViewportScaleLimitsPointer,
        get: _getIgnoresViewportScaleLimits,
        set: _setIgnoresViewportScaleLimits,
      );

  static bool? _getIgnoresViewportScaleLimits(WebViewSettingsProfile root) =>
      root.ignoresViewportScaleLimits;

  static WebViewSettingsProfile _setIgnoresViewportScaleLimits(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(ignoresViewportScaleLimits: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowsInlineMediaPlayback =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowsInlineMediaPlaybackPointer,
        get: _getAllowsInlineMediaPlayback,
        set: _setAllowsInlineMediaPlayback,
      );

  static bool? _getAllowsInlineMediaPlayback(WebViewSettingsProfile root) =>
      root.allowsInlineMediaPlayback;

  static WebViewSettingsProfile _setAllowsInlineMediaPlayback(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsInlineMediaPlayback: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get allowsPictureInPictureMediaPlayback =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowsPictureInPictureMediaPlaybackPointer,
        get: _getAllowsPictureInPictureMediaPlayback,
        set: _setAllowsPictureInPictureMediaPlayback,
      );

  static bool? _getAllowsPictureInPictureMediaPlayback(
    WebViewSettingsProfile root,
  ) => root.allowsPictureInPictureMediaPlayback;

  static WebViewSettingsProfile _setAllowsPictureInPictureMediaPlayback(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsPictureInPictureMediaPlayback: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get isFraudulentWebsiteWarningEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isFraudulentWebsiteWarningEnabledPointer,
        get: _getIsFraudulentWebsiteWarningEnabled,
        set: _setIsFraudulentWebsiteWarningEnabled,
      );

  static bool? _getIsFraudulentWebsiteWarningEnabled(
    WebViewSettingsProfile root,
  ) => root.isFraudulentWebsiteWarningEnabled;

  static WebViewSettingsProfile _setIsFraudulentWebsiteWarningEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isFraudulentWebsiteWarningEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get selectionGranularity =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.selectionGranularityPointer,
        get: _getSelectionGranularity,
        set: _setSelectionGranularity,
      );

  static String? _getSelectionGranularity(WebViewSettingsProfile root) =>
      root.selectionGranularity;

  static WebViewSettingsProfile _setSelectionGranularity(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(selectionGranularity: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?> get dataDetectorTypes =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.dataDetectorTypesPointer,
        get: _getDataDetectorTypes,
        set: _setDataDetectorTypes,
      );

  static List<String>? _getDataDetectorTypes(WebViewSettingsProfile root) =>
      root.dataDetectorTypes;

  static WebViewSettingsProfile _setDataDetectorTypes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(dataDetectorTypes: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get sharedCookiesEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.sharedCookiesEnabledPointer,
        get: _getSharedCookiesEnabled,
        set: _setSharedCookiesEnabled,
      );

  static bool? _getSharedCookiesEnabled(WebViewSettingsProfile root) =>
      root.sharedCookiesEnabled;

  static WebViewSettingsProfile _setSharedCookiesEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(sharedCookiesEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get automaticallyAdjustsScrollIndicatorInsets =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile
            .automaticallyAdjustsScrollIndicatorInsetsPointer,
        get: _getAutomaticallyAdjustsScrollIndicatorInsets,
        set: _setAutomaticallyAdjustsScrollIndicatorInsets,
      );

  static bool? _getAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettingsProfile root,
  ) => root.automaticallyAdjustsScrollIndicatorInsets;

  static WebViewSettingsProfile _setAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(automaticallyAdjustsScrollIndicatorInsets: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get accessibilityIgnoresInvertColors =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.accessibilityIgnoresInvertColorsPointer,
        get: _getAccessibilityIgnoresInvertColors,
        set: _setAccessibilityIgnoresInvertColors,
      );

  static bool? _getAccessibilityIgnoresInvertColors(
    WebViewSettingsProfile root,
  ) => root.accessibilityIgnoresInvertColors;

  static WebViewSettingsProfile _setAccessibilityIgnoresInvertColors(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(accessibilityIgnoresInvertColors: value);

  ZorphyLens<WebViewSettingsProfile, String?> get decelerationRate =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.decelerationRatePointer,
        get: _getDecelerationRate,
        set: _setDecelerationRate,
      );

  static String? _getDecelerationRate(WebViewSettingsProfile root) =>
      root.decelerationRate;

  static WebViewSettingsProfile _setDecelerationRate(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(decelerationRate: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get alwaysBounceVertical =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.alwaysBounceVerticalPointer,
        get: _getAlwaysBounceVertical,
        set: _setAlwaysBounceVertical,
      );

  static bool? _getAlwaysBounceVertical(WebViewSettingsProfile root) =>
      root.alwaysBounceVertical;

  static WebViewSettingsProfile _setAlwaysBounceVertical(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(alwaysBounceVertical: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get alwaysBounceHorizontal =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.alwaysBounceHorizontalPointer,
        get: _getAlwaysBounceHorizontal,
        set: _setAlwaysBounceHorizontal,
      );

  static bool? _getAlwaysBounceHorizontal(WebViewSettingsProfile root) =>
      root.alwaysBounceHorizontal;

  static WebViewSettingsProfile _setAlwaysBounceHorizontal(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(alwaysBounceHorizontal: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get bouncesHorizontally =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.bouncesHorizontallyPointer,
        get: _getBouncesHorizontally,
        set: _setBouncesHorizontally,
      );

  static bool? _getBouncesHorizontally(WebViewSettingsProfile root) =>
      root.bouncesHorizontally;

  static WebViewSettingsProfile _setBouncesHorizontally(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(bouncesHorizontally: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get bouncesVertically =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.bouncesVerticallyPointer,
        get: _getBouncesVertically,
        set: _setBouncesVertically,
      );

  static bool? _getBouncesVertically(WebViewSettingsProfile root) =>
      root.bouncesVertically;

  static WebViewSettingsProfile _setBouncesVertically(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(bouncesVertically: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get scrollsToTop =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.scrollsToTopPointer,
        get: _getScrollsToTop,
        set: _setScrollsToTop,
      );

  static bool? _getScrollsToTop(WebViewSettingsProfile root) =>
      root.scrollsToTop;

  static WebViewSettingsProfile _setScrollsToTop(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(scrollsToTop: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get isPagingEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isPagingEnabledPointer,
        get: _getIsPagingEnabled,
        set: _setIsPagingEnabled,
      );

  static bool? _getIsPagingEnabled(WebViewSettingsProfile root) =>
      root.isPagingEnabled;

  static WebViewSettingsProfile _setIsPagingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isPagingEnabled: value);

  ZorphyLens<WebViewSettingsProfile, double?> get maximumZoomScale =>
      const ZorphyLens<WebViewSettingsProfile, double?>(
        path: WebViewSettingsProfile.maximumZoomScalePointer,
        get: _getMaximumZoomScale,
        set: _setMaximumZoomScale,
      );

  static double? _getMaximumZoomScale(WebViewSettingsProfile root) =>
      root.maximumZoomScale;

  static WebViewSettingsProfile _setMaximumZoomScale(
    WebViewSettingsProfile root,
    double? value,
  ) => root.copyWith(maximumZoomScale: value);

  ZorphyLens<WebViewSettingsProfile, double?> get minimumZoomScale =>
      const ZorphyLens<WebViewSettingsProfile, double?>(
        path: WebViewSettingsProfile.minimumZoomScalePointer,
        get: _getMinimumZoomScale,
        set: _setMinimumZoomScale,
      );

  static double? _getMinimumZoomScale(WebViewSettingsProfile root) =>
      root.minimumZoomScale;

  static WebViewSettingsProfile _setMinimumZoomScale(
    WebViewSettingsProfile root,
    double? value,
  ) => root.copyWith(minimumZoomScale: value);

  ZorphyLens<WebViewSettingsProfile, String?>
  get contentInsetAdjustmentBehavior =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.contentInsetAdjustmentBehaviorPointer,
        get: _getContentInsetAdjustmentBehavior,
        set: _setContentInsetAdjustmentBehavior,
      );

  static String? _getContentInsetAdjustmentBehavior(
    WebViewSettingsProfile root,
  ) => root.contentInsetAdjustmentBehavior;

  static WebViewSettingsProfile _setContentInsetAdjustmentBehavior(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(contentInsetAdjustmentBehavior: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get isDirectionalLockEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isDirectionalLockEnabledPointer,
        get: _getIsDirectionalLockEnabled,
        set: _setIsDirectionalLockEnabled,
      );

  static bool? _getIsDirectionalLockEnabled(WebViewSettingsProfile root) =>
      root.isDirectionalLockEnabled;

  static WebViewSettingsProfile _setIsDirectionalLockEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isDirectionalLockEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get mediaType =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.mediaTypePointer,
        get: _getMediaType,
        set: _setMediaType,
      );

  static String? _getMediaType(WebViewSettingsProfile root) => root.mediaType;

  static WebViewSettingsProfile _setMediaType(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(mediaType: value);

  ZorphyLens<WebViewSettingsProfile, double?> get pageZoom =>
      const ZorphyLens<WebViewSettingsProfile, double?>(
        path: WebViewSettingsProfile.pageZoomPointer,
        get: _getPageZoom,
        set: _setPageZoom,
      );

  static double? _getPageZoom(WebViewSettingsProfile root) => root.pageZoom;

  static WebViewSettingsProfile _setPageZoom(
    WebViewSettingsProfile root,
    double? value,
  ) => root.copyWith(pageZoom: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get limitsNavigationsToAppBoundDomains =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.limitsNavigationsToAppBoundDomainsPointer,
        get: _getLimitsNavigationsToAppBoundDomains,
        set: _setLimitsNavigationsToAppBoundDomains,
      );

  static bool? _getLimitsNavigationsToAppBoundDomains(
    WebViewSettingsProfile root,
  ) => root.limitsNavigationsToAppBoundDomains;

  static WebViewSettingsProfile _setLimitsNavigationsToAppBoundDomains(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(limitsNavigationsToAppBoundDomains: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useOnNavigationResponse =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useOnNavigationResponsePointer,
        get: _getUseOnNavigationResponse,
        set: _setUseOnNavigationResponse,
      );

  static bool? _getUseOnNavigationResponse(WebViewSettingsProfile root) =>
      root.useOnNavigationResponse;

  static WebViewSettingsProfile _setUseOnNavigationResponse(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnNavigationResponse: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get applePayAPIEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.applePayAPIEnabledPointer,
        get: _getApplePayAPIEnabled,
        set: _setApplePayAPIEnabled,
      );

  static bool? _getApplePayAPIEnabled(WebViewSettingsProfile root) =>
      root.applePayAPIEnabled;

  static WebViewSettingsProfile _setApplePayAPIEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(applePayAPIEnabled: value);

  ZorphyLens<WebViewSettingsProfile, String?> get allowingReadAccessTo =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.allowingReadAccessToPointer,
        get: _getAllowingReadAccessTo,
        set: _setAllowingReadAccessTo,
      );

  static String? _getAllowingReadAccessTo(WebViewSettingsProfile root) =>
      root.allowingReadAccessTo;

  static WebViewSettingsProfile _setAllowingReadAccessTo(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(allowingReadAccessTo: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get disableLongPressContextMenuOnLinks =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disableLongPressContextMenuOnLinksPointer,
        get: _getDisableLongPressContextMenuOnLinks,
        set: _setDisableLongPressContextMenuOnLinks,
      );

  static bool? _getDisableLongPressContextMenuOnLinks(
    WebViewSettingsProfile root,
  ) => root.disableLongPressContextMenuOnLinks;

  static WebViewSettingsProfile _setDisableLongPressContextMenuOnLinks(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableLongPressContextMenuOnLinks: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get disableInputAccessoryView =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.disableInputAccessoryViewPointer,
        get: _getDisableInputAccessoryView,
        set: _setDisableInputAccessoryView,
      );

  static bool? _getDisableInputAccessoryView(WebViewSettingsProfile root) =>
      root.disableInputAccessoryView;

  static WebViewSettingsProfile _setDisableInputAccessoryView(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableInputAccessoryView: value);

  ZorphyLens<WebViewSettingsProfile, int?> get underPageBackgroundColor =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.underPageBackgroundColorPointer,
        get: _getUnderPageBackgroundColor,
        set: _setUnderPageBackgroundColor,
      );

  static int? _getUnderPageBackgroundColor(WebViewSettingsProfile root) =>
      root.underPageBackgroundColor;

  static WebViewSettingsProfile _setUnderPageBackgroundColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(underPageBackgroundColor: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get isTextInteractionEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isTextInteractionEnabledPointer,
        get: _getIsTextInteractionEnabled,
        set: _setIsTextInteractionEnabled,
      );

  static bool? _getIsTextInteractionEnabled(WebViewSettingsProfile root) =>
      root.isTextInteractionEnabled;

  static WebViewSettingsProfile _setIsTextInteractionEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isTextInteractionEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?>
  get isSiteSpecificQuirksModeEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isSiteSpecificQuirksModeEnabledPointer,
        get: _getIsSiteSpecificQuirksModeEnabled,
        set: _setIsSiteSpecificQuirksModeEnabled,
      );

  static bool? _getIsSiteSpecificQuirksModeEnabled(
    WebViewSettingsProfile root,
  ) => root.isSiteSpecificQuirksModeEnabled;

  static WebViewSettingsProfile _setIsSiteSpecificQuirksModeEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isSiteSpecificQuirksModeEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get upgradeKnownHostsToHTTPS =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.upgradeKnownHostsToHTTPSPointer,
        get: _getUpgradeKnownHostsToHTTPS,
        set: _setUpgradeKnownHostsToHTTPS,
      );

  static bool? _getUpgradeKnownHostsToHTTPS(WebViewSettingsProfile root) =>
      root.upgradeKnownHostsToHTTPS;

  static WebViewSettingsProfile _setUpgradeKnownHostsToHTTPS(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(upgradeKnownHostsToHTTPS: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get isElementFullscreenEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isElementFullscreenEnabledPointer,
        get: _getIsElementFullscreenEnabled,
        set: _setIsElementFullscreenEnabled,
      );

  static bool? _getIsElementFullscreenEnabled(WebViewSettingsProfile root) =>
      root.isElementFullscreenEnabled;

  static WebViewSettingsProfile _setIsElementFullscreenEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isElementFullscreenEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get isFindInteractionEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isFindInteractionEnabledPointer,
        get: _getIsFindInteractionEnabled,
        set: _setIsFindInteractionEnabled,
      );

  static bool? _getIsFindInteractionEnabled(WebViewSettingsProfile root) =>
      root.isFindInteractionEnabled;

  static WebViewSettingsProfile _setIsFindInteractionEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isFindInteractionEnabled: value);

  ZorphyLens<WebViewSettingsProfile, List<double>?> get minimumViewportInset =>
      const ZorphyLens<WebViewSettingsProfile, List<double>?>(
        path: WebViewSettingsProfile.minimumViewportInsetPointer,
        get: _getMinimumViewportInset,
        set: _setMinimumViewportInset,
      );

  static List<double>? _getMinimumViewportInset(WebViewSettingsProfile root) =>
      root.minimumViewportInset;

  static WebViewSettingsProfile _setMinimumViewportInset(
    WebViewSettingsProfile root,
    List<double>? value,
  ) => root.copyWith(minimumViewportInset: value);

  ZorphyLens<WebViewSettingsProfile, List<double>?> get maximumViewportInset =>
      const ZorphyLens<WebViewSettingsProfile, List<double>?>(
        path: WebViewSettingsProfile.maximumViewportInsetPointer,
        get: _getMaximumViewportInset,
        set: _setMaximumViewportInset,
      );

  static List<double>? _getMaximumViewportInset(WebViewSettingsProfile root) =>
      root.maximumViewportInset;

  static WebViewSettingsProfile _setMaximumViewportInset(
    WebViewSettingsProfile root,
    List<double>? value,
  ) => root.copyWith(maximumViewportInset: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get isInspectable =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.isInspectablePointer,
        get: _getIsInspectable,
        set: _setIsInspectable,
      );

  static bool? _getIsInspectable(WebViewSettingsProfile root) =>
      root.isInspectable;

  static WebViewSettingsProfile _setIsInspectable(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isInspectable: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get shouldPrintBackgrounds =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.shouldPrintBackgroundsPointer,
        get: _getShouldPrintBackgrounds,
        set: _setShouldPrintBackgrounds,
      );

  static bool? _getShouldPrintBackgrounds(WebViewSettingsProfile root) =>
      root.shouldPrintBackgrounds;

  static WebViewSettingsProfile _setShouldPrintBackgrounds(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(shouldPrintBackgrounds: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get allowBackgroundAudioPlaying =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.allowBackgroundAudioPlayingPointer,
        get: _getAllowBackgroundAudioPlaying,
        set: _setAllowBackgroundAudioPlaying,
      );

  static bool? _getAllowBackgroundAudioPlaying(WebViewSettingsProfile root) =>
      root.allowBackgroundAudioPlaying;

  static WebViewSettingsProfile _setAllowBackgroundAudioPlaying(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowBackgroundAudioPlaying: value);

  ZorphyLens<WebViewSettingsProfile, String?> get webViewAssetLoader =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.webViewAssetLoaderPointer,
        get: _getWebViewAssetLoader,
        set: _setWebViewAssetLoader,
      );

  static String? _getWebViewAssetLoader(WebViewSettingsProfile root) =>
      root.webViewAssetLoader;

  static WebViewSettingsProfile _setWebViewAssetLoader(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(webViewAssetLoader: value);

  ZorphyLens<WebViewSettingsProfile, String?> get iframeAllow =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.iframeAllowPointer,
        get: _getIframeAllow,
        set: _setIframeAllow,
      );

  static String? _getIframeAllow(WebViewSettingsProfile root) =>
      root.iframeAllow;

  static WebViewSettingsProfile _setIframeAllow(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeAllow: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get iframeAllowFullscreen =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.iframeAllowFullscreenPointer,
        get: _getIframeAllowFullscreen,
        set: _setIframeAllowFullscreen,
      );

  static bool? _getIframeAllowFullscreen(WebViewSettingsProfile root) =>
      root.iframeAllowFullscreen;

  static WebViewSettingsProfile _setIframeAllowFullscreen(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(iframeAllowFullscreen: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?> get iframeSandbox =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.iframeSandboxPointer,
        get: _getIframeSandbox,
        set: _setIframeSandbox,
      );

  static List<String>? _getIframeSandbox(WebViewSettingsProfile root) =>
      root.iframeSandbox;

  static WebViewSettingsProfile _setIframeSandbox(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(iframeSandbox: value);

  ZorphyLens<WebViewSettingsProfile, String?> get iframeReferrerPolicy =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.iframeReferrerPolicyPointer,
        get: _getIframeReferrerPolicy,
        set: _setIframeReferrerPolicy,
      );

  static String? _getIframeReferrerPolicy(WebViewSettingsProfile root) =>
      root.iframeReferrerPolicy;

  static WebViewSettingsProfile _setIframeReferrerPolicy(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeReferrerPolicy: value);

  ZorphyLens<WebViewSettingsProfile, String?> get iframeName =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.iframeNamePointer,
        get: _getIframeName,
        set: _setIframeName,
      );

  static String? _getIframeName(WebViewSettingsProfile root) => root.iframeName;

  static WebViewSettingsProfile _setIframeName(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeName: value);

  ZorphyLens<WebViewSettingsProfile, String?> get iframeCsp =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.iframeCspPointer,
        get: _getIframeCsp,
        set: _setIframeCsp,
      );

  static String? _getIframeCsp(WebViewSettingsProfile root) => root.iframeCsp;

  static WebViewSettingsProfile _setIframeCsp(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeCsp: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get dismissDialogues =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.dismissDialoguesPointer,
        get: _getDismissDialogues,
        set: _setDismissDialogues,
      );

  static bool? _getDismissDialogues(WebViewSettingsProfile root) =>
      root.dismissDialogues;

  static WebViewSettingsProfile _setDismissDialogues(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(dismissDialogues: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get consoleLogEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.consoleLogEnabledPointer,
        get: _getConsoleLogEnabled,
        set: _setConsoleLogEnabled,
      );

  static bool? _getConsoleLogEnabled(WebViewSettingsProfile root) =>
      root.consoleLogEnabled;

  static WebViewSettingsProfile _setConsoleLogEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(consoleLogEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get passkeyBridgeEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.passkeyBridgeEnabledPointer,
        get: _getPasskeyBridgeEnabled,
        set: _setPasskeyBridgeEnabled,
      );

  static bool? _getPasskeyBridgeEnabled(WebViewSettingsProfile root) =>
      root.passkeyBridgeEnabled;

  static WebViewSettingsProfile _setPasskeyBridgeEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(passkeyBridgeEnabled: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?>
  get insetsForWebContentToIgnore =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.insetsForWebContentToIgnorePointer,
        get: _getInsetsForWebContentToIgnore,
        set: _setInsetsForWebContentToIgnore,
      );

  static List<String>? _getInsetsForWebContentToIgnore(
    WebViewSettingsProfile root,
  ) => root.insetsForWebContentToIgnore;

  static WebViewSettingsProfile _setInsetsForWebContentToIgnore(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(insetsForWebContentToIgnore: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get useNetworkCapture =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.useNetworkCapturePointer,
        get: _getUseNetworkCapture,
        set: _setUseNetworkCapture,
      );

  static bool? _getUseNetworkCapture(WebViewSettingsProfile root) =>
      root.useNetworkCapture;

  static WebViewSettingsProfile _setUseNetworkCapture(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useNetworkCapture: value);

  ZorphyLens<WebViewSettingsProfile, int?> get networkCaptureMaxBodySize =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.networkCaptureMaxBodySizePointer,
        get: _getNetworkCaptureMaxBodySize,
        set: _setNetworkCaptureMaxBodySize,
      );

  static int? _getNetworkCaptureMaxBodySize(WebViewSettingsProfile root) =>
      root.networkCaptureMaxBodySize;

  static WebViewSettingsProfile _setNetworkCaptureMaxBodySize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(networkCaptureMaxBodySize: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get networkCaptureBodies =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.networkCaptureBodiesPointer,
        get: _getNetworkCaptureBodies,
        set: _setNetworkCaptureBodies,
      );

  static bool? _getNetworkCaptureBodies(WebViewSettingsProfile root) =>
      root.networkCaptureBodies;

  static WebViewSettingsProfile _setNetworkCaptureBodies(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(networkCaptureBodies: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get networkCaptureBinaryBodies =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.networkCaptureBinaryBodiesPointer,
        get: _getNetworkCaptureBinaryBodies,
        set: _setNetworkCaptureBinaryBodies,
      );

  static bool? _getNetworkCaptureBinaryBodies(WebViewSettingsProfile root) =>
      root.networkCaptureBinaryBodies;

  static WebViewSettingsProfile _setNetworkCaptureBinaryBodies(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(networkCaptureBinaryBodies: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?>
  get networkCaptureUrlPatterns =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.networkCaptureUrlPatternsPointer,
        get: _getNetworkCaptureUrlPatterns,
        set: _setNetworkCaptureUrlPatterns,
      );

  static List<String>? _getNetworkCaptureUrlPatterns(
    WebViewSettingsProfile root,
  ) => root.networkCaptureUrlPatterns;

  static WebViewSettingsProfile _setNetworkCaptureUrlPatterns(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(networkCaptureUrlPatterns: value);

  ZorphyLens<WebViewSettingsProfile, String?>
  get networkCaptureUrlPatternType =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.networkCaptureUrlPatternTypePointer,
        get: _getNetworkCaptureUrlPatternType,
        set: _setNetworkCaptureUrlPatternType,
      );

  static String? _getNetworkCaptureUrlPatternType(
    WebViewSettingsProfile root,
  ) => root.networkCaptureUrlPatternType;

  static WebViewSettingsProfile _setNetworkCaptureUrlPatternType(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(networkCaptureUrlPatternType: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?>
  get networkCaptureResourceTypes =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.networkCaptureResourceTypesPointer,
        get: _getNetworkCaptureResourceTypes,
        set: _setNetworkCaptureResourceTypes,
      );

  static List<String>? _getNetworkCaptureResourceTypes(
    WebViewSettingsProfile root,
  ) => root.networkCaptureResourceTypes;

  static WebViewSettingsProfile _setNetworkCaptureResourceTypes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(networkCaptureResourceTypes: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?>
  get networkCaptureMimeTypes =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.networkCaptureMimeTypesPointer,
        get: _getNetworkCaptureMimeTypes,
        set: _setNetworkCaptureMimeTypes,
      );

  static List<String>? _getNetworkCaptureMimeTypes(
    WebViewSettingsProfile root,
  ) => root.networkCaptureMimeTypes;

  static WebViewSettingsProfile _setNetworkCaptureMimeTypes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(networkCaptureMimeTypes: value);

  ZorphyLens<WebViewSettingsProfile, String?> get networkCapture =>
      const ZorphyLens<WebViewSettingsProfile, String?>(
        path: WebViewSettingsProfile.networkCapturePointer,
        get: _getNetworkCapture,
        set: _setNetworkCapture,
      );

  static String? _getNetworkCapture(WebViewSettingsProfile root) =>
      root.networkCapture;

  static WebViewSettingsProfile _setNetworkCapture(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(networkCapture: value);

  ZorphyLens<WebViewSettingsProfile, int?> get backgroundColor =>
      const ZorphyLens<WebViewSettingsProfile, int?>(
        path: WebViewSettingsProfile.backgroundColorPointer,
        get: _getBackgroundColor,
        set: _setBackgroundColor,
      );

  static int? _getBackgroundColor(WebViewSettingsProfile root) =>
      root.backgroundColor;

  static WebViewSettingsProfile _setBackgroundColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(backgroundColor: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get debuggingEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.debuggingEnabledPointer,
        get: _getDebuggingEnabled,
        set: _setDebuggingEnabled,
      );

  static bool? _getDebuggingEnabled(WebViewSettingsProfile root) =>
      root.debuggingEnabled;

  static WebViewSettingsProfile _setDebuggingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(debuggingEnabled: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get bridgeEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.bridgeEnabledPointer,
        get: _getBridgeEnabled,
        set: _setBridgeEnabled,
      );

  static bool? _getBridgeEnabled(WebViewSettingsProfile root) =>
      root.bridgeEnabled;

  static WebViewSettingsProfile _setBridgeEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(bridgeEnabled: value);

  ZorphyLens<WebViewSettingsProfile, List<String>?> get bridgeAllowedOrigins =>
      const ZorphyLens<WebViewSettingsProfile, List<String>?>(
        path: WebViewSettingsProfile.bridgeAllowedOriginsPointer,
        get: _getBridgeAllowedOrigins,
        set: _setBridgeAllowedOrigins,
      );

  static List<String>? _getBridgeAllowedOrigins(WebViewSettingsProfile root) =>
      root.bridgeAllowedOrigins;

  static WebViewSettingsProfile _setBridgeAllowedOrigins(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(bridgeAllowedOrigins: value);

  ZorphyLens<WebViewSettingsProfile, bool?> get captureEnabled =>
      const ZorphyLens<WebViewSettingsProfile, bool?>(
        path: WebViewSettingsProfile.captureEnabledPointer,
        get: _getCaptureEnabled,
        set: _setCaptureEnabled,
      );

  static bool? _getCaptureEnabled(WebViewSettingsProfile root) =>
      root.captureEnabled;

  static WebViewSettingsProfile _setCaptureEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(captureEnabled: value);
}

/// Typed field descriptors over [WebViewSettingsProfile] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewSettingsProfileFields.all`.
abstract final class WebViewSettingsProfileFields {
  static const ZorphyField<WebViewSettingsProfile, bool?>
  useShouldOverrideUrlLoading = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'useShouldOverrideUrlLoading',
    jsonKey: 'useShouldOverrideUrlLoading',
    pointer: WebViewSettingsProfile.useShouldOverrideUrlLoadingPointer,
    get: _getUseShouldOverrideUrlLoading,
    set: _setUseShouldOverrideUrlLoading,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> useOnLoadResource =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'useOnLoadResource',
        jsonKey: 'useOnLoadResource',
        pointer: WebViewSettingsProfile.useOnLoadResourcePointer,
        get: _getUseOnLoadResource,
        set: _setUseOnLoadResource,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> useOnDownloadStart =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'useOnDownloadStart',
        jsonKey: 'useOnDownloadStart',
        pointer: WebViewSettingsProfile.useOnDownloadStartPointer,
        get: _getUseOnDownloadStart,
        set: _setUseOnDownloadStart,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> userAgent =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'userAgent',
        jsonKey: 'userAgent',
        pointer: WebViewSettingsProfile.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  applicationNameForUserAgent = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'applicationNameForUserAgent',
    jsonKey: 'applicationNameForUserAgent',
    pointer: WebViewSettingsProfile.applicationNameForUserAgentPointer,
    get: _getApplicationNameForUserAgent,
    set: _setApplicationNameForUserAgent,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> javaScriptEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'javaScriptEnabled',
        jsonKey: 'javaScriptEnabled',
        pointer: WebViewSettingsProfile.javaScriptEnabledPointer,
        get: _getJavaScriptEnabled,
        set: _setJavaScriptEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  javaScriptCanOpenWindowsAutomatically =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'javaScriptCanOpenWindowsAutomatically',
        jsonKey: 'javaScriptCanOpenWindowsAutomatically',
        pointer:
            WebViewSettingsProfile.javaScriptCanOpenWindowsAutomaticallyPointer,
        get: _getJavaScriptCanOpenWindowsAutomatically,
        set: _setJavaScriptCanOpenWindowsAutomatically,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  mediaPlaybackRequiresUserGesture = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'mediaPlaybackRequiresUserGesture',
    jsonKey: 'mediaPlaybackRequiresUserGesture',
    pointer: WebViewSettingsProfile.mediaPlaybackRequiresUserGesturePointer,
    get: _getMediaPlaybackRequiresUserGesture,
    set: _setMediaPlaybackRequiresUserGesture,
  );

  static const ZorphyField<WebViewSettingsProfile, int?> minimumFontSize =
      ZorphyField<WebViewSettingsProfile, int?>(
        name: 'minimumFontSize',
        jsonKey: 'minimumFontSize',
        pointer: WebViewSettingsProfile.minimumFontSizePointer,
        get: _getMinimumFontSize,
        set: _setMinimumFontSize,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  verticalScrollBarEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'verticalScrollBarEnabled',
    jsonKey: 'verticalScrollBarEnabled',
    pointer: WebViewSettingsProfile.verticalScrollBarEnabledPointer,
    get: _getVerticalScrollBarEnabled,
    set: _setVerticalScrollBarEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  horizontalScrollBarEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'horizontalScrollBarEnabled',
    jsonKey: 'horizontalScrollBarEnabled',
    pointer: WebViewSettingsProfile.horizontalScrollBarEnabledPointer,
    get: _getHorizontalScrollBarEnabled,
    set: _setHorizontalScrollBarEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  resourceCustomSchemes = ZorphyField<WebViewSettingsProfile, List<String>?>(
    name: 'resourceCustomSchemes',
    jsonKey: 'resourceCustomSchemes',
    pointer: WebViewSettingsProfile.resourceCustomSchemesPointer,
    get: _getResourceCustomSchemes,
    set: _setResourceCustomSchemes,
  );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  contentBlockers = ZorphyField<WebViewSettingsProfile, List<String>?>(
    name: 'contentBlockers',
    jsonKey: 'contentBlockers',
    pointer: WebViewSettingsProfile.contentBlockersPointer,
    get: _getContentBlockers,
    set: _setContentBlockers,
  );

  static const ZorphyField<WebViewSettingsProfile, String?>
  preferredContentMode = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'preferredContentMode',
    jsonKey: 'preferredContentMode',
    pointer: WebViewSettingsProfile.preferredContentModePointer,
    get: _getPreferredContentMode,
    set: _setPreferredContentMode,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  useShouldInterceptAjaxRequest = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'useShouldInterceptAjaxRequest',
    jsonKey: 'useShouldInterceptAjaxRequest',
    pointer: WebViewSettingsProfile.useShouldInterceptAjaxRequestPointer,
    get: _getUseShouldInterceptAjaxRequest,
    set: _setUseShouldInterceptAjaxRequest,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  interceptOnlyAsyncAjaxRequests = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'interceptOnlyAsyncAjaxRequests',
    jsonKey: 'interceptOnlyAsyncAjaxRequests',
    pointer: WebViewSettingsProfile.interceptOnlyAsyncAjaxRequestsPointer,
    get: _getInterceptOnlyAsyncAjaxRequests,
    set: _setInterceptOnlyAsyncAjaxRequests,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  useShouldInterceptFetchRequest = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'useShouldInterceptFetchRequest',
    jsonKey: 'useShouldInterceptFetchRequest',
    pointer: WebViewSettingsProfile.useShouldInterceptFetchRequestPointer,
    get: _getUseShouldInterceptFetchRequest,
    set: _setUseShouldInterceptFetchRequest,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> incognito =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'incognito',
        jsonKey: 'incognito',
        pointer: WebViewSettingsProfile.incognitoPointer,
        get: _getIncognito,
        set: _setIncognito,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  persistentStoreIdentifier = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'persistentStoreIdentifier',
    jsonKey: 'persistentStoreIdentifier',
    pointer: WebViewSettingsProfile.persistentStoreIdentifierPointer,
    get: _getPersistentStoreIdentifier,
    set: _setPersistentStoreIdentifier,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> cacheEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'cacheEnabled',
        jsonKey: 'cacheEnabled',
        pointer: WebViewSettingsProfile.cacheEnabledPointer,
        get: _getCacheEnabled,
        set: _setCacheEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  transparentBackground = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'transparentBackground',
    jsonKey: 'transparentBackground',
    pointer: WebViewSettingsProfile.transparentBackgroundPointer,
    get: _getTransparentBackground,
    set: _setTransparentBackground,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  disableVerticalScroll = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'disableVerticalScroll',
    jsonKey: 'disableVerticalScroll',
    pointer: WebViewSettingsProfile.disableVerticalScrollPointer,
    get: _getDisableVerticalScroll,
    set: _setDisableVerticalScroll,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  disableHorizontalScroll = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'disableHorizontalScroll',
    jsonKey: 'disableHorizontalScroll',
    pointer: WebViewSettingsProfile.disableHorizontalScrollPointer,
    get: _getDisableHorizontalScroll,
    set: _setDisableHorizontalScroll,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> disableContextMenu =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'disableContextMenu',
        jsonKey: 'disableContextMenu',
        pointer: WebViewSettingsProfile.disableContextMenuPointer,
        get: _getDisableContextMenu,
        set: _setDisableContextMenu,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  stylusHandwritingEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'stylusHandwritingEnabled',
    jsonKey: 'stylusHandwritingEnabled',
    pointer: WebViewSettingsProfile.stylusHandwritingEnabledPointer,
    get: _getStylusHandwritingEnabled,
    set: _setStylusHandwritingEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> supportZoom =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'supportZoom',
        jsonKey: 'supportZoom',
        pointer: WebViewSettingsProfile.supportZoomPointer,
        get: _getSupportZoom,
        set: _setSupportZoom,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowFileAccessFromFileURLs = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'allowFileAccessFromFileURLs',
    jsonKey: 'allowFileAccessFromFileURLs',
    pointer: WebViewSettingsProfile.allowFileAccessFromFileURLsPointer,
    get: _getAllowFileAccessFromFileURLs,
    set: _setAllowFileAccessFromFileURLs,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowUniversalAccessFromFileURLs = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'allowUniversalAccessFromFileURLs',
    jsonKey: 'allowUniversalAccessFromFileURLs',
    pointer: WebViewSettingsProfile.allowUniversalAccessFromFileURLsPointer,
    get: _getAllowUniversalAccessFromFileURLs,
    set: _setAllowUniversalAccessFromFileURLs,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> builtInZoomControls =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'builtInZoomControls',
        jsonKey: 'builtInZoomControls',
        pointer: WebViewSettingsProfile.builtInZoomControlsPointer,
        get: _getBuiltInZoomControls,
        set: _setBuiltInZoomControls,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> displayZoomControls =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'displayZoomControls',
        jsonKey: 'displayZoomControls',
        pointer: WebViewSettingsProfile.displayZoomControlsPointer,
        get: _getDisplayZoomControls,
        set: _setDisplayZoomControls,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> databaseEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'databaseEnabled',
        jsonKey: 'databaseEnabled',
        pointer: WebViewSettingsProfile.databaseEnabledPointer,
        get: _getDatabaseEnabled,
        set: _setDatabaseEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> domStorageEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'domStorageEnabled',
        jsonKey: 'domStorageEnabled',
        pointer: WebViewSettingsProfile.domStorageEnabledPointer,
        get: _getDomStorageEnabled,
        set: _setDomStorageEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> useWideViewPort =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'useWideViewPort',
        jsonKey: 'useWideViewPort',
        pointer: WebViewSettingsProfile.useWideViewPortPointer,
        get: _getUseWideViewPort,
        set: _setUseWideViewPort,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> safeBrowsingEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'safeBrowsingEnabled',
        jsonKey: 'safeBrowsingEnabled',
        pointer: WebViewSettingsProfile.safeBrowsingEnabledPointer,
        get: _getSafeBrowsingEnabled,
        set: _setSafeBrowsingEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> mixedContentMode =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'mixedContentMode',
        jsonKey: 'mixedContentMode',
        pointer: WebViewSettingsProfile.mixedContentModePointer,
        get: _getMixedContentMode,
        set: _setMixedContentMode,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> allowContentAccess =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'allowContentAccess',
        jsonKey: 'allowContentAccess',
        pointer: WebViewSettingsProfile.allowContentAccessPointer,
        get: _getAllowContentAccess,
        set: _setAllowContentAccess,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> allowFileAccess =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'allowFileAccess',
        jsonKey: 'allowFileAccess',
        pointer: WebViewSettingsProfile.allowFileAccessPointer,
        get: _getAllowFileAccess,
        set: _setAllowFileAccess,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> blockNetworkImage =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'blockNetworkImage',
        jsonKey: 'blockNetworkImage',
        pointer: WebViewSettingsProfile.blockNetworkImagePointer,
        get: _getBlockNetworkImage,
        set: _setBlockNetworkImage,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> blockNetworkLoads =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'blockNetworkLoads',
        jsonKey: 'blockNetworkLoads',
        pointer: WebViewSettingsProfile.blockNetworkLoadsPointer,
        get: _getBlockNetworkLoads,
        set: _setBlockNetworkLoads,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> cacheMode =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'cacheMode',
        jsonKey: 'cacheMode',
        pointer: WebViewSettingsProfile.cacheModePointer,
        get: _getCacheMode,
        set: _setCacheMode,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> cursiveFontFamily =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'cursiveFontFamily',
        jsonKey: 'cursiveFontFamily',
        pointer: WebViewSettingsProfile.cursiveFontFamilyPointer,
        get: _getCursiveFontFamily,
        set: _setCursiveFontFamily,
      );

  static const ZorphyField<WebViewSettingsProfile, int?> defaultFixedFontSize =
      ZorphyField<WebViewSettingsProfile, int?>(
        name: 'defaultFixedFontSize',
        jsonKey: 'defaultFixedFontSize',
        pointer: WebViewSettingsProfile.defaultFixedFontSizePointer,
        get: _getDefaultFixedFontSize,
        set: _setDefaultFixedFontSize,
      );

  static const ZorphyField<WebViewSettingsProfile, int?> defaultFontSize =
      ZorphyField<WebViewSettingsProfile, int?>(
        name: 'defaultFontSize',
        jsonKey: 'defaultFontSize',
        pointer: WebViewSettingsProfile.defaultFontSizePointer,
        get: _getDefaultFontSize,
        set: _setDefaultFontSize,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  defaultTextEncodingName = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'defaultTextEncodingName',
    jsonKey: 'defaultTextEncodingName',
    pointer: WebViewSettingsProfile.defaultTextEncodingNamePointer,
    get: _getDefaultTextEncodingName,
    set: _setDefaultTextEncodingName,
  );

  static const ZorphyField<WebViewSettingsProfile, String?>
  disabledActionModeMenuItems = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'disabledActionModeMenuItems',
    jsonKey: 'disabledActionModeMenuItems',
    pointer: WebViewSettingsProfile.disabledActionModeMenuItemsPointer,
    get: _getDisabledActionModeMenuItems,
    set: _setDisabledActionModeMenuItems,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> fantasyFontFamily =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'fantasyFontFamily',
        jsonKey: 'fantasyFontFamily',
        pointer: WebViewSettingsProfile.fantasyFontFamilyPointer,
        get: _getFantasyFontFamily,
        set: _setFantasyFontFamily,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> fixedFontFamily =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'fixedFontFamily',
        jsonKey: 'fixedFontFamily',
        pointer: WebViewSettingsProfile.fixedFontFamilyPointer,
        get: _getFixedFontFamily,
        set: _setFixedFontFamily,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> forceDark =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'forceDark',
        jsonKey: 'forceDark',
        pointer: WebViewSettingsProfile.forceDarkPointer,
        get: _getForceDark,
        set: _setForceDark,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> forceDarkStrategy =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'forceDarkStrategy',
        jsonKey: 'forceDarkStrategy',
        pointer: WebViewSettingsProfile.forceDarkStrategyPointer,
        get: _getForceDarkStrategy,
        set: _setForceDarkStrategy,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> geolocationEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'geolocationEnabled',
        jsonKey: 'geolocationEnabled',
        pointer: WebViewSettingsProfile.geolocationEnabledPointer,
        get: _getGeolocationEnabled,
        set: _setGeolocationEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> layoutAlgorithm =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'layoutAlgorithm',
        jsonKey: 'layoutAlgorithm',
        pointer: WebViewSettingsProfile.layoutAlgorithmPointer,
        get: _getLayoutAlgorithm,
        set: _setLayoutAlgorithm,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> loadWithOverviewMode =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'loadWithOverviewMode',
        jsonKey: 'loadWithOverviewMode',
        pointer: WebViewSettingsProfile.loadWithOverviewModePointer,
        get: _getLoadWithOverviewMode,
        set: _setLoadWithOverviewMode,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  loadsImagesAutomatically = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'loadsImagesAutomatically',
    jsonKey: 'loadsImagesAutomatically',
    pointer: WebViewSettingsProfile.loadsImagesAutomaticallyPointer,
    get: _getLoadsImagesAutomatically,
    set: _setLoadsImagesAutomatically,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  minimumLogicalFontSize = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'minimumLogicalFontSize',
    jsonKey: 'minimumLogicalFontSize',
    pointer: WebViewSettingsProfile.minimumLogicalFontSizePointer,
    get: _getMinimumLogicalFontSize,
    set: _setMinimumLogicalFontSize,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> needInitialFocus =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'needInitialFocus',
        jsonKey: 'needInitialFocus',
        pointer: WebViewSettingsProfile.needInitialFocusPointer,
        get: _getNeedInitialFocus,
        set: _setNeedInitialFocus,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> offscreenPreRaster =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'offscreenPreRaster',
        jsonKey: 'offscreenPreRaster',
        pointer: WebViewSettingsProfile.offscreenPreRasterPointer,
        get: _getOffscreenPreRaster,
        set: _setOffscreenPreRaster,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  sansSerifFontFamily = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'sansSerifFontFamily',
    jsonKey: 'sansSerifFontFamily',
    pointer: WebViewSettingsProfile.sansSerifFontFamilyPointer,
    get: _getSansSerifFontFamily,
    set: _setSansSerifFontFamily,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> serifFontFamily =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'serifFontFamily',
        jsonKey: 'serifFontFamily',
        pointer: WebViewSettingsProfile.serifFontFamilyPointer,
        get: _getSerifFontFamily,
        set: _setSerifFontFamily,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> standardFontFamily =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'standardFontFamily',
        jsonKey: 'standardFontFamily',
        pointer: WebViewSettingsProfile.standardFontFamilyPointer,
        get: _getStandardFontFamily,
        set: _setStandardFontFamily,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> saveFormData =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'saveFormData',
        jsonKey: 'saveFormData',
        pointer: WebViewSettingsProfile.saveFormDataPointer,
        get: _getSaveFormData,
        set: _setSaveFormData,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  thirdPartyCookiesEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'thirdPartyCookiesEnabled',
    jsonKey: 'thirdPartyCookiesEnabled',
    pointer: WebViewSettingsProfile.thirdPartyCookiesEnabledPointer,
    get: _getThirdPartyCookiesEnabled,
    set: _setThirdPartyCookiesEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> hardwareAcceleration =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'hardwareAcceleration',
        jsonKey: 'hardwareAcceleration',
        pointer: WebViewSettingsProfile.hardwareAccelerationPointer,
        get: _getHardwareAcceleration,
        set: _setHardwareAcceleration,
      );

  static const ZorphyField<WebViewSettingsProfile, int?> initialScale =
      ZorphyField<WebViewSettingsProfile, int?>(
        name: 'initialScale',
        jsonKey: 'initialScale',
        pointer: WebViewSettingsProfile.initialScalePointer,
        get: _getInitialScale,
        set: _setInitialScale,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  supportMultipleWindows = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'supportMultipleWindows',
    jsonKey: 'supportMultipleWindows',
    pointer: WebViewSettingsProfile.supportMultipleWindowsPointer,
    get: _getSupportMultipleWindows,
    set: _setSupportMultipleWindows,
  );

  static const ZorphyField<WebViewSettingsProfile, String?>
  regexToCancelSubFramesLoading = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'regexToCancelSubFramesLoading',
    jsonKey: 'regexToCancelSubFramesLoading',
    pointer: WebViewSettingsProfile.regexToCancelSubFramesLoadingPointer,
    get: _getRegexToCancelSubFramesLoading,
    set: _setRegexToCancelSubFramesLoading,
  );

  static const ZorphyField<WebViewSettingsProfile, String?>
  regexToCancelOverrideUrlLoading =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'regexToCancelOverrideUrlLoading',
        jsonKey: 'regexToCancelOverrideUrlLoading',
        pointer: WebViewSettingsProfile.regexToCancelOverrideUrlLoadingPointer,
        get: _getRegexToCancelOverrideUrlLoading,
        set: _setRegexToCancelOverrideUrlLoading,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> useHybridComposition =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'useHybridComposition',
        jsonKey: 'useHybridComposition',
        pointer: WebViewSettingsProfile.useHybridCompositionPointer,
        get: _getUseHybridComposition,
        set: _setUseHybridComposition,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  useShouldInterceptRequest = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'useShouldInterceptRequest',
    jsonKey: 'useShouldInterceptRequest',
    pointer: WebViewSettingsProfile.useShouldInterceptRequestPointer,
    get: _getUseShouldInterceptRequest,
    set: _setUseShouldInterceptRequest,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  useOnRenderProcessGone = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'useOnRenderProcessGone',
    jsonKey: 'useOnRenderProcessGone',
    pointer: WebViewSettingsProfile.useOnRenderProcessGonePointer,
    get: _getUseOnRenderProcessGone,
    set: _setUseOnRenderProcessGone,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> overScrollMode =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'overScrollMode',
        jsonKey: 'overScrollMode',
        pointer: WebViewSettingsProfile.overScrollModePointer,
        get: _getOverScrollMode,
        set: _setOverScrollMode,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> networkAvailable =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'networkAvailable',
        jsonKey: 'networkAvailable',
        pointer: WebViewSettingsProfile.networkAvailablePointer,
        get: _getNetworkAvailable,
        set: _setNetworkAvailable,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> scrollBarStyle =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'scrollBarStyle',
        jsonKey: 'scrollBarStyle',
        pointer: WebViewSettingsProfile.scrollBarStylePointer,
        get: _getScrollBarStyle,
        set: _setScrollBarStyle,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  verticalScrollbarPosition = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'verticalScrollbarPosition',
    jsonKey: 'verticalScrollbarPosition',
    pointer: WebViewSettingsProfile.verticalScrollbarPositionPointer,
    get: _getVerticalScrollbarPosition,
    set: _setVerticalScrollbarPosition,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  scrollBarDefaultDelayBeforeFade = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'scrollBarDefaultDelayBeforeFade',
    jsonKey: 'scrollBarDefaultDelayBeforeFade',
    pointer: WebViewSettingsProfile.scrollBarDefaultDelayBeforeFadePointer,
    get: _getScrollBarDefaultDelayBeforeFade,
    set: _setScrollBarDefaultDelayBeforeFade,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  scrollbarFadingEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'scrollbarFadingEnabled',
    jsonKey: 'scrollbarFadingEnabled',
    pointer: WebViewSettingsProfile.scrollbarFadingEnabledPointer,
    get: _getScrollbarFadingEnabled,
    set: _setScrollbarFadingEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, int?> scrollBarFadeDuration =
      ZorphyField<WebViewSettingsProfile, int?>(
        name: 'scrollBarFadeDuration',
        jsonKey: 'scrollBarFadeDuration',
        pointer: WebViewSettingsProfile.scrollBarFadeDurationPointer,
        get: _getScrollBarFadeDuration,
        set: _setScrollBarFadeDuration,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  rendererPriorityPolicy = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'rendererPriorityPolicy',
    jsonKey: 'rendererPriorityPolicy',
    pointer: WebViewSettingsProfile.rendererPriorityPolicyPointer,
    get: _getRendererPriorityPolicy,
    set: _setRendererPriorityPolicy,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  disableDefaultErrorPage = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'disableDefaultErrorPage',
    jsonKey: 'disableDefaultErrorPage',
    pointer: WebViewSettingsProfile.disableDefaultErrorPagePointer,
    get: _getDisableDefaultErrorPage,
    set: _setDisableDefaultErrorPage,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  verticalScrollbarThumbColor = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'verticalScrollbarThumbColor',
    jsonKey: 'verticalScrollbarThumbColor',
    pointer: WebViewSettingsProfile.verticalScrollbarThumbColorPointer,
    get: _getVerticalScrollbarThumbColor,
    set: _setVerticalScrollbarThumbColor,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  verticalScrollbarTrackColor = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'verticalScrollbarTrackColor',
    jsonKey: 'verticalScrollbarTrackColor',
    pointer: WebViewSettingsProfile.verticalScrollbarTrackColorPointer,
    get: _getVerticalScrollbarTrackColor,
    set: _setVerticalScrollbarTrackColor,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  horizontalScrollbarThumbColor = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'horizontalScrollbarThumbColor',
    jsonKey: 'horizontalScrollbarThumbColor',
    pointer: WebViewSettingsProfile.horizontalScrollbarThumbColorPointer,
    get: _getHorizontalScrollbarThumbColor,
    set: _setHorizontalScrollbarThumbColor,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  horizontalScrollbarTrackColor = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'horizontalScrollbarTrackColor',
    jsonKey: 'horizontalScrollbarTrackColor',
    pointer: WebViewSettingsProfile.horizontalScrollbarTrackColorPointer,
    get: _getHorizontalScrollbarTrackColor,
    set: _setHorizontalScrollbarTrackColor,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  algorithmicDarkeningAllowed = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'algorithmicDarkeningAllowed',
    jsonKey: 'algorithmicDarkeningAllowed',
    pointer: WebViewSettingsProfile.algorithmicDarkeningAllowedPointer,
    get: _getAlgorithmicDarkeningAllowed,
    set: _setAlgorithmicDarkeningAllowed,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  paymentRequestEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'paymentRequestEnabled',
    jsonKey: 'paymentRequestEnabled',
    pointer: WebViewSettingsProfile.paymentRequestEnabledPointer,
    get: _getPaymentRequestEnabled,
    set: _setPaymentRequestEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, String?>
  webAuthenticationSupport = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'webAuthenticationSupport',
    jsonKey: 'webAuthenticationSupport',
    pointer: WebViewSettingsProfile.webAuthenticationSupportPointer,
    get: _getWebAuthenticationSupport,
    set: _setWebAuthenticationSupport,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  enterpriseAuthenticationAppLinkPolicyEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'enterpriseAuthenticationAppLinkPolicyEnabled',
        jsonKey: 'enterpriseAuthenticationAppLinkPolicyEnabled',
        pointer: WebViewSettingsProfile
            .enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        get: _getEnterpriseAuthenticationAppLinkPolicyEnabled,
        set: _setEnterpriseAuthenticationAppLinkPolicyEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> defaultVideoPoster =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'defaultVideoPoster',
        jsonKey: 'defaultVideoPoster',
        pointer: WebViewSettingsProfile.defaultVideoPosterPointer,
        get: _getDefaultVideoPoster,
        set: _setDefaultVideoPoster,
      );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  requestedWithHeaderOriginAllowList =
      ZorphyField<WebViewSettingsProfile, List<String>?>(
        name: 'requestedWithHeaderOriginAllowList',
        jsonKey: 'requestedWithHeaderOriginAllowList',
        pointer:
            WebViewSettingsProfile.requestedWithHeaderOriginAllowListPointer,
        get: _getRequestedWithHeaderOriginAllowList,
        set: _setRequestedWithHeaderOriginAllowList,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> disallowOverScroll =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'disallowOverScroll',
        jsonKey: 'disallowOverScroll',
        pointer: WebViewSettingsProfile.disallowOverScrollPointer,
        get: _getDisallowOverScroll,
        set: _setDisallowOverScroll,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> enableViewportScale =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'enableViewportScale',
        jsonKey: 'enableViewportScale',
        pointer: WebViewSettingsProfile.enableViewportScalePointer,
        get: _getEnableViewportScale,
        set: _setEnableViewportScale,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  suppressesIncrementalRendering = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'suppressesIncrementalRendering',
    jsonKey: 'suppressesIncrementalRendering',
    pointer: WebViewSettingsProfile.suppressesIncrementalRenderingPointer,
    get: _getSuppressesIncrementalRendering,
    set: _setSuppressesIncrementalRendering,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowsAirPlayForMediaPlayback = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'allowsAirPlayForMediaPlayback',
    jsonKey: 'allowsAirPlayForMediaPlayback',
    pointer: WebViewSettingsProfile.allowsAirPlayForMediaPlaybackPointer,
    get: _getAllowsAirPlayForMediaPlayback,
    set: _setAllowsAirPlayForMediaPlayback,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowsBackForwardNavigationGestures =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'allowsBackForwardNavigationGestures',
        jsonKey: 'allowsBackForwardNavigationGestures',
        pointer:
            WebViewSettingsProfile.allowsBackForwardNavigationGesturesPointer,
        get: _getAllowsBackForwardNavigationGestures,
        set: _setAllowsBackForwardNavigationGestures,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> allowsLinkPreview =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'allowsLinkPreview',
        jsonKey: 'allowsLinkPreview',
        pointer: WebViewSettingsProfile.allowsLinkPreviewPointer,
        get: _getAllowsLinkPreview,
        set: _setAllowsLinkPreview,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  ignoresViewportScaleLimits = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'ignoresViewportScaleLimits',
    jsonKey: 'ignoresViewportScaleLimits',
    pointer: WebViewSettingsProfile.ignoresViewportScaleLimitsPointer,
    get: _getIgnoresViewportScaleLimits,
    set: _setIgnoresViewportScaleLimits,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowsInlineMediaPlayback = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'allowsInlineMediaPlayback',
    jsonKey: 'allowsInlineMediaPlayback',
    pointer: WebViewSettingsProfile.allowsInlineMediaPlaybackPointer,
    get: _getAllowsInlineMediaPlayback,
    set: _setAllowsInlineMediaPlayback,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowsPictureInPictureMediaPlayback =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'allowsPictureInPictureMediaPlayback',
        jsonKey: 'allowsPictureInPictureMediaPlayback',
        pointer:
            WebViewSettingsProfile.allowsPictureInPictureMediaPlaybackPointer,
        get: _getAllowsPictureInPictureMediaPlayback,
        set: _setAllowsPictureInPictureMediaPlayback,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  isFraudulentWebsiteWarningEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'isFraudulentWebsiteWarningEnabled',
        jsonKey: 'isFraudulentWebsiteWarningEnabled',
        pointer:
            WebViewSettingsProfile.isFraudulentWebsiteWarningEnabledPointer,
        get: _getIsFraudulentWebsiteWarningEnabled,
        set: _setIsFraudulentWebsiteWarningEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  selectionGranularity = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'selectionGranularity',
    jsonKey: 'selectionGranularity',
    pointer: WebViewSettingsProfile.selectionGranularityPointer,
    get: _getSelectionGranularity,
    set: _setSelectionGranularity,
  );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  dataDetectorTypes = ZorphyField<WebViewSettingsProfile, List<String>?>(
    name: 'dataDetectorTypes',
    jsonKey: 'dataDetectorTypes',
    pointer: WebViewSettingsProfile.dataDetectorTypesPointer,
    get: _getDataDetectorTypes,
    set: _setDataDetectorTypes,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> sharedCookiesEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'sharedCookiesEnabled',
        jsonKey: 'sharedCookiesEnabled',
        pointer: WebViewSettingsProfile.sharedCookiesEnabledPointer,
        get: _getSharedCookiesEnabled,
        set: _setSharedCookiesEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  automaticallyAdjustsScrollIndicatorInsets =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'automaticallyAdjustsScrollIndicatorInsets',
        jsonKey: 'automaticallyAdjustsScrollIndicatorInsets',
        pointer: WebViewSettingsProfile
            .automaticallyAdjustsScrollIndicatorInsetsPointer,
        get: _getAutomaticallyAdjustsScrollIndicatorInsets,
        set: _setAutomaticallyAdjustsScrollIndicatorInsets,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  accessibilityIgnoresInvertColors = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'accessibilityIgnoresInvertColors',
    jsonKey: 'accessibilityIgnoresInvertColors',
    pointer: WebViewSettingsProfile.accessibilityIgnoresInvertColorsPointer,
    get: _getAccessibilityIgnoresInvertColors,
    set: _setAccessibilityIgnoresInvertColors,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> decelerationRate =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'decelerationRate',
        jsonKey: 'decelerationRate',
        pointer: WebViewSettingsProfile.decelerationRatePointer,
        get: _getDecelerationRate,
        set: _setDecelerationRate,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> alwaysBounceVertical =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'alwaysBounceVertical',
        jsonKey: 'alwaysBounceVertical',
        pointer: WebViewSettingsProfile.alwaysBounceVerticalPointer,
        get: _getAlwaysBounceVertical,
        set: _setAlwaysBounceVertical,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  alwaysBounceHorizontal = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'alwaysBounceHorizontal',
    jsonKey: 'alwaysBounceHorizontal',
    pointer: WebViewSettingsProfile.alwaysBounceHorizontalPointer,
    get: _getAlwaysBounceHorizontal,
    set: _setAlwaysBounceHorizontal,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> bouncesHorizontally =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'bouncesHorizontally',
        jsonKey: 'bouncesHorizontally',
        pointer: WebViewSettingsProfile.bouncesHorizontallyPointer,
        get: _getBouncesHorizontally,
        set: _setBouncesHorizontally,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> bouncesVertically =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'bouncesVertically',
        jsonKey: 'bouncesVertically',
        pointer: WebViewSettingsProfile.bouncesVerticallyPointer,
        get: _getBouncesVertically,
        set: _setBouncesVertically,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> scrollsToTop =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'scrollsToTop',
        jsonKey: 'scrollsToTop',
        pointer: WebViewSettingsProfile.scrollsToTopPointer,
        get: _getScrollsToTop,
        set: _setScrollsToTop,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> isPagingEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'isPagingEnabled',
        jsonKey: 'isPagingEnabled',
        pointer: WebViewSettingsProfile.isPagingEnabledPointer,
        get: _getIsPagingEnabled,
        set: _setIsPagingEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, double?> maximumZoomScale =
      ZorphyField<WebViewSettingsProfile, double?>(
        name: 'maximumZoomScale',
        jsonKey: 'maximumZoomScale',
        pointer: WebViewSettingsProfile.maximumZoomScalePointer,
        get: _getMaximumZoomScale,
        set: _setMaximumZoomScale,
      );

  static const ZorphyField<WebViewSettingsProfile, double?> minimumZoomScale =
      ZorphyField<WebViewSettingsProfile, double?>(
        name: 'minimumZoomScale',
        jsonKey: 'minimumZoomScale',
        pointer: WebViewSettingsProfile.minimumZoomScalePointer,
        get: _getMinimumZoomScale,
        set: _setMinimumZoomScale,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  contentInsetAdjustmentBehavior = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'contentInsetAdjustmentBehavior',
    jsonKey: 'contentInsetAdjustmentBehavior',
    pointer: WebViewSettingsProfile.contentInsetAdjustmentBehaviorPointer,
    get: _getContentInsetAdjustmentBehavior,
    set: _setContentInsetAdjustmentBehavior,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  isDirectionalLockEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'isDirectionalLockEnabled',
    jsonKey: 'isDirectionalLockEnabled',
    pointer: WebViewSettingsProfile.isDirectionalLockEnabledPointer,
    get: _getIsDirectionalLockEnabled,
    set: _setIsDirectionalLockEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> mediaType =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'mediaType',
        jsonKey: 'mediaType',
        pointer: WebViewSettingsProfile.mediaTypePointer,
        get: _getMediaType,
        set: _setMediaType,
      );

  static const ZorphyField<WebViewSettingsProfile, double?> pageZoom =
      ZorphyField<WebViewSettingsProfile, double?>(
        name: 'pageZoom',
        jsonKey: 'pageZoom',
        pointer: WebViewSettingsProfile.pageZoomPointer,
        get: _getPageZoom,
        set: _setPageZoom,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  limitsNavigationsToAppBoundDomains =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'limitsNavigationsToAppBoundDomains',
        jsonKey: 'limitsNavigationsToAppBoundDomains',
        pointer:
            WebViewSettingsProfile.limitsNavigationsToAppBoundDomainsPointer,
        get: _getLimitsNavigationsToAppBoundDomains,
        set: _setLimitsNavigationsToAppBoundDomains,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  useOnNavigationResponse = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'useOnNavigationResponse',
    jsonKey: 'useOnNavigationResponse',
    pointer: WebViewSettingsProfile.useOnNavigationResponsePointer,
    get: _getUseOnNavigationResponse,
    set: _setUseOnNavigationResponse,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> applePayAPIEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'applePayAPIEnabled',
        jsonKey: 'applePayAPIEnabled',
        pointer: WebViewSettingsProfile.applePayAPIEnabledPointer,
        get: _getApplePayAPIEnabled,
        set: _setApplePayAPIEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  allowingReadAccessTo = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'allowingReadAccessTo',
    jsonKey: 'allowingReadAccessTo',
    pointer: WebViewSettingsProfile.allowingReadAccessToPointer,
    get: _getAllowingReadAccessTo,
    set: _setAllowingReadAccessTo,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  disableLongPressContextMenuOnLinks =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'disableLongPressContextMenuOnLinks',
        jsonKey: 'disableLongPressContextMenuOnLinks',
        pointer:
            WebViewSettingsProfile.disableLongPressContextMenuOnLinksPointer,
        get: _getDisableLongPressContextMenuOnLinks,
        set: _setDisableLongPressContextMenuOnLinks,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  disableInputAccessoryView = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'disableInputAccessoryView',
    jsonKey: 'disableInputAccessoryView',
    pointer: WebViewSettingsProfile.disableInputAccessoryViewPointer,
    get: _getDisableInputAccessoryView,
    set: _setDisableInputAccessoryView,
  );

  static const ZorphyField<WebViewSettingsProfile, int?>
  underPageBackgroundColor = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'underPageBackgroundColor',
    jsonKey: 'underPageBackgroundColor',
    pointer: WebViewSettingsProfile.underPageBackgroundColorPointer,
    get: _getUnderPageBackgroundColor,
    set: _setUnderPageBackgroundColor,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  isTextInteractionEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'isTextInteractionEnabled',
    jsonKey: 'isTextInteractionEnabled',
    pointer: WebViewSettingsProfile.isTextInteractionEnabledPointer,
    get: _getIsTextInteractionEnabled,
    set: _setIsTextInteractionEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  isSiteSpecificQuirksModeEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'isSiteSpecificQuirksModeEnabled',
    jsonKey: 'isSiteSpecificQuirksModeEnabled',
    pointer: WebViewSettingsProfile.isSiteSpecificQuirksModeEnabledPointer,
    get: _getIsSiteSpecificQuirksModeEnabled,
    set: _setIsSiteSpecificQuirksModeEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  upgradeKnownHostsToHTTPS = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'upgradeKnownHostsToHTTPS',
    jsonKey: 'upgradeKnownHostsToHTTPS',
    pointer: WebViewSettingsProfile.upgradeKnownHostsToHTTPSPointer,
    get: _getUpgradeKnownHostsToHTTPS,
    set: _setUpgradeKnownHostsToHTTPS,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  isElementFullscreenEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'isElementFullscreenEnabled',
    jsonKey: 'isElementFullscreenEnabled',
    pointer: WebViewSettingsProfile.isElementFullscreenEnabledPointer,
    get: _getIsElementFullscreenEnabled,
    set: _setIsElementFullscreenEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  isFindInteractionEnabled = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'isFindInteractionEnabled',
    jsonKey: 'isFindInteractionEnabled',
    pointer: WebViewSettingsProfile.isFindInteractionEnabledPointer,
    get: _getIsFindInteractionEnabled,
    set: _setIsFindInteractionEnabled,
  );

  static const ZorphyField<WebViewSettingsProfile, List<double>?>
  minimumViewportInset = ZorphyField<WebViewSettingsProfile, List<double>?>(
    name: 'minimumViewportInset',
    jsonKey: 'minimumViewportInset',
    pointer: WebViewSettingsProfile.minimumViewportInsetPointer,
    get: _getMinimumViewportInset,
    set: _setMinimumViewportInset,
  );

  static const ZorphyField<WebViewSettingsProfile, List<double>?>
  maximumViewportInset = ZorphyField<WebViewSettingsProfile, List<double>?>(
    name: 'maximumViewportInset',
    jsonKey: 'maximumViewportInset',
    pointer: WebViewSettingsProfile.maximumViewportInsetPointer,
    get: _getMaximumViewportInset,
    set: _setMaximumViewportInset,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> isInspectable =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'isInspectable',
        jsonKey: 'isInspectable',
        pointer: WebViewSettingsProfile.isInspectablePointer,
        get: _getIsInspectable,
        set: _setIsInspectable,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  shouldPrintBackgrounds = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'shouldPrintBackgrounds',
    jsonKey: 'shouldPrintBackgrounds',
    pointer: WebViewSettingsProfile.shouldPrintBackgroundsPointer,
    get: _getShouldPrintBackgrounds,
    set: _setShouldPrintBackgrounds,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  allowBackgroundAudioPlaying = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'allowBackgroundAudioPlaying',
    jsonKey: 'allowBackgroundAudioPlaying',
    pointer: WebViewSettingsProfile.allowBackgroundAudioPlayingPointer,
    get: _getAllowBackgroundAudioPlaying,
    set: _setAllowBackgroundAudioPlaying,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> webViewAssetLoader =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'webViewAssetLoader',
        jsonKey: 'webViewAssetLoader',
        pointer: WebViewSettingsProfile.webViewAssetLoaderPointer,
        get: _getWebViewAssetLoader,
        set: _setWebViewAssetLoader,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> iframeAllow =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'iframeAllow',
        jsonKey: 'iframeAllow',
        pointer: WebViewSettingsProfile.iframeAllowPointer,
        get: _getIframeAllow,
        set: _setIframeAllow,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  iframeAllowFullscreen = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'iframeAllowFullscreen',
    jsonKey: 'iframeAllowFullscreen',
    pointer: WebViewSettingsProfile.iframeAllowFullscreenPointer,
    get: _getIframeAllowFullscreen,
    set: _setIframeAllowFullscreen,
  );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  iframeSandbox = ZorphyField<WebViewSettingsProfile, List<String>?>(
    name: 'iframeSandbox',
    jsonKey: 'iframeSandbox',
    pointer: WebViewSettingsProfile.iframeSandboxPointer,
    get: _getIframeSandbox,
    set: _setIframeSandbox,
  );

  static const ZorphyField<WebViewSettingsProfile, String?>
  iframeReferrerPolicy = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'iframeReferrerPolicy',
    jsonKey: 'iframeReferrerPolicy',
    pointer: WebViewSettingsProfile.iframeReferrerPolicyPointer,
    get: _getIframeReferrerPolicy,
    set: _setIframeReferrerPolicy,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> iframeName =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'iframeName',
        jsonKey: 'iframeName',
        pointer: WebViewSettingsProfile.iframeNamePointer,
        get: _getIframeName,
        set: _setIframeName,
      );

  static const ZorphyField<WebViewSettingsProfile, String?> iframeCsp =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'iframeCsp',
        jsonKey: 'iframeCsp',
        pointer: WebViewSettingsProfile.iframeCspPointer,
        get: _getIframeCsp,
        set: _setIframeCsp,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> dismissDialogues =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'dismissDialogues',
        jsonKey: 'dismissDialogues',
        pointer: WebViewSettingsProfile.dismissDialoguesPointer,
        get: _getDismissDialogues,
        set: _setDismissDialogues,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> consoleLogEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'consoleLogEnabled',
        jsonKey: 'consoleLogEnabled',
        pointer: WebViewSettingsProfile.consoleLogEnabledPointer,
        get: _getConsoleLogEnabled,
        set: _setConsoleLogEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> passkeyBridgeEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'passkeyBridgeEnabled',
        jsonKey: 'passkeyBridgeEnabled',
        pointer: WebViewSettingsProfile.passkeyBridgeEnabledPointer,
        get: _getPasskeyBridgeEnabled,
        set: _setPasskeyBridgeEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  insetsForWebContentToIgnore =
      ZorphyField<WebViewSettingsProfile, List<String>?>(
        name: 'insetsForWebContentToIgnore',
        jsonKey: 'insetsForWebContentToIgnore',
        pointer: WebViewSettingsProfile.insetsForWebContentToIgnorePointer,
        get: _getInsetsForWebContentToIgnore,
        set: _setInsetsForWebContentToIgnore,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> useNetworkCapture =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'useNetworkCapture',
        jsonKey: 'useNetworkCapture',
        pointer: WebViewSettingsProfile.useNetworkCapturePointer,
        get: _getUseNetworkCapture,
        set: _setUseNetworkCapture,
      );

  static const ZorphyField<WebViewSettingsProfile, int?>
  networkCaptureMaxBodySize = ZorphyField<WebViewSettingsProfile, int?>(
    name: 'networkCaptureMaxBodySize',
    jsonKey: 'networkCaptureMaxBodySize',
    pointer: WebViewSettingsProfile.networkCaptureMaxBodySizePointer,
    get: _getNetworkCaptureMaxBodySize,
    set: _setNetworkCaptureMaxBodySize,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> networkCaptureBodies =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'networkCaptureBodies',
        jsonKey: 'networkCaptureBodies',
        pointer: WebViewSettingsProfile.networkCaptureBodiesPointer,
        get: _getNetworkCaptureBodies,
        set: _setNetworkCaptureBodies,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?>
  networkCaptureBinaryBodies = ZorphyField<WebViewSettingsProfile, bool?>(
    name: 'networkCaptureBinaryBodies',
    jsonKey: 'networkCaptureBinaryBodies',
    pointer: WebViewSettingsProfile.networkCaptureBinaryBodiesPointer,
    get: _getNetworkCaptureBinaryBodies,
    set: _setNetworkCaptureBinaryBodies,
  );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  networkCaptureUrlPatterns =
      ZorphyField<WebViewSettingsProfile, List<String>?>(
        name: 'networkCaptureUrlPatterns',
        jsonKey: 'networkCaptureUrlPatterns',
        pointer: WebViewSettingsProfile.networkCaptureUrlPatternsPointer,
        get: _getNetworkCaptureUrlPatterns,
        set: _setNetworkCaptureUrlPatterns,
      );

  static const ZorphyField<WebViewSettingsProfile, String?>
  networkCaptureUrlPatternType = ZorphyField<WebViewSettingsProfile, String?>(
    name: 'networkCaptureUrlPatternType',
    jsonKey: 'networkCaptureUrlPatternType',
    pointer: WebViewSettingsProfile.networkCaptureUrlPatternTypePointer,
    get: _getNetworkCaptureUrlPatternType,
    set: _setNetworkCaptureUrlPatternType,
  );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  networkCaptureResourceTypes =
      ZorphyField<WebViewSettingsProfile, List<String>?>(
        name: 'networkCaptureResourceTypes',
        jsonKey: 'networkCaptureResourceTypes',
        pointer: WebViewSettingsProfile.networkCaptureResourceTypesPointer,
        get: _getNetworkCaptureResourceTypes,
        set: _setNetworkCaptureResourceTypes,
      );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  networkCaptureMimeTypes = ZorphyField<WebViewSettingsProfile, List<String>?>(
    name: 'networkCaptureMimeTypes',
    jsonKey: 'networkCaptureMimeTypes',
    pointer: WebViewSettingsProfile.networkCaptureMimeTypesPointer,
    get: _getNetworkCaptureMimeTypes,
    set: _setNetworkCaptureMimeTypes,
  );

  static const ZorphyField<WebViewSettingsProfile, String?> networkCapture =
      ZorphyField<WebViewSettingsProfile, String?>(
        name: 'networkCapture',
        jsonKey: 'networkCapture',
        pointer: WebViewSettingsProfile.networkCapturePointer,
        get: _getNetworkCapture,
        set: _setNetworkCapture,
      );

  static const ZorphyField<WebViewSettingsProfile, int?> backgroundColor =
      ZorphyField<WebViewSettingsProfile, int?>(
        name: 'backgroundColor',
        jsonKey: 'backgroundColor',
        pointer: WebViewSettingsProfile.backgroundColorPointer,
        get: _getBackgroundColor,
        set: _setBackgroundColor,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> debuggingEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'debuggingEnabled',
        jsonKey: 'debuggingEnabled',
        pointer: WebViewSettingsProfile.debuggingEnabledPointer,
        get: _getDebuggingEnabled,
        set: _setDebuggingEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, bool?> bridgeEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'bridgeEnabled',
        jsonKey: 'bridgeEnabled',
        pointer: WebViewSettingsProfile.bridgeEnabledPointer,
        get: _getBridgeEnabled,
        set: _setBridgeEnabled,
      );

  static const ZorphyField<WebViewSettingsProfile, List<String>?>
  bridgeAllowedOrigins = ZorphyField<WebViewSettingsProfile, List<String>?>(
    name: 'bridgeAllowedOrigins',
    jsonKey: 'bridgeAllowedOrigins',
    pointer: WebViewSettingsProfile.bridgeAllowedOriginsPointer,
    get: _getBridgeAllowedOrigins,
    set: _setBridgeAllowedOrigins,
  );

  static const ZorphyField<WebViewSettingsProfile, bool?> captureEnabled =
      ZorphyField<WebViewSettingsProfile, bool?>(
        name: 'captureEnabled',
        jsonKey: 'captureEnabled',
        pointer: WebViewSettingsProfile.captureEnabledPointer,
        get: _getCaptureEnabled,
        set: _setCaptureEnabled,
      );

  static final List<ZorphyField<WebViewSettingsProfile, Object?>> all =
      List.unmodifiable([
        useShouldOverrideUrlLoading.asObject,
        useOnLoadResource.asObject,
        useOnDownloadStart.asObject,
        userAgent.asObject,
        applicationNameForUserAgent.asObject,
        javaScriptEnabled.asObject,
        javaScriptCanOpenWindowsAutomatically.asObject,
        mediaPlaybackRequiresUserGesture.asObject,
        minimumFontSize.asObject,
        verticalScrollBarEnabled.asObject,
        horizontalScrollBarEnabled.asObject,
        resourceCustomSchemes.asObject,
        contentBlockers.asObject,
        preferredContentMode.asObject,
        useShouldInterceptAjaxRequest.asObject,
        interceptOnlyAsyncAjaxRequests.asObject,
        useShouldInterceptFetchRequest.asObject,
        incognito.asObject,
        persistentStoreIdentifier.asObject,
        cacheEnabled.asObject,
        transparentBackground.asObject,
        disableVerticalScroll.asObject,
        disableHorizontalScroll.asObject,
        disableContextMenu.asObject,
        stylusHandwritingEnabled.asObject,
        supportZoom.asObject,
        allowFileAccessFromFileURLs.asObject,
        allowUniversalAccessFromFileURLs.asObject,
        builtInZoomControls.asObject,
        displayZoomControls.asObject,
        databaseEnabled.asObject,
        domStorageEnabled.asObject,
        useWideViewPort.asObject,
        safeBrowsingEnabled.asObject,
        mixedContentMode.asObject,
        allowContentAccess.asObject,
        allowFileAccess.asObject,
        blockNetworkImage.asObject,
        blockNetworkLoads.asObject,
        cacheMode.asObject,
        cursiveFontFamily.asObject,
        defaultFixedFontSize.asObject,
        defaultFontSize.asObject,
        defaultTextEncodingName.asObject,
        disabledActionModeMenuItems.asObject,
        fantasyFontFamily.asObject,
        fixedFontFamily.asObject,
        forceDark.asObject,
        forceDarkStrategy.asObject,
        geolocationEnabled.asObject,
        layoutAlgorithm.asObject,
        loadWithOverviewMode.asObject,
        loadsImagesAutomatically.asObject,
        minimumLogicalFontSize.asObject,
        needInitialFocus.asObject,
        offscreenPreRaster.asObject,
        sansSerifFontFamily.asObject,
        serifFontFamily.asObject,
        standardFontFamily.asObject,
        saveFormData.asObject,
        thirdPartyCookiesEnabled.asObject,
        hardwareAcceleration.asObject,
        initialScale.asObject,
        supportMultipleWindows.asObject,
        regexToCancelSubFramesLoading.asObject,
        regexToCancelOverrideUrlLoading.asObject,
        useHybridComposition.asObject,
        useShouldInterceptRequest.asObject,
        useOnRenderProcessGone.asObject,
        overScrollMode.asObject,
        networkAvailable.asObject,
        scrollBarStyle.asObject,
        verticalScrollbarPosition.asObject,
        scrollBarDefaultDelayBeforeFade.asObject,
        scrollbarFadingEnabled.asObject,
        scrollBarFadeDuration.asObject,
        rendererPriorityPolicy.asObject,
        disableDefaultErrorPage.asObject,
        verticalScrollbarThumbColor.asObject,
        verticalScrollbarTrackColor.asObject,
        horizontalScrollbarThumbColor.asObject,
        horizontalScrollbarTrackColor.asObject,
        algorithmicDarkeningAllowed.asObject,
        paymentRequestEnabled.asObject,
        webAuthenticationSupport.asObject,
        enterpriseAuthenticationAppLinkPolicyEnabled.asObject,
        defaultVideoPoster.asObject,
        requestedWithHeaderOriginAllowList.asObject,
        disallowOverScroll.asObject,
        enableViewportScale.asObject,
        suppressesIncrementalRendering.asObject,
        allowsAirPlayForMediaPlayback.asObject,
        allowsBackForwardNavigationGestures.asObject,
        allowsLinkPreview.asObject,
        ignoresViewportScaleLimits.asObject,
        allowsInlineMediaPlayback.asObject,
        allowsPictureInPictureMediaPlayback.asObject,
        isFraudulentWebsiteWarningEnabled.asObject,
        selectionGranularity.asObject,
        dataDetectorTypes.asObject,
        sharedCookiesEnabled.asObject,
        automaticallyAdjustsScrollIndicatorInsets.asObject,
        accessibilityIgnoresInvertColors.asObject,
        decelerationRate.asObject,
        alwaysBounceVertical.asObject,
        alwaysBounceHorizontal.asObject,
        bouncesHorizontally.asObject,
        bouncesVertically.asObject,
        scrollsToTop.asObject,
        isPagingEnabled.asObject,
        maximumZoomScale.asObject,
        minimumZoomScale.asObject,
        contentInsetAdjustmentBehavior.asObject,
        isDirectionalLockEnabled.asObject,
        mediaType.asObject,
        pageZoom.asObject,
        limitsNavigationsToAppBoundDomains.asObject,
        useOnNavigationResponse.asObject,
        applePayAPIEnabled.asObject,
        allowingReadAccessTo.asObject,
        disableLongPressContextMenuOnLinks.asObject,
        disableInputAccessoryView.asObject,
        underPageBackgroundColor.asObject,
        isTextInteractionEnabled.asObject,
        isSiteSpecificQuirksModeEnabled.asObject,
        upgradeKnownHostsToHTTPS.asObject,
        isElementFullscreenEnabled.asObject,
        isFindInteractionEnabled.asObject,
        minimumViewportInset.asObject,
        maximumViewportInset.asObject,
        isInspectable.asObject,
        shouldPrintBackgrounds.asObject,
        allowBackgroundAudioPlaying.asObject,
        webViewAssetLoader.asObject,
        iframeAllow.asObject,
        iframeAllowFullscreen.asObject,
        iframeSandbox.asObject,
        iframeReferrerPolicy.asObject,
        iframeName.asObject,
        iframeCsp.asObject,
        dismissDialogues.asObject,
        consoleLogEnabled.asObject,
        passkeyBridgeEnabled.asObject,
        insetsForWebContentToIgnore.asObject,
        useNetworkCapture.asObject,
        networkCaptureMaxBodySize.asObject,
        networkCaptureBodies.asObject,
        networkCaptureBinaryBodies.asObject,
        networkCaptureUrlPatterns.asObject,
        networkCaptureUrlPatternType.asObject,
        networkCaptureResourceTypes.asObject,
        networkCaptureMimeTypes.asObject,
        networkCapture.asObject,
        backgroundColor.asObject,
        debuggingEnabled.asObject,
        bridgeEnabled.asObject,
        bridgeAllowedOrigins.asObject,
        captureEnabled.asObject,
      ]);

  static bool? _getUseShouldOverrideUrlLoading(WebViewSettingsProfile root) =>
      root.useShouldOverrideUrlLoading;

  static WebViewSettingsProfile _setUseShouldOverrideUrlLoading(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldOverrideUrlLoading: value);

  static bool? _getUseOnLoadResource(WebViewSettingsProfile root) =>
      root.useOnLoadResource;

  static WebViewSettingsProfile _setUseOnLoadResource(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnLoadResource: value);

  static bool? _getUseOnDownloadStart(WebViewSettingsProfile root) =>
      root.useOnDownloadStart;

  static WebViewSettingsProfile _setUseOnDownloadStart(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnDownloadStart: value);

  static String? _getUserAgent(WebViewSettingsProfile root) => root.userAgent;

  static WebViewSettingsProfile _setUserAgent(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(userAgent: value);

  static String? _getApplicationNameForUserAgent(WebViewSettingsProfile root) =>
      root.applicationNameForUserAgent;

  static WebViewSettingsProfile _setApplicationNameForUserAgent(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(applicationNameForUserAgent: value);

  static bool? _getJavaScriptEnabled(WebViewSettingsProfile root) =>
      root.javaScriptEnabled;

  static WebViewSettingsProfile _setJavaScriptEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(javaScriptEnabled: value);

  static bool? _getJavaScriptCanOpenWindowsAutomatically(
    WebViewSettingsProfile root,
  ) => root.javaScriptCanOpenWindowsAutomatically;

  static WebViewSettingsProfile _setJavaScriptCanOpenWindowsAutomatically(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(javaScriptCanOpenWindowsAutomatically: value);

  static bool? _getMediaPlaybackRequiresUserGesture(
    WebViewSettingsProfile root,
  ) => root.mediaPlaybackRequiresUserGesture;

  static WebViewSettingsProfile _setMediaPlaybackRequiresUserGesture(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(mediaPlaybackRequiresUserGesture: value);

  static int? _getMinimumFontSize(WebViewSettingsProfile root) =>
      root.minimumFontSize;

  static WebViewSettingsProfile _setMinimumFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(minimumFontSize: value);

  static bool? _getVerticalScrollBarEnabled(WebViewSettingsProfile root) =>
      root.verticalScrollBarEnabled;

  static WebViewSettingsProfile _setVerticalScrollBarEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(verticalScrollBarEnabled: value);

  static bool? _getHorizontalScrollBarEnabled(WebViewSettingsProfile root) =>
      root.horizontalScrollBarEnabled;

  static WebViewSettingsProfile _setHorizontalScrollBarEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(horizontalScrollBarEnabled: value);

  static List<String>? _getResourceCustomSchemes(WebViewSettingsProfile root) =>
      root.resourceCustomSchemes;

  static WebViewSettingsProfile _setResourceCustomSchemes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(resourceCustomSchemes: value);

  static List<String>? _getContentBlockers(WebViewSettingsProfile root) =>
      root.contentBlockers;

  static WebViewSettingsProfile _setContentBlockers(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(contentBlockers: value);

  static String? _getPreferredContentMode(WebViewSettingsProfile root) =>
      root.preferredContentMode;

  static WebViewSettingsProfile _setPreferredContentMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(preferredContentMode: value);

  static bool? _getUseShouldInterceptAjaxRequest(WebViewSettingsProfile root) =>
      root.useShouldInterceptAjaxRequest;

  static WebViewSettingsProfile _setUseShouldInterceptAjaxRequest(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldInterceptAjaxRequest: value);

  static bool? _getInterceptOnlyAsyncAjaxRequests(
    WebViewSettingsProfile root,
  ) => root.interceptOnlyAsyncAjaxRequests;

  static WebViewSettingsProfile _setInterceptOnlyAsyncAjaxRequests(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(interceptOnlyAsyncAjaxRequests: value);

  static bool? _getUseShouldInterceptFetchRequest(
    WebViewSettingsProfile root,
  ) => root.useShouldInterceptFetchRequest;

  static WebViewSettingsProfile _setUseShouldInterceptFetchRequest(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldInterceptFetchRequest: value);

  static bool? _getIncognito(WebViewSettingsProfile root) => root.incognito;

  static WebViewSettingsProfile _setIncognito(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(incognito: value);

  static String? _getPersistentStoreIdentifier(WebViewSettingsProfile root) =>
      root.persistentStoreIdentifier;

  static WebViewSettingsProfile _setPersistentStoreIdentifier(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(persistentStoreIdentifier: value);

  static bool? _getCacheEnabled(WebViewSettingsProfile root) =>
      root.cacheEnabled;

  static WebViewSettingsProfile _setCacheEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(cacheEnabled: value);

  static bool? _getTransparentBackground(WebViewSettingsProfile root) =>
      root.transparentBackground;

  static WebViewSettingsProfile _setTransparentBackground(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(transparentBackground: value);

  static bool? _getDisableVerticalScroll(WebViewSettingsProfile root) =>
      root.disableVerticalScroll;

  static WebViewSettingsProfile _setDisableVerticalScroll(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableVerticalScroll: value);

  static bool? _getDisableHorizontalScroll(WebViewSettingsProfile root) =>
      root.disableHorizontalScroll;

  static WebViewSettingsProfile _setDisableHorizontalScroll(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableHorizontalScroll: value);

  static bool? _getDisableContextMenu(WebViewSettingsProfile root) =>
      root.disableContextMenu;

  static WebViewSettingsProfile _setDisableContextMenu(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableContextMenu: value);

  static bool? _getStylusHandwritingEnabled(WebViewSettingsProfile root) =>
      root.stylusHandwritingEnabled;

  static WebViewSettingsProfile _setStylusHandwritingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(stylusHandwritingEnabled: value);

  static bool? _getSupportZoom(WebViewSettingsProfile root) => root.supportZoom;

  static WebViewSettingsProfile _setSupportZoom(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(supportZoom: value);

  static bool? _getAllowFileAccessFromFileURLs(WebViewSettingsProfile root) =>
      root.allowFileAccessFromFileURLs;

  static WebViewSettingsProfile _setAllowFileAccessFromFileURLs(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowFileAccessFromFileURLs: value);

  static bool? _getAllowUniversalAccessFromFileURLs(
    WebViewSettingsProfile root,
  ) => root.allowUniversalAccessFromFileURLs;

  static WebViewSettingsProfile _setAllowUniversalAccessFromFileURLs(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowUniversalAccessFromFileURLs: value);

  static bool? _getBuiltInZoomControls(WebViewSettingsProfile root) =>
      root.builtInZoomControls;

  static WebViewSettingsProfile _setBuiltInZoomControls(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(builtInZoomControls: value);

  static bool? _getDisplayZoomControls(WebViewSettingsProfile root) =>
      root.displayZoomControls;

  static WebViewSettingsProfile _setDisplayZoomControls(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(displayZoomControls: value);

  static bool? _getDatabaseEnabled(WebViewSettingsProfile root) =>
      root.databaseEnabled;

  static WebViewSettingsProfile _setDatabaseEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(databaseEnabled: value);

  static bool? _getDomStorageEnabled(WebViewSettingsProfile root) =>
      root.domStorageEnabled;

  static WebViewSettingsProfile _setDomStorageEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(domStorageEnabled: value);

  static bool? _getUseWideViewPort(WebViewSettingsProfile root) =>
      root.useWideViewPort;

  static WebViewSettingsProfile _setUseWideViewPort(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useWideViewPort: value);

  static bool? _getSafeBrowsingEnabled(WebViewSettingsProfile root) =>
      root.safeBrowsingEnabled;

  static WebViewSettingsProfile _setSafeBrowsingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(safeBrowsingEnabled: value);

  static String? _getMixedContentMode(WebViewSettingsProfile root) =>
      root.mixedContentMode;

  static WebViewSettingsProfile _setMixedContentMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(mixedContentMode: value);

  static bool? _getAllowContentAccess(WebViewSettingsProfile root) =>
      root.allowContentAccess;

  static WebViewSettingsProfile _setAllowContentAccess(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowContentAccess: value);

  static bool? _getAllowFileAccess(WebViewSettingsProfile root) =>
      root.allowFileAccess;

  static WebViewSettingsProfile _setAllowFileAccess(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowFileAccess: value);

  static bool? _getBlockNetworkImage(WebViewSettingsProfile root) =>
      root.blockNetworkImage;

  static WebViewSettingsProfile _setBlockNetworkImage(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(blockNetworkImage: value);

  static bool? _getBlockNetworkLoads(WebViewSettingsProfile root) =>
      root.blockNetworkLoads;

  static WebViewSettingsProfile _setBlockNetworkLoads(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(blockNetworkLoads: value);

  static String? _getCacheMode(WebViewSettingsProfile root) => root.cacheMode;

  static WebViewSettingsProfile _setCacheMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(cacheMode: value);

  static String? _getCursiveFontFamily(WebViewSettingsProfile root) =>
      root.cursiveFontFamily;

  static WebViewSettingsProfile _setCursiveFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(cursiveFontFamily: value);

  static int? _getDefaultFixedFontSize(WebViewSettingsProfile root) =>
      root.defaultFixedFontSize;

  static WebViewSettingsProfile _setDefaultFixedFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(defaultFixedFontSize: value);

  static int? _getDefaultFontSize(WebViewSettingsProfile root) =>
      root.defaultFontSize;

  static WebViewSettingsProfile _setDefaultFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(defaultFontSize: value);

  static String? _getDefaultTextEncodingName(WebViewSettingsProfile root) =>
      root.defaultTextEncodingName;

  static WebViewSettingsProfile _setDefaultTextEncodingName(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(defaultTextEncodingName: value);

  static String? _getDisabledActionModeMenuItems(WebViewSettingsProfile root) =>
      root.disabledActionModeMenuItems;

  static WebViewSettingsProfile _setDisabledActionModeMenuItems(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(disabledActionModeMenuItems: value);

  static String? _getFantasyFontFamily(WebViewSettingsProfile root) =>
      root.fantasyFontFamily;

  static WebViewSettingsProfile _setFantasyFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(fantasyFontFamily: value);

  static String? _getFixedFontFamily(WebViewSettingsProfile root) =>
      root.fixedFontFamily;

  static WebViewSettingsProfile _setFixedFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(fixedFontFamily: value);

  static String? _getForceDark(WebViewSettingsProfile root) => root.forceDark;

  static WebViewSettingsProfile _setForceDark(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(forceDark: value);

  static String? _getForceDarkStrategy(WebViewSettingsProfile root) =>
      root.forceDarkStrategy;

  static WebViewSettingsProfile _setForceDarkStrategy(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(forceDarkStrategy: value);

  static bool? _getGeolocationEnabled(WebViewSettingsProfile root) =>
      root.geolocationEnabled;

  static WebViewSettingsProfile _setGeolocationEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(geolocationEnabled: value);

  static String? _getLayoutAlgorithm(WebViewSettingsProfile root) =>
      root.layoutAlgorithm;

  static WebViewSettingsProfile _setLayoutAlgorithm(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(layoutAlgorithm: value);

  static bool? _getLoadWithOverviewMode(WebViewSettingsProfile root) =>
      root.loadWithOverviewMode;

  static WebViewSettingsProfile _setLoadWithOverviewMode(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(loadWithOverviewMode: value);

  static bool? _getLoadsImagesAutomatically(WebViewSettingsProfile root) =>
      root.loadsImagesAutomatically;

  static WebViewSettingsProfile _setLoadsImagesAutomatically(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(loadsImagesAutomatically: value);

  static int? _getMinimumLogicalFontSize(WebViewSettingsProfile root) =>
      root.minimumLogicalFontSize;

  static WebViewSettingsProfile _setMinimumLogicalFontSize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(minimumLogicalFontSize: value);

  static bool? _getNeedInitialFocus(WebViewSettingsProfile root) =>
      root.needInitialFocus;

  static WebViewSettingsProfile _setNeedInitialFocus(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(needInitialFocus: value);

  static bool? _getOffscreenPreRaster(WebViewSettingsProfile root) =>
      root.offscreenPreRaster;

  static WebViewSettingsProfile _setOffscreenPreRaster(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(offscreenPreRaster: value);

  static String? _getSansSerifFontFamily(WebViewSettingsProfile root) =>
      root.sansSerifFontFamily;

  static WebViewSettingsProfile _setSansSerifFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(sansSerifFontFamily: value);

  static String? _getSerifFontFamily(WebViewSettingsProfile root) =>
      root.serifFontFamily;

  static WebViewSettingsProfile _setSerifFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(serifFontFamily: value);

  static String? _getStandardFontFamily(WebViewSettingsProfile root) =>
      root.standardFontFamily;

  static WebViewSettingsProfile _setStandardFontFamily(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(standardFontFamily: value);

  static bool? _getSaveFormData(WebViewSettingsProfile root) =>
      root.saveFormData;

  static WebViewSettingsProfile _setSaveFormData(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(saveFormData: value);

  static bool? _getThirdPartyCookiesEnabled(WebViewSettingsProfile root) =>
      root.thirdPartyCookiesEnabled;

  static WebViewSettingsProfile _setThirdPartyCookiesEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(thirdPartyCookiesEnabled: value);

  static bool? _getHardwareAcceleration(WebViewSettingsProfile root) =>
      root.hardwareAcceleration;

  static WebViewSettingsProfile _setHardwareAcceleration(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(hardwareAcceleration: value);

  static int? _getInitialScale(WebViewSettingsProfile root) =>
      root.initialScale;

  static WebViewSettingsProfile _setInitialScale(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(initialScale: value);

  static bool? _getSupportMultipleWindows(WebViewSettingsProfile root) =>
      root.supportMultipleWindows;

  static WebViewSettingsProfile _setSupportMultipleWindows(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(supportMultipleWindows: value);

  static String? _getRegexToCancelSubFramesLoading(
    WebViewSettingsProfile root,
  ) => root.regexToCancelSubFramesLoading;

  static WebViewSettingsProfile _setRegexToCancelSubFramesLoading(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(regexToCancelSubFramesLoading: value);

  static String? _getRegexToCancelOverrideUrlLoading(
    WebViewSettingsProfile root,
  ) => root.regexToCancelOverrideUrlLoading;

  static WebViewSettingsProfile _setRegexToCancelOverrideUrlLoading(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(regexToCancelOverrideUrlLoading: value);

  static bool? _getUseHybridComposition(WebViewSettingsProfile root) =>
      root.useHybridComposition;

  static WebViewSettingsProfile _setUseHybridComposition(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useHybridComposition: value);

  static bool? _getUseShouldInterceptRequest(WebViewSettingsProfile root) =>
      root.useShouldInterceptRequest;

  static WebViewSettingsProfile _setUseShouldInterceptRequest(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useShouldInterceptRequest: value);

  static bool? _getUseOnRenderProcessGone(WebViewSettingsProfile root) =>
      root.useOnRenderProcessGone;

  static WebViewSettingsProfile _setUseOnRenderProcessGone(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnRenderProcessGone: value);

  static String? _getOverScrollMode(WebViewSettingsProfile root) =>
      root.overScrollMode;

  static WebViewSettingsProfile _setOverScrollMode(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(overScrollMode: value);

  static bool? _getNetworkAvailable(WebViewSettingsProfile root) =>
      root.networkAvailable;

  static WebViewSettingsProfile _setNetworkAvailable(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(networkAvailable: value);

  static String? _getScrollBarStyle(WebViewSettingsProfile root) =>
      root.scrollBarStyle;

  static WebViewSettingsProfile _setScrollBarStyle(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(scrollBarStyle: value);

  static String? _getVerticalScrollbarPosition(WebViewSettingsProfile root) =>
      root.verticalScrollbarPosition;

  static WebViewSettingsProfile _setVerticalScrollbarPosition(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(verticalScrollbarPosition: value);

  static int? _getScrollBarDefaultDelayBeforeFade(
    WebViewSettingsProfile root,
  ) => root.scrollBarDefaultDelayBeforeFade;

  static WebViewSettingsProfile _setScrollBarDefaultDelayBeforeFade(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(scrollBarDefaultDelayBeforeFade: value);

  static bool? _getScrollbarFadingEnabled(WebViewSettingsProfile root) =>
      root.scrollbarFadingEnabled;

  static WebViewSettingsProfile _setScrollbarFadingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(scrollbarFadingEnabled: value);

  static int? _getScrollBarFadeDuration(WebViewSettingsProfile root) =>
      root.scrollBarFadeDuration;

  static WebViewSettingsProfile _setScrollBarFadeDuration(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(scrollBarFadeDuration: value);

  static String? _getRendererPriorityPolicy(WebViewSettingsProfile root) =>
      root.rendererPriorityPolicy;

  static WebViewSettingsProfile _setRendererPriorityPolicy(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(rendererPriorityPolicy: value);

  static bool? _getDisableDefaultErrorPage(WebViewSettingsProfile root) =>
      root.disableDefaultErrorPage;

  static WebViewSettingsProfile _setDisableDefaultErrorPage(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableDefaultErrorPage: value);

  static int? _getVerticalScrollbarThumbColor(WebViewSettingsProfile root) =>
      root.verticalScrollbarThumbColor;

  static WebViewSettingsProfile _setVerticalScrollbarThumbColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(verticalScrollbarThumbColor: value);

  static int? _getVerticalScrollbarTrackColor(WebViewSettingsProfile root) =>
      root.verticalScrollbarTrackColor;

  static WebViewSettingsProfile _setVerticalScrollbarTrackColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(verticalScrollbarTrackColor: value);

  static int? _getHorizontalScrollbarThumbColor(WebViewSettingsProfile root) =>
      root.horizontalScrollbarThumbColor;

  static WebViewSettingsProfile _setHorizontalScrollbarThumbColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(horizontalScrollbarThumbColor: value);

  static int? _getHorizontalScrollbarTrackColor(WebViewSettingsProfile root) =>
      root.horizontalScrollbarTrackColor;

  static WebViewSettingsProfile _setHorizontalScrollbarTrackColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(horizontalScrollbarTrackColor: value);

  static bool? _getAlgorithmicDarkeningAllowed(WebViewSettingsProfile root) =>
      root.algorithmicDarkeningAllowed;

  static WebViewSettingsProfile _setAlgorithmicDarkeningAllowed(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(algorithmicDarkeningAllowed: value);

  static bool? _getPaymentRequestEnabled(WebViewSettingsProfile root) =>
      root.paymentRequestEnabled;

  static WebViewSettingsProfile _setPaymentRequestEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(paymentRequestEnabled: value);

  static String? _getWebAuthenticationSupport(WebViewSettingsProfile root) =>
      root.webAuthenticationSupport;

  static WebViewSettingsProfile _setWebAuthenticationSupport(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(webAuthenticationSupport: value);

  static bool? _getEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettingsProfile root,
  ) => root.enterpriseAuthenticationAppLinkPolicyEnabled;

  static WebViewSettingsProfile
  _setEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(enterpriseAuthenticationAppLinkPolicyEnabled: value);

  static String? _getDefaultVideoPoster(WebViewSettingsProfile root) =>
      root.defaultVideoPoster;

  static WebViewSettingsProfile _setDefaultVideoPoster(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(defaultVideoPoster: value);

  static List<String>? _getRequestedWithHeaderOriginAllowList(
    WebViewSettingsProfile root,
  ) => root.requestedWithHeaderOriginAllowList;

  static WebViewSettingsProfile _setRequestedWithHeaderOriginAllowList(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(requestedWithHeaderOriginAllowList: value);

  static bool? _getDisallowOverScroll(WebViewSettingsProfile root) =>
      root.disallowOverScroll;

  static WebViewSettingsProfile _setDisallowOverScroll(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disallowOverScroll: value);

  static bool? _getEnableViewportScale(WebViewSettingsProfile root) =>
      root.enableViewportScale;

  static WebViewSettingsProfile _setEnableViewportScale(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(enableViewportScale: value);

  static bool? _getSuppressesIncrementalRendering(
    WebViewSettingsProfile root,
  ) => root.suppressesIncrementalRendering;

  static WebViewSettingsProfile _setSuppressesIncrementalRendering(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(suppressesIncrementalRendering: value);

  static bool? _getAllowsAirPlayForMediaPlayback(WebViewSettingsProfile root) =>
      root.allowsAirPlayForMediaPlayback;

  static WebViewSettingsProfile _setAllowsAirPlayForMediaPlayback(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsAirPlayForMediaPlayback: value);

  static bool? _getAllowsBackForwardNavigationGestures(
    WebViewSettingsProfile root,
  ) => root.allowsBackForwardNavigationGestures;

  static WebViewSettingsProfile _setAllowsBackForwardNavigationGestures(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsBackForwardNavigationGestures: value);

  static bool? _getAllowsLinkPreview(WebViewSettingsProfile root) =>
      root.allowsLinkPreview;

  static WebViewSettingsProfile _setAllowsLinkPreview(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsLinkPreview: value);

  static bool? _getIgnoresViewportScaleLimits(WebViewSettingsProfile root) =>
      root.ignoresViewportScaleLimits;

  static WebViewSettingsProfile _setIgnoresViewportScaleLimits(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(ignoresViewportScaleLimits: value);

  static bool? _getAllowsInlineMediaPlayback(WebViewSettingsProfile root) =>
      root.allowsInlineMediaPlayback;

  static WebViewSettingsProfile _setAllowsInlineMediaPlayback(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsInlineMediaPlayback: value);

  static bool? _getAllowsPictureInPictureMediaPlayback(
    WebViewSettingsProfile root,
  ) => root.allowsPictureInPictureMediaPlayback;

  static WebViewSettingsProfile _setAllowsPictureInPictureMediaPlayback(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowsPictureInPictureMediaPlayback: value);

  static bool? _getIsFraudulentWebsiteWarningEnabled(
    WebViewSettingsProfile root,
  ) => root.isFraudulentWebsiteWarningEnabled;

  static WebViewSettingsProfile _setIsFraudulentWebsiteWarningEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isFraudulentWebsiteWarningEnabled: value);

  static String? _getSelectionGranularity(WebViewSettingsProfile root) =>
      root.selectionGranularity;

  static WebViewSettingsProfile _setSelectionGranularity(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(selectionGranularity: value);

  static List<String>? _getDataDetectorTypes(WebViewSettingsProfile root) =>
      root.dataDetectorTypes;

  static WebViewSettingsProfile _setDataDetectorTypes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(dataDetectorTypes: value);

  static bool? _getSharedCookiesEnabled(WebViewSettingsProfile root) =>
      root.sharedCookiesEnabled;

  static WebViewSettingsProfile _setSharedCookiesEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(sharedCookiesEnabled: value);

  static bool? _getAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettingsProfile root,
  ) => root.automaticallyAdjustsScrollIndicatorInsets;

  static WebViewSettingsProfile _setAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(automaticallyAdjustsScrollIndicatorInsets: value);

  static bool? _getAccessibilityIgnoresInvertColors(
    WebViewSettingsProfile root,
  ) => root.accessibilityIgnoresInvertColors;

  static WebViewSettingsProfile _setAccessibilityIgnoresInvertColors(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(accessibilityIgnoresInvertColors: value);

  static String? _getDecelerationRate(WebViewSettingsProfile root) =>
      root.decelerationRate;

  static WebViewSettingsProfile _setDecelerationRate(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(decelerationRate: value);

  static bool? _getAlwaysBounceVertical(WebViewSettingsProfile root) =>
      root.alwaysBounceVertical;

  static WebViewSettingsProfile _setAlwaysBounceVertical(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(alwaysBounceVertical: value);

  static bool? _getAlwaysBounceHorizontal(WebViewSettingsProfile root) =>
      root.alwaysBounceHorizontal;

  static WebViewSettingsProfile _setAlwaysBounceHorizontal(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(alwaysBounceHorizontal: value);

  static bool? _getBouncesHorizontally(WebViewSettingsProfile root) =>
      root.bouncesHorizontally;

  static WebViewSettingsProfile _setBouncesHorizontally(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(bouncesHorizontally: value);

  static bool? _getBouncesVertically(WebViewSettingsProfile root) =>
      root.bouncesVertically;

  static WebViewSettingsProfile _setBouncesVertically(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(bouncesVertically: value);

  static bool? _getScrollsToTop(WebViewSettingsProfile root) =>
      root.scrollsToTop;

  static WebViewSettingsProfile _setScrollsToTop(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(scrollsToTop: value);

  static bool? _getIsPagingEnabled(WebViewSettingsProfile root) =>
      root.isPagingEnabled;

  static WebViewSettingsProfile _setIsPagingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isPagingEnabled: value);

  static double? _getMaximumZoomScale(WebViewSettingsProfile root) =>
      root.maximumZoomScale;

  static WebViewSettingsProfile _setMaximumZoomScale(
    WebViewSettingsProfile root,
    double? value,
  ) => root.copyWith(maximumZoomScale: value);

  static double? _getMinimumZoomScale(WebViewSettingsProfile root) =>
      root.minimumZoomScale;

  static WebViewSettingsProfile _setMinimumZoomScale(
    WebViewSettingsProfile root,
    double? value,
  ) => root.copyWith(minimumZoomScale: value);

  static String? _getContentInsetAdjustmentBehavior(
    WebViewSettingsProfile root,
  ) => root.contentInsetAdjustmentBehavior;

  static WebViewSettingsProfile _setContentInsetAdjustmentBehavior(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(contentInsetAdjustmentBehavior: value);

  static bool? _getIsDirectionalLockEnabled(WebViewSettingsProfile root) =>
      root.isDirectionalLockEnabled;

  static WebViewSettingsProfile _setIsDirectionalLockEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isDirectionalLockEnabled: value);

  static String? _getMediaType(WebViewSettingsProfile root) => root.mediaType;

  static WebViewSettingsProfile _setMediaType(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(mediaType: value);

  static double? _getPageZoom(WebViewSettingsProfile root) => root.pageZoom;

  static WebViewSettingsProfile _setPageZoom(
    WebViewSettingsProfile root,
    double? value,
  ) => root.copyWith(pageZoom: value);

  static bool? _getLimitsNavigationsToAppBoundDomains(
    WebViewSettingsProfile root,
  ) => root.limitsNavigationsToAppBoundDomains;

  static WebViewSettingsProfile _setLimitsNavigationsToAppBoundDomains(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(limitsNavigationsToAppBoundDomains: value);

  static bool? _getUseOnNavigationResponse(WebViewSettingsProfile root) =>
      root.useOnNavigationResponse;

  static WebViewSettingsProfile _setUseOnNavigationResponse(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useOnNavigationResponse: value);

  static bool? _getApplePayAPIEnabled(WebViewSettingsProfile root) =>
      root.applePayAPIEnabled;

  static WebViewSettingsProfile _setApplePayAPIEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(applePayAPIEnabled: value);

  static String? _getAllowingReadAccessTo(WebViewSettingsProfile root) =>
      root.allowingReadAccessTo;

  static WebViewSettingsProfile _setAllowingReadAccessTo(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(allowingReadAccessTo: value);

  static bool? _getDisableLongPressContextMenuOnLinks(
    WebViewSettingsProfile root,
  ) => root.disableLongPressContextMenuOnLinks;

  static WebViewSettingsProfile _setDisableLongPressContextMenuOnLinks(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableLongPressContextMenuOnLinks: value);

  static bool? _getDisableInputAccessoryView(WebViewSettingsProfile root) =>
      root.disableInputAccessoryView;

  static WebViewSettingsProfile _setDisableInputAccessoryView(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(disableInputAccessoryView: value);

  static int? _getUnderPageBackgroundColor(WebViewSettingsProfile root) =>
      root.underPageBackgroundColor;

  static WebViewSettingsProfile _setUnderPageBackgroundColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(underPageBackgroundColor: value);

  static bool? _getIsTextInteractionEnabled(WebViewSettingsProfile root) =>
      root.isTextInteractionEnabled;

  static WebViewSettingsProfile _setIsTextInteractionEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isTextInteractionEnabled: value);

  static bool? _getIsSiteSpecificQuirksModeEnabled(
    WebViewSettingsProfile root,
  ) => root.isSiteSpecificQuirksModeEnabled;

  static WebViewSettingsProfile _setIsSiteSpecificQuirksModeEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isSiteSpecificQuirksModeEnabled: value);

  static bool? _getUpgradeKnownHostsToHTTPS(WebViewSettingsProfile root) =>
      root.upgradeKnownHostsToHTTPS;

  static WebViewSettingsProfile _setUpgradeKnownHostsToHTTPS(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(upgradeKnownHostsToHTTPS: value);

  static bool? _getIsElementFullscreenEnabled(WebViewSettingsProfile root) =>
      root.isElementFullscreenEnabled;

  static WebViewSettingsProfile _setIsElementFullscreenEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isElementFullscreenEnabled: value);

  static bool? _getIsFindInteractionEnabled(WebViewSettingsProfile root) =>
      root.isFindInteractionEnabled;

  static WebViewSettingsProfile _setIsFindInteractionEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isFindInteractionEnabled: value);

  static List<double>? _getMinimumViewportInset(WebViewSettingsProfile root) =>
      root.minimumViewportInset;

  static WebViewSettingsProfile _setMinimumViewportInset(
    WebViewSettingsProfile root,
    List<double>? value,
  ) => root.copyWith(minimumViewportInset: value);

  static List<double>? _getMaximumViewportInset(WebViewSettingsProfile root) =>
      root.maximumViewportInset;

  static WebViewSettingsProfile _setMaximumViewportInset(
    WebViewSettingsProfile root,
    List<double>? value,
  ) => root.copyWith(maximumViewportInset: value);

  static bool? _getIsInspectable(WebViewSettingsProfile root) =>
      root.isInspectable;

  static WebViewSettingsProfile _setIsInspectable(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(isInspectable: value);

  static bool? _getShouldPrintBackgrounds(WebViewSettingsProfile root) =>
      root.shouldPrintBackgrounds;

  static WebViewSettingsProfile _setShouldPrintBackgrounds(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(shouldPrintBackgrounds: value);

  static bool? _getAllowBackgroundAudioPlaying(WebViewSettingsProfile root) =>
      root.allowBackgroundAudioPlaying;

  static WebViewSettingsProfile _setAllowBackgroundAudioPlaying(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(allowBackgroundAudioPlaying: value);

  static String? _getWebViewAssetLoader(WebViewSettingsProfile root) =>
      root.webViewAssetLoader;

  static WebViewSettingsProfile _setWebViewAssetLoader(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(webViewAssetLoader: value);

  static String? _getIframeAllow(WebViewSettingsProfile root) =>
      root.iframeAllow;

  static WebViewSettingsProfile _setIframeAllow(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeAllow: value);

  static bool? _getIframeAllowFullscreen(WebViewSettingsProfile root) =>
      root.iframeAllowFullscreen;

  static WebViewSettingsProfile _setIframeAllowFullscreen(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(iframeAllowFullscreen: value);

  static List<String>? _getIframeSandbox(WebViewSettingsProfile root) =>
      root.iframeSandbox;

  static WebViewSettingsProfile _setIframeSandbox(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(iframeSandbox: value);

  static String? _getIframeReferrerPolicy(WebViewSettingsProfile root) =>
      root.iframeReferrerPolicy;

  static WebViewSettingsProfile _setIframeReferrerPolicy(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeReferrerPolicy: value);

  static String? _getIframeName(WebViewSettingsProfile root) => root.iframeName;

  static WebViewSettingsProfile _setIframeName(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeName: value);

  static String? _getIframeCsp(WebViewSettingsProfile root) => root.iframeCsp;

  static WebViewSettingsProfile _setIframeCsp(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(iframeCsp: value);

  static bool? _getDismissDialogues(WebViewSettingsProfile root) =>
      root.dismissDialogues;

  static WebViewSettingsProfile _setDismissDialogues(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(dismissDialogues: value);

  static bool? _getConsoleLogEnabled(WebViewSettingsProfile root) =>
      root.consoleLogEnabled;

  static WebViewSettingsProfile _setConsoleLogEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(consoleLogEnabled: value);

  static bool? _getPasskeyBridgeEnabled(WebViewSettingsProfile root) =>
      root.passkeyBridgeEnabled;

  static WebViewSettingsProfile _setPasskeyBridgeEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(passkeyBridgeEnabled: value);

  static List<String>? _getInsetsForWebContentToIgnore(
    WebViewSettingsProfile root,
  ) => root.insetsForWebContentToIgnore;

  static WebViewSettingsProfile _setInsetsForWebContentToIgnore(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(insetsForWebContentToIgnore: value);

  static bool? _getUseNetworkCapture(WebViewSettingsProfile root) =>
      root.useNetworkCapture;

  static WebViewSettingsProfile _setUseNetworkCapture(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(useNetworkCapture: value);

  static int? _getNetworkCaptureMaxBodySize(WebViewSettingsProfile root) =>
      root.networkCaptureMaxBodySize;

  static WebViewSettingsProfile _setNetworkCaptureMaxBodySize(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(networkCaptureMaxBodySize: value);

  static bool? _getNetworkCaptureBodies(WebViewSettingsProfile root) =>
      root.networkCaptureBodies;

  static WebViewSettingsProfile _setNetworkCaptureBodies(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(networkCaptureBodies: value);

  static bool? _getNetworkCaptureBinaryBodies(WebViewSettingsProfile root) =>
      root.networkCaptureBinaryBodies;

  static WebViewSettingsProfile _setNetworkCaptureBinaryBodies(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(networkCaptureBinaryBodies: value);

  static List<String>? _getNetworkCaptureUrlPatterns(
    WebViewSettingsProfile root,
  ) => root.networkCaptureUrlPatterns;

  static WebViewSettingsProfile _setNetworkCaptureUrlPatterns(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(networkCaptureUrlPatterns: value);

  static String? _getNetworkCaptureUrlPatternType(
    WebViewSettingsProfile root,
  ) => root.networkCaptureUrlPatternType;

  static WebViewSettingsProfile _setNetworkCaptureUrlPatternType(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(networkCaptureUrlPatternType: value);

  static List<String>? _getNetworkCaptureResourceTypes(
    WebViewSettingsProfile root,
  ) => root.networkCaptureResourceTypes;

  static WebViewSettingsProfile _setNetworkCaptureResourceTypes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(networkCaptureResourceTypes: value);

  static List<String>? _getNetworkCaptureMimeTypes(
    WebViewSettingsProfile root,
  ) => root.networkCaptureMimeTypes;

  static WebViewSettingsProfile _setNetworkCaptureMimeTypes(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(networkCaptureMimeTypes: value);

  static String? _getNetworkCapture(WebViewSettingsProfile root) =>
      root.networkCapture;

  static WebViewSettingsProfile _setNetworkCapture(
    WebViewSettingsProfile root,
    String? value,
  ) => root.copyWith(networkCapture: value);

  static int? _getBackgroundColor(WebViewSettingsProfile root) =>
      root.backgroundColor;

  static WebViewSettingsProfile _setBackgroundColor(
    WebViewSettingsProfile root,
    int? value,
  ) => root.copyWith(backgroundColor: value);

  static bool? _getDebuggingEnabled(WebViewSettingsProfile root) =>
      root.debuggingEnabled;

  static WebViewSettingsProfile _setDebuggingEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(debuggingEnabled: value);

  static bool? _getBridgeEnabled(WebViewSettingsProfile root) =>
      root.bridgeEnabled;

  static WebViewSettingsProfile _setBridgeEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(bridgeEnabled: value);

  static List<String>? _getBridgeAllowedOrigins(WebViewSettingsProfile root) =>
      root.bridgeAllowedOrigins;

  static WebViewSettingsProfile _setBridgeAllowedOrigins(
    WebViewSettingsProfile root,
    List<String>? value,
  ) => root.copyWith(bridgeAllowedOrigins: value);

  static bool? _getCaptureEnabled(WebViewSettingsProfile root) =>
      root.captureEnabled;

  static WebViewSettingsProfile _setCaptureEnabled(
    WebViewSettingsProfile root,
    bool? value,
  ) => root.copyWith(captureEnabled: value);
}
