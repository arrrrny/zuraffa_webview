// dart format width=80
part of 'web_view_settings.dart';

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
    this.useShouldOverrideUrlLoading,
    this.useOnLoadResource,
    this.useOnDownloadStart,
    this.applicationNameForUserAgent,
    this.javaScriptCanOpenWindowsAutomatically,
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
    this.allowFileAccessFromFileURLs,
    this.allowUniversalAccessFromFileURLs,
    this.builtInZoomControls,
    this.displayZoomControls,
    this.databaseEnabled,
    this.useWideViewPort,
    this.safeBrowsingEnabled,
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
    this.minimumViewportInset,
    this.maximumViewportInset,
    this.isInspectable,
    this.shouldPrintBackgrounds,
    this.allowBackgroundAudioPlaying,
    this.webViewAssetLoader,
    this.iframeAllow,
    this.iframeAllowFullscreen,
    this.iframeSandbox,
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
  }) : bridgeAllowedOrigins = List<String>.unmodifiable(bridgeAllowedOrigins),
       resourceCustomSchemes = resourceCustomSchemes == null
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
           : List<String>.unmodifiable(networkCaptureMimeTypes);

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

  final bool? useShouldOverrideUrlLoading;

  final bool? useOnLoadResource;

  final bool? useOnDownloadStart;

  final String? applicationNameForUserAgent;

  final bool? javaScriptCanOpenWindowsAutomatically;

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

  final bool? allowFileAccessFromFileURLs;

  final bool? allowUniversalAccessFromFileURLs;

  final bool? builtInZoomControls;

  final bool? displayZoomControls;

  final bool? databaseEnabled;

  final bool? useWideViewPort;

  final bool? safeBrowsingEnabled;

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

  final String? minimumViewportInset;

  final String? maximumViewportInset;

  final bool? isInspectable;

  final bool? shouldPrintBackgrounds;

  final bool? allowBackgroundAudioPlaying;

  final String? webViewAssetLoader;

  final String? iframeAllow;

  final bool? iframeAllowFullscreen;

  final String? iframeSandbox;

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

  static const WebViewSettingsLenses lenses = WebViewSettingsLenses();

  static const ZorphyValueDescriptor<WebViewSettings> descriptor =
      _WebViewSettingsDescriptor._();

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

  static const String useShouldOverrideUrlLoadingPointer =
      '/useShouldOverrideUrlLoading';

  static const String useOnLoadResourcePointer = '/useOnLoadResource';

  static const String useOnDownloadStartPointer = '/useOnDownloadStart';

  static const String applicationNameForUserAgentPointer =
      '/applicationNameForUserAgent';

  static const String javaScriptCanOpenWindowsAutomaticallyPointer =
      '/javaScriptCanOpenWindowsAutomatically';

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

  static const String allowFileAccessFromFileURLsPointer =
      '/allowFileAccessFromFileURLs';

  static const String allowUniversalAccessFromFileURLsPointer =
      '/allowUniversalAccessFromFileURLs';

  static const String builtInZoomControlsPointer = '/builtInZoomControls';

  static const String displayZoomControlsPointer = '/displayZoomControls';

  static const String databaseEnabledPointer = '/databaseEnabled';

  static const String useWideViewPortPointer = '/useWideViewPort';

  static const String safeBrowsingEnabledPointer = '/safeBrowsingEnabled';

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
        this.captureEnabled == other.captureEnabled &&
        this.useShouldOverrideUrlLoading == other.useShouldOverrideUrlLoading &&
        this.useOnLoadResource == other.useOnLoadResource &&
        this.useOnDownloadStart == other.useOnDownloadStart &&
        this.applicationNameForUserAgent == other.applicationNameForUserAgent &&
        this.javaScriptCanOpenWindowsAutomatically ==
            other.javaScriptCanOpenWindowsAutomatically &&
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
        this.allowFileAccessFromFileURLs == other.allowFileAccessFromFileURLs &&
        this.allowUniversalAccessFromFileURLs ==
            other.allowUniversalAccessFromFileURLs &&
        this.builtInZoomControls == other.builtInZoomControls &&
        this.displayZoomControls == other.displayZoomControls &&
        this.databaseEnabled == other.databaseEnabled &&
        this.useWideViewPort == other.useWideViewPort &&
        this.safeBrowsingEnabled == other.safeBrowsingEnabled &&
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
        this.minimumViewportInset == other.minimumViewportInset &&
        this.maximumViewportInset == other.maximumViewportInset &&
        this.isInspectable == other.isInspectable &&
        this.shouldPrintBackgrounds == other.shouldPrintBackgrounds &&
        this.allowBackgroundAudioPlaying == other.allowBackgroundAudioPlaying &&
        this.webViewAssetLoader == other.webViewAssetLoader &&
        this.iframeAllow == other.iframeAllow &&
        this.iframeAllowFullscreen == other.iframeAllowFullscreen &&
        this.iframeSandbox == other.iframeSandbox &&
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
        this.networkCapture == other.networkCapture;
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
    useShouldOverrideUrlLoading,
    useOnLoadResource,
    useOnDownloadStart,
    applicationNameForUserAgent,
    javaScriptCanOpenWindowsAutomatically,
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
    allowFileAccessFromFileURLs,
    allowUniversalAccessFromFileURLs,
    builtInZoomControls,
    displayZoomControls,
    databaseEnabled,
    useWideViewPort,
    safeBrowsingEnabled,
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
    minimumViewportInset,
    maximumViewportInset,
    isInspectable,
    shouldPrintBackgrounds,
    allowBackgroundAudioPlaying,
    webViewAssetLoader,
    iframeAllow,
    iframeAllowFullscreen,
    iframeSandbox,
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
  ]);

  @override
  String toString() =>
      'WebViewSettings(javaScriptEnabled: ${javaScriptEnabled}, domStorageEnabled: ${domStorageEnabled}, userAgent: ${userAgent}, mediaPlaybackRequiresUserGesture: ${mediaPlaybackRequiresUserGesture}, mixedContentMode: ${mixedContentMode}, supportZoom: ${supportZoom}, backgroundColor: ${backgroundColor}, debuggingEnabled: ${debuggingEnabled}, bridgeEnabled: ${bridgeEnabled}, bridgeAllowedOrigins: ${bridgeAllowedOrigins}, captureEnabled: ${captureEnabled}, useShouldOverrideUrlLoading: ${useShouldOverrideUrlLoading}, useOnLoadResource: ${useOnLoadResource}, useOnDownloadStart: ${useOnDownloadStart}, applicationNameForUserAgent: ${applicationNameForUserAgent}, javaScriptCanOpenWindowsAutomatically: ${javaScriptCanOpenWindowsAutomatically}, minimumFontSize: ${minimumFontSize}, verticalScrollBarEnabled: ${verticalScrollBarEnabled}, horizontalScrollBarEnabled: ${horizontalScrollBarEnabled}, resourceCustomSchemes: ${resourceCustomSchemes}, contentBlockers: ${contentBlockers}, preferredContentMode: ${preferredContentMode}, useShouldInterceptAjaxRequest: ${useShouldInterceptAjaxRequest}, interceptOnlyAsyncAjaxRequests: ${interceptOnlyAsyncAjaxRequests}, useShouldInterceptFetchRequest: ${useShouldInterceptFetchRequest}, incognito: ${incognito}, persistentStoreIdentifier: ${persistentStoreIdentifier}, cacheEnabled: ${cacheEnabled}, transparentBackground: ${transparentBackground}, disableVerticalScroll: ${disableVerticalScroll}, disableHorizontalScroll: ${disableHorizontalScroll}, disableContextMenu: ${disableContextMenu}, stylusHandwritingEnabled: ${stylusHandwritingEnabled}, allowFileAccessFromFileURLs: ${allowFileAccessFromFileURLs}, allowUniversalAccessFromFileURLs: ${allowUniversalAccessFromFileURLs}, builtInZoomControls: ${builtInZoomControls}, displayZoomControls: ${displayZoomControls}, databaseEnabled: ${databaseEnabled}, useWideViewPort: ${useWideViewPort}, safeBrowsingEnabled: ${safeBrowsingEnabled}, allowContentAccess: ${allowContentAccess}, allowFileAccess: ${allowFileAccess}, blockNetworkImage: ${blockNetworkImage}, blockNetworkLoads: ${blockNetworkLoads}, cacheMode: ${cacheMode}, cursiveFontFamily: ${cursiveFontFamily}, defaultFixedFontSize: ${defaultFixedFontSize}, defaultFontSize: ${defaultFontSize}, defaultTextEncodingName: ${defaultTextEncodingName}, disabledActionModeMenuItems: ${disabledActionModeMenuItems}, fantasyFontFamily: ${fantasyFontFamily}, fixedFontFamily: ${fixedFontFamily}, forceDark: ${forceDark}, forceDarkStrategy: ${forceDarkStrategy}, geolocationEnabled: ${geolocationEnabled}, layoutAlgorithm: ${layoutAlgorithm}, loadWithOverviewMode: ${loadWithOverviewMode}, loadsImagesAutomatically: ${loadsImagesAutomatically}, minimumLogicalFontSize: ${minimumLogicalFontSize}, needInitialFocus: ${needInitialFocus}, offscreenPreRaster: ${offscreenPreRaster}, sansSerifFontFamily: ${sansSerifFontFamily}, serifFontFamily: ${serifFontFamily}, standardFontFamily: ${standardFontFamily}, saveFormData: ${saveFormData}, thirdPartyCookiesEnabled: ${thirdPartyCookiesEnabled}, hardwareAcceleration: ${hardwareAcceleration}, initialScale: ${initialScale}, supportMultipleWindows: ${supportMultipleWindows}, regexToCancelSubFramesLoading: ${regexToCancelSubFramesLoading}, regexToCancelOverrideUrlLoading: ${regexToCancelOverrideUrlLoading}, useHybridComposition: ${useHybridComposition}, useShouldInterceptRequest: ${useShouldInterceptRequest}, useOnRenderProcessGone: ${useOnRenderProcessGone}, overScrollMode: ${overScrollMode}, networkAvailable: ${networkAvailable}, scrollBarStyle: ${scrollBarStyle}, verticalScrollbarPosition: ${verticalScrollbarPosition}, scrollBarDefaultDelayBeforeFade: ${scrollBarDefaultDelayBeforeFade}, scrollbarFadingEnabled: ${scrollbarFadingEnabled}, scrollBarFadeDuration: ${scrollBarFadeDuration}, rendererPriorityPolicy: ${rendererPriorityPolicy}, disableDefaultErrorPage: ${disableDefaultErrorPage}, verticalScrollbarThumbColor: ${verticalScrollbarThumbColor}, verticalScrollbarTrackColor: ${verticalScrollbarTrackColor}, horizontalScrollbarThumbColor: ${horizontalScrollbarThumbColor}, horizontalScrollbarTrackColor: ${horizontalScrollbarTrackColor}, algorithmicDarkeningAllowed: ${algorithmicDarkeningAllowed}, paymentRequestEnabled: ${paymentRequestEnabled}, webAuthenticationSupport: ${webAuthenticationSupport}, enterpriseAuthenticationAppLinkPolicyEnabled: ${enterpriseAuthenticationAppLinkPolicyEnabled}, defaultVideoPoster: ${defaultVideoPoster}, requestedWithHeaderOriginAllowList: ${requestedWithHeaderOriginAllowList}, disallowOverScroll: ${disallowOverScroll}, enableViewportScale: ${enableViewportScale}, suppressesIncrementalRendering: ${suppressesIncrementalRendering}, allowsAirPlayForMediaPlayback: ${allowsAirPlayForMediaPlayback}, allowsBackForwardNavigationGestures: ${allowsBackForwardNavigationGestures}, allowsLinkPreview: ${allowsLinkPreview}, ignoresViewportScaleLimits: ${ignoresViewportScaleLimits}, allowsInlineMediaPlayback: ${allowsInlineMediaPlayback}, allowsPictureInPictureMediaPlayback: ${allowsPictureInPictureMediaPlayback}, isFraudulentWebsiteWarningEnabled: ${isFraudulentWebsiteWarningEnabled}, selectionGranularity: ${selectionGranularity}, dataDetectorTypes: ${dataDetectorTypes}, sharedCookiesEnabled: ${sharedCookiesEnabled}, automaticallyAdjustsScrollIndicatorInsets: ${automaticallyAdjustsScrollIndicatorInsets}, accessibilityIgnoresInvertColors: ${accessibilityIgnoresInvertColors}, decelerationRate: ${decelerationRate}, alwaysBounceVertical: ${alwaysBounceVertical}, alwaysBounceHorizontal: ${alwaysBounceHorizontal}, bouncesHorizontally: ${bouncesHorizontally}, bouncesVertically: ${bouncesVertically}, scrollsToTop: ${scrollsToTop}, isPagingEnabled: ${isPagingEnabled}, maximumZoomScale: ${maximumZoomScale}, minimumZoomScale: ${minimumZoomScale}, contentInsetAdjustmentBehavior: ${contentInsetAdjustmentBehavior}, isDirectionalLockEnabled: ${isDirectionalLockEnabled}, mediaType: ${mediaType}, pageZoom: ${pageZoom}, limitsNavigationsToAppBoundDomains: ${limitsNavigationsToAppBoundDomains}, useOnNavigationResponse: ${useOnNavigationResponse}, applePayAPIEnabled: ${applePayAPIEnabled}, allowingReadAccessTo: ${allowingReadAccessTo}, disableLongPressContextMenuOnLinks: ${disableLongPressContextMenuOnLinks}, disableInputAccessoryView: ${disableInputAccessoryView}, underPageBackgroundColor: ${underPageBackgroundColor}, isTextInteractionEnabled: ${isTextInteractionEnabled}, isSiteSpecificQuirksModeEnabled: ${isSiteSpecificQuirksModeEnabled}, upgradeKnownHostsToHTTPS: ${upgradeKnownHostsToHTTPS}, isElementFullscreenEnabled: ${isElementFullscreenEnabled}, isFindInteractionEnabled: ${isFindInteractionEnabled}, minimumViewportInset: ${minimumViewportInset}, maximumViewportInset: ${maximumViewportInset}, isInspectable: ${isInspectable}, shouldPrintBackgrounds: ${shouldPrintBackgrounds}, allowBackgroundAudioPlaying: ${allowBackgroundAudioPlaying}, webViewAssetLoader: ${webViewAssetLoader}, iframeAllow: ${iframeAllow}, iframeAllowFullscreen: ${iframeAllowFullscreen}, iframeSandbox: ${iframeSandbox}, iframeReferrerPolicy: ${iframeReferrerPolicy}, iframeName: ${iframeName}, iframeCsp: ${iframeCsp}, dismissDialogues: ${dismissDialogues}, consoleLogEnabled: ${consoleLogEnabled}, passkeyBridgeEnabled: ${passkeyBridgeEnabled}, insetsForWebContentToIgnore: ${insetsForWebContentToIgnore}, useNetworkCapture: ${useNetworkCapture}, networkCaptureMaxBodySize: ${networkCaptureMaxBodySize}, networkCaptureBodies: ${networkCaptureBodies}, networkCaptureBinaryBodies: ${networkCaptureBinaryBodies}, networkCaptureUrlPatterns: ${networkCaptureUrlPatterns}, networkCaptureUrlPatternType: ${networkCaptureUrlPatternType}, networkCaptureResourceTypes: ${networkCaptureResourceTypes}, networkCaptureMimeTypes: ${networkCaptureMimeTypes}, networkCapture: ${networkCapture})';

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
          'useShouldOverrideUrlLoading',
          'useOnLoadResource',
          'useOnDownloadStart',
          'applicationNameForUserAgent',
          'javaScriptCanOpenWindowsAutomatically',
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
          'allowFileAccessFromFileURLs',
          'allowUniversalAccessFromFileURLs',
          'builtInZoomControls',
          'displayZoomControls',
          'databaseEnabled',
          'useWideViewPort',
          'safeBrowsingEnabled',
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
    String? _minimumViewportInset;
    if (raw_minimumViewportInset != null) {
      _minimumViewportInset = _boundaryAs<String>(
        raw_minimumViewportInset,
        minimumViewportInsetPointer,
        violations,
      );
    }
    final Object? raw_maximumViewportInset = rawMap['maximumViewportInset'];
    String? _maximumViewportInset;
    if (raw_maximumViewportInset != null) {
      _maximumViewportInset = _boundaryAs<String>(
        raw_maximumViewportInset,
        maximumViewportInsetPointer,
        violations,
      );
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
    String? _iframeSandbox;
    if (raw_iframeSandbox != null) {
      _iframeSandbox = _boundaryAs<String>(
        raw_iframeSandbox,
        iframeSandboxPointer,
        violations,
      );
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
        useShouldOverrideUrlLoading: _useShouldOverrideUrlLoading,
        useOnLoadResource: _useOnLoadResource,
        useOnDownloadStart: _useOnDownloadStart,
        applicationNameForUserAgent: _applicationNameForUserAgent,
        javaScriptCanOpenWindowsAutomatically:
            _javaScriptCanOpenWindowsAutomatically,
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
        allowFileAccessFromFileURLs: _allowFileAccessFromFileURLs,
        allowUniversalAccessFromFileURLs: _allowUniversalAccessFromFileURLs,
        builtInZoomControls: _builtInZoomControls,
        displayZoomControls: _displayZoomControls,
        databaseEnabled: _databaseEnabled,
        useWideViewPort: _useWideViewPort,
        safeBrowsingEnabled: _safeBrowsingEnabled,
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
    final _applicationNameForUserAgent = this.applicationNameForUserAgent;
    if (_applicationNameForUserAgent != null) {
      map['applicationNameForUserAgent'] = _applicationNameForUserAgent;
    }
    final _javaScriptCanOpenWindowsAutomatically =
        this.javaScriptCanOpenWindowsAutomatically;
    if (_javaScriptCanOpenWindowsAutomatically != null) {
      map['javaScriptCanOpenWindowsAutomatically'] =
          _javaScriptCanOpenWindowsAutomatically;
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
    final _useWideViewPort = this.useWideViewPort;
    if (_useWideViewPort != null) {
      map['useWideViewPort'] = _useWideViewPort;
    }
    final _safeBrowsingEnabled = this.safeBrowsingEnabled;
    if (_safeBrowsingEnabled != null) {
      map['safeBrowsingEnabled'] = _safeBrowsingEnabled;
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
          set: (root, value) => root.copyWith(mixedContentMode: value),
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
      useShouldOverrideUrlLoadingPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: useShouldOverrideUrlLoadingPointer,
          get: (root) => root.useShouldOverrideUrlLoading,
          set: (root, value) =>
              root.copyWith(useShouldOverrideUrlLoading: value as bool?),
        ),
      useOnLoadResourcePointer => ZorphyLens<WebViewSettings, Object?>(
        path: useOnLoadResourcePointer,
        get: (root) => root.useOnLoadResource,
        set: (root, value) => root.copyWith(useOnLoadResource: value as bool?),
      ),
      useOnDownloadStartPointer => ZorphyLens<WebViewSettings, Object?>(
        path: useOnDownloadStartPointer,
        get: (root) => root.useOnDownloadStart,
        set: (root, value) => root.copyWith(useOnDownloadStart: value as bool?),
      ),
      applicationNameForUserAgentPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: applicationNameForUserAgentPointer,
          get: (root) => root.applicationNameForUserAgent,
          set: (root, value) =>
              root.copyWith(applicationNameForUserAgent: value as String?),
        ),
      javaScriptCanOpenWindowsAutomaticallyPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: javaScriptCanOpenWindowsAutomaticallyPointer,
          get: (root) => root.javaScriptCanOpenWindowsAutomatically,
          set: (root, value) => root.copyWith(
            javaScriptCanOpenWindowsAutomatically: value as bool?,
          ),
        ),
      minimumFontSizePointer => ZorphyLens<WebViewSettings, Object?>(
        path: minimumFontSizePointer,
        get: (root) => root.minimumFontSize,
        set: (root, value) => root.copyWith(minimumFontSize: value as int?),
      ),
      verticalScrollBarEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: verticalScrollBarEnabledPointer,
        get: (root) => root.verticalScrollBarEnabled,
        set: (root, value) =>
            root.copyWith(verticalScrollBarEnabled: value as bool?),
      ),
      horizontalScrollBarEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: horizontalScrollBarEnabledPointer,
        get: (root) => root.horizontalScrollBarEnabled,
        set: (root, value) =>
            root.copyWith(horizontalScrollBarEnabled: value as bool?),
      ),
      resourceCustomSchemesPointer => ZorphyLens<WebViewSettings, Object?>(
        path: resourceCustomSchemesPointer,
        get: (root) => root.resourceCustomSchemes,
        set: (root, value) =>
            root.copyWith(resourceCustomSchemes: value as List<String>?),
      ),
      contentBlockersPointer => ZorphyLens<WebViewSettings, Object?>(
        path: contentBlockersPointer,
        get: (root) => root.contentBlockers,
        set: (root, value) =>
            root.copyWith(contentBlockers: value as List<String>?),
      ),
      preferredContentModePointer => ZorphyLens<WebViewSettings, Object?>(
        path: preferredContentModePointer,
        get: (root) => root.preferredContentMode,
        set: (root, value) =>
            root.copyWith(preferredContentMode: value as String?),
      ),
      useShouldInterceptAjaxRequestPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: useShouldInterceptAjaxRequestPointer,
          get: (root) => root.useShouldInterceptAjaxRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptAjaxRequest: value as bool?),
        ),
      interceptOnlyAsyncAjaxRequestsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: interceptOnlyAsyncAjaxRequestsPointer,
          get: (root) => root.interceptOnlyAsyncAjaxRequests,
          set: (root, value) =>
              root.copyWith(interceptOnlyAsyncAjaxRequests: value as bool?),
        ),
      useShouldInterceptFetchRequestPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: useShouldInterceptFetchRequestPointer,
          get: (root) => root.useShouldInterceptFetchRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptFetchRequest: value as bool?),
        ),
      incognitoPointer => ZorphyLens<WebViewSettings, Object?>(
        path: incognitoPointer,
        get: (root) => root.incognito,
        set: (root, value) => root.copyWith(incognito: value as bool?),
      ),
      persistentStoreIdentifierPointer => ZorphyLens<WebViewSettings, Object?>(
        path: persistentStoreIdentifierPointer,
        get: (root) => root.persistentStoreIdentifier,
        set: (root, value) =>
            root.copyWith(persistentStoreIdentifier: value as String?),
      ),
      cacheEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: cacheEnabledPointer,
        get: (root) => root.cacheEnabled,
        set: (root, value) => root.copyWith(cacheEnabled: value as bool?),
      ),
      transparentBackgroundPointer => ZorphyLens<WebViewSettings, Object?>(
        path: transparentBackgroundPointer,
        get: (root) => root.transparentBackground,
        set: (root, value) =>
            root.copyWith(transparentBackground: value as bool?),
      ),
      disableVerticalScrollPointer => ZorphyLens<WebViewSettings, Object?>(
        path: disableVerticalScrollPointer,
        get: (root) => root.disableVerticalScroll,
        set: (root, value) =>
            root.copyWith(disableVerticalScroll: value as bool?),
      ),
      disableHorizontalScrollPointer => ZorphyLens<WebViewSettings, Object?>(
        path: disableHorizontalScrollPointer,
        get: (root) => root.disableHorizontalScroll,
        set: (root, value) =>
            root.copyWith(disableHorizontalScroll: value as bool?),
      ),
      disableContextMenuPointer => ZorphyLens<WebViewSettings, Object?>(
        path: disableContextMenuPointer,
        get: (root) => root.disableContextMenu,
        set: (root, value) => root.copyWith(disableContextMenu: value as bool?),
      ),
      stylusHandwritingEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: stylusHandwritingEnabledPointer,
        get: (root) => root.stylusHandwritingEnabled,
        set: (root, value) =>
            root.copyWith(stylusHandwritingEnabled: value as bool?),
      ),
      allowFileAccessFromFileURLsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: allowFileAccessFromFileURLsPointer,
          get: (root) => root.allowFileAccessFromFileURLs,
          set: (root, value) =>
              root.copyWith(allowFileAccessFromFileURLs: value as bool?),
        ),
      allowUniversalAccessFromFileURLsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: allowUniversalAccessFromFileURLsPointer,
          get: (root) => root.allowUniversalAccessFromFileURLs,
          set: (root, value) =>
              root.copyWith(allowUniversalAccessFromFileURLs: value as bool?),
        ),
      builtInZoomControlsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: builtInZoomControlsPointer,
        get: (root) => root.builtInZoomControls,
        set: (root, value) =>
            root.copyWith(builtInZoomControls: value as bool?),
      ),
      displayZoomControlsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: displayZoomControlsPointer,
        get: (root) => root.displayZoomControls,
        set: (root, value) =>
            root.copyWith(displayZoomControls: value as bool?),
      ),
      databaseEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: databaseEnabledPointer,
        get: (root) => root.databaseEnabled,
        set: (root, value) => root.copyWith(databaseEnabled: value as bool?),
      ),
      useWideViewPortPointer => ZorphyLens<WebViewSettings, Object?>(
        path: useWideViewPortPointer,
        get: (root) => root.useWideViewPort,
        set: (root, value) => root.copyWith(useWideViewPort: value as bool?),
      ),
      safeBrowsingEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: safeBrowsingEnabledPointer,
        get: (root) => root.safeBrowsingEnabled,
        set: (root, value) =>
            root.copyWith(safeBrowsingEnabled: value as bool?),
      ),
      allowContentAccessPointer => ZorphyLens<WebViewSettings, Object?>(
        path: allowContentAccessPointer,
        get: (root) => root.allowContentAccess,
        set: (root, value) => root.copyWith(allowContentAccess: value as bool?),
      ),
      allowFileAccessPointer => ZorphyLens<WebViewSettings, Object?>(
        path: allowFileAccessPointer,
        get: (root) => root.allowFileAccess,
        set: (root, value) => root.copyWith(allowFileAccess: value as bool?),
      ),
      blockNetworkImagePointer => ZorphyLens<WebViewSettings, Object?>(
        path: blockNetworkImagePointer,
        get: (root) => root.blockNetworkImage,
        set: (root, value) => root.copyWith(blockNetworkImage: value as bool?),
      ),
      blockNetworkLoadsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: blockNetworkLoadsPointer,
        get: (root) => root.blockNetworkLoads,
        set: (root, value) => root.copyWith(blockNetworkLoads: value as bool?),
      ),
      cacheModePointer => ZorphyLens<WebViewSettings, Object?>(
        path: cacheModePointer,
        get: (root) => root.cacheMode,
        set: (root, value) => root.copyWith(cacheMode: value as String?),
      ),
      cursiveFontFamilyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: cursiveFontFamilyPointer,
        get: (root) => root.cursiveFontFamily,
        set: (root, value) =>
            root.copyWith(cursiveFontFamily: value as String?),
      ),
      defaultFixedFontSizePointer => ZorphyLens<WebViewSettings, Object?>(
        path: defaultFixedFontSizePointer,
        get: (root) => root.defaultFixedFontSize,
        set: (root, value) =>
            root.copyWith(defaultFixedFontSize: value as int?),
      ),
      defaultFontSizePointer => ZorphyLens<WebViewSettings, Object?>(
        path: defaultFontSizePointer,
        get: (root) => root.defaultFontSize,
        set: (root, value) => root.copyWith(defaultFontSize: value as int?),
      ),
      defaultTextEncodingNamePointer => ZorphyLens<WebViewSettings, Object?>(
        path: defaultTextEncodingNamePointer,
        get: (root) => root.defaultTextEncodingName,
        set: (root, value) =>
            root.copyWith(defaultTextEncodingName: value as String?),
      ),
      disabledActionModeMenuItemsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: disabledActionModeMenuItemsPointer,
          get: (root) => root.disabledActionModeMenuItems,
          set: (root, value) =>
              root.copyWith(disabledActionModeMenuItems: value as String?),
        ),
      fantasyFontFamilyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: fantasyFontFamilyPointer,
        get: (root) => root.fantasyFontFamily,
        set: (root, value) =>
            root.copyWith(fantasyFontFamily: value as String?),
      ),
      fixedFontFamilyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: fixedFontFamilyPointer,
        get: (root) => root.fixedFontFamily,
        set: (root, value) => root.copyWith(fixedFontFamily: value as String?),
      ),
      forceDarkPointer => ZorphyLens<WebViewSettings, Object?>(
        path: forceDarkPointer,
        get: (root) => root.forceDark,
        set: (root, value) => root.copyWith(forceDark: value as String?),
      ),
      forceDarkStrategyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: forceDarkStrategyPointer,
        get: (root) => root.forceDarkStrategy,
        set: (root, value) =>
            root.copyWith(forceDarkStrategy: value as String?),
      ),
      geolocationEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: geolocationEnabledPointer,
        get: (root) => root.geolocationEnabled,
        set: (root, value) => root.copyWith(geolocationEnabled: value as bool?),
      ),
      layoutAlgorithmPointer => ZorphyLens<WebViewSettings, Object?>(
        path: layoutAlgorithmPointer,
        get: (root) => root.layoutAlgorithm,
        set: (root, value) => root.copyWith(layoutAlgorithm: value as String?),
      ),
      loadWithOverviewModePointer => ZorphyLens<WebViewSettings, Object?>(
        path: loadWithOverviewModePointer,
        get: (root) => root.loadWithOverviewMode,
        set: (root, value) =>
            root.copyWith(loadWithOverviewMode: value as bool?),
      ),
      loadsImagesAutomaticallyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: loadsImagesAutomaticallyPointer,
        get: (root) => root.loadsImagesAutomatically,
        set: (root, value) =>
            root.copyWith(loadsImagesAutomatically: value as bool?),
      ),
      minimumLogicalFontSizePointer => ZorphyLens<WebViewSettings, Object?>(
        path: minimumLogicalFontSizePointer,
        get: (root) => root.minimumLogicalFontSize,
        set: (root, value) =>
            root.copyWith(minimumLogicalFontSize: value as int?),
      ),
      needInitialFocusPointer => ZorphyLens<WebViewSettings, Object?>(
        path: needInitialFocusPointer,
        get: (root) => root.needInitialFocus,
        set: (root, value) => root.copyWith(needInitialFocus: value as bool?),
      ),
      offscreenPreRasterPointer => ZorphyLens<WebViewSettings, Object?>(
        path: offscreenPreRasterPointer,
        get: (root) => root.offscreenPreRaster,
        set: (root, value) => root.copyWith(offscreenPreRaster: value as bool?),
      ),
      sansSerifFontFamilyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: sansSerifFontFamilyPointer,
        get: (root) => root.sansSerifFontFamily,
        set: (root, value) =>
            root.copyWith(sansSerifFontFamily: value as String?),
      ),
      serifFontFamilyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: serifFontFamilyPointer,
        get: (root) => root.serifFontFamily,
        set: (root, value) => root.copyWith(serifFontFamily: value as String?),
      ),
      standardFontFamilyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: standardFontFamilyPointer,
        get: (root) => root.standardFontFamily,
        set: (root, value) =>
            root.copyWith(standardFontFamily: value as String?),
      ),
      saveFormDataPointer => ZorphyLens<WebViewSettings, Object?>(
        path: saveFormDataPointer,
        get: (root) => root.saveFormData,
        set: (root, value) => root.copyWith(saveFormData: value as bool?),
      ),
      thirdPartyCookiesEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: thirdPartyCookiesEnabledPointer,
        get: (root) => root.thirdPartyCookiesEnabled,
        set: (root, value) =>
            root.copyWith(thirdPartyCookiesEnabled: value as bool?),
      ),
      hardwareAccelerationPointer => ZorphyLens<WebViewSettings, Object?>(
        path: hardwareAccelerationPointer,
        get: (root) => root.hardwareAcceleration,
        set: (root, value) =>
            root.copyWith(hardwareAcceleration: value as bool?),
      ),
      initialScalePointer => ZorphyLens<WebViewSettings, Object?>(
        path: initialScalePointer,
        get: (root) => root.initialScale,
        set: (root, value) => root.copyWith(initialScale: value as int?),
      ),
      supportMultipleWindowsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: supportMultipleWindowsPointer,
        get: (root) => root.supportMultipleWindows,
        set: (root, value) =>
            root.copyWith(supportMultipleWindows: value as bool?),
      ),
      regexToCancelSubFramesLoadingPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: regexToCancelSubFramesLoadingPointer,
          get: (root) => root.regexToCancelSubFramesLoading,
          set: (root, value) =>
              root.copyWith(regexToCancelSubFramesLoading: value as String?),
        ),
      regexToCancelOverrideUrlLoadingPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: regexToCancelOverrideUrlLoadingPointer,
          get: (root) => root.regexToCancelOverrideUrlLoading,
          set: (root, value) =>
              root.copyWith(regexToCancelOverrideUrlLoading: value as String?),
        ),
      useHybridCompositionPointer => ZorphyLens<WebViewSettings, Object?>(
        path: useHybridCompositionPointer,
        get: (root) => root.useHybridComposition,
        set: (root, value) =>
            root.copyWith(useHybridComposition: value as bool?),
      ),
      useShouldInterceptRequestPointer => ZorphyLens<WebViewSettings, Object?>(
        path: useShouldInterceptRequestPointer,
        get: (root) => root.useShouldInterceptRequest,
        set: (root, value) =>
            root.copyWith(useShouldInterceptRequest: value as bool?),
      ),
      useOnRenderProcessGonePointer => ZorphyLens<WebViewSettings, Object?>(
        path: useOnRenderProcessGonePointer,
        get: (root) => root.useOnRenderProcessGone,
        set: (root, value) =>
            root.copyWith(useOnRenderProcessGone: value as bool?),
      ),
      overScrollModePointer => ZorphyLens<WebViewSettings, Object?>(
        path: overScrollModePointer,
        get: (root) => root.overScrollMode,
        set: (root, value) => root.copyWith(overScrollMode: value as String?),
      ),
      networkAvailablePointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkAvailablePointer,
        get: (root) => root.networkAvailable,
        set: (root, value) => root.copyWith(networkAvailable: value as bool?),
      ),
      scrollBarStylePointer => ZorphyLens<WebViewSettings, Object?>(
        path: scrollBarStylePointer,
        get: (root) => root.scrollBarStyle,
        set: (root, value) => root.copyWith(scrollBarStyle: value as String?),
      ),
      verticalScrollbarPositionPointer => ZorphyLens<WebViewSettings, Object?>(
        path: verticalScrollbarPositionPointer,
        get: (root) => root.verticalScrollbarPosition,
        set: (root, value) =>
            root.copyWith(verticalScrollbarPosition: value as String?),
      ),
      scrollBarDefaultDelayBeforeFadePointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: scrollBarDefaultDelayBeforeFadePointer,
          get: (root) => root.scrollBarDefaultDelayBeforeFade,
          set: (root, value) =>
              root.copyWith(scrollBarDefaultDelayBeforeFade: value as int?),
        ),
      scrollbarFadingEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: scrollbarFadingEnabledPointer,
        get: (root) => root.scrollbarFadingEnabled,
        set: (root, value) =>
            root.copyWith(scrollbarFadingEnabled: value as bool?),
      ),
      scrollBarFadeDurationPointer => ZorphyLens<WebViewSettings, Object?>(
        path: scrollBarFadeDurationPointer,
        get: (root) => root.scrollBarFadeDuration,
        set: (root, value) =>
            root.copyWith(scrollBarFadeDuration: value as int?),
      ),
      rendererPriorityPolicyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: rendererPriorityPolicyPointer,
        get: (root) => root.rendererPriorityPolicy,
        set: (root, value) =>
            root.copyWith(rendererPriorityPolicy: value as String?),
      ),
      disableDefaultErrorPagePointer => ZorphyLens<WebViewSettings, Object?>(
        path: disableDefaultErrorPagePointer,
        get: (root) => root.disableDefaultErrorPage,
        set: (root, value) =>
            root.copyWith(disableDefaultErrorPage: value as bool?),
      ),
      verticalScrollbarThumbColorPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: verticalScrollbarThumbColorPointer,
          get: (root) => root.verticalScrollbarThumbColor,
          set: (root, value) =>
              root.copyWith(verticalScrollbarThumbColor: value as int?),
        ),
      verticalScrollbarTrackColorPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: verticalScrollbarTrackColorPointer,
          get: (root) => root.verticalScrollbarTrackColor,
          set: (root, value) =>
              root.copyWith(verticalScrollbarTrackColor: value as int?),
        ),
      horizontalScrollbarThumbColorPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: horizontalScrollbarThumbColorPointer,
          get: (root) => root.horizontalScrollbarThumbColor,
          set: (root, value) =>
              root.copyWith(horizontalScrollbarThumbColor: value as int?),
        ),
      horizontalScrollbarTrackColorPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: horizontalScrollbarTrackColorPointer,
          get: (root) => root.horizontalScrollbarTrackColor,
          set: (root, value) =>
              root.copyWith(horizontalScrollbarTrackColor: value as int?),
        ),
      algorithmicDarkeningAllowedPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: algorithmicDarkeningAllowedPointer,
          get: (root) => root.algorithmicDarkeningAllowed,
          set: (root, value) =>
              root.copyWith(algorithmicDarkeningAllowed: value as bool?),
        ),
      paymentRequestEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: paymentRequestEnabledPointer,
        get: (root) => root.paymentRequestEnabled,
        set: (root, value) =>
            root.copyWith(paymentRequestEnabled: value as bool?),
      ),
      webAuthenticationSupportPointer => ZorphyLens<WebViewSettings, Object?>(
        path: webAuthenticationSupportPointer,
        get: (root) => root.webAuthenticationSupport,
        set: (root, value) =>
            root.copyWith(webAuthenticationSupport: value as String?),
      ),
      enterpriseAuthenticationAppLinkPolicyEnabledPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: enterpriseAuthenticationAppLinkPolicyEnabledPointer,
          get: (root) => root.enterpriseAuthenticationAppLinkPolicyEnabled,
          set: (root, value) => root.copyWith(
            enterpriseAuthenticationAppLinkPolicyEnabled: value as bool?,
          ),
        ),
      defaultVideoPosterPointer => ZorphyLens<WebViewSettings, Object?>(
        path: defaultVideoPosterPointer,
        get: (root) => root.defaultVideoPoster,
        set: (root, value) =>
            root.copyWith(defaultVideoPoster: value as String?),
      ),
      requestedWithHeaderOriginAllowListPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: requestedWithHeaderOriginAllowListPointer,
          get: (root) => root.requestedWithHeaderOriginAllowList,
          set: (root, value) => root.copyWith(
            requestedWithHeaderOriginAllowList: value as List<String>?,
          ),
        ),
      disallowOverScrollPointer => ZorphyLens<WebViewSettings, Object?>(
        path: disallowOverScrollPointer,
        get: (root) => root.disallowOverScroll,
        set: (root, value) => root.copyWith(disallowOverScroll: value as bool?),
      ),
      enableViewportScalePointer => ZorphyLens<WebViewSettings, Object?>(
        path: enableViewportScalePointer,
        get: (root) => root.enableViewportScale,
        set: (root, value) =>
            root.copyWith(enableViewportScale: value as bool?),
      ),
      suppressesIncrementalRenderingPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: suppressesIncrementalRenderingPointer,
          get: (root) => root.suppressesIncrementalRendering,
          set: (root, value) =>
              root.copyWith(suppressesIncrementalRendering: value as bool?),
        ),
      allowsAirPlayForMediaPlaybackPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: allowsAirPlayForMediaPlaybackPointer,
          get: (root) => root.allowsAirPlayForMediaPlayback,
          set: (root, value) =>
              root.copyWith(allowsAirPlayForMediaPlayback: value as bool?),
        ),
      allowsBackForwardNavigationGesturesPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: allowsBackForwardNavigationGesturesPointer,
          get: (root) => root.allowsBackForwardNavigationGestures,
          set: (root, value) => root.copyWith(
            allowsBackForwardNavigationGestures: value as bool?,
          ),
        ),
      allowsLinkPreviewPointer => ZorphyLens<WebViewSettings, Object?>(
        path: allowsLinkPreviewPointer,
        get: (root) => root.allowsLinkPreview,
        set: (root, value) => root.copyWith(allowsLinkPreview: value as bool?),
      ),
      ignoresViewportScaleLimitsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: ignoresViewportScaleLimitsPointer,
        get: (root) => root.ignoresViewportScaleLimits,
        set: (root, value) =>
            root.copyWith(ignoresViewportScaleLimits: value as bool?),
      ),
      allowsInlineMediaPlaybackPointer => ZorphyLens<WebViewSettings, Object?>(
        path: allowsInlineMediaPlaybackPointer,
        get: (root) => root.allowsInlineMediaPlayback,
        set: (root, value) =>
            root.copyWith(allowsInlineMediaPlayback: value as bool?),
      ),
      allowsPictureInPictureMediaPlaybackPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: allowsPictureInPictureMediaPlaybackPointer,
          get: (root) => root.allowsPictureInPictureMediaPlayback,
          set: (root, value) => root.copyWith(
            allowsPictureInPictureMediaPlayback: value as bool?,
          ),
        ),
      isFraudulentWebsiteWarningEnabledPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: isFraudulentWebsiteWarningEnabledPointer,
          get: (root) => root.isFraudulentWebsiteWarningEnabled,
          set: (root, value) =>
              root.copyWith(isFraudulentWebsiteWarningEnabled: value as bool?),
        ),
      selectionGranularityPointer => ZorphyLens<WebViewSettings, Object?>(
        path: selectionGranularityPointer,
        get: (root) => root.selectionGranularity,
        set: (root, value) =>
            root.copyWith(selectionGranularity: value as String?),
      ),
      dataDetectorTypesPointer => ZorphyLens<WebViewSettings, Object?>(
        path: dataDetectorTypesPointer,
        get: (root) => root.dataDetectorTypes,
        set: (root, value) =>
            root.copyWith(dataDetectorTypes: value as List<String>?),
      ),
      sharedCookiesEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: sharedCookiesEnabledPointer,
        get: (root) => root.sharedCookiesEnabled,
        set: (root, value) =>
            root.copyWith(sharedCookiesEnabled: value as bool?),
      ),
      automaticallyAdjustsScrollIndicatorInsetsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: automaticallyAdjustsScrollIndicatorInsetsPointer,
          get: (root) => root.automaticallyAdjustsScrollIndicatorInsets,
          set: (root, value) => root.copyWith(
            automaticallyAdjustsScrollIndicatorInsets: value as bool?,
          ),
        ),
      accessibilityIgnoresInvertColorsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: accessibilityIgnoresInvertColorsPointer,
          get: (root) => root.accessibilityIgnoresInvertColors,
          set: (root, value) =>
              root.copyWith(accessibilityIgnoresInvertColors: value as bool?),
        ),
      decelerationRatePointer => ZorphyLens<WebViewSettings, Object?>(
        path: decelerationRatePointer,
        get: (root) => root.decelerationRate,
        set: (root, value) => root.copyWith(decelerationRate: value as String?),
      ),
      alwaysBounceVerticalPointer => ZorphyLens<WebViewSettings, Object?>(
        path: alwaysBounceVerticalPointer,
        get: (root) => root.alwaysBounceVertical,
        set: (root, value) =>
            root.copyWith(alwaysBounceVertical: value as bool?),
      ),
      alwaysBounceHorizontalPointer => ZorphyLens<WebViewSettings, Object?>(
        path: alwaysBounceHorizontalPointer,
        get: (root) => root.alwaysBounceHorizontal,
        set: (root, value) =>
            root.copyWith(alwaysBounceHorizontal: value as bool?),
      ),
      bouncesHorizontallyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: bouncesHorizontallyPointer,
        get: (root) => root.bouncesHorizontally,
        set: (root, value) =>
            root.copyWith(bouncesHorizontally: value as bool?),
      ),
      bouncesVerticallyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: bouncesVerticallyPointer,
        get: (root) => root.bouncesVertically,
        set: (root, value) => root.copyWith(bouncesVertically: value as bool?),
      ),
      scrollsToTopPointer => ZorphyLens<WebViewSettings, Object?>(
        path: scrollsToTopPointer,
        get: (root) => root.scrollsToTop,
        set: (root, value) => root.copyWith(scrollsToTop: value as bool?),
      ),
      isPagingEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: isPagingEnabledPointer,
        get: (root) => root.isPagingEnabled,
        set: (root, value) => root.copyWith(isPagingEnabled: value as bool?),
      ),
      maximumZoomScalePointer => ZorphyLens<WebViewSettings, Object?>(
        path: maximumZoomScalePointer,
        get: (root) => root.maximumZoomScale,
        set: (root, value) => root.copyWith(maximumZoomScale: value as double?),
      ),
      minimumZoomScalePointer => ZorphyLens<WebViewSettings, Object?>(
        path: minimumZoomScalePointer,
        get: (root) => root.minimumZoomScale,
        set: (root, value) => root.copyWith(minimumZoomScale: value as double?),
      ),
      contentInsetAdjustmentBehaviorPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: contentInsetAdjustmentBehaviorPointer,
          get: (root) => root.contentInsetAdjustmentBehavior,
          set: (root, value) =>
              root.copyWith(contentInsetAdjustmentBehavior: value as String?),
        ),
      isDirectionalLockEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: isDirectionalLockEnabledPointer,
        get: (root) => root.isDirectionalLockEnabled,
        set: (root, value) =>
            root.copyWith(isDirectionalLockEnabled: value as bool?),
      ),
      mediaTypePointer => ZorphyLens<WebViewSettings, Object?>(
        path: mediaTypePointer,
        get: (root) => root.mediaType,
        set: (root, value) => root.copyWith(mediaType: value as String?),
      ),
      pageZoomPointer => ZorphyLens<WebViewSettings, Object?>(
        path: pageZoomPointer,
        get: (root) => root.pageZoom,
        set: (root, value) => root.copyWith(pageZoom: value as double?),
      ),
      limitsNavigationsToAppBoundDomainsPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: limitsNavigationsToAppBoundDomainsPointer,
          get: (root) => root.limitsNavigationsToAppBoundDomains,
          set: (root, value) =>
              root.copyWith(limitsNavigationsToAppBoundDomains: value as bool?),
        ),
      useOnNavigationResponsePointer => ZorphyLens<WebViewSettings, Object?>(
        path: useOnNavigationResponsePointer,
        get: (root) => root.useOnNavigationResponse,
        set: (root, value) =>
            root.copyWith(useOnNavigationResponse: value as bool?),
      ),
      applePayAPIEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: applePayAPIEnabledPointer,
        get: (root) => root.applePayAPIEnabled,
        set: (root, value) => root.copyWith(applePayAPIEnabled: value as bool?),
      ),
      allowingReadAccessToPointer => ZorphyLens<WebViewSettings, Object?>(
        path: allowingReadAccessToPointer,
        get: (root) => root.allowingReadAccessTo,
        set: (root, value) =>
            root.copyWith(allowingReadAccessTo: value as String?),
      ),
      disableLongPressContextMenuOnLinksPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: disableLongPressContextMenuOnLinksPointer,
          get: (root) => root.disableLongPressContextMenuOnLinks,
          set: (root, value) =>
              root.copyWith(disableLongPressContextMenuOnLinks: value as bool?),
        ),
      disableInputAccessoryViewPointer => ZorphyLens<WebViewSettings, Object?>(
        path: disableInputAccessoryViewPointer,
        get: (root) => root.disableInputAccessoryView,
        set: (root, value) =>
            root.copyWith(disableInputAccessoryView: value as bool?),
      ),
      underPageBackgroundColorPointer => ZorphyLens<WebViewSettings, Object?>(
        path: underPageBackgroundColorPointer,
        get: (root) => root.underPageBackgroundColor,
        set: (root, value) =>
            root.copyWith(underPageBackgroundColor: value as int?),
      ),
      isTextInteractionEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: isTextInteractionEnabledPointer,
        get: (root) => root.isTextInteractionEnabled,
        set: (root, value) =>
            root.copyWith(isTextInteractionEnabled: value as bool?),
      ),
      isSiteSpecificQuirksModeEnabledPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: isSiteSpecificQuirksModeEnabledPointer,
          get: (root) => root.isSiteSpecificQuirksModeEnabled,
          set: (root, value) =>
              root.copyWith(isSiteSpecificQuirksModeEnabled: value as bool?),
        ),
      upgradeKnownHostsToHTTPSPointer => ZorphyLens<WebViewSettings, Object?>(
        path: upgradeKnownHostsToHTTPSPointer,
        get: (root) => root.upgradeKnownHostsToHTTPS,
        set: (root, value) =>
            root.copyWith(upgradeKnownHostsToHTTPS: value as bool?),
      ),
      isElementFullscreenEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: isElementFullscreenEnabledPointer,
        get: (root) => root.isElementFullscreenEnabled,
        set: (root, value) =>
            root.copyWith(isElementFullscreenEnabled: value as bool?),
      ),
      isFindInteractionEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: isFindInteractionEnabledPointer,
        get: (root) => root.isFindInteractionEnabled,
        set: (root, value) =>
            root.copyWith(isFindInteractionEnabled: value as bool?),
      ),
      minimumViewportInsetPointer => ZorphyLens<WebViewSettings, Object?>(
        path: minimumViewportInsetPointer,
        get: (root) => root.minimumViewportInset,
        set: (root, value) =>
            root.copyWith(minimumViewportInset: value as String?),
      ),
      maximumViewportInsetPointer => ZorphyLens<WebViewSettings, Object?>(
        path: maximumViewportInsetPointer,
        get: (root) => root.maximumViewportInset,
        set: (root, value) =>
            root.copyWith(maximumViewportInset: value as String?),
      ),
      isInspectablePointer => ZorphyLens<WebViewSettings, Object?>(
        path: isInspectablePointer,
        get: (root) => root.isInspectable,
        set: (root, value) => root.copyWith(isInspectable: value as bool?),
      ),
      shouldPrintBackgroundsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: shouldPrintBackgroundsPointer,
        get: (root) => root.shouldPrintBackgrounds,
        set: (root, value) =>
            root.copyWith(shouldPrintBackgrounds: value as bool?),
      ),
      allowBackgroundAudioPlayingPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: allowBackgroundAudioPlayingPointer,
          get: (root) => root.allowBackgroundAudioPlaying,
          set: (root, value) =>
              root.copyWith(allowBackgroundAudioPlaying: value as bool?),
        ),
      webViewAssetLoaderPointer => ZorphyLens<WebViewSettings, Object?>(
        path: webViewAssetLoaderPointer,
        get: (root) => root.webViewAssetLoader,
        set: (root, value) =>
            root.copyWith(webViewAssetLoader: value as String?),
      ),
      iframeAllowPointer => ZorphyLens<WebViewSettings, Object?>(
        path: iframeAllowPointer,
        get: (root) => root.iframeAllow,
        set: (root, value) => root.copyWith(iframeAllow: value as String?),
      ),
      iframeAllowFullscreenPointer => ZorphyLens<WebViewSettings, Object?>(
        path: iframeAllowFullscreenPointer,
        get: (root) => root.iframeAllowFullscreen,
        set: (root, value) =>
            root.copyWith(iframeAllowFullscreen: value as bool?),
      ),
      iframeSandboxPointer => ZorphyLens<WebViewSettings, Object?>(
        path: iframeSandboxPointer,
        get: (root) => root.iframeSandbox,
        set: (root, value) => root.copyWith(iframeSandbox: value as String?),
      ),
      iframeReferrerPolicyPointer => ZorphyLens<WebViewSettings, Object?>(
        path: iframeReferrerPolicyPointer,
        get: (root) => root.iframeReferrerPolicy,
        set: (root, value) =>
            root.copyWith(iframeReferrerPolicy: value as String?),
      ),
      iframeNamePointer => ZorphyLens<WebViewSettings, Object?>(
        path: iframeNamePointer,
        get: (root) => root.iframeName,
        set: (root, value) => root.copyWith(iframeName: value as String?),
      ),
      iframeCspPointer => ZorphyLens<WebViewSettings, Object?>(
        path: iframeCspPointer,
        get: (root) => root.iframeCsp,
        set: (root, value) => root.copyWith(iframeCsp: value as String?),
      ),
      dismissDialoguesPointer => ZorphyLens<WebViewSettings, Object?>(
        path: dismissDialoguesPointer,
        get: (root) => root.dismissDialogues,
        set: (root, value) => root.copyWith(dismissDialogues: value as bool?),
      ),
      consoleLogEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: consoleLogEnabledPointer,
        get: (root) => root.consoleLogEnabled,
        set: (root, value) => root.copyWith(consoleLogEnabled: value as bool?),
      ),
      passkeyBridgeEnabledPointer => ZorphyLens<WebViewSettings, Object?>(
        path: passkeyBridgeEnabledPointer,
        get: (root) => root.passkeyBridgeEnabled,
        set: (root, value) =>
            root.copyWith(passkeyBridgeEnabled: value as bool?),
      ),
      insetsForWebContentToIgnorePointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: insetsForWebContentToIgnorePointer,
          get: (root) => root.insetsForWebContentToIgnore,
          set: (root, value) => root.copyWith(
            insetsForWebContentToIgnore: value as List<String>?,
          ),
        ),
      useNetworkCapturePointer => ZorphyLens<WebViewSettings, Object?>(
        path: useNetworkCapturePointer,
        get: (root) => root.useNetworkCapture,
        set: (root, value) => root.copyWith(useNetworkCapture: value as bool?),
      ),
      networkCaptureMaxBodySizePointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkCaptureMaxBodySizePointer,
        get: (root) => root.networkCaptureMaxBodySize,
        set: (root, value) =>
            root.copyWith(networkCaptureMaxBodySize: value as int?),
      ),
      networkCaptureBodiesPointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkCaptureBodiesPointer,
        get: (root) => root.networkCaptureBodies,
        set: (root, value) =>
            root.copyWith(networkCaptureBodies: value as bool?),
      ),
      networkCaptureBinaryBodiesPointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkCaptureBinaryBodiesPointer,
        get: (root) => root.networkCaptureBinaryBodies,
        set: (root, value) =>
            root.copyWith(networkCaptureBinaryBodies: value as bool?),
      ),
      networkCaptureUrlPatternsPointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkCaptureUrlPatternsPointer,
        get: (root) => root.networkCaptureUrlPatterns,
        set: (root, value) =>
            root.copyWith(networkCaptureUrlPatterns: value as List<String>?),
      ),
      networkCaptureUrlPatternTypePointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: networkCaptureUrlPatternTypePointer,
          get: (root) => root.networkCaptureUrlPatternType,
          set: (root, value) =>
              root.copyWith(networkCaptureUrlPatternType: value as String?),
        ),
      networkCaptureResourceTypesPointer =>
        ZorphyLens<WebViewSettings, Object?>(
          path: networkCaptureResourceTypesPointer,
          get: (root) => root.networkCaptureResourceTypes,
          set: (root, value) => root.copyWith(
            networkCaptureResourceTypes: value as List<String>?,
          ),
        ),
      networkCaptureMimeTypesPointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkCaptureMimeTypesPointer,
        get: (root) => root.networkCaptureMimeTypes,
        set: (root, value) =>
            root.copyWith(networkCaptureMimeTypes: value as List<String>?),
      ),
      networkCapturePointer => ZorphyLens<WebViewSettings, Object?>(
        path: networkCapturePointer,
        get: (root) => root.networkCapture,
        set: (root, value) => root.copyWith(networkCapture: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewSettingsCopyWith {
  WebViewSettings call({
    bool? javaScriptEnabled,
    bool? domStorageEnabled,
    Object? userAgent = _sentinel,
    bool? mediaPlaybackRequiresUserGesture,
    MixedContentMode? mixedContentMode,
    bool? supportZoom,
    int? backgroundColor,
    bool? debuggingEnabled,
    bool? bridgeEnabled,
    List<String>? bridgeAllowedOrigins,
    bool? captureEnabled,
    Object? useShouldOverrideUrlLoading = _sentinel,
    Object? useOnLoadResource = _sentinel,
    Object? useOnDownloadStart = _sentinel,
    Object? applicationNameForUserAgent = _sentinel,
    Object? javaScriptCanOpenWindowsAutomatically = _sentinel,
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
    Object? allowFileAccessFromFileURLs = _sentinel,
    Object? allowUniversalAccessFromFileURLs = _sentinel,
    Object? builtInZoomControls = _sentinel,
    Object? displayZoomControls = _sentinel,
    Object? databaseEnabled = _sentinel,
    Object? useWideViewPort = _sentinel,
    Object? safeBrowsingEnabled = _sentinel,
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
    Object? useShouldOverrideUrlLoading = _sentinel,
    Object? useOnLoadResource = _sentinel,
    Object? useOnDownloadStart = _sentinel,
    Object? applicationNameForUserAgent = _sentinel,
    Object? javaScriptCanOpenWindowsAutomatically = _sentinel,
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
    Object? allowFileAccessFromFileURLs = _sentinel,
    Object? allowUniversalAccessFromFileURLs = _sentinel,
    Object? builtInZoomControls = _sentinel,
    Object? displayZoomControls = _sentinel,
    Object? databaseEnabled = _sentinel,
    Object? useWideViewPort = _sentinel,
    Object? safeBrowsingEnabled = _sentinel,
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
      applicationNameForUserAgent:
          _zorphyCopyWithIdentical(applicationNameForUserAgent, _sentinel)
          ? _value.applicationNameForUserAgent
          : applicationNameForUserAgent as String?,
      javaScriptCanOpenWindowsAutomatically:
          _zorphyCopyWithIdentical(
            javaScriptCanOpenWindowsAutomatically,
            _sentinel,
          )
          ? _value.javaScriptCanOpenWindowsAutomatically
          : javaScriptCanOpenWindowsAutomatically as bool?,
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
      useWideViewPort: _zorphyCopyWithIdentical(useWideViewPort, _sentinel)
          ? _value.useWideViewPort
          : useWideViewPort as bool?,
      safeBrowsingEnabled:
          _zorphyCopyWithIdentical(safeBrowsingEnabled, _sentinel)
          ? _value.safeBrowsingEnabled
          : safeBrowsingEnabled as bool?,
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
          : minimumViewportInset as String?,
      maximumViewportInset:
          _zorphyCopyWithIdentical(maximumViewportInset, _sentinel)
          ? _value.maximumViewportInset
          : maximumViewportInset as String?,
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
          : iframeSandbox as String?,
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
    );
  }
}

class WebViewSettingsMockData {
  WebViewSettingsMockData._();

  static WebViewSettings single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'WebViewSettingsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return WebViewSettings.fromTrusted(
      javaScriptEnabled: seed.isEven,
      domStorageEnabled: seed.isEven,
      userAgent: 'useragent-${seed}',
      mediaPlaybackRequiresUserGesture: (seed + 257) % 2 == 0,
      mixedContentMode: MixedContentModeMockData.single(
        seed: seed,
        depth: depth + 1,
      ),
      supportZoom: seed.isEven,
      backgroundColor: seed % 97 + 37,
      debuggingEnabled: (seed + 643) % 2 == 0,
      bridgeEnabled: seed.isEven,
      bridgeAllowedOrigins: ['bridgeallowedorigins-${seed}'],
      captureEnabled: (seed + 979) % 2 == 0,
      useShouldOverrideUrlLoading: (seed + 107) % 2 == 0,
      useOnLoadResource: seed.isEven,
      useOnDownloadStart: seed.isEven,
      applicationNameForUserAgent: 'applicationnameforuseragent-${seed}',
      javaScriptCanOpenWindowsAutomatically: (seed + 309) % 2 == 0,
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
      allowFileAccessFromFileURLs: (seed + 707) % 2 == 0,
      allowUniversalAccessFromFileURLs: seed.isEven,
      builtInZoomControls: seed.isEven,
      displayZoomControls: (seed + 291) % 2 == 0,
      databaseEnabled: seed.isEven,
      useWideViewPort: seed.isEven,
      safeBrowsingEnabled: (seed + 301) % 2 == 0,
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
      minimumViewportInset: 'minimumviewportinset-${seed}',
      maximumViewportInset: 'maximumviewportinset-${seed}',
      isInspectable: seed.isEven,
      shouldPrintBackgrounds: (seed + 19) % 2 == 0,
      allowBackgroundAudioPlaying: (seed + 759) % 2 == 0,
      webViewAssetLoader: 'webviewassetloader-${seed}',
      iframeAllow: 'iframeallow-${seed}',
      iframeAllowFullscreen: seed.isEven,
      iframeSandbox: 'iframesandbox-${seed}',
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) {
    return value;
  }
  if (value is List) {
    return List<Object?>.of(value);
  }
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
  if (value is double) {
    return value;
  }
  if (value is num) {
    return value.toDouble();
  }
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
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

  ZorphyLens<WebViewSettings, bool?> get useShouldOverrideUrlLoading =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useShouldOverrideUrlLoadingPointer,
        get: _getUseShouldOverrideUrlLoading,
        set: _setUseShouldOverrideUrlLoading,
      );

  static bool? _getUseShouldOverrideUrlLoading(WebViewSettings root) =>
      root.useShouldOverrideUrlLoading;

  static WebViewSettings _setUseShouldOverrideUrlLoading(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldOverrideUrlLoading: value);

  ZorphyLens<WebViewSettings, bool?> get useOnLoadResource =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useOnLoadResourcePointer,
        get: _getUseOnLoadResource,
        set: _setUseOnLoadResource,
      );

  static bool? _getUseOnLoadResource(WebViewSettings root) =>
      root.useOnLoadResource;

  static WebViewSettings _setUseOnLoadResource(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnLoadResource: value);

  ZorphyLens<WebViewSettings, bool?> get useOnDownloadStart =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useOnDownloadStartPointer,
        get: _getUseOnDownloadStart,
        set: _setUseOnDownloadStart,
      );

  static bool? _getUseOnDownloadStart(WebViewSettings root) =>
      root.useOnDownloadStart;

  static WebViewSettings _setUseOnDownloadStart(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnDownloadStart: value);

  ZorphyLens<WebViewSettings, String?> get applicationNameForUserAgent =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.applicationNameForUserAgentPointer,
        get: _getApplicationNameForUserAgent,
        set: _setApplicationNameForUserAgent,
      );

  static String? _getApplicationNameForUserAgent(WebViewSettings root) =>
      root.applicationNameForUserAgent;

  static WebViewSettings _setApplicationNameForUserAgent(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(applicationNameForUserAgent: value);

  ZorphyLens<WebViewSettings, bool?>
  get javaScriptCanOpenWindowsAutomatically =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.javaScriptCanOpenWindowsAutomaticallyPointer,
        get: _getJavaScriptCanOpenWindowsAutomatically,
        set: _setJavaScriptCanOpenWindowsAutomatically,
      );

  static bool? _getJavaScriptCanOpenWindowsAutomatically(
    WebViewSettings root,
  ) => root.javaScriptCanOpenWindowsAutomatically;

  static WebViewSettings _setJavaScriptCanOpenWindowsAutomatically(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(javaScriptCanOpenWindowsAutomatically: value);

  ZorphyLens<WebViewSettings, int?> get minimumFontSize =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.minimumFontSizePointer,
        get: _getMinimumFontSize,
        set: _setMinimumFontSize,
      );

  static int? _getMinimumFontSize(WebViewSettings root) => root.minimumFontSize;

  static WebViewSettings _setMinimumFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(minimumFontSize: value);

  ZorphyLens<WebViewSettings, bool?> get verticalScrollBarEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.verticalScrollBarEnabledPointer,
        get: _getVerticalScrollBarEnabled,
        set: _setVerticalScrollBarEnabled,
      );

  static bool? _getVerticalScrollBarEnabled(WebViewSettings root) =>
      root.verticalScrollBarEnabled;

  static WebViewSettings _setVerticalScrollBarEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(verticalScrollBarEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get horizontalScrollBarEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.horizontalScrollBarEnabledPointer,
        get: _getHorizontalScrollBarEnabled,
        set: _setHorizontalScrollBarEnabled,
      );

  static bool? _getHorizontalScrollBarEnabled(WebViewSettings root) =>
      root.horizontalScrollBarEnabled;

  static WebViewSettings _setHorizontalScrollBarEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(horizontalScrollBarEnabled: value);

  ZorphyLens<WebViewSettings, List<String>?> get resourceCustomSchemes =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.resourceCustomSchemesPointer,
        get: _getResourceCustomSchemes,
        set: _setResourceCustomSchemes,
      );

  static List<String>? _getResourceCustomSchemes(WebViewSettings root) =>
      root.resourceCustomSchemes;

  static WebViewSettings _setResourceCustomSchemes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(resourceCustomSchemes: value);

  ZorphyLens<WebViewSettings, List<String>?> get contentBlockers =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.contentBlockersPointer,
        get: _getContentBlockers,
        set: _setContentBlockers,
      );

  static List<String>? _getContentBlockers(WebViewSettings root) =>
      root.contentBlockers;

  static WebViewSettings _setContentBlockers(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(contentBlockers: value);

  ZorphyLens<WebViewSettings, String?> get preferredContentMode =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.preferredContentModePointer,
        get: _getPreferredContentMode,
        set: _setPreferredContentMode,
      );

  static String? _getPreferredContentMode(WebViewSettings root) =>
      root.preferredContentMode;

  static WebViewSettings _setPreferredContentMode(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(preferredContentMode: value);

  ZorphyLens<WebViewSettings, bool?> get useShouldInterceptAjaxRequest =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useShouldInterceptAjaxRequestPointer,
        get: _getUseShouldInterceptAjaxRequest,
        set: _setUseShouldInterceptAjaxRequest,
      );

  static bool? _getUseShouldInterceptAjaxRequest(WebViewSettings root) =>
      root.useShouldInterceptAjaxRequest;

  static WebViewSettings _setUseShouldInterceptAjaxRequest(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptAjaxRequest: value);

  ZorphyLens<WebViewSettings, bool?> get interceptOnlyAsyncAjaxRequests =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.interceptOnlyAsyncAjaxRequestsPointer,
        get: _getInterceptOnlyAsyncAjaxRequests,
        set: _setInterceptOnlyAsyncAjaxRequests,
      );

  static bool? _getInterceptOnlyAsyncAjaxRequests(WebViewSettings root) =>
      root.interceptOnlyAsyncAjaxRequests;

  static WebViewSettings _setInterceptOnlyAsyncAjaxRequests(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(interceptOnlyAsyncAjaxRequests: value);

  ZorphyLens<WebViewSettings, bool?> get useShouldInterceptFetchRequest =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useShouldInterceptFetchRequestPointer,
        get: _getUseShouldInterceptFetchRequest,
        set: _setUseShouldInterceptFetchRequest,
      );

  static bool? _getUseShouldInterceptFetchRequest(WebViewSettings root) =>
      root.useShouldInterceptFetchRequest;

  static WebViewSettings _setUseShouldInterceptFetchRequest(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptFetchRequest: value);

  ZorphyLens<WebViewSettings, bool?> get incognito =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.incognitoPointer,
        get: _getIncognito,
        set: _setIncognito,
      );

  static bool? _getIncognito(WebViewSettings root) => root.incognito;

  static WebViewSettings _setIncognito(WebViewSettings root, bool? value) =>
      root.copyWith(incognito: value);

  ZorphyLens<WebViewSettings, String?> get persistentStoreIdentifier =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.persistentStoreIdentifierPointer,
        get: _getPersistentStoreIdentifier,
        set: _setPersistentStoreIdentifier,
      );

  static String? _getPersistentStoreIdentifier(WebViewSettings root) =>
      root.persistentStoreIdentifier;

  static WebViewSettings _setPersistentStoreIdentifier(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(persistentStoreIdentifier: value);

  ZorphyLens<WebViewSettings, bool?> get cacheEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.cacheEnabledPointer,
        get: _getCacheEnabled,
        set: _setCacheEnabled,
      );

  static bool? _getCacheEnabled(WebViewSettings root) => root.cacheEnabled;

  static WebViewSettings _setCacheEnabled(WebViewSettings root, bool? value) =>
      root.copyWith(cacheEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get transparentBackground =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.transparentBackgroundPointer,
        get: _getTransparentBackground,
        set: _setTransparentBackground,
      );

  static bool? _getTransparentBackground(WebViewSettings root) =>
      root.transparentBackground;

  static WebViewSettings _setTransparentBackground(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(transparentBackground: value);

  ZorphyLens<WebViewSettings, bool?> get disableVerticalScroll =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disableVerticalScrollPointer,
        get: _getDisableVerticalScroll,
        set: _setDisableVerticalScroll,
      );

  static bool? _getDisableVerticalScroll(WebViewSettings root) =>
      root.disableVerticalScroll;

  static WebViewSettings _setDisableVerticalScroll(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableVerticalScroll: value);

  ZorphyLens<WebViewSettings, bool?> get disableHorizontalScroll =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disableHorizontalScrollPointer,
        get: _getDisableHorizontalScroll,
        set: _setDisableHorizontalScroll,
      );

  static bool? _getDisableHorizontalScroll(WebViewSettings root) =>
      root.disableHorizontalScroll;

  static WebViewSettings _setDisableHorizontalScroll(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableHorizontalScroll: value);

  ZorphyLens<WebViewSettings, bool?> get disableContextMenu =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disableContextMenuPointer,
        get: _getDisableContextMenu,
        set: _setDisableContextMenu,
      );

  static bool? _getDisableContextMenu(WebViewSettings root) =>
      root.disableContextMenu;

  static WebViewSettings _setDisableContextMenu(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableContextMenu: value);

  ZorphyLens<WebViewSettings, bool?> get stylusHandwritingEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.stylusHandwritingEnabledPointer,
        get: _getStylusHandwritingEnabled,
        set: _setStylusHandwritingEnabled,
      );

  static bool? _getStylusHandwritingEnabled(WebViewSettings root) =>
      root.stylusHandwritingEnabled;

  static WebViewSettings _setStylusHandwritingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(stylusHandwritingEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get allowFileAccessFromFileURLs =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowFileAccessFromFileURLsPointer,
        get: _getAllowFileAccessFromFileURLs,
        set: _setAllowFileAccessFromFileURLs,
      );

  static bool? _getAllowFileAccessFromFileURLs(WebViewSettings root) =>
      root.allowFileAccessFromFileURLs;

  static WebViewSettings _setAllowFileAccessFromFileURLs(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccessFromFileURLs: value);

  ZorphyLens<WebViewSettings, bool?> get allowUniversalAccessFromFileURLs =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowUniversalAccessFromFileURLsPointer,
        get: _getAllowUniversalAccessFromFileURLs,
        set: _setAllowUniversalAccessFromFileURLs,
      );

  static bool? _getAllowUniversalAccessFromFileURLs(WebViewSettings root) =>
      root.allowUniversalAccessFromFileURLs;

  static WebViewSettings _setAllowUniversalAccessFromFileURLs(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowUniversalAccessFromFileURLs: value);

  ZorphyLens<WebViewSettings, bool?> get builtInZoomControls =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.builtInZoomControlsPointer,
        get: _getBuiltInZoomControls,
        set: _setBuiltInZoomControls,
      );

  static bool? _getBuiltInZoomControls(WebViewSettings root) =>
      root.builtInZoomControls;

  static WebViewSettings _setBuiltInZoomControls(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(builtInZoomControls: value);

  ZorphyLens<WebViewSettings, bool?> get displayZoomControls =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.displayZoomControlsPointer,
        get: _getDisplayZoomControls,
        set: _setDisplayZoomControls,
      );

  static bool? _getDisplayZoomControls(WebViewSettings root) =>
      root.displayZoomControls;

  static WebViewSettings _setDisplayZoomControls(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(displayZoomControls: value);

  ZorphyLens<WebViewSettings, bool?> get databaseEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.databaseEnabledPointer,
        get: _getDatabaseEnabled,
        set: _setDatabaseEnabled,
      );

  static bool? _getDatabaseEnabled(WebViewSettings root) =>
      root.databaseEnabled;

  static WebViewSettings _setDatabaseEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(databaseEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get useWideViewPort =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useWideViewPortPointer,
        get: _getUseWideViewPort,
        set: _setUseWideViewPort,
      );

  static bool? _getUseWideViewPort(WebViewSettings root) =>
      root.useWideViewPort;

  static WebViewSettings _setUseWideViewPort(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useWideViewPort: value);

  ZorphyLens<WebViewSettings, bool?> get safeBrowsingEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.safeBrowsingEnabledPointer,
        get: _getSafeBrowsingEnabled,
        set: _setSafeBrowsingEnabled,
      );

  static bool? _getSafeBrowsingEnabled(WebViewSettings root) =>
      root.safeBrowsingEnabled;

  static WebViewSettings _setSafeBrowsingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(safeBrowsingEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get allowContentAccess =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowContentAccessPointer,
        get: _getAllowContentAccess,
        set: _setAllowContentAccess,
      );

  static bool? _getAllowContentAccess(WebViewSettings root) =>
      root.allowContentAccess;

  static WebViewSettings _setAllowContentAccess(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowContentAccess: value);

  ZorphyLens<WebViewSettings, bool?> get allowFileAccess =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowFileAccessPointer,
        get: _getAllowFileAccess,
        set: _setAllowFileAccess,
      );

  static bool? _getAllowFileAccess(WebViewSettings root) =>
      root.allowFileAccess;

  static WebViewSettings _setAllowFileAccess(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccess: value);

  ZorphyLens<WebViewSettings, bool?> get blockNetworkImage =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.blockNetworkImagePointer,
        get: _getBlockNetworkImage,
        set: _setBlockNetworkImage,
      );

  static bool? _getBlockNetworkImage(WebViewSettings root) =>
      root.blockNetworkImage;

  static WebViewSettings _setBlockNetworkImage(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkImage: value);

  ZorphyLens<WebViewSettings, bool?> get blockNetworkLoads =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.blockNetworkLoadsPointer,
        get: _getBlockNetworkLoads,
        set: _setBlockNetworkLoads,
      );

  static bool? _getBlockNetworkLoads(WebViewSettings root) =>
      root.blockNetworkLoads;

  static WebViewSettings _setBlockNetworkLoads(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkLoads: value);

  ZorphyLens<WebViewSettings, String?> get cacheMode =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.cacheModePointer,
        get: _getCacheMode,
        set: _setCacheMode,
      );

  static String? _getCacheMode(WebViewSettings root) => root.cacheMode;

  static WebViewSettings _setCacheMode(WebViewSettings root, String? value) =>
      root.copyWith(cacheMode: value);

  ZorphyLens<WebViewSettings, String?> get cursiveFontFamily =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.cursiveFontFamilyPointer,
        get: _getCursiveFontFamily,
        set: _setCursiveFontFamily,
      );

  static String? _getCursiveFontFamily(WebViewSettings root) =>
      root.cursiveFontFamily;

  static WebViewSettings _setCursiveFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(cursiveFontFamily: value);

  ZorphyLens<WebViewSettings, int?> get defaultFixedFontSize =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.defaultFixedFontSizePointer,
        get: _getDefaultFixedFontSize,
        set: _setDefaultFixedFontSize,
      );

  static int? _getDefaultFixedFontSize(WebViewSettings root) =>
      root.defaultFixedFontSize;

  static WebViewSettings _setDefaultFixedFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFixedFontSize: value);

  ZorphyLens<WebViewSettings, int?> get defaultFontSize =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.defaultFontSizePointer,
        get: _getDefaultFontSize,
        set: _setDefaultFontSize,
      );

  static int? _getDefaultFontSize(WebViewSettings root) => root.defaultFontSize;

  static WebViewSettings _setDefaultFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFontSize: value);

  ZorphyLens<WebViewSettings, String?> get defaultTextEncodingName =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.defaultTextEncodingNamePointer,
        get: _getDefaultTextEncodingName,
        set: _setDefaultTextEncodingName,
      );

  static String? _getDefaultTextEncodingName(WebViewSettings root) =>
      root.defaultTextEncodingName;

  static WebViewSettings _setDefaultTextEncodingName(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(defaultTextEncodingName: value);

  ZorphyLens<WebViewSettings, String?> get disabledActionModeMenuItems =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.disabledActionModeMenuItemsPointer,
        get: _getDisabledActionModeMenuItems,
        set: _setDisabledActionModeMenuItems,
      );

  static String? _getDisabledActionModeMenuItems(WebViewSettings root) =>
      root.disabledActionModeMenuItems;

  static WebViewSettings _setDisabledActionModeMenuItems(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(disabledActionModeMenuItems: value);

  ZorphyLens<WebViewSettings, String?> get fantasyFontFamily =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.fantasyFontFamilyPointer,
        get: _getFantasyFontFamily,
        set: _setFantasyFontFamily,
      );

  static String? _getFantasyFontFamily(WebViewSettings root) =>
      root.fantasyFontFamily;

  static WebViewSettings _setFantasyFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(fantasyFontFamily: value);

  ZorphyLens<WebViewSettings, String?> get fixedFontFamily =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.fixedFontFamilyPointer,
        get: _getFixedFontFamily,
        set: _setFixedFontFamily,
      );

  static String? _getFixedFontFamily(WebViewSettings root) =>
      root.fixedFontFamily;

  static WebViewSettings _setFixedFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(fixedFontFamily: value);

  ZorphyLens<WebViewSettings, String?> get forceDark =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.forceDarkPointer,
        get: _getForceDark,
        set: _setForceDark,
      );

  static String? _getForceDark(WebViewSettings root) => root.forceDark;

  static WebViewSettings _setForceDark(WebViewSettings root, String? value) =>
      root.copyWith(forceDark: value);

  ZorphyLens<WebViewSettings, String?> get forceDarkStrategy =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.forceDarkStrategyPointer,
        get: _getForceDarkStrategy,
        set: _setForceDarkStrategy,
      );

  static String? _getForceDarkStrategy(WebViewSettings root) =>
      root.forceDarkStrategy;

  static WebViewSettings _setForceDarkStrategy(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(forceDarkStrategy: value);

  ZorphyLens<WebViewSettings, bool?> get geolocationEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.geolocationEnabledPointer,
        get: _getGeolocationEnabled,
        set: _setGeolocationEnabled,
      );

  static bool? _getGeolocationEnabled(WebViewSettings root) =>
      root.geolocationEnabled;

  static WebViewSettings _setGeolocationEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(geolocationEnabled: value);

  ZorphyLens<WebViewSettings, String?> get layoutAlgorithm =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.layoutAlgorithmPointer,
        get: _getLayoutAlgorithm,
        set: _setLayoutAlgorithm,
      );

  static String? _getLayoutAlgorithm(WebViewSettings root) =>
      root.layoutAlgorithm;

  static WebViewSettings _setLayoutAlgorithm(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(layoutAlgorithm: value);

  ZorphyLens<WebViewSettings, bool?> get loadWithOverviewMode =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.loadWithOverviewModePointer,
        get: _getLoadWithOverviewMode,
        set: _setLoadWithOverviewMode,
      );

  static bool? _getLoadWithOverviewMode(WebViewSettings root) =>
      root.loadWithOverviewMode;

  static WebViewSettings _setLoadWithOverviewMode(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(loadWithOverviewMode: value);

  ZorphyLens<WebViewSettings, bool?> get loadsImagesAutomatically =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.loadsImagesAutomaticallyPointer,
        get: _getLoadsImagesAutomatically,
        set: _setLoadsImagesAutomatically,
      );

  static bool? _getLoadsImagesAutomatically(WebViewSettings root) =>
      root.loadsImagesAutomatically;

  static WebViewSettings _setLoadsImagesAutomatically(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(loadsImagesAutomatically: value);

  ZorphyLens<WebViewSettings, int?> get minimumLogicalFontSize =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.minimumLogicalFontSizePointer,
        get: _getMinimumLogicalFontSize,
        set: _setMinimumLogicalFontSize,
      );

  static int? _getMinimumLogicalFontSize(WebViewSettings root) =>
      root.minimumLogicalFontSize;

  static WebViewSettings _setMinimumLogicalFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(minimumLogicalFontSize: value);

  ZorphyLens<WebViewSettings, bool?> get needInitialFocus =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.needInitialFocusPointer,
        get: _getNeedInitialFocus,
        set: _setNeedInitialFocus,
      );

  static bool? _getNeedInitialFocus(WebViewSettings root) =>
      root.needInitialFocus;

  static WebViewSettings _setNeedInitialFocus(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(needInitialFocus: value);

  ZorphyLens<WebViewSettings, bool?> get offscreenPreRaster =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.offscreenPreRasterPointer,
        get: _getOffscreenPreRaster,
        set: _setOffscreenPreRaster,
      );

  static bool? _getOffscreenPreRaster(WebViewSettings root) =>
      root.offscreenPreRaster;

  static WebViewSettings _setOffscreenPreRaster(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(offscreenPreRaster: value);

  ZorphyLens<WebViewSettings, String?> get sansSerifFontFamily =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.sansSerifFontFamilyPointer,
        get: _getSansSerifFontFamily,
        set: _setSansSerifFontFamily,
      );

  static String? _getSansSerifFontFamily(WebViewSettings root) =>
      root.sansSerifFontFamily;

  static WebViewSettings _setSansSerifFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(sansSerifFontFamily: value);

  ZorphyLens<WebViewSettings, String?> get serifFontFamily =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.serifFontFamilyPointer,
        get: _getSerifFontFamily,
        set: _setSerifFontFamily,
      );

  static String? _getSerifFontFamily(WebViewSettings root) =>
      root.serifFontFamily;

  static WebViewSettings _setSerifFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(serifFontFamily: value);

  ZorphyLens<WebViewSettings, String?> get standardFontFamily =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.standardFontFamilyPointer,
        get: _getStandardFontFamily,
        set: _setStandardFontFamily,
      );

  static String? _getStandardFontFamily(WebViewSettings root) =>
      root.standardFontFamily;

  static WebViewSettings _setStandardFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(standardFontFamily: value);

  ZorphyLens<WebViewSettings, bool?> get saveFormData =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.saveFormDataPointer,
        get: _getSaveFormData,
        set: _setSaveFormData,
      );

  static bool? _getSaveFormData(WebViewSettings root) => root.saveFormData;

  static WebViewSettings _setSaveFormData(WebViewSettings root, bool? value) =>
      root.copyWith(saveFormData: value);

  ZorphyLens<WebViewSettings, bool?> get thirdPartyCookiesEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.thirdPartyCookiesEnabledPointer,
        get: _getThirdPartyCookiesEnabled,
        set: _setThirdPartyCookiesEnabled,
      );

  static bool? _getThirdPartyCookiesEnabled(WebViewSettings root) =>
      root.thirdPartyCookiesEnabled;

  static WebViewSettings _setThirdPartyCookiesEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(thirdPartyCookiesEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get hardwareAcceleration =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.hardwareAccelerationPointer,
        get: _getHardwareAcceleration,
        set: _setHardwareAcceleration,
      );

  static bool? _getHardwareAcceleration(WebViewSettings root) =>
      root.hardwareAcceleration;

  static WebViewSettings _setHardwareAcceleration(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(hardwareAcceleration: value);

  ZorphyLens<WebViewSettings, int?> get initialScale =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.initialScalePointer,
        get: _getInitialScale,
        set: _setInitialScale,
      );

  static int? _getInitialScale(WebViewSettings root) => root.initialScale;

  static WebViewSettings _setInitialScale(WebViewSettings root, int? value) =>
      root.copyWith(initialScale: value);

  ZorphyLens<WebViewSettings, bool?> get supportMultipleWindows =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.supportMultipleWindowsPointer,
        get: _getSupportMultipleWindows,
        set: _setSupportMultipleWindows,
      );

  static bool? _getSupportMultipleWindows(WebViewSettings root) =>
      root.supportMultipleWindows;

  static WebViewSettings _setSupportMultipleWindows(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(supportMultipleWindows: value);

  ZorphyLens<WebViewSettings, String?> get regexToCancelSubFramesLoading =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.regexToCancelSubFramesLoadingPointer,
        get: _getRegexToCancelSubFramesLoading,
        set: _setRegexToCancelSubFramesLoading,
      );

  static String? _getRegexToCancelSubFramesLoading(WebViewSettings root) =>
      root.regexToCancelSubFramesLoading;

  static WebViewSettings _setRegexToCancelSubFramesLoading(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelSubFramesLoading: value);

  ZorphyLens<WebViewSettings, String?> get regexToCancelOverrideUrlLoading =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.regexToCancelOverrideUrlLoadingPointer,
        get: _getRegexToCancelOverrideUrlLoading,
        set: _setRegexToCancelOverrideUrlLoading,
      );

  static String? _getRegexToCancelOverrideUrlLoading(WebViewSettings root) =>
      root.regexToCancelOverrideUrlLoading;

  static WebViewSettings _setRegexToCancelOverrideUrlLoading(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelOverrideUrlLoading: value);

  ZorphyLens<WebViewSettings, bool?> get useHybridComposition =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useHybridCompositionPointer,
        get: _getUseHybridComposition,
        set: _setUseHybridComposition,
      );

  static bool? _getUseHybridComposition(WebViewSettings root) =>
      root.useHybridComposition;

  static WebViewSettings _setUseHybridComposition(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useHybridComposition: value);

  ZorphyLens<WebViewSettings, bool?> get useShouldInterceptRequest =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useShouldInterceptRequestPointer,
        get: _getUseShouldInterceptRequest,
        set: _setUseShouldInterceptRequest,
      );

  static bool? _getUseShouldInterceptRequest(WebViewSettings root) =>
      root.useShouldInterceptRequest;

  static WebViewSettings _setUseShouldInterceptRequest(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptRequest: value);

  ZorphyLens<WebViewSettings, bool?> get useOnRenderProcessGone =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useOnRenderProcessGonePointer,
        get: _getUseOnRenderProcessGone,
        set: _setUseOnRenderProcessGone,
      );

  static bool? _getUseOnRenderProcessGone(WebViewSettings root) =>
      root.useOnRenderProcessGone;

  static WebViewSettings _setUseOnRenderProcessGone(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnRenderProcessGone: value);

  ZorphyLens<WebViewSettings, String?> get overScrollMode =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.overScrollModePointer,
        get: _getOverScrollMode,
        set: _setOverScrollMode,
      );

  static String? _getOverScrollMode(WebViewSettings root) =>
      root.overScrollMode;

  static WebViewSettings _setOverScrollMode(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(overScrollMode: value);

  ZorphyLens<WebViewSettings, bool?> get networkAvailable =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.networkAvailablePointer,
        get: _getNetworkAvailable,
        set: _setNetworkAvailable,
      );

  static bool? _getNetworkAvailable(WebViewSettings root) =>
      root.networkAvailable;

  static WebViewSettings _setNetworkAvailable(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(networkAvailable: value);

  ZorphyLens<WebViewSettings, String?> get scrollBarStyle =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.scrollBarStylePointer,
        get: _getScrollBarStyle,
        set: _setScrollBarStyle,
      );

  static String? _getScrollBarStyle(WebViewSettings root) =>
      root.scrollBarStyle;

  static WebViewSettings _setScrollBarStyle(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(scrollBarStyle: value);

  ZorphyLens<WebViewSettings, String?> get verticalScrollbarPosition =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.verticalScrollbarPositionPointer,
        get: _getVerticalScrollbarPosition,
        set: _setVerticalScrollbarPosition,
      );

  static String? _getVerticalScrollbarPosition(WebViewSettings root) =>
      root.verticalScrollbarPosition;

  static WebViewSettings _setVerticalScrollbarPosition(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(verticalScrollbarPosition: value);

  ZorphyLens<WebViewSettings, int?> get scrollBarDefaultDelayBeforeFade =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.scrollBarDefaultDelayBeforeFadePointer,
        get: _getScrollBarDefaultDelayBeforeFade,
        set: _setScrollBarDefaultDelayBeforeFade,
      );

  static int? _getScrollBarDefaultDelayBeforeFade(WebViewSettings root) =>
      root.scrollBarDefaultDelayBeforeFade;

  static WebViewSettings _setScrollBarDefaultDelayBeforeFade(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarDefaultDelayBeforeFade: value);

  ZorphyLens<WebViewSettings, bool?> get scrollbarFadingEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.scrollbarFadingEnabledPointer,
        get: _getScrollbarFadingEnabled,
        set: _setScrollbarFadingEnabled,
      );

  static bool? _getScrollbarFadingEnabled(WebViewSettings root) =>
      root.scrollbarFadingEnabled;

  static WebViewSettings _setScrollbarFadingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(scrollbarFadingEnabled: value);

  ZorphyLens<WebViewSettings, int?> get scrollBarFadeDuration =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.scrollBarFadeDurationPointer,
        get: _getScrollBarFadeDuration,
        set: _setScrollBarFadeDuration,
      );

  static int? _getScrollBarFadeDuration(WebViewSettings root) =>
      root.scrollBarFadeDuration;

  static WebViewSettings _setScrollBarFadeDuration(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarFadeDuration: value);

  ZorphyLens<WebViewSettings, String?> get rendererPriorityPolicy =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.rendererPriorityPolicyPointer,
        get: _getRendererPriorityPolicy,
        set: _setRendererPriorityPolicy,
      );

  static String? _getRendererPriorityPolicy(WebViewSettings root) =>
      root.rendererPriorityPolicy;

  static WebViewSettings _setRendererPriorityPolicy(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(rendererPriorityPolicy: value);

  ZorphyLens<WebViewSettings, bool?> get disableDefaultErrorPage =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disableDefaultErrorPagePointer,
        get: _getDisableDefaultErrorPage,
        set: _setDisableDefaultErrorPage,
      );

  static bool? _getDisableDefaultErrorPage(WebViewSettings root) =>
      root.disableDefaultErrorPage;

  static WebViewSettings _setDisableDefaultErrorPage(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableDefaultErrorPage: value);

  ZorphyLens<WebViewSettings, int?> get verticalScrollbarThumbColor =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.verticalScrollbarThumbColorPointer,
        get: _getVerticalScrollbarThumbColor,
        set: _setVerticalScrollbarThumbColor,
      );

  static int? _getVerticalScrollbarThumbColor(WebViewSettings root) =>
      root.verticalScrollbarThumbColor;

  static WebViewSettings _setVerticalScrollbarThumbColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(verticalScrollbarThumbColor: value);

  ZorphyLens<WebViewSettings, int?> get verticalScrollbarTrackColor =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.verticalScrollbarTrackColorPointer,
        get: _getVerticalScrollbarTrackColor,
        set: _setVerticalScrollbarTrackColor,
      );

  static int? _getVerticalScrollbarTrackColor(WebViewSettings root) =>
      root.verticalScrollbarTrackColor;

  static WebViewSettings _setVerticalScrollbarTrackColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(verticalScrollbarTrackColor: value);

  ZorphyLens<WebViewSettings, int?> get horizontalScrollbarThumbColor =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.horizontalScrollbarThumbColorPointer,
        get: _getHorizontalScrollbarThumbColor,
        set: _setHorizontalScrollbarThumbColor,
      );

  static int? _getHorizontalScrollbarThumbColor(WebViewSettings root) =>
      root.horizontalScrollbarThumbColor;

  static WebViewSettings _setHorizontalScrollbarThumbColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(horizontalScrollbarThumbColor: value);

  ZorphyLens<WebViewSettings, int?> get horizontalScrollbarTrackColor =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.horizontalScrollbarTrackColorPointer,
        get: _getHorizontalScrollbarTrackColor,
        set: _setHorizontalScrollbarTrackColor,
      );

  static int? _getHorizontalScrollbarTrackColor(WebViewSettings root) =>
      root.horizontalScrollbarTrackColor;

  static WebViewSettings _setHorizontalScrollbarTrackColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(horizontalScrollbarTrackColor: value);

  ZorphyLens<WebViewSettings, bool?> get algorithmicDarkeningAllowed =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.algorithmicDarkeningAllowedPointer,
        get: _getAlgorithmicDarkeningAllowed,
        set: _setAlgorithmicDarkeningAllowed,
      );

  static bool? _getAlgorithmicDarkeningAllowed(WebViewSettings root) =>
      root.algorithmicDarkeningAllowed;

  static WebViewSettings _setAlgorithmicDarkeningAllowed(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(algorithmicDarkeningAllowed: value);

  ZorphyLens<WebViewSettings, bool?> get paymentRequestEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.paymentRequestEnabledPointer,
        get: _getPaymentRequestEnabled,
        set: _setPaymentRequestEnabled,
      );

  static bool? _getPaymentRequestEnabled(WebViewSettings root) =>
      root.paymentRequestEnabled;

  static WebViewSettings _setPaymentRequestEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(paymentRequestEnabled: value);

  ZorphyLens<WebViewSettings, String?> get webAuthenticationSupport =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.webAuthenticationSupportPointer,
        get: _getWebAuthenticationSupport,
        set: _setWebAuthenticationSupport,
      );

  static String? _getWebAuthenticationSupport(WebViewSettings root) =>
      root.webAuthenticationSupport;

  static WebViewSettings _setWebAuthenticationSupport(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(webAuthenticationSupport: value);

  ZorphyLens<WebViewSettings, bool?>
  get enterpriseAuthenticationAppLinkPolicyEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path:
            WebViewSettings.enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        get: _getEnterpriseAuthenticationAppLinkPolicyEnabled,
        set: _setEnterpriseAuthenticationAppLinkPolicyEnabled,
      );

  static bool? _getEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettings root,
  ) => root.enterpriseAuthenticationAppLinkPolicyEnabled;

  static WebViewSettings _setEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(enterpriseAuthenticationAppLinkPolicyEnabled: value);

  ZorphyLens<WebViewSettings, String?> get defaultVideoPoster =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.defaultVideoPosterPointer,
        get: _getDefaultVideoPoster,
        set: _setDefaultVideoPoster,
      );

  static String? _getDefaultVideoPoster(WebViewSettings root) =>
      root.defaultVideoPoster;

  static WebViewSettings _setDefaultVideoPoster(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(defaultVideoPoster: value);

  ZorphyLens<WebViewSettings, List<String>?>
  get requestedWithHeaderOriginAllowList =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.requestedWithHeaderOriginAllowListPointer,
        get: _getRequestedWithHeaderOriginAllowList,
        set: _setRequestedWithHeaderOriginAllowList,
      );

  static List<String>? _getRequestedWithHeaderOriginAllowList(
    WebViewSettings root,
  ) => root.requestedWithHeaderOriginAllowList;

  static WebViewSettings _setRequestedWithHeaderOriginAllowList(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(requestedWithHeaderOriginAllowList: value);

  ZorphyLens<WebViewSettings, bool?> get disallowOverScroll =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disallowOverScrollPointer,
        get: _getDisallowOverScroll,
        set: _setDisallowOverScroll,
      );

  static bool? _getDisallowOverScroll(WebViewSettings root) =>
      root.disallowOverScroll;

  static WebViewSettings _setDisallowOverScroll(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disallowOverScroll: value);

  ZorphyLens<WebViewSettings, bool?> get enableViewportScale =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.enableViewportScalePointer,
        get: _getEnableViewportScale,
        set: _setEnableViewportScale,
      );

  static bool? _getEnableViewportScale(WebViewSettings root) =>
      root.enableViewportScale;

  static WebViewSettings _setEnableViewportScale(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(enableViewportScale: value);

  ZorphyLens<WebViewSettings, bool?> get suppressesIncrementalRendering =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.suppressesIncrementalRenderingPointer,
        get: _getSuppressesIncrementalRendering,
        set: _setSuppressesIncrementalRendering,
      );

  static bool? _getSuppressesIncrementalRendering(WebViewSettings root) =>
      root.suppressesIncrementalRendering;

  static WebViewSettings _setSuppressesIncrementalRendering(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(suppressesIncrementalRendering: value);

  ZorphyLens<WebViewSettings, bool?> get allowsAirPlayForMediaPlayback =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowsAirPlayForMediaPlaybackPointer,
        get: _getAllowsAirPlayForMediaPlayback,
        set: _setAllowsAirPlayForMediaPlayback,
      );

  static bool? _getAllowsAirPlayForMediaPlayback(WebViewSettings root) =>
      root.allowsAirPlayForMediaPlayback;

  static WebViewSettings _setAllowsAirPlayForMediaPlayback(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsAirPlayForMediaPlayback: value);

  ZorphyLens<WebViewSettings, bool?> get allowsBackForwardNavigationGestures =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowsBackForwardNavigationGesturesPointer,
        get: _getAllowsBackForwardNavigationGestures,
        set: _setAllowsBackForwardNavigationGestures,
      );

  static bool? _getAllowsBackForwardNavigationGestures(WebViewSettings root) =>
      root.allowsBackForwardNavigationGestures;

  static WebViewSettings _setAllowsBackForwardNavigationGestures(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsBackForwardNavigationGestures: value);

  ZorphyLens<WebViewSettings, bool?> get allowsLinkPreview =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowsLinkPreviewPointer,
        get: _getAllowsLinkPreview,
        set: _setAllowsLinkPreview,
      );

  static bool? _getAllowsLinkPreview(WebViewSettings root) =>
      root.allowsLinkPreview;

  static WebViewSettings _setAllowsLinkPreview(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsLinkPreview: value);

  ZorphyLens<WebViewSettings, bool?> get ignoresViewportScaleLimits =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.ignoresViewportScaleLimitsPointer,
        get: _getIgnoresViewportScaleLimits,
        set: _setIgnoresViewportScaleLimits,
      );

  static bool? _getIgnoresViewportScaleLimits(WebViewSettings root) =>
      root.ignoresViewportScaleLimits;

  static WebViewSettings _setIgnoresViewportScaleLimits(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(ignoresViewportScaleLimits: value);

  ZorphyLens<WebViewSettings, bool?> get allowsInlineMediaPlayback =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowsInlineMediaPlaybackPointer,
        get: _getAllowsInlineMediaPlayback,
        set: _setAllowsInlineMediaPlayback,
      );

  static bool? _getAllowsInlineMediaPlayback(WebViewSettings root) =>
      root.allowsInlineMediaPlayback;

  static WebViewSettings _setAllowsInlineMediaPlayback(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsInlineMediaPlayback: value);

  ZorphyLens<WebViewSettings, bool?> get allowsPictureInPictureMediaPlayback =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowsPictureInPictureMediaPlaybackPointer,
        get: _getAllowsPictureInPictureMediaPlayback,
        set: _setAllowsPictureInPictureMediaPlayback,
      );

  static bool? _getAllowsPictureInPictureMediaPlayback(WebViewSettings root) =>
      root.allowsPictureInPictureMediaPlayback;

  static WebViewSettings _setAllowsPictureInPictureMediaPlayback(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsPictureInPictureMediaPlayback: value);

  ZorphyLens<WebViewSettings, bool?> get isFraudulentWebsiteWarningEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isFraudulentWebsiteWarningEnabledPointer,
        get: _getIsFraudulentWebsiteWarningEnabled,
        set: _setIsFraudulentWebsiteWarningEnabled,
      );

  static bool? _getIsFraudulentWebsiteWarningEnabled(WebViewSettings root) =>
      root.isFraudulentWebsiteWarningEnabled;

  static WebViewSettings _setIsFraudulentWebsiteWarningEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isFraudulentWebsiteWarningEnabled: value);

  ZorphyLens<WebViewSettings, String?> get selectionGranularity =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.selectionGranularityPointer,
        get: _getSelectionGranularity,
        set: _setSelectionGranularity,
      );

  static String? _getSelectionGranularity(WebViewSettings root) =>
      root.selectionGranularity;

  static WebViewSettings _setSelectionGranularity(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(selectionGranularity: value);

  ZorphyLens<WebViewSettings, List<String>?> get dataDetectorTypes =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.dataDetectorTypesPointer,
        get: _getDataDetectorTypes,
        set: _setDataDetectorTypes,
      );

  static List<String>? _getDataDetectorTypes(WebViewSettings root) =>
      root.dataDetectorTypes;

  static WebViewSettings _setDataDetectorTypes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(dataDetectorTypes: value);

  ZorphyLens<WebViewSettings, bool?> get sharedCookiesEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.sharedCookiesEnabledPointer,
        get: _getSharedCookiesEnabled,
        set: _setSharedCookiesEnabled,
      );

  static bool? _getSharedCookiesEnabled(WebViewSettings root) =>
      root.sharedCookiesEnabled;

  static WebViewSettings _setSharedCookiesEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(sharedCookiesEnabled: value);

  ZorphyLens<WebViewSettings, bool?>
  get automaticallyAdjustsScrollIndicatorInsets =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.automaticallyAdjustsScrollIndicatorInsetsPointer,
        get: _getAutomaticallyAdjustsScrollIndicatorInsets,
        set: _setAutomaticallyAdjustsScrollIndicatorInsets,
      );

  static bool? _getAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettings root,
  ) => root.automaticallyAdjustsScrollIndicatorInsets;

  static WebViewSettings _setAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(automaticallyAdjustsScrollIndicatorInsets: value);

  ZorphyLens<WebViewSettings, bool?> get accessibilityIgnoresInvertColors =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.accessibilityIgnoresInvertColorsPointer,
        get: _getAccessibilityIgnoresInvertColors,
        set: _setAccessibilityIgnoresInvertColors,
      );

  static bool? _getAccessibilityIgnoresInvertColors(WebViewSettings root) =>
      root.accessibilityIgnoresInvertColors;

  static WebViewSettings _setAccessibilityIgnoresInvertColors(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(accessibilityIgnoresInvertColors: value);

  ZorphyLens<WebViewSettings, String?> get decelerationRate =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.decelerationRatePointer,
        get: _getDecelerationRate,
        set: _setDecelerationRate,
      );

  static String? _getDecelerationRate(WebViewSettings root) =>
      root.decelerationRate;

  static WebViewSettings _setDecelerationRate(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(decelerationRate: value);

  ZorphyLens<WebViewSettings, bool?> get alwaysBounceVertical =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.alwaysBounceVerticalPointer,
        get: _getAlwaysBounceVertical,
        set: _setAlwaysBounceVertical,
      );

  static bool? _getAlwaysBounceVertical(WebViewSettings root) =>
      root.alwaysBounceVertical;

  static WebViewSettings _setAlwaysBounceVertical(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceVertical: value);

  ZorphyLens<WebViewSettings, bool?> get alwaysBounceHorizontal =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.alwaysBounceHorizontalPointer,
        get: _getAlwaysBounceHorizontal,
        set: _setAlwaysBounceHorizontal,
      );

  static bool? _getAlwaysBounceHorizontal(WebViewSettings root) =>
      root.alwaysBounceHorizontal;

  static WebViewSettings _setAlwaysBounceHorizontal(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceHorizontal: value);

  ZorphyLens<WebViewSettings, bool?> get bouncesHorizontally =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.bouncesHorizontallyPointer,
        get: _getBouncesHorizontally,
        set: _setBouncesHorizontally,
      );

  static bool? _getBouncesHorizontally(WebViewSettings root) =>
      root.bouncesHorizontally;

  static WebViewSettings _setBouncesHorizontally(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesHorizontally: value);

  ZorphyLens<WebViewSettings, bool?> get bouncesVertically =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.bouncesVerticallyPointer,
        get: _getBouncesVertically,
        set: _setBouncesVertically,
      );

  static bool? _getBouncesVertically(WebViewSettings root) =>
      root.bouncesVertically;

  static WebViewSettings _setBouncesVertically(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesVertically: value);

  ZorphyLens<WebViewSettings, bool?> get scrollsToTop =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.scrollsToTopPointer,
        get: _getScrollsToTop,
        set: _setScrollsToTop,
      );

  static bool? _getScrollsToTop(WebViewSettings root) => root.scrollsToTop;

  static WebViewSettings _setScrollsToTop(WebViewSettings root, bool? value) =>
      root.copyWith(scrollsToTop: value);

  ZorphyLens<WebViewSettings, bool?> get isPagingEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isPagingEnabledPointer,
        get: _getIsPagingEnabled,
        set: _setIsPagingEnabled,
      );

  static bool? _getIsPagingEnabled(WebViewSettings root) =>
      root.isPagingEnabled;

  static WebViewSettings _setIsPagingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isPagingEnabled: value);

  ZorphyLens<WebViewSettings, double?> get maximumZoomScale =>
      const ZorphyLens<WebViewSettings, double?>(
        path: WebViewSettings.maximumZoomScalePointer,
        get: _getMaximumZoomScale,
        set: _setMaximumZoomScale,
      );

  static double? _getMaximumZoomScale(WebViewSettings root) =>
      root.maximumZoomScale;

  static WebViewSettings _setMaximumZoomScale(
    WebViewSettings root,
    double? value,
  ) => root.copyWith(maximumZoomScale: value);

  ZorphyLens<WebViewSettings, double?> get minimumZoomScale =>
      const ZorphyLens<WebViewSettings, double?>(
        path: WebViewSettings.minimumZoomScalePointer,
        get: _getMinimumZoomScale,
        set: _setMinimumZoomScale,
      );

  static double? _getMinimumZoomScale(WebViewSettings root) =>
      root.minimumZoomScale;

  static WebViewSettings _setMinimumZoomScale(
    WebViewSettings root,
    double? value,
  ) => root.copyWith(minimumZoomScale: value);

  ZorphyLens<WebViewSettings, String?> get contentInsetAdjustmentBehavior =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.contentInsetAdjustmentBehaviorPointer,
        get: _getContentInsetAdjustmentBehavior,
        set: _setContentInsetAdjustmentBehavior,
      );

  static String? _getContentInsetAdjustmentBehavior(WebViewSettings root) =>
      root.contentInsetAdjustmentBehavior;

  static WebViewSettings _setContentInsetAdjustmentBehavior(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(contentInsetAdjustmentBehavior: value);

  ZorphyLens<WebViewSettings, bool?> get isDirectionalLockEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isDirectionalLockEnabledPointer,
        get: _getIsDirectionalLockEnabled,
        set: _setIsDirectionalLockEnabled,
      );

  static bool? _getIsDirectionalLockEnabled(WebViewSettings root) =>
      root.isDirectionalLockEnabled;

  static WebViewSettings _setIsDirectionalLockEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isDirectionalLockEnabled: value);

  ZorphyLens<WebViewSettings, String?> get mediaType =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.mediaTypePointer,
        get: _getMediaType,
        set: _setMediaType,
      );

  static String? _getMediaType(WebViewSettings root) => root.mediaType;

  static WebViewSettings _setMediaType(WebViewSettings root, String? value) =>
      root.copyWith(mediaType: value);

  ZorphyLens<WebViewSettings, double?> get pageZoom =>
      const ZorphyLens<WebViewSettings, double?>(
        path: WebViewSettings.pageZoomPointer,
        get: _getPageZoom,
        set: _setPageZoom,
      );

  static double? _getPageZoom(WebViewSettings root) => root.pageZoom;

  static WebViewSettings _setPageZoom(WebViewSettings root, double? value) =>
      root.copyWith(pageZoom: value);

  ZorphyLens<WebViewSettings, bool?> get limitsNavigationsToAppBoundDomains =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.limitsNavigationsToAppBoundDomainsPointer,
        get: _getLimitsNavigationsToAppBoundDomains,
        set: _setLimitsNavigationsToAppBoundDomains,
      );

  static bool? _getLimitsNavigationsToAppBoundDomains(WebViewSettings root) =>
      root.limitsNavigationsToAppBoundDomains;

  static WebViewSettings _setLimitsNavigationsToAppBoundDomains(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(limitsNavigationsToAppBoundDomains: value);

  ZorphyLens<WebViewSettings, bool?> get useOnNavigationResponse =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useOnNavigationResponsePointer,
        get: _getUseOnNavigationResponse,
        set: _setUseOnNavigationResponse,
      );

  static bool? _getUseOnNavigationResponse(WebViewSettings root) =>
      root.useOnNavigationResponse;

  static WebViewSettings _setUseOnNavigationResponse(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnNavigationResponse: value);

  ZorphyLens<WebViewSettings, bool?> get applePayAPIEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.applePayAPIEnabledPointer,
        get: _getApplePayAPIEnabled,
        set: _setApplePayAPIEnabled,
      );

  static bool? _getApplePayAPIEnabled(WebViewSettings root) =>
      root.applePayAPIEnabled;

  static WebViewSettings _setApplePayAPIEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(applePayAPIEnabled: value);

  ZorphyLens<WebViewSettings, String?> get allowingReadAccessTo =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.allowingReadAccessToPointer,
        get: _getAllowingReadAccessTo,
        set: _setAllowingReadAccessTo,
      );

  static String? _getAllowingReadAccessTo(WebViewSettings root) =>
      root.allowingReadAccessTo;

  static WebViewSettings _setAllowingReadAccessTo(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(allowingReadAccessTo: value);

  ZorphyLens<WebViewSettings, bool?> get disableLongPressContextMenuOnLinks =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disableLongPressContextMenuOnLinksPointer,
        get: _getDisableLongPressContextMenuOnLinks,
        set: _setDisableLongPressContextMenuOnLinks,
      );

  static bool? _getDisableLongPressContextMenuOnLinks(WebViewSettings root) =>
      root.disableLongPressContextMenuOnLinks;

  static WebViewSettings _setDisableLongPressContextMenuOnLinks(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableLongPressContextMenuOnLinks: value);

  ZorphyLens<WebViewSettings, bool?> get disableInputAccessoryView =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.disableInputAccessoryViewPointer,
        get: _getDisableInputAccessoryView,
        set: _setDisableInputAccessoryView,
      );

  static bool? _getDisableInputAccessoryView(WebViewSettings root) =>
      root.disableInputAccessoryView;

  static WebViewSettings _setDisableInputAccessoryView(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableInputAccessoryView: value);

  ZorphyLens<WebViewSettings, int?> get underPageBackgroundColor =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.underPageBackgroundColorPointer,
        get: _getUnderPageBackgroundColor,
        set: _setUnderPageBackgroundColor,
      );

  static int? _getUnderPageBackgroundColor(WebViewSettings root) =>
      root.underPageBackgroundColor;

  static WebViewSettings _setUnderPageBackgroundColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(underPageBackgroundColor: value);

  ZorphyLens<WebViewSettings, bool?> get isTextInteractionEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isTextInteractionEnabledPointer,
        get: _getIsTextInteractionEnabled,
        set: _setIsTextInteractionEnabled,
      );

  static bool? _getIsTextInteractionEnabled(WebViewSettings root) =>
      root.isTextInteractionEnabled;

  static WebViewSettings _setIsTextInteractionEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isTextInteractionEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get isSiteSpecificQuirksModeEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isSiteSpecificQuirksModeEnabledPointer,
        get: _getIsSiteSpecificQuirksModeEnabled,
        set: _setIsSiteSpecificQuirksModeEnabled,
      );

  static bool? _getIsSiteSpecificQuirksModeEnabled(WebViewSettings root) =>
      root.isSiteSpecificQuirksModeEnabled;

  static WebViewSettings _setIsSiteSpecificQuirksModeEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isSiteSpecificQuirksModeEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get upgradeKnownHostsToHTTPS =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.upgradeKnownHostsToHTTPSPointer,
        get: _getUpgradeKnownHostsToHTTPS,
        set: _setUpgradeKnownHostsToHTTPS,
      );

  static bool? _getUpgradeKnownHostsToHTTPS(WebViewSettings root) =>
      root.upgradeKnownHostsToHTTPS;

  static WebViewSettings _setUpgradeKnownHostsToHTTPS(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(upgradeKnownHostsToHTTPS: value);

  ZorphyLens<WebViewSettings, bool?> get isElementFullscreenEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isElementFullscreenEnabledPointer,
        get: _getIsElementFullscreenEnabled,
        set: _setIsElementFullscreenEnabled,
      );

  static bool? _getIsElementFullscreenEnabled(WebViewSettings root) =>
      root.isElementFullscreenEnabled;

  static WebViewSettings _setIsElementFullscreenEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isElementFullscreenEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get isFindInteractionEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isFindInteractionEnabledPointer,
        get: _getIsFindInteractionEnabled,
        set: _setIsFindInteractionEnabled,
      );

  static bool? _getIsFindInteractionEnabled(WebViewSettings root) =>
      root.isFindInteractionEnabled;

  static WebViewSettings _setIsFindInteractionEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isFindInteractionEnabled: value);

  ZorphyLens<WebViewSettings, String?> get minimumViewportInset =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.minimumViewportInsetPointer,
        get: _getMinimumViewportInset,
        set: _setMinimumViewportInset,
      );

  static String? _getMinimumViewportInset(WebViewSettings root) =>
      root.minimumViewportInset;

  static WebViewSettings _setMinimumViewportInset(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(minimumViewportInset: value);

  ZorphyLens<WebViewSettings, String?> get maximumViewportInset =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.maximumViewportInsetPointer,
        get: _getMaximumViewportInset,
        set: _setMaximumViewportInset,
      );

  static String? _getMaximumViewportInset(WebViewSettings root) =>
      root.maximumViewportInset;

  static WebViewSettings _setMaximumViewportInset(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(maximumViewportInset: value);

  ZorphyLens<WebViewSettings, bool?> get isInspectable =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.isInspectablePointer,
        get: _getIsInspectable,
        set: _setIsInspectable,
      );

  static bool? _getIsInspectable(WebViewSettings root) => root.isInspectable;

  static WebViewSettings _setIsInspectable(WebViewSettings root, bool? value) =>
      root.copyWith(isInspectable: value);

  ZorphyLens<WebViewSettings, bool?> get shouldPrintBackgrounds =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.shouldPrintBackgroundsPointer,
        get: _getShouldPrintBackgrounds,
        set: _setShouldPrintBackgrounds,
      );

  static bool? _getShouldPrintBackgrounds(WebViewSettings root) =>
      root.shouldPrintBackgrounds;

  static WebViewSettings _setShouldPrintBackgrounds(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(shouldPrintBackgrounds: value);

  ZorphyLens<WebViewSettings, bool?> get allowBackgroundAudioPlaying =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.allowBackgroundAudioPlayingPointer,
        get: _getAllowBackgroundAudioPlaying,
        set: _setAllowBackgroundAudioPlaying,
      );

  static bool? _getAllowBackgroundAudioPlaying(WebViewSettings root) =>
      root.allowBackgroundAudioPlaying;

  static WebViewSettings _setAllowBackgroundAudioPlaying(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowBackgroundAudioPlaying: value);

  ZorphyLens<WebViewSettings, String?> get webViewAssetLoader =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.webViewAssetLoaderPointer,
        get: _getWebViewAssetLoader,
        set: _setWebViewAssetLoader,
      );

  static String? _getWebViewAssetLoader(WebViewSettings root) =>
      root.webViewAssetLoader;

  static WebViewSettings _setWebViewAssetLoader(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(webViewAssetLoader: value);

  ZorphyLens<WebViewSettings, String?> get iframeAllow =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.iframeAllowPointer,
        get: _getIframeAllow,
        set: _setIframeAllow,
      );

  static String? _getIframeAllow(WebViewSettings root) => root.iframeAllow;

  static WebViewSettings _setIframeAllow(WebViewSettings root, String? value) =>
      root.copyWith(iframeAllow: value);

  ZorphyLens<WebViewSettings, bool?> get iframeAllowFullscreen =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.iframeAllowFullscreenPointer,
        get: _getIframeAllowFullscreen,
        set: _setIframeAllowFullscreen,
      );

  static bool? _getIframeAllowFullscreen(WebViewSettings root) =>
      root.iframeAllowFullscreen;

  static WebViewSettings _setIframeAllowFullscreen(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(iframeAllowFullscreen: value);

  ZorphyLens<WebViewSettings, String?> get iframeSandbox =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.iframeSandboxPointer,
        get: _getIframeSandbox,
        set: _setIframeSandbox,
      );

  static String? _getIframeSandbox(WebViewSettings root) => root.iframeSandbox;

  static WebViewSettings _setIframeSandbox(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(iframeSandbox: value);

  ZorphyLens<WebViewSettings, String?> get iframeReferrerPolicy =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.iframeReferrerPolicyPointer,
        get: _getIframeReferrerPolicy,
        set: _setIframeReferrerPolicy,
      );

  static String? _getIframeReferrerPolicy(WebViewSettings root) =>
      root.iframeReferrerPolicy;

  static WebViewSettings _setIframeReferrerPolicy(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(iframeReferrerPolicy: value);

  ZorphyLens<WebViewSettings, String?> get iframeName =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.iframeNamePointer,
        get: _getIframeName,
        set: _setIframeName,
      );

  static String? _getIframeName(WebViewSettings root) => root.iframeName;

  static WebViewSettings _setIframeName(WebViewSettings root, String? value) =>
      root.copyWith(iframeName: value);

  ZorphyLens<WebViewSettings, String?> get iframeCsp =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.iframeCspPointer,
        get: _getIframeCsp,
        set: _setIframeCsp,
      );

  static String? _getIframeCsp(WebViewSettings root) => root.iframeCsp;

  static WebViewSettings _setIframeCsp(WebViewSettings root, String? value) =>
      root.copyWith(iframeCsp: value);

  ZorphyLens<WebViewSettings, bool?> get dismissDialogues =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.dismissDialoguesPointer,
        get: _getDismissDialogues,
        set: _setDismissDialogues,
      );

  static bool? _getDismissDialogues(WebViewSettings root) =>
      root.dismissDialogues;

  static WebViewSettings _setDismissDialogues(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(dismissDialogues: value);

  ZorphyLens<WebViewSettings, bool?> get consoleLogEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.consoleLogEnabledPointer,
        get: _getConsoleLogEnabled,
        set: _setConsoleLogEnabled,
      );

  static bool? _getConsoleLogEnabled(WebViewSettings root) =>
      root.consoleLogEnabled;

  static WebViewSettings _setConsoleLogEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(consoleLogEnabled: value);

  ZorphyLens<WebViewSettings, bool?> get passkeyBridgeEnabled =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.passkeyBridgeEnabledPointer,
        get: _getPasskeyBridgeEnabled,
        set: _setPasskeyBridgeEnabled,
      );

  static bool? _getPasskeyBridgeEnabled(WebViewSettings root) =>
      root.passkeyBridgeEnabled;

  static WebViewSettings _setPasskeyBridgeEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(passkeyBridgeEnabled: value);

  ZorphyLens<WebViewSettings, List<String>?> get insetsForWebContentToIgnore =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.insetsForWebContentToIgnorePointer,
        get: _getInsetsForWebContentToIgnore,
        set: _setInsetsForWebContentToIgnore,
      );

  static List<String>? _getInsetsForWebContentToIgnore(WebViewSettings root) =>
      root.insetsForWebContentToIgnore;

  static WebViewSettings _setInsetsForWebContentToIgnore(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(insetsForWebContentToIgnore: value);

  ZorphyLens<WebViewSettings, bool?> get useNetworkCapture =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.useNetworkCapturePointer,
        get: _getUseNetworkCapture,
        set: _setUseNetworkCapture,
      );

  static bool? _getUseNetworkCapture(WebViewSettings root) =>
      root.useNetworkCapture;

  static WebViewSettings _setUseNetworkCapture(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useNetworkCapture: value);

  ZorphyLens<WebViewSettings, int?> get networkCaptureMaxBodySize =>
      const ZorphyLens<WebViewSettings, int?>(
        path: WebViewSettings.networkCaptureMaxBodySizePointer,
        get: _getNetworkCaptureMaxBodySize,
        set: _setNetworkCaptureMaxBodySize,
      );

  static int? _getNetworkCaptureMaxBodySize(WebViewSettings root) =>
      root.networkCaptureMaxBodySize;

  static WebViewSettings _setNetworkCaptureMaxBodySize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(networkCaptureMaxBodySize: value);

  ZorphyLens<WebViewSettings, bool?> get networkCaptureBodies =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.networkCaptureBodiesPointer,
        get: _getNetworkCaptureBodies,
        set: _setNetworkCaptureBodies,
      );

  static bool? _getNetworkCaptureBodies(WebViewSettings root) =>
      root.networkCaptureBodies;

  static WebViewSettings _setNetworkCaptureBodies(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBodies: value);

  ZorphyLens<WebViewSettings, bool?> get networkCaptureBinaryBodies =>
      const ZorphyLens<WebViewSettings, bool?>(
        path: WebViewSettings.networkCaptureBinaryBodiesPointer,
        get: _getNetworkCaptureBinaryBodies,
        set: _setNetworkCaptureBinaryBodies,
      );

  static bool? _getNetworkCaptureBinaryBodies(WebViewSettings root) =>
      root.networkCaptureBinaryBodies;

  static WebViewSettings _setNetworkCaptureBinaryBodies(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBinaryBodies: value);

  ZorphyLens<WebViewSettings, List<String>?> get networkCaptureUrlPatterns =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.networkCaptureUrlPatternsPointer,
        get: _getNetworkCaptureUrlPatterns,
        set: _setNetworkCaptureUrlPatterns,
      );

  static List<String>? _getNetworkCaptureUrlPatterns(WebViewSettings root) =>
      root.networkCaptureUrlPatterns;

  static WebViewSettings _setNetworkCaptureUrlPatterns(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureUrlPatterns: value);

  ZorphyLens<WebViewSettings, String?> get networkCaptureUrlPatternType =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.networkCaptureUrlPatternTypePointer,
        get: _getNetworkCaptureUrlPatternType,
        set: _setNetworkCaptureUrlPatternType,
      );

  static String? _getNetworkCaptureUrlPatternType(WebViewSettings root) =>
      root.networkCaptureUrlPatternType;

  static WebViewSettings _setNetworkCaptureUrlPatternType(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(networkCaptureUrlPatternType: value);

  ZorphyLens<WebViewSettings, List<String>?> get networkCaptureResourceTypes =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.networkCaptureResourceTypesPointer,
        get: _getNetworkCaptureResourceTypes,
        set: _setNetworkCaptureResourceTypes,
      );

  static List<String>? _getNetworkCaptureResourceTypes(WebViewSettings root) =>
      root.networkCaptureResourceTypes;

  static WebViewSettings _setNetworkCaptureResourceTypes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureResourceTypes: value);

  ZorphyLens<WebViewSettings, List<String>?> get networkCaptureMimeTypes =>
      const ZorphyLens<WebViewSettings, List<String>?>(
        path: WebViewSettings.networkCaptureMimeTypesPointer,
        get: _getNetworkCaptureMimeTypes,
        set: _setNetworkCaptureMimeTypes,
      );

  static List<String>? _getNetworkCaptureMimeTypes(WebViewSettings root) =>
      root.networkCaptureMimeTypes;

  static WebViewSettings _setNetworkCaptureMimeTypes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureMimeTypes: value);

  ZorphyLens<WebViewSettings, String?> get networkCapture =>
      const ZorphyLens<WebViewSettings, String?>(
        path: WebViewSettings.networkCapturePointer,
        get: _getNetworkCapture,
        set: _setNetworkCapture,
      );

  static String? _getNetworkCapture(WebViewSettings root) =>
      root.networkCapture;

  static WebViewSettings _setNetworkCapture(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(networkCapture: value);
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

  static const ZorphyField<WebViewSettings, bool?> useShouldOverrideUrlLoading =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useShouldOverrideUrlLoading',
        jsonKey: 'useShouldOverrideUrlLoading',
        pointer: WebViewSettings.useShouldOverrideUrlLoadingPointer,
        get: _getUseShouldOverrideUrlLoading,
        set: _setUseShouldOverrideUrlLoading,
      );

  static const ZorphyField<WebViewSettings, bool?> useOnLoadResource =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useOnLoadResource',
        jsonKey: 'useOnLoadResource',
        pointer: WebViewSettings.useOnLoadResourcePointer,
        get: _getUseOnLoadResource,
        set: _setUseOnLoadResource,
      );

  static const ZorphyField<WebViewSettings, bool?> useOnDownloadStart =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useOnDownloadStart',
        jsonKey: 'useOnDownloadStart',
        pointer: WebViewSettings.useOnDownloadStartPointer,
        get: _getUseOnDownloadStart,
        set: _setUseOnDownloadStart,
      );

  static const ZorphyField<WebViewSettings, String?>
  applicationNameForUserAgent = ZorphyField<WebViewSettings, String?>(
    name: 'applicationNameForUserAgent',
    jsonKey: 'applicationNameForUserAgent',
    pointer: WebViewSettings.applicationNameForUserAgentPointer,
    get: _getApplicationNameForUserAgent,
    set: _setApplicationNameForUserAgent,
  );

  static const ZorphyField<WebViewSettings, bool?>
  javaScriptCanOpenWindowsAutomatically = ZorphyField<WebViewSettings, bool?>(
    name: 'javaScriptCanOpenWindowsAutomatically',
    jsonKey: 'javaScriptCanOpenWindowsAutomatically',
    pointer: WebViewSettings.javaScriptCanOpenWindowsAutomaticallyPointer,
    get: _getJavaScriptCanOpenWindowsAutomatically,
    set: _setJavaScriptCanOpenWindowsAutomatically,
  );

  static const ZorphyField<WebViewSettings, int?> minimumFontSize =
      ZorphyField<WebViewSettings, int?>(
        name: 'minimumFontSize',
        jsonKey: 'minimumFontSize',
        pointer: WebViewSettings.minimumFontSizePointer,
        get: _getMinimumFontSize,
        set: _setMinimumFontSize,
      );

  static const ZorphyField<WebViewSettings, bool?> verticalScrollBarEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'verticalScrollBarEnabled',
        jsonKey: 'verticalScrollBarEnabled',
        pointer: WebViewSettings.verticalScrollBarEnabledPointer,
        get: _getVerticalScrollBarEnabled,
        set: _setVerticalScrollBarEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> horizontalScrollBarEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'horizontalScrollBarEnabled',
        jsonKey: 'horizontalScrollBarEnabled',
        pointer: WebViewSettings.horizontalScrollBarEnabledPointer,
        get: _getHorizontalScrollBarEnabled,
        set: _setHorizontalScrollBarEnabled,
      );

  static const ZorphyField<WebViewSettings, List<String>?>
  resourceCustomSchemes = ZorphyField<WebViewSettings, List<String>?>(
    name: 'resourceCustomSchemes',
    jsonKey: 'resourceCustomSchemes',
    pointer: WebViewSettings.resourceCustomSchemesPointer,
    get: _getResourceCustomSchemes,
    set: _setResourceCustomSchemes,
  );

  static const ZorphyField<WebViewSettings, List<String>?> contentBlockers =
      ZorphyField<WebViewSettings, List<String>?>(
        name: 'contentBlockers',
        jsonKey: 'contentBlockers',
        pointer: WebViewSettings.contentBlockersPointer,
        get: _getContentBlockers,
        set: _setContentBlockers,
      );

  static const ZorphyField<WebViewSettings, String?> preferredContentMode =
      ZorphyField<WebViewSettings, String?>(
        name: 'preferredContentMode',
        jsonKey: 'preferredContentMode',
        pointer: WebViewSettings.preferredContentModePointer,
        get: _getPreferredContentMode,
        set: _setPreferredContentMode,
      );

  static const ZorphyField<WebViewSettings, bool?>
  useShouldInterceptAjaxRequest = ZorphyField<WebViewSettings, bool?>(
    name: 'useShouldInterceptAjaxRequest',
    jsonKey: 'useShouldInterceptAjaxRequest',
    pointer: WebViewSettings.useShouldInterceptAjaxRequestPointer,
    get: _getUseShouldInterceptAjaxRequest,
    set: _setUseShouldInterceptAjaxRequest,
  );

  static const ZorphyField<WebViewSettings, bool?>
  interceptOnlyAsyncAjaxRequests = ZorphyField<WebViewSettings, bool?>(
    name: 'interceptOnlyAsyncAjaxRequests',
    jsonKey: 'interceptOnlyAsyncAjaxRequests',
    pointer: WebViewSettings.interceptOnlyAsyncAjaxRequestsPointer,
    get: _getInterceptOnlyAsyncAjaxRequests,
    set: _setInterceptOnlyAsyncAjaxRequests,
  );

  static const ZorphyField<WebViewSettings, bool?>
  useShouldInterceptFetchRequest = ZorphyField<WebViewSettings, bool?>(
    name: 'useShouldInterceptFetchRequest',
    jsonKey: 'useShouldInterceptFetchRequest',
    pointer: WebViewSettings.useShouldInterceptFetchRequestPointer,
    get: _getUseShouldInterceptFetchRequest,
    set: _setUseShouldInterceptFetchRequest,
  );

  static const ZorphyField<WebViewSettings, bool?> incognito =
      ZorphyField<WebViewSettings, bool?>(
        name: 'incognito',
        jsonKey: 'incognito',
        pointer: WebViewSettings.incognitoPointer,
        get: _getIncognito,
        set: _setIncognito,
      );

  static const ZorphyField<WebViewSettings, String?> persistentStoreIdentifier =
      ZorphyField<WebViewSettings, String?>(
        name: 'persistentStoreIdentifier',
        jsonKey: 'persistentStoreIdentifier',
        pointer: WebViewSettings.persistentStoreIdentifierPointer,
        get: _getPersistentStoreIdentifier,
        set: _setPersistentStoreIdentifier,
      );

  static const ZorphyField<WebViewSettings, bool?> cacheEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'cacheEnabled',
        jsonKey: 'cacheEnabled',
        pointer: WebViewSettings.cacheEnabledPointer,
        get: _getCacheEnabled,
        set: _setCacheEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> transparentBackground =
      ZorphyField<WebViewSettings, bool?>(
        name: 'transparentBackground',
        jsonKey: 'transparentBackground',
        pointer: WebViewSettings.transparentBackgroundPointer,
        get: _getTransparentBackground,
        set: _setTransparentBackground,
      );

  static const ZorphyField<WebViewSettings, bool?> disableVerticalScroll =
      ZorphyField<WebViewSettings, bool?>(
        name: 'disableVerticalScroll',
        jsonKey: 'disableVerticalScroll',
        pointer: WebViewSettings.disableVerticalScrollPointer,
        get: _getDisableVerticalScroll,
        set: _setDisableVerticalScroll,
      );

  static const ZorphyField<WebViewSettings, bool?> disableHorizontalScroll =
      ZorphyField<WebViewSettings, bool?>(
        name: 'disableHorizontalScroll',
        jsonKey: 'disableHorizontalScroll',
        pointer: WebViewSettings.disableHorizontalScrollPointer,
        get: _getDisableHorizontalScroll,
        set: _setDisableHorizontalScroll,
      );

  static const ZorphyField<WebViewSettings, bool?> disableContextMenu =
      ZorphyField<WebViewSettings, bool?>(
        name: 'disableContextMenu',
        jsonKey: 'disableContextMenu',
        pointer: WebViewSettings.disableContextMenuPointer,
        get: _getDisableContextMenu,
        set: _setDisableContextMenu,
      );

  static const ZorphyField<WebViewSettings, bool?> stylusHandwritingEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'stylusHandwritingEnabled',
        jsonKey: 'stylusHandwritingEnabled',
        pointer: WebViewSettings.stylusHandwritingEnabledPointer,
        get: _getStylusHandwritingEnabled,
        set: _setStylusHandwritingEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> allowFileAccessFromFileURLs =
      ZorphyField<WebViewSettings, bool?>(
        name: 'allowFileAccessFromFileURLs',
        jsonKey: 'allowFileAccessFromFileURLs',
        pointer: WebViewSettings.allowFileAccessFromFileURLsPointer,
        get: _getAllowFileAccessFromFileURLs,
        set: _setAllowFileAccessFromFileURLs,
      );

  static const ZorphyField<WebViewSettings, bool?>
  allowUniversalAccessFromFileURLs = ZorphyField<WebViewSettings, bool?>(
    name: 'allowUniversalAccessFromFileURLs',
    jsonKey: 'allowUniversalAccessFromFileURLs',
    pointer: WebViewSettings.allowUniversalAccessFromFileURLsPointer,
    get: _getAllowUniversalAccessFromFileURLs,
    set: _setAllowUniversalAccessFromFileURLs,
  );

  static const ZorphyField<WebViewSettings, bool?> builtInZoomControls =
      ZorphyField<WebViewSettings, bool?>(
        name: 'builtInZoomControls',
        jsonKey: 'builtInZoomControls',
        pointer: WebViewSettings.builtInZoomControlsPointer,
        get: _getBuiltInZoomControls,
        set: _setBuiltInZoomControls,
      );

  static const ZorphyField<WebViewSettings, bool?> displayZoomControls =
      ZorphyField<WebViewSettings, bool?>(
        name: 'displayZoomControls',
        jsonKey: 'displayZoomControls',
        pointer: WebViewSettings.displayZoomControlsPointer,
        get: _getDisplayZoomControls,
        set: _setDisplayZoomControls,
      );

  static const ZorphyField<WebViewSettings, bool?> databaseEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'databaseEnabled',
        jsonKey: 'databaseEnabled',
        pointer: WebViewSettings.databaseEnabledPointer,
        get: _getDatabaseEnabled,
        set: _setDatabaseEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> useWideViewPort =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useWideViewPort',
        jsonKey: 'useWideViewPort',
        pointer: WebViewSettings.useWideViewPortPointer,
        get: _getUseWideViewPort,
        set: _setUseWideViewPort,
      );

  static const ZorphyField<WebViewSettings, bool?> safeBrowsingEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'safeBrowsingEnabled',
        jsonKey: 'safeBrowsingEnabled',
        pointer: WebViewSettings.safeBrowsingEnabledPointer,
        get: _getSafeBrowsingEnabled,
        set: _setSafeBrowsingEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> allowContentAccess =
      ZorphyField<WebViewSettings, bool?>(
        name: 'allowContentAccess',
        jsonKey: 'allowContentAccess',
        pointer: WebViewSettings.allowContentAccessPointer,
        get: _getAllowContentAccess,
        set: _setAllowContentAccess,
      );

  static const ZorphyField<WebViewSettings, bool?> allowFileAccess =
      ZorphyField<WebViewSettings, bool?>(
        name: 'allowFileAccess',
        jsonKey: 'allowFileAccess',
        pointer: WebViewSettings.allowFileAccessPointer,
        get: _getAllowFileAccess,
        set: _setAllowFileAccess,
      );

  static const ZorphyField<WebViewSettings, bool?> blockNetworkImage =
      ZorphyField<WebViewSettings, bool?>(
        name: 'blockNetworkImage',
        jsonKey: 'blockNetworkImage',
        pointer: WebViewSettings.blockNetworkImagePointer,
        get: _getBlockNetworkImage,
        set: _setBlockNetworkImage,
      );

  static const ZorphyField<WebViewSettings, bool?> blockNetworkLoads =
      ZorphyField<WebViewSettings, bool?>(
        name: 'blockNetworkLoads',
        jsonKey: 'blockNetworkLoads',
        pointer: WebViewSettings.blockNetworkLoadsPointer,
        get: _getBlockNetworkLoads,
        set: _setBlockNetworkLoads,
      );

  static const ZorphyField<WebViewSettings, String?> cacheMode =
      ZorphyField<WebViewSettings, String?>(
        name: 'cacheMode',
        jsonKey: 'cacheMode',
        pointer: WebViewSettings.cacheModePointer,
        get: _getCacheMode,
        set: _setCacheMode,
      );

  static const ZorphyField<WebViewSettings, String?> cursiveFontFamily =
      ZorphyField<WebViewSettings, String?>(
        name: 'cursiveFontFamily',
        jsonKey: 'cursiveFontFamily',
        pointer: WebViewSettings.cursiveFontFamilyPointer,
        get: _getCursiveFontFamily,
        set: _setCursiveFontFamily,
      );

  static const ZorphyField<WebViewSettings, int?> defaultFixedFontSize =
      ZorphyField<WebViewSettings, int?>(
        name: 'defaultFixedFontSize',
        jsonKey: 'defaultFixedFontSize',
        pointer: WebViewSettings.defaultFixedFontSizePointer,
        get: _getDefaultFixedFontSize,
        set: _setDefaultFixedFontSize,
      );

  static const ZorphyField<WebViewSettings, int?> defaultFontSize =
      ZorphyField<WebViewSettings, int?>(
        name: 'defaultFontSize',
        jsonKey: 'defaultFontSize',
        pointer: WebViewSettings.defaultFontSizePointer,
        get: _getDefaultFontSize,
        set: _setDefaultFontSize,
      );

  static const ZorphyField<WebViewSettings, String?> defaultTextEncodingName =
      ZorphyField<WebViewSettings, String?>(
        name: 'defaultTextEncodingName',
        jsonKey: 'defaultTextEncodingName',
        pointer: WebViewSettings.defaultTextEncodingNamePointer,
        get: _getDefaultTextEncodingName,
        set: _setDefaultTextEncodingName,
      );

  static const ZorphyField<WebViewSettings, String?>
  disabledActionModeMenuItems = ZorphyField<WebViewSettings, String?>(
    name: 'disabledActionModeMenuItems',
    jsonKey: 'disabledActionModeMenuItems',
    pointer: WebViewSettings.disabledActionModeMenuItemsPointer,
    get: _getDisabledActionModeMenuItems,
    set: _setDisabledActionModeMenuItems,
  );

  static const ZorphyField<WebViewSettings, String?> fantasyFontFamily =
      ZorphyField<WebViewSettings, String?>(
        name: 'fantasyFontFamily',
        jsonKey: 'fantasyFontFamily',
        pointer: WebViewSettings.fantasyFontFamilyPointer,
        get: _getFantasyFontFamily,
        set: _setFantasyFontFamily,
      );

  static const ZorphyField<WebViewSettings, String?> fixedFontFamily =
      ZorphyField<WebViewSettings, String?>(
        name: 'fixedFontFamily',
        jsonKey: 'fixedFontFamily',
        pointer: WebViewSettings.fixedFontFamilyPointer,
        get: _getFixedFontFamily,
        set: _setFixedFontFamily,
      );

  static const ZorphyField<WebViewSettings, String?> forceDark =
      ZorphyField<WebViewSettings, String?>(
        name: 'forceDark',
        jsonKey: 'forceDark',
        pointer: WebViewSettings.forceDarkPointer,
        get: _getForceDark,
        set: _setForceDark,
      );

  static const ZorphyField<WebViewSettings, String?> forceDarkStrategy =
      ZorphyField<WebViewSettings, String?>(
        name: 'forceDarkStrategy',
        jsonKey: 'forceDarkStrategy',
        pointer: WebViewSettings.forceDarkStrategyPointer,
        get: _getForceDarkStrategy,
        set: _setForceDarkStrategy,
      );

  static const ZorphyField<WebViewSettings, bool?> geolocationEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'geolocationEnabled',
        jsonKey: 'geolocationEnabled',
        pointer: WebViewSettings.geolocationEnabledPointer,
        get: _getGeolocationEnabled,
        set: _setGeolocationEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> layoutAlgorithm =
      ZorphyField<WebViewSettings, String?>(
        name: 'layoutAlgorithm',
        jsonKey: 'layoutAlgorithm',
        pointer: WebViewSettings.layoutAlgorithmPointer,
        get: _getLayoutAlgorithm,
        set: _setLayoutAlgorithm,
      );

  static const ZorphyField<WebViewSettings, bool?> loadWithOverviewMode =
      ZorphyField<WebViewSettings, bool?>(
        name: 'loadWithOverviewMode',
        jsonKey: 'loadWithOverviewMode',
        pointer: WebViewSettings.loadWithOverviewModePointer,
        get: _getLoadWithOverviewMode,
        set: _setLoadWithOverviewMode,
      );

  static const ZorphyField<WebViewSettings, bool?> loadsImagesAutomatically =
      ZorphyField<WebViewSettings, bool?>(
        name: 'loadsImagesAutomatically',
        jsonKey: 'loadsImagesAutomatically',
        pointer: WebViewSettings.loadsImagesAutomaticallyPointer,
        get: _getLoadsImagesAutomatically,
        set: _setLoadsImagesAutomatically,
      );

  static const ZorphyField<WebViewSettings, int?> minimumLogicalFontSize =
      ZorphyField<WebViewSettings, int?>(
        name: 'minimumLogicalFontSize',
        jsonKey: 'minimumLogicalFontSize',
        pointer: WebViewSettings.minimumLogicalFontSizePointer,
        get: _getMinimumLogicalFontSize,
        set: _setMinimumLogicalFontSize,
      );

  static const ZorphyField<WebViewSettings, bool?> needInitialFocus =
      ZorphyField<WebViewSettings, bool?>(
        name: 'needInitialFocus',
        jsonKey: 'needInitialFocus',
        pointer: WebViewSettings.needInitialFocusPointer,
        get: _getNeedInitialFocus,
        set: _setNeedInitialFocus,
      );

  static const ZorphyField<WebViewSettings, bool?> offscreenPreRaster =
      ZorphyField<WebViewSettings, bool?>(
        name: 'offscreenPreRaster',
        jsonKey: 'offscreenPreRaster',
        pointer: WebViewSettings.offscreenPreRasterPointer,
        get: _getOffscreenPreRaster,
        set: _setOffscreenPreRaster,
      );

  static const ZorphyField<WebViewSettings, String?> sansSerifFontFamily =
      ZorphyField<WebViewSettings, String?>(
        name: 'sansSerifFontFamily',
        jsonKey: 'sansSerifFontFamily',
        pointer: WebViewSettings.sansSerifFontFamilyPointer,
        get: _getSansSerifFontFamily,
        set: _setSansSerifFontFamily,
      );

  static const ZorphyField<WebViewSettings, String?> serifFontFamily =
      ZorphyField<WebViewSettings, String?>(
        name: 'serifFontFamily',
        jsonKey: 'serifFontFamily',
        pointer: WebViewSettings.serifFontFamilyPointer,
        get: _getSerifFontFamily,
        set: _setSerifFontFamily,
      );

  static const ZorphyField<WebViewSettings, String?> standardFontFamily =
      ZorphyField<WebViewSettings, String?>(
        name: 'standardFontFamily',
        jsonKey: 'standardFontFamily',
        pointer: WebViewSettings.standardFontFamilyPointer,
        get: _getStandardFontFamily,
        set: _setStandardFontFamily,
      );

  static const ZorphyField<WebViewSettings, bool?> saveFormData =
      ZorphyField<WebViewSettings, bool?>(
        name: 'saveFormData',
        jsonKey: 'saveFormData',
        pointer: WebViewSettings.saveFormDataPointer,
        get: _getSaveFormData,
        set: _setSaveFormData,
      );

  static const ZorphyField<WebViewSettings, bool?> thirdPartyCookiesEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'thirdPartyCookiesEnabled',
        jsonKey: 'thirdPartyCookiesEnabled',
        pointer: WebViewSettings.thirdPartyCookiesEnabledPointer,
        get: _getThirdPartyCookiesEnabled,
        set: _setThirdPartyCookiesEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> hardwareAcceleration =
      ZorphyField<WebViewSettings, bool?>(
        name: 'hardwareAcceleration',
        jsonKey: 'hardwareAcceleration',
        pointer: WebViewSettings.hardwareAccelerationPointer,
        get: _getHardwareAcceleration,
        set: _setHardwareAcceleration,
      );

  static const ZorphyField<WebViewSettings, int?> initialScale =
      ZorphyField<WebViewSettings, int?>(
        name: 'initialScale',
        jsonKey: 'initialScale',
        pointer: WebViewSettings.initialScalePointer,
        get: _getInitialScale,
        set: _setInitialScale,
      );

  static const ZorphyField<WebViewSettings, bool?> supportMultipleWindows =
      ZorphyField<WebViewSettings, bool?>(
        name: 'supportMultipleWindows',
        jsonKey: 'supportMultipleWindows',
        pointer: WebViewSettings.supportMultipleWindowsPointer,
        get: _getSupportMultipleWindows,
        set: _setSupportMultipleWindows,
      );

  static const ZorphyField<WebViewSettings, String?>
  regexToCancelSubFramesLoading = ZorphyField<WebViewSettings, String?>(
    name: 'regexToCancelSubFramesLoading',
    jsonKey: 'regexToCancelSubFramesLoading',
    pointer: WebViewSettings.regexToCancelSubFramesLoadingPointer,
    get: _getRegexToCancelSubFramesLoading,
    set: _setRegexToCancelSubFramesLoading,
  );

  static const ZorphyField<WebViewSettings, String?>
  regexToCancelOverrideUrlLoading = ZorphyField<WebViewSettings, String?>(
    name: 'regexToCancelOverrideUrlLoading',
    jsonKey: 'regexToCancelOverrideUrlLoading',
    pointer: WebViewSettings.regexToCancelOverrideUrlLoadingPointer,
    get: _getRegexToCancelOverrideUrlLoading,
    set: _setRegexToCancelOverrideUrlLoading,
  );

  static const ZorphyField<WebViewSettings, bool?> useHybridComposition =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useHybridComposition',
        jsonKey: 'useHybridComposition',
        pointer: WebViewSettings.useHybridCompositionPointer,
        get: _getUseHybridComposition,
        set: _setUseHybridComposition,
      );

  static const ZorphyField<WebViewSettings, bool?> useShouldInterceptRequest =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useShouldInterceptRequest',
        jsonKey: 'useShouldInterceptRequest',
        pointer: WebViewSettings.useShouldInterceptRequestPointer,
        get: _getUseShouldInterceptRequest,
        set: _setUseShouldInterceptRequest,
      );

  static const ZorphyField<WebViewSettings, bool?> useOnRenderProcessGone =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useOnRenderProcessGone',
        jsonKey: 'useOnRenderProcessGone',
        pointer: WebViewSettings.useOnRenderProcessGonePointer,
        get: _getUseOnRenderProcessGone,
        set: _setUseOnRenderProcessGone,
      );

  static const ZorphyField<WebViewSettings, String?> overScrollMode =
      ZorphyField<WebViewSettings, String?>(
        name: 'overScrollMode',
        jsonKey: 'overScrollMode',
        pointer: WebViewSettings.overScrollModePointer,
        get: _getOverScrollMode,
        set: _setOverScrollMode,
      );

  static const ZorphyField<WebViewSettings, bool?> networkAvailable =
      ZorphyField<WebViewSettings, bool?>(
        name: 'networkAvailable',
        jsonKey: 'networkAvailable',
        pointer: WebViewSettings.networkAvailablePointer,
        get: _getNetworkAvailable,
        set: _setNetworkAvailable,
      );

  static const ZorphyField<WebViewSettings, String?> scrollBarStyle =
      ZorphyField<WebViewSettings, String?>(
        name: 'scrollBarStyle',
        jsonKey: 'scrollBarStyle',
        pointer: WebViewSettings.scrollBarStylePointer,
        get: _getScrollBarStyle,
        set: _setScrollBarStyle,
      );

  static const ZorphyField<WebViewSettings, String?> verticalScrollbarPosition =
      ZorphyField<WebViewSettings, String?>(
        name: 'verticalScrollbarPosition',
        jsonKey: 'verticalScrollbarPosition',
        pointer: WebViewSettings.verticalScrollbarPositionPointer,
        get: _getVerticalScrollbarPosition,
        set: _setVerticalScrollbarPosition,
      );

  static const ZorphyField<WebViewSettings, int?>
  scrollBarDefaultDelayBeforeFade = ZorphyField<WebViewSettings, int?>(
    name: 'scrollBarDefaultDelayBeforeFade',
    jsonKey: 'scrollBarDefaultDelayBeforeFade',
    pointer: WebViewSettings.scrollBarDefaultDelayBeforeFadePointer,
    get: _getScrollBarDefaultDelayBeforeFade,
    set: _setScrollBarDefaultDelayBeforeFade,
  );

  static const ZorphyField<WebViewSettings, bool?> scrollbarFadingEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'scrollbarFadingEnabled',
        jsonKey: 'scrollbarFadingEnabled',
        pointer: WebViewSettings.scrollbarFadingEnabledPointer,
        get: _getScrollbarFadingEnabled,
        set: _setScrollbarFadingEnabled,
      );

  static const ZorphyField<WebViewSettings, int?> scrollBarFadeDuration =
      ZorphyField<WebViewSettings, int?>(
        name: 'scrollBarFadeDuration',
        jsonKey: 'scrollBarFadeDuration',
        pointer: WebViewSettings.scrollBarFadeDurationPointer,
        get: _getScrollBarFadeDuration,
        set: _setScrollBarFadeDuration,
      );

  static const ZorphyField<WebViewSettings, String?> rendererPriorityPolicy =
      ZorphyField<WebViewSettings, String?>(
        name: 'rendererPriorityPolicy',
        jsonKey: 'rendererPriorityPolicy',
        pointer: WebViewSettings.rendererPriorityPolicyPointer,
        get: _getRendererPriorityPolicy,
        set: _setRendererPriorityPolicy,
      );

  static const ZorphyField<WebViewSettings, bool?> disableDefaultErrorPage =
      ZorphyField<WebViewSettings, bool?>(
        name: 'disableDefaultErrorPage',
        jsonKey: 'disableDefaultErrorPage',
        pointer: WebViewSettings.disableDefaultErrorPagePointer,
        get: _getDisableDefaultErrorPage,
        set: _setDisableDefaultErrorPage,
      );

  static const ZorphyField<WebViewSettings, int?> verticalScrollbarThumbColor =
      ZorphyField<WebViewSettings, int?>(
        name: 'verticalScrollbarThumbColor',
        jsonKey: 'verticalScrollbarThumbColor',
        pointer: WebViewSettings.verticalScrollbarThumbColorPointer,
        get: _getVerticalScrollbarThumbColor,
        set: _setVerticalScrollbarThumbColor,
      );

  static const ZorphyField<WebViewSettings, int?> verticalScrollbarTrackColor =
      ZorphyField<WebViewSettings, int?>(
        name: 'verticalScrollbarTrackColor',
        jsonKey: 'verticalScrollbarTrackColor',
        pointer: WebViewSettings.verticalScrollbarTrackColorPointer,
        get: _getVerticalScrollbarTrackColor,
        set: _setVerticalScrollbarTrackColor,
      );

  static const ZorphyField<WebViewSettings, int?>
  horizontalScrollbarThumbColor = ZorphyField<WebViewSettings, int?>(
    name: 'horizontalScrollbarThumbColor',
    jsonKey: 'horizontalScrollbarThumbColor',
    pointer: WebViewSettings.horizontalScrollbarThumbColorPointer,
    get: _getHorizontalScrollbarThumbColor,
    set: _setHorizontalScrollbarThumbColor,
  );

  static const ZorphyField<WebViewSettings, int?>
  horizontalScrollbarTrackColor = ZorphyField<WebViewSettings, int?>(
    name: 'horizontalScrollbarTrackColor',
    jsonKey: 'horizontalScrollbarTrackColor',
    pointer: WebViewSettings.horizontalScrollbarTrackColorPointer,
    get: _getHorizontalScrollbarTrackColor,
    set: _setHorizontalScrollbarTrackColor,
  );

  static const ZorphyField<WebViewSettings, bool?> algorithmicDarkeningAllowed =
      ZorphyField<WebViewSettings, bool?>(
        name: 'algorithmicDarkeningAllowed',
        jsonKey: 'algorithmicDarkeningAllowed',
        pointer: WebViewSettings.algorithmicDarkeningAllowedPointer,
        get: _getAlgorithmicDarkeningAllowed,
        set: _setAlgorithmicDarkeningAllowed,
      );

  static const ZorphyField<WebViewSettings, bool?> paymentRequestEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'paymentRequestEnabled',
        jsonKey: 'paymentRequestEnabled',
        pointer: WebViewSettings.paymentRequestEnabledPointer,
        get: _getPaymentRequestEnabled,
        set: _setPaymentRequestEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> webAuthenticationSupport =
      ZorphyField<WebViewSettings, String?>(
        name: 'webAuthenticationSupport',
        jsonKey: 'webAuthenticationSupport',
        pointer: WebViewSettings.webAuthenticationSupportPointer,
        get: _getWebAuthenticationSupport,
        set: _setWebAuthenticationSupport,
      );

  static const ZorphyField<WebViewSettings, bool?>
  enterpriseAuthenticationAppLinkPolicyEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'enterpriseAuthenticationAppLinkPolicyEnabled',
        jsonKey: 'enterpriseAuthenticationAppLinkPolicyEnabled',
        pointer:
            WebViewSettings.enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        get: _getEnterpriseAuthenticationAppLinkPolicyEnabled,
        set: _setEnterpriseAuthenticationAppLinkPolicyEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> defaultVideoPoster =
      ZorphyField<WebViewSettings, String?>(
        name: 'defaultVideoPoster',
        jsonKey: 'defaultVideoPoster',
        pointer: WebViewSettings.defaultVideoPosterPointer,
        get: _getDefaultVideoPoster,
        set: _setDefaultVideoPoster,
      );

  static const ZorphyField<WebViewSettings, List<String>?>
  requestedWithHeaderOriginAllowList =
      ZorphyField<WebViewSettings, List<String>?>(
        name: 'requestedWithHeaderOriginAllowList',
        jsonKey: 'requestedWithHeaderOriginAllowList',
        pointer: WebViewSettings.requestedWithHeaderOriginAllowListPointer,
        get: _getRequestedWithHeaderOriginAllowList,
        set: _setRequestedWithHeaderOriginAllowList,
      );

  static const ZorphyField<WebViewSettings, bool?> disallowOverScroll =
      ZorphyField<WebViewSettings, bool?>(
        name: 'disallowOverScroll',
        jsonKey: 'disallowOverScroll',
        pointer: WebViewSettings.disallowOverScrollPointer,
        get: _getDisallowOverScroll,
        set: _setDisallowOverScroll,
      );

  static const ZorphyField<WebViewSettings, bool?> enableViewportScale =
      ZorphyField<WebViewSettings, bool?>(
        name: 'enableViewportScale',
        jsonKey: 'enableViewportScale',
        pointer: WebViewSettings.enableViewportScalePointer,
        get: _getEnableViewportScale,
        set: _setEnableViewportScale,
      );

  static const ZorphyField<WebViewSettings, bool?>
  suppressesIncrementalRendering = ZorphyField<WebViewSettings, bool?>(
    name: 'suppressesIncrementalRendering',
    jsonKey: 'suppressesIncrementalRendering',
    pointer: WebViewSettings.suppressesIncrementalRenderingPointer,
    get: _getSuppressesIncrementalRendering,
    set: _setSuppressesIncrementalRendering,
  );

  static const ZorphyField<WebViewSettings, bool?>
  allowsAirPlayForMediaPlayback = ZorphyField<WebViewSettings, bool?>(
    name: 'allowsAirPlayForMediaPlayback',
    jsonKey: 'allowsAirPlayForMediaPlayback',
    pointer: WebViewSettings.allowsAirPlayForMediaPlaybackPointer,
    get: _getAllowsAirPlayForMediaPlayback,
    set: _setAllowsAirPlayForMediaPlayback,
  );

  static const ZorphyField<WebViewSettings, bool?>
  allowsBackForwardNavigationGestures = ZorphyField<WebViewSettings, bool?>(
    name: 'allowsBackForwardNavigationGestures',
    jsonKey: 'allowsBackForwardNavigationGestures',
    pointer: WebViewSettings.allowsBackForwardNavigationGesturesPointer,
    get: _getAllowsBackForwardNavigationGestures,
    set: _setAllowsBackForwardNavigationGestures,
  );

  static const ZorphyField<WebViewSettings, bool?> allowsLinkPreview =
      ZorphyField<WebViewSettings, bool?>(
        name: 'allowsLinkPreview',
        jsonKey: 'allowsLinkPreview',
        pointer: WebViewSettings.allowsLinkPreviewPointer,
        get: _getAllowsLinkPreview,
        set: _setAllowsLinkPreview,
      );

  static const ZorphyField<WebViewSettings, bool?> ignoresViewportScaleLimits =
      ZorphyField<WebViewSettings, bool?>(
        name: 'ignoresViewportScaleLimits',
        jsonKey: 'ignoresViewportScaleLimits',
        pointer: WebViewSettings.ignoresViewportScaleLimitsPointer,
        get: _getIgnoresViewportScaleLimits,
        set: _setIgnoresViewportScaleLimits,
      );

  static const ZorphyField<WebViewSettings, bool?> allowsInlineMediaPlayback =
      ZorphyField<WebViewSettings, bool?>(
        name: 'allowsInlineMediaPlayback',
        jsonKey: 'allowsInlineMediaPlayback',
        pointer: WebViewSettings.allowsInlineMediaPlaybackPointer,
        get: _getAllowsInlineMediaPlayback,
        set: _setAllowsInlineMediaPlayback,
      );

  static const ZorphyField<WebViewSettings, bool?>
  allowsPictureInPictureMediaPlayback = ZorphyField<WebViewSettings, bool?>(
    name: 'allowsPictureInPictureMediaPlayback',
    jsonKey: 'allowsPictureInPictureMediaPlayback',
    pointer: WebViewSettings.allowsPictureInPictureMediaPlaybackPointer,
    get: _getAllowsPictureInPictureMediaPlayback,
    set: _setAllowsPictureInPictureMediaPlayback,
  );

  static const ZorphyField<WebViewSettings, bool?>
  isFraudulentWebsiteWarningEnabled = ZorphyField<WebViewSettings, bool?>(
    name: 'isFraudulentWebsiteWarningEnabled',
    jsonKey: 'isFraudulentWebsiteWarningEnabled',
    pointer: WebViewSettings.isFraudulentWebsiteWarningEnabledPointer,
    get: _getIsFraudulentWebsiteWarningEnabled,
    set: _setIsFraudulentWebsiteWarningEnabled,
  );

  static const ZorphyField<WebViewSettings, String?> selectionGranularity =
      ZorphyField<WebViewSettings, String?>(
        name: 'selectionGranularity',
        jsonKey: 'selectionGranularity',
        pointer: WebViewSettings.selectionGranularityPointer,
        get: _getSelectionGranularity,
        set: _setSelectionGranularity,
      );

  static const ZorphyField<WebViewSettings, List<String>?> dataDetectorTypes =
      ZorphyField<WebViewSettings, List<String>?>(
        name: 'dataDetectorTypes',
        jsonKey: 'dataDetectorTypes',
        pointer: WebViewSettings.dataDetectorTypesPointer,
        get: _getDataDetectorTypes,
        set: _setDataDetectorTypes,
      );

  static const ZorphyField<WebViewSettings, bool?> sharedCookiesEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'sharedCookiesEnabled',
        jsonKey: 'sharedCookiesEnabled',
        pointer: WebViewSettings.sharedCookiesEnabledPointer,
        get: _getSharedCookiesEnabled,
        set: _setSharedCookiesEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?>
  automaticallyAdjustsScrollIndicatorInsets =
      ZorphyField<WebViewSettings, bool?>(
        name: 'automaticallyAdjustsScrollIndicatorInsets',
        jsonKey: 'automaticallyAdjustsScrollIndicatorInsets',
        pointer:
            WebViewSettings.automaticallyAdjustsScrollIndicatorInsetsPointer,
        get: _getAutomaticallyAdjustsScrollIndicatorInsets,
        set: _setAutomaticallyAdjustsScrollIndicatorInsets,
      );

  static const ZorphyField<WebViewSettings, bool?>
  accessibilityIgnoresInvertColors = ZorphyField<WebViewSettings, bool?>(
    name: 'accessibilityIgnoresInvertColors',
    jsonKey: 'accessibilityIgnoresInvertColors',
    pointer: WebViewSettings.accessibilityIgnoresInvertColorsPointer,
    get: _getAccessibilityIgnoresInvertColors,
    set: _setAccessibilityIgnoresInvertColors,
  );

  static const ZorphyField<WebViewSettings, String?> decelerationRate =
      ZorphyField<WebViewSettings, String?>(
        name: 'decelerationRate',
        jsonKey: 'decelerationRate',
        pointer: WebViewSettings.decelerationRatePointer,
        get: _getDecelerationRate,
        set: _setDecelerationRate,
      );

  static const ZorphyField<WebViewSettings, bool?> alwaysBounceVertical =
      ZorphyField<WebViewSettings, bool?>(
        name: 'alwaysBounceVertical',
        jsonKey: 'alwaysBounceVertical',
        pointer: WebViewSettings.alwaysBounceVerticalPointer,
        get: _getAlwaysBounceVertical,
        set: _setAlwaysBounceVertical,
      );

  static const ZorphyField<WebViewSettings, bool?> alwaysBounceHorizontal =
      ZorphyField<WebViewSettings, bool?>(
        name: 'alwaysBounceHorizontal',
        jsonKey: 'alwaysBounceHorizontal',
        pointer: WebViewSettings.alwaysBounceHorizontalPointer,
        get: _getAlwaysBounceHorizontal,
        set: _setAlwaysBounceHorizontal,
      );

  static const ZorphyField<WebViewSettings, bool?> bouncesHorizontally =
      ZorphyField<WebViewSettings, bool?>(
        name: 'bouncesHorizontally',
        jsonKey: 'bouncesHorizontally',
        pointer: WebViewSettings.bouncesHorizontallyPointer,
        get: _getBouncesHorizontally,
        set: _setBouncesHorizontally,
      );

  static const ZorphyField<WebViewSettings, bool?> bouncesVertically =
      ZorphyField<WebViewSettings, bool?>(
        name: 'bouncesVertically',
        jsonKey: 'bouncesVertically',
        pointer: WebViewSettings.bouncesVerticallyPointer,
        get: _getBouncesVertically,
        set: _setBouncesVertically,
      );

  static const ZorphyField<WebViewSettings, bool?> scrollsToTop =
      ZorphyField<WebViewSettings, bool?>(
        name: 'scrollsToTop',
        jsonKey: 'scrollsToTop',
        pointer: WebViewSettings.scrollsToTopPointer,
        get: _getScrollsToTop,
        set: _setScrollsToTop,
      );

  static const ZorphyField<WebViewSettings, bool?> isPagingEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'isPagingEnabled',
        jsonKey: 'isPagingEnabled',
        pointer: WebViewSettings.isPagingEnabledPointer,
        get: _getIsPagingEnabled,
        set: _setIsPagingEnabled,
      );

  static const ZorphyField<WebViewSettings, double?> maximumZoomScale =
      ZorphyField<WebViewSettings, double?>(
        name: 'maximumZoomScale',
        jsonKey: 'maximumZoomScale',
        pointer: WebViewSettings.maximumZoomScalePointer,
        get: _getMaximumZoomScale,
        set: _setMaximumZoomScale,
      );

  static const ZorphyField<WebViewSettings, double?> minimumZoomScale =
      ZorphyField<WebViewSettings, double?>(
        name: 'minimumZoomScale',
        jsonKey: 'minimumZoomScale',
        pointer: WebViewSettings.minimumZoomScalePointer,
        get: _getMinimumZoomScale,
        set: _setMinimumZoomScale,
      );

  static const ZorphyField<WebViewSettings, String?>
  contentInsetAdjustmentBehavior = ZorphyField<WebViewSettings, String?>(
    name: 'contentInsetAdjustmentBehavior',
    jsonKey: 'contentInsetAdjustmentBehavior',
    pointer: WebViewSettings.contentInsetAdjustmentBehaviorPointer,
    get: _getContentInsetAdjustmentBehavior,
    set: _setContentInsetAdjustmentBehavior,
  );

  static const ZorphyField<WebViewSettings, bool?> isDirectionalLockEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'isDirectionalLockEnabled',
        jsonKey: 'isDirectionalLockEnabled',
        pointer: WebViewSettings.isDirectionalLockEnabledPointer,
        get: _getIsDirectionalLockEnabled,
        set: _setIsDirectionalLockEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> mediaType =
      ZorphyField<WebViewSettings, String?>(
        name: 'mediaType',
        jsonKey: 'mediaType',
        pointer: WebViewSettings.mediaTypePointer,
        get: _getMediaType,
        set: _setMediaType,
      );

  static const ZorphyField<WebViewSettings, double?> pageZoom =
      ZorphyField<WebViewSettings, double?>(
        name: 'pageZoom',
        jsonKey: 'pageZoom',
        pointer: WebViewSettings.pageZoomPointer,
        get: _getPageZoom,
        set: _setPageZoom,
      );

  static const ZorphyField<WebViewSettings, bool?>
  limitsNavigationsToAppBoundDomains = ZorphyField<WebViewSettings, bool?>(
    name: 'limitsNavigationsToAppBoundDomains',
    jsonKey: 'limitsNavigationsToAppBoundDomains',
    pointer: WebViewSettings.limitsNavigationsToAppBoundDomainsPointer,
    get: _getLimitsNavigationsToAppBoundDomains,
    set: _setLimitsNavigationsToAppBoundDomains,
  );

  static const ZorphyField<WebViewSettings, bool?> useOnNavigationResponse =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useOnNavigationResponse',
        jsonKey: 'useOnNavigationResponse',
        pointer: WebViewSettings.useOnNavigationResponsePointer,
        get: _getUseOnNavigationResponse,
        set: _setUseOnNavigationResponse,
      );

  static const ZorphyField<WebViewSettings, bool?> applePayAPIEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'applePayAPIEnabled',
        jsonKey: 'applePayAPIEnabled',
        pointer: WebViewSettings.applePayAPIEnabledPointer,
        get: _getApplePayAPIEnabled,
        set: _setApplePayAPIEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> allowingReadAccessTo =
      ZorphyField<WebViewSettings, String?>(
        name: 'allowingReadAccessTo',
        jsonKey: 'allowingReadAccessTo',
        pointer: WebViewSettings.allowingReadAccessToPointer,
        get: _getAllowingReadAccessTo,
        set: _setAllowingReadAccessTo,
      );

  static const ZorphyField<WebViewSettings, bool?>
  disableLongPressContextMenuOnLinks = ZorphyField<WebViewSettings, bool?>(
    name: 'disableLongPressContextMenuOnLinks',
    jsonKey: 'disableLongPressContextMenuOnLinks',
    pointer: WebViewSettings.disableLongPressContextMenuOnLinksPointer,
    get: _getDisableLongPressContextMenuOnLinks,
    set: _setDisableLongPressContextMenuOnLinks,
  );

  static const ZorphyField<WebViewSettings, bool?> disableInputAccessoryView =
      ZorphyField<WebViewSettings, bool?>(
        name: 'disableInputAccessoryView',
        jsonKey: 'disableInputAccessoryView',
        pointer: WebViewSettings.disableInputAccessoryViewPointer,
        get: _getDisableInputAccessoryView,
        set: _setDisableInputAccessoryView,
      );

  static const ZorphyField<WebViewSettings, int?> underPageBackgroundColor =
      ZorphyField<WebViewSettings, int?>(
        name: 'underPageBackgroundColor',
        jsonKey: 'underPageBackgroundColor',
        pointer: WebViewSettings.underPageBackgroundColorPointer,
        get: _getUnderPageBackgroundColor,
        set: _setUnderPageBackgroundColor,
      );

  static const ZorphyField<WebViewSettings, bool?> isTextInteractionEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'isTextInteractionEnabled',
        jsonKey: 'isTextInteractionEnabled',
        pointer: WebViewSettings.isTextInteractionEnabledPointer,
        get: _getIsTextInteractionEnabled,
        set: _setIsTextInteractionEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?>
  isSiteSpecificQuirksModeEnabled = ZorphyField<WebViewSettings, bool?>(
    name: 'isSiteSpecificQuirksModeEnabled',
    jsonKey: 'isSiteSpecificQuirksModeEnabled',
    pointer: WebViewSettings.isSiteSpecificQuirksModeEnabledPointer,
    get: _getIsSiteSpecificQuirksModeEnabled,
    set: _setIsSiteSpecificQuirksModeEnabled,
  );

  static const ZorphyField<WebViewSettings, bool?> upgradeKnownHostsToHTTPS =
      ZorphyField<WebViewSettings, bool?>(
        name: 'upgradeKnownHostsToHTTPS',
        jsonKey: 'upgradeKnownHostsToHTTPS',
        pointer: WebViewSettings.upgradeKnownHostsToHTTPSPointer,
        get: _getUpgradeKnownHostsToHTTPS,
        set: _setUpgradeKnownHostsToHTTPS,
      );

  static const ZorphyField<WebViewSettings, bool?> isElementFullscreenEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'isElementFullscreenEnabled',
        jsonKey: 'isElementFullscreenEnabled',
        pointer: WebViewSettings.isElementFullscreenEnabledPointer,
        get: _getIsElementFullscreenEnabled,
        set: _setIsElementFullscreenEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> isFindInteractionEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'isFindInteractionEnabled',
        jsonKey: 'isFindInteractionEnabled',
        pointer: WebViewSettings.isFindInteractionEnabledPointer,
        get: _getIsFindInteractionEnabled,
        set: _setIsFindInteractionEnabled,
      );

  static const ZorphyField<WebViewSettings, String?> minimumViewportInset =
      ZorphyField<WebViewSettings, String?>(
        name: 'minimumViewportInset',
        jsonKey: 'minimumViewportInset',
        pointer: WebViewSettings.minimumViewportInsetPointer,
        get: _getMinimumViewportInset,
        set: _setMinimumViewportInset,
      );

  static const ZorphyField<WebViewSettings, String?> maximumViewportInset =
      ZorphyField<WebViewSettings, String?>(
        name: 'maximumViewportInset',
        jsonKey: 'maximumViewportInset',
        pointer: WebViewSettings.maximumViewportInsetPointer,
        get: _getMaximumViewportInset,
        set: _setMaximumViewportInset,
      );

  static const ZorphyField<WebViewSettings, bool?> isInspectable =
      ZorphyField<WebViewSettings, bool?>(
        name: 'isInspectable',
        jsonKey: 'isInspectable',
        pointer: WebViewSettings.isInspectablePointer,
        get: _getIsInspectable,
        set: _setIsInspectable,
      );

  static const ZorphyField<WebViewSettings, bool?> shouldPrintBackgrounds =
      ZorphyField<WebViewSettings, bool?>(
        name: 'shouldPrintBackgrounds',
        jsonKey: 'shouldPrintBackgrounds',
        pointer: WebViewSettings.shouldPrintBackgroundsPointer,
        get: _getShouldPrintBackgrounds,
        set: _setShouldPrintBackgrounds,
      );

  static const ZorphyField<WebViewSettings, bool?> allowBackgroundAudioPlaying =
      ZorphyField<WebViewSettings, bool?>(
        name: 'allowBackgroundAudioPlaying',
        jsonKey: 'allowBackgroundAudioPlaying',
        pointer: WebViewSettings.allowBackgroundAudioPlayingPointer,
        get: _getAllowBackgroundAudioPlaying,
        set: _setAllowBackgroundAudioPlaying,
      );

  static const ZorphyField<WebViewSettings, String?> webViewAssetLoader =
      ZorphyField<WebViewSettings, String?>(
        name: 'webViewAssetLoader',
        jsonKey: 'webViewAssetLoader',
        pointer: WebViewSettings.webViewAssetLoaderPointer,
        get: _getWebViewAssetLoader,
        set: _setWebViewAssetLoader,
      );

  static const ZorphyField<WebViewSettings, String?> iframeAllow =
      ZorphyField<WebViewSettings, String?>(
        name: 'iframeAllow',
        jsonKey: 'iframeAllow',
        pointer: WebViewSettings.iframeAllowPointer,
        get: _getIframeAllow,
        set: _setIframeAllow,
      );

  static const ZorphyField<WebViewSettings, bool?> iframeAllowFullscreen =
      ZorphyField<WebViewSettings, bool?>(
        name: 'iframeAllowFullscreen',
        jsonKey: 'iframeAllowFullscreen',
        pointer: WebViewSettings.iframeAllowFullscreenPointer,
        get: _getIframeAllowFullscreen,
        set: _setIframeAllowFullscreen,
      );

  static const ZorphyField<WebViewSettings, String?> iframeSandbox =
      ZorphyField<WebViewSettings, String?>(
        name: 'iframeSandbox',
        jsonKey: 'iframeSandbox',
        pointer: WebViewSettings.iframeSandboxPointer,
        get: _getIframeSandbox,
        set: _setIframeSandbox,
      );

  static const ZorphyField<WebViewSettings, String?> iframeReferrerPolicy =
      ZorphyField<WebViewSettings, String?>(
        name: 'iframeReferrerPolicy',
        jsonKey: 'iframeReferrerPolicy',
        pointer: WebViewSettings.iframeReferrerPolicyPointer,
        get: _getIframeReferrerPolicy,
        set: _setIframeReferrerPolicy,
      );

  static const ZorphyField<WebViewSettings, String?> iframeName =
      ZorphyField<WebViewSettings, String?>(
        name: 'iframeName',
        jsonKey: 'iframeName',
        pointer: WebViewSettings.iframeNamePointer,
        get: _getIframeName,
        set: _setIframeName,
      );

  static const ZorphyField<WebViewSettings, String?> iframeCsp =
      ZorphyField<WebViewSettings, String?>(
        name: 'iframeCsp',
        jsonKey: 'iframeCsp',
        pointer: WebViewSettings.iframeCspPointer,
        get: _getIframeCsp,
        set: _setIframeCsp,
      );

  static const ZorphyField<WebViewSettings, bool?> dismissDialogues =
      ZorphyField<WebViewSettings, bool?>(
        name: 'dismissDialogues',
        jsonKey: 'dismissDialogues',
        pointer: WebViewSettings.dismissDialoguesPointer,
        get: _getDismissDialogues,
        set: _setDismissDialogues,
      );

  static const ZorphyField<WebViewSettings, bool?> consoleLogEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'consoleLogEnabled',
        jsonKey: 'consoleLogEnabled',
        pointer: WebViewSettings.consoleLogEnabledPointer,
        get: _getConsoleLogEnabled,
        set: _setConsoleLogEnabled,
      );

  static const ZorphyField<WebViewSettings, bool?> passkeyBridgeEnabled =
      ZorphyField<WebViewSettings, bool?>(
        name: 'passkeyBridgeEnabled',
        jsonKey: 'passkeyBridgeEnabled',
        pointer: WebViewSettings.passkeyBridgeEnabledPointer,
        get: _getPasskeyBridgeEnabled,
        set: _setPasskeyBridgeEnabled,
      );

  static const ZorphyField<WebViewSettings, List<String>?>
  insetsForWebContentToIgnore = ZorphyField<WebViewSettings, List<String>?>(
    name: 'insetsForWebContentToIgnore',
    jsonKey: 'insetsForWebContentToIgnore',
    pointer: WebViewSettings.insetsForWebContentToIgnorePointer,
    get: _getInsetsForWebContentToIgnore,
    set: _setInsetsForWebContentToIgnore,
  );

  static const ZorphyField<WebViewSettings, bool?> useNetworkCapture =
      ZorphyField<WebViewSettings, bool?>(
        name: 'useNetworkCapture',
        jsonKey: 'useNetworkCapture',
        pointer: WebViewSettings.useNetworkCapturePointer,
        get: _getUseNetworkCapture,
        set: _setUseNetworkCapture,
      );

  static const ZorphyField<WebViewSettings, int?> networkCaptureMaxBodySize =
      ZorphyField<WebViewSettings, int?>(
        name: 'networkCaptureMaxBodySize',
        jsonKey: 'networkCaptureMaxBodySize',
        pointer: WebViewSettings.networkCaptureMaxBodySizePointer,
        get: _getNetworkCaptureMaxBodySize,
        set: _setNetworkCaptureMaxBodySize,
      );

  static const ZorphyField<WebViewSettings, bool?> networkCaptureBodies =
      ZorphyField<WebViewSettings, bool?>(
        name: 'networkCaptureBodies',
        jsonKey: 'networkCaptureBodies',
        pointer: WebViewSettings.networkCaptureBodiesPointer,
        get: _getNetworkCaptureBodies,
        set: _setNetworkCaptureBodies,
      );

  static const ZorphyField<WebViewSettings, bool?> networkCaptureBinaryBodies =
      ZorphyField<WebViewSettings, bool?>(
        name: 'networkCaptureBinaryBodies',
        jsonKey: 'networkCaptureBinaryBodies',
        pointer: WebViewSettings.networkCaptureBinaryBodiesPointer,
        get: _getNetworkCaptureBinaryBodies,
        set: _setNetworkCaptureBinaryBodies,
      );

  static const ZorphyField<WebViewSettings, List<String>?>
  networkCaptureUrlPatterns = ZorphyField<WebViewSettings, List<String>?>(
    name: 'networkCaptureUrlPatterns',
    jsonKey: 'networkCaptureUrlPatterns',
    pointer: WebViewSettings.networkCaptureUrlPatternsPointer,
    get: _getNetworkCaptureUrlPatterns,
    set: _setNetworkCaptureUrlPatterns,
  );

  static const ZorphyField<WebViewSettings, String?>
  networkCaptureUrlPatternType = ZorphyField<WebViewSettings, String?>(
    name: 'networkCaptureUrlPatternType',
    jsonKey: 'networkCaptureUrlPatternType',
    pointer: WebViewSettings.networkCaptureUrlPatternTypePointer,
    get: _getNetworkCaptureUrlPatternType,
    set: _setNetworkCaptureUrlPatternType,
  );

  static const ZorphyField<WebViewSettings, List<String>?>
  networkCaptureResourceTypes = ZorphyField<WebViewSettings, List<String>?>(
    name: 'networkCaptureResourceTypes',
    jsonKey: 'networkCaptureResourceTypes',
    pointer: WebViewSettings.networkCaptureResourceTypesPointer,
    get: _getNetworkCaptureResourceTypes,
    set: _setNetworkCaptureResourceTypes,
  );

  static const ZorphyField<WebViewSettings, List<String>?>
  networkCaptureMimeTypes = ZorphyField<WebViewSettings, List<String>?>(
    name: 'networkCaptureMimeTypes',
    jsonKey: 'networkCaptureMimeTypes',
    pointer: WebViewSettings.networkCaptureMimeTypesPointer,
    get: _getNetworkCaptureMimeTypes,
    set: _setNetworkCaptureMimeTypes,
  );

  static const ZorphyField<WebViewSettings, String?> networkCapture =
      ZorphyField<WebViewSettings, String?>(
        name: 'networkCapture',
        jsonKey: 'networkCapture',
        pointer: WebViewSettings.networkCapturePointer,
        get: _getNetworkCapture,
        set: _setNetworkCapture,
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
        useShouldOverrideUrlLoading.asObject,
        useOnLoadResource.asObject,
        useOnDownloadStart.asObject,
        applicationNameForUserAgent.asObject,
        javaScriptCanOpenWindowsAutomatically.asObject,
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
        allowFileAccessFromFileURLs.asObject,
        allowUniversalAccessFromFileURLs.asObject,
        builtInZoomControls.asObject,
        displayZoomControls.asObject,
        databaseEnabled.asObject,
        useWideViewPort.asObject,
        safeBrowsingEnabled.asObject,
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

  static bool? _getUseShouldOverrideUrlLoading(WebViewSettings root) =>
      root.useShouldOverrideUrlLoading;

  static WebViewSettings _setUseShouldOverrideUrlLoading(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldOverrideUrlLoading: value);

  static bool? _getUseOnLoadResource(WebViewSettings root) =>
      root.useOnLoadResource;

  static WebViewSettings _setUseOnLoadResource(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnLoadResource: value);

  static bool? _getUseOnDownloadStart(WebViewSettings root) =>
      root.useOnDownloadStart;

  static WebViewSettings _setUseOnDownloadStart(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnDownloadStart: value);

  static String? _getApplicationNameForUserAgent(WebViewSettings root) =>
      root.applicationNameForUserAgent;

  static WebViewSettings _setApplicationNameForUserAgent(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(applicationNameForUserAgent: value);

  static bool? _getJavaScriptCanOpenWindowsAutomatically(
    WebViewSettings root,
  ) => root.javaScriptCanOpenWindowsAutomatically;

  static WebViewSettings _setJavaScriptCanOpenWindowsAutomatically(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(javaScriptCanOpenWindowsAutomatically: value);

  static int? _getMinimumFontSize(WebViewSettings root) => root.minimumFontSize;

  static WebViewSettings _setMinimumFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(minimumFontSize: value);

  static bool? _getVerticalScrollBarEnabled(WebViewSettings root) =>
      root.verticalScrollBarEnabled;

  static WebViewSettings _setVerticalScrollBarEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(verticalScrollBarEnabled: value);

  static bool? _getHorizontalScrollBarEnabled(WebViewSettings root) =>
      root.horizontalScrollBarEnabled;

  static WebViewSettings _setHorizontalScrollBarEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(horizontalScrollBarEnabled: value);

  static List<String>? _getResourceCustomSchemes(WebViewSettings root) =>
      root.resourceCustomSchemes;

  static WebViewSettings _setResourceCustomSchemes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(resourceCustomSchemes: value);

  static List<String>? _getContentBlockers(WebViewSettings root) =>
      root.contentBlockers;

  static WebViewSettings _setContentBlockers(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(contentBlockers: value);

  static String? _getPreferredContentMode(WebViewSettings root) =>
      root.preferredContentMode;

  static WebViewSettings _setPreferredContentMode(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(preferredContentMode: value);

  static bool? _getUseShouldInterceptAjaxRequest(WebViewSettings root) =>
      root.useShouldInterceptAjaxRequest;

  static WebViewSettings _setUseShouldInterceptAjaxRequest(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptAjaxRequest: value);

  static bool? _getInterceptOnlyAsyncAjaxRequests(WebViewSettings root) =>
      root.interceptOnlyAsyncAjaxRequests;

  static WebViewSettings _setInterceptOnlyAsyncAjaxRequests(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(interceptOnlyAsyncAjaxRequests: value);

  static bool? _getUseShouldInterceptFetchRequest(WebViewSettings root) =>
      root.useShouldInterceptFetchRequest;

  static WebViewSettings _setUseShouldInterceptFetchRequest(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptFetchRequest: value);

  static bool? _getIncognito(WebViewSettings root) => root.incognito;

  static WebViewSettings _setIncognito(WebViewSettings root, bool? value) =>
      root.copyWith(incognito: value);

  static String? _getPersistentStoreIdentifier(WebViewSettings root) =>
      root.persistentStoreIdentifier;

  static WebViewSettings _setPersistentStoreIdentifier(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(persistentStoreIdentifier: value);

  static bool? _getCacheEnabled(WebViewSettings root) => root.cacheEnabled;

  static WebViewSettings _setCacheEnabled(WebViewSettings root, bool? value) =>
      root.copyWith(cacheEnabled: value);

  static bool? _getTransparentBackground(WebViewSettings root) =>
      root.transparentBackground;

  static WebViewSettings _setTransparentBackground(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(transparentBackground: value);

  static bool? _getDisableVerticalScroll(WebViewSettings root) =>
      root.disableVerticalScroll;

  static WebViewSettings _setDisableVerticalScroll(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableVerticalScroll: value);

  static bool? _getDisableHorizontalScroll(WebViewSettings root) =>
      root.disableHorizontalScroll;

  static WebViewSettings _setDisableHorizontalScroll(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableHorizontalScroll: value);

  static bool? _getDisableContextMenu(WebViewSettings root) =>
      root.disableContextMenu;

  static WebViewSettings _setDisableContextMenu(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableContextMenu: value);

  static bool? _getStylusHandwritingEnabled(WebViewSettings root) =>
      root.stylusHandwritingEnabled;

  static WebViewSettings _setStylusHandwritingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(stylusHandwritingEnabled: value);

  static bool? _getAllowFileAccessFromFileURLs(WebViewSettings root) =>
      root.allowFileAccessFromFileURLs;

  static WebViewSettings _setAllowFileAccessFromFileURLs(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccessFromFileURLs: value);

  static bool? _getAllowUniversalAccessFromFileURLs(WebViewSettings root) =>
      root.allowUniversalAccessFromFileURLs;

  static WebViewSettings _setAllowUniversalAccessFromFileURLs(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowUniversalAccessFromFileURLs: value);

  static bool? _getBuiltInZoomControls(WebViewSettings root) =>
      root.builtInZoomControls;

  static WebViewSettings _setBuiltInZoomControls(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(builtInZoomControls: value);

  static bool? _getDisplayZoomControls(WebViewSettings root) =>
      root.displayZoomControls;

  static WebViewSettings _setDisplayZoomControls(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(displayZoomControls: value);

  static bool? _getDatabaseEnabled(WebViewSettings root) =>
      root.databaseEnabled;

  static WebViewSettings _setDatabaseEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(databaseEnabled: value);

  static bool? _getUseWideViewPort(WebViewSettings root) =>
      root.useWideViewPort;

  static WebViewSettings _setUseWideViewPort(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useWideViewPort: value);

  static bool? _getSafeBrowsingEnabled(WebViewSettings root) =>
      root.safeBrowsingEnabled;

  static WebViewSettings _setSafeBrowsingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(safeBrowsingEnabled: value);

  static bool? _getAllowContentAccess(WebViewSettings root) =>
      root.allowContentAccess;

  static WebViewSettings _setAllowContentAccess(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowContentAccess: value);

  static bool? _getAllowFileAccess(WebViewSettings root) =>
      root.allowFileAccess;

  static WebViewSettings _setAllowFileAccess(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccess: value);

  static bool? _getBlockNetworkImage(WebViewSettings root) =>
      root.blockNetworkImage;

  static WebViewSettings _setBlockNetworkImage(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkImage: value);

  static bool? _getBlockNetworkLoads(WebViewSettings root) =>
      root.blockNetworkLoads;

  static WebViewSettings _setBlockNetworkLoads(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkLoads: value);

  static String? _getCacheMode(WebViewSettings root) => root.cacheMode;

  static WebViewSettings _setCacheMode(WebViewSettings root, String? value) =>
      root.copyWith(cacheMode: value);

  static String? _getCursiveFontFamily(WebViewSettings root) =>
      root.cursiveFontFamily;

  static WebViewSettings _setCursiveFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(cursiveFontFamily: value);

  static int? _getDefaultFixedFontSize(WebViewSettings root) =>
      root.defaultFixedFontSize;

  static WebViewSettings _setDefaultFixedFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFixedFontSize: value);

  static int? _getDefaultFontSize(WebViewSettings root) => root.defaultFontSize;

  static WebViewSettings _setDefaultFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFontSize: value);

  static String? _getDefaultTextEncodingName(WebViewSettings root) =>
      root.defaultTextEncodingName;

  static WebViewSettings _setDefaultTextEncodingName(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(defaultTextEncodingName: value);

  static String? _getDisabledActionModeMenuItems(WebViewSettings root) =>
      root.disabledActionModeMenuItems;

  static WebViewSettings _setDisabledActionModeMenuItems(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(disabledActionModeMenuItems: value);

  static String? _getFantasyFontFamily(WebViewSettings root) =>
      root.fantasyFontFamily;

  static WebViewSettings _setFantasyFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(fantasyFontFamily: value);

  static String? _getFixedFontFamily(WebViewSettings root) =>
      root.fixedFontFamily;

  static WebViewSettings _setFixedFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(fixedFontFamily: value);

  static String? _getForceDark(WebViewSettings root) => root.forceDark;

  static WebViewSettings _setForceDark(WebViewSettings root, String? value) =>
      root.copyWith(forceDark: value);

  static String? _getForceDarkStrategy(WebViewSettings root) =>
      root.forceDarkStrategy;

  static WebViewSettings _setForceDarkStrategy(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(forceDarkStrategy: value);

  static bool? _getGeolocationEnabled(WebViewSettings root) =>
      root.geolocationEnabled;

  static WebViewSettings _setGeolocationEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(geolocationEnabled: value);

  static String? _getLayoutAlgorithm(WebViewSettings root) =>
      root.layoutAlgorithm;

  static WebViewSettings _setLayoutAlgorithm(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(layoutAlgorithm: value);

  static bool? _getLoadWithOverviewMode(WebViewSettings root) =>
      root.loadWithOverviewMode;

  static WebViewSettings _setLoadWithOverviewMode(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(loadWithOverviewMode: value);

  static bool? _getLoadsImagesAutomatically(WebViewSettings root) =>
      root.loadsImagesAutomatically;

  static WebViewSettings _setLoadsImagesAutomatically(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(loadsImagesAutomatically: value);

  static int? _getMinimumLogicalFontSize(WebViewSettings root) =>
      root.minimumLogicalFontSize;

  static WebViewSettings _setMinimumLogicalFontSize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(minimumLogicalFontSize: value);

  static bool? _getNeedInitialFocus(WebViewSettings root) =>
      root.needInitialFocus;

  static WebViewSettings _setNeedInitialFocus(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(needInitialFocus: value);

  static bool? _getOffscreenPreRaster(WebViewSettings root) =>
      root.offscreenPreRaster;

  static WebViewSettings _setOffscreenPreRaster(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(offscreenPreRaster: value);

  static String? _getSansSerifFontFamily(WebViewSettings root) =>
      root.sansSerifFontFamily;

  static WebViewSettings _setSansSerifFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(sansSerifFontFamily: value);

  static String? _getSerifFontFamily(WebViewSettings root) =>
      root.serifFontFamily;

  static WebViewSettings _setSerifFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(serifFontFamily: value);

  static String? _getStandardFontFamily(WebViewSettings root) =>
      root.standardFontFamily;

  static WebViewSettings _setStandardFontFamily(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(standardFontFamily: value);

  static bool? _getSaveFormData(WebViewSettings root) => root.saveFormData;

  static WebViewSettings _setSaveFormData(WebViewSettings root, bool? value) =>
      root.copyWith(saveFormData: value);

  static bool? _getThirdPartyCookiesEnabled(WebViewSettings root) =>
      root.thirdPartyCookiesEnabled;

  static WebViewSettings _setThirdPartyCookiesEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(thirdPartyCookiesEnabled: value);

  static bool? _getHardwareAcceleration(WebViewSettings root) =>
      root.hardwareAcceleration;

  static WebViewSettings _setHardwareAcceleration(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(hardwareAcceleration: value);

  static int? _getInitialScale(WebViewSettings root) => root.initialScale;

  static WebViewSettings _setInitialScale(WebViewSettings root, int? value) =>
      root.copyWith(initialScale: value);

  static bool? _getSupportMultipleWindows(WebViewSettings root) =>
      root.supportMultipleWindows;

  static WebViewSettings _setSupportMultipleWindows(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(supportMultipleWindows: value);

  static String? _getRegexToCancelSubFramesLoading(WebViewSettings root) =>
      root.regexToCancelSubFramesLoading;

  static WebViewSettings _setRegexToCancelSubFramesLoading(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelSubFramesLoading: value);

  static String? _getRegexToCancelOverrideUrlLoading(WebViewSettings root) =>
      root.regexToCancelOverrideUrlLoading;

  static WebViewSettings _setRegexToCancelOverrideUrlLoading(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelOverrideUrlLoading: value);

  static bool? _getUseHybridComposition(WebViewSettings root) =>
      root.useHybridComposition;

  static WebViewSettings _setUseHybridComposition(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useHybridComposition: value);

  static bool? _getUseShouldInterceptRequest(WebViewSettings root) =>
      root.useShouldInterceptRequest;

  static WebViewSettings _setUseShouldInterceptRequest(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptRequest: value);

  static bool? _getUseOnRenderProcessGone(WebViewSettings root) =>
      root.useOnRenderProcessGone;

  static WebViewSettings _setUseOnRenderProcessGone(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnRenderProcessGone: value);

  static String? _getOverScrollMode(WebViewSettings root) =>
      root.overScrollMode;

  static WebViewSettings _setOverScrollMode(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(overScrollMode: value);

  static bool? _getNetworkAvailable(WebViewSettings root) =>
      root.networkAvailable;

  static WebViewSettings _setNetworkAvailable(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(networkAvailable: value);

  static String? _getScrollBarStyle(WebViewSettings root) =>
      root.scrollBarStyle;

  static WebViewSettings _setScrollBarStyle(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(scrollBarStyle: value);

  static String? _getVerticalScrollbarPosition(WebViewSettings root) =>
      root.verticalScrollbarPosition;

  static WebViewSettings _setVerticalScrollbarPosition(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(verticalScrollbarPosition: value);

  static int? _getScrollBarDefaultDelayBeforeFade(WebViewSettings root) =>
      root.scrollBarDefaultDelayBeforeFade;

  static WebViewSettings _setScrollBarDefaultDelayBeforeFade(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarDefaultDelayBeforeFade: value);

  static bool? _getScrollbarFadingEnabled(WebViewSettings root) =>
      root.scrollbarFadingEnabled;

  static WebViewSettings _setScrollbarFadingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(scrollbarFadingEnabled: value);

  static int? _getScrollBarFadeDuration(WebViewSettings root) =>
      root.scrollBarFadeDuration;

  static WebViewSettings _setScrollBarFadeDuration(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarFadeDuration: value);

  static String? _getRendererPriorityPolicy(WebViewSettings root) =>
      root.rendererPriorityPolicy;

  static WebViewSettings _setRendererPriorityPolicy(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(rendererPriorityPolicy: value);

  static bool? _getDisableDefaultErrorPage(WebViewSettings root) =>
      root.disableDefaultErrorPage;

  static WebViewSettings _setDisableDefaultErrorPage(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableDefaultErrorPage: value);

  static int? _getVerticalScrollbarThumbColor(WebViewSettings root) =>
      root.verticalScrollbarThumbColor;

  static WebViewSettings _setVerticalScrollbarThumbColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(verticalScrollbarThumbColor: value);

  static int? _getVerticalScrollbarTrackColor(WebViewSettings root) =>
      root.verticalScrollbarTrackColor;

  static WebViewSettings _setVerticalScrollbarTrackColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(verticalScrollbarTrackColor: value);

  static int? _getHorizontalScrollbarThumbColor(WebViewSettings root) =>
      root.horizontalScrollbarThumbColor;

  static WebViewSettings _setHorizontalScrollbarThumbColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(horizontalScrollbarThumbColor: value);

  static int? _getHorizontalScrollbarTrackColor(WebViewSettings root) =>
      root.horizontalScrollbarTrackColor;

  static WebViewSettings _setHorizontalScrollbarTrackColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(horizontalScrollbarTrackColor: value);

  static bool? _getAlgorithmicDarkeningAllowed(WebViewSettings root) =>
      root.algorithmicDarkeningAllowed;

  static WebViewSettings _setAlgorithmicDarkeningAllowed(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(algorithmicDarkeningAllowed: value);

  static bool? _getPaymentRequestEnabled(WebViewSettings root) =>
      root.paymentRequestEnabled;

  static WebViewSettings _setPaymentRequestEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(paymentRequestEnabled: value);

  static String? _getWebAuthenticationSupport(WebViewSettings root) =>
      root.webAuthenticationSupport;

  static WebViewSettings _setWebAuthenticationSupport(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(webAuthenticationSupport: value);

  static bool? _getEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettings root,
  ) => root.enterpriseAuthenticationAppLinkPolicyEnabled;

  static WebViewSettings _setEnterpriseAuthenticationAppLinkPolicyEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(enterpriseAuthenticationAppLinkPolicyEnabled: value);

  static String? _getDefaultVideoPoster(WebViewSettings root) =>
      root.defaultVideoPoster;

  static WebViewSettings _setDefaultVideoPoster(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(defaultVideoPoster: value);

  static List<String>? _getRequestedWithHeaderOriginAllowList(
    WebViewSettings root,
  ) => root.requestedWithHeaderOriginAllowList;

  static WebViewSettings _setRequestedWithHeaderOriginAllowList(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(requestedWithHeaderOriginAllowList: value);

  static bool? _getDisallowOverScroll(WebViewSettings root) =>
      root.disallowOverScroll;

  static WebViewSettings _setDisallowOverScroll(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disallowOverScroll: value);

  static bool? _getEnableViewportScale(WebViewSettings root) =>
      root.enableViewportScale;

  static WebViewSettings _setEnableViewportScale(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(enableViewportScale: value);

  static bool? _getSuppressesIncrementalRendering(WebViewSettings root) =>
      root.suppressesIncrementalRendering;

  static WebViewSettings _setSuppressesIncrementalRendering(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(suppressesIncrementalRendering: value);

  static bool? _getAllowsAirPlayForMediaPlayback(WebViewSettings root) =>
      root.allowsAirPlayForMediaPlayback;

  static WebViewSettings _setAllowsAirPlayForMediaPlayback(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsAirPlayForMediaPlayback: value);

  static bool? _getAllowsBackForwardNavigationGestures(WebViewSettings root) =>
      root.allowsBackForwardNavigationGestures;

  static WebViewSettings _setAllowsBackForwardNavigationGestures(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsBackForwardNavigationGestures: value);

  static bool? _getAllowsLinkPreview(WebViewSettings root) =>
      root.allowsLinkPreview;

  static WebViewSettings _setAllowsLinkPreview(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsLinkPreview: value);

  static bool? _getIgnoresViewportScaleLimits(WebViewSettings root) =>
      root.ignoresViewportScaleLimits;

  static WebViewSettings _setIgnoresViewportScaleLimits(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(ignoresViewportScaleLimits: value);

  static bool? _getAllowsInlineMediaPlayback(WebViewSettings root) =>
      root.allowsInlineMediaPlayback;

  static WebViewSettings _setAllowsInlineMediaPlayback(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsInlineMediaPlayback: value);

  static bool? _getAllowsPictureInPictureMediaPlayback(WebViewSettings root) =>
      root.allowsPictureInPictureMediaPlayback;

  static WebViewSettings _setAllowsPictureInPictureMediaPlayback(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsPictureInPictureMediaPlayback: value);

  static bool? _getIsFraudulentWebsiteWarningEnabled(WebViewSettings root) =>
      root.isFraudulentWebsiteWarningEnabled;

  static WebViewSettings _setIsFraudulentWebsiteWarningEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isFraudulentWebsiteWarningEnabled: value);

  static String? _getSelectionGranularity(WebViewSettings root) =>
      root.selectionGranularity;

  static WebViewSettings _setSelectionGranularity(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(selectionGranularity: value);

  static List<String>? _getDataDetectorTypes(WebViewSettings root) =>
      root.dataDetectorTypes;

  static WebViewSettings _setDataDetectorTypes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(dataDetectorTypes: value);

  static bool? _getSharedCookiesEnabled(WebViewSettings root) =>
      root.sharedCookiesEnabled;

  static WebViewSettings _setSharedCookiesEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(sharedCookiesEnabled: value);

  static bool? _getAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettings root,
  ) => root.automaticallyAdjustsScrollIndicatorInsets;

  static WebViewSettings _setAutomaticallyAdjustsScrollIndicatorInsets(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(automaticallyAdjustsScrollIndicatorInsets: value);

  static bool? _getAccessibilityIgnoresInvertColors(WebViewSettings root) =>
      root.accessibilityIgnoresInvertColors;

  static WebViewSettings _setAccessibilityIgnoresInvertColors(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(accessibilityIgnoresInvertColors: value);

  static String? _getDecelerationRate(WebViewSettings root) =>
      root.decelerationRate;

  static WebViewSettings _setDecelerationRate(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(decelerationRate: value);

  static bool? _getAlwaysBounceVertical(WebViewSettings root) =>
      root.alwaysBounceVertical;

  static WebViewSettings _setAlwaysBounceVertical(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceVertical: value);

  static bool? _getAlwaysBounceHorizontal(WebViewSettings root) =>
      root.alwaysBounceHorizontal;

  static WebViewSettings _setAlwaysBounceHorizontal(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceHorizontal: value);

  static bool? _getBouncesHorizontally(WebViewSettings root) =>
      root.bouncesHorizontally;

  static WebViewSettings _setBouncesHorizontally(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesHorizontally: value);

  static bool? _getBouncesVertically(WebViewSettings root) =>
      root.bouncesVertically;

  static WebViewSettings _setBouncesVertically(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesVertically: value);

  static bool? _getScrollsToTop(WebViewSettings root) => root.scrollsToTop;

  static WebViewSettings _setScrollsToTop(WebViewSettings root, bool? value) =>
      root.copyWith(scrollsToTop: value);

  static bool? _getIsPagingEnabled(WebViewSettings root) =>
      root.isPagingEnabled;

  static WebViewSettings _setIsPagingEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isPagingEnabled: value);

  static double? _getMaximumZoomScale(WebViewSettings root) =>
      root.maximumZoomScale;

  static WebViewSettings _setMaximumZoomScale(
    WebViewSettings root,
    double? value,
  ) => root.copyWith(maximumZoomScale: value);

  static double? _getMinimumZoomScale(WebViewSettings root) =>
      root.minimumZoomScale;

  static WebViewSettings _setMinimumZoomScale(
    WebViewSettings root,
    double? value,
  ) => root.copyWith(minimumZoomScale: value);

  static String? _getContentInsetAdjustmentBehavior(WebViewSettings root) =>
      root.contentInsetAdjustmentBehavior;

  static WebViewSettings _setContentInsetAdjustmentBehavior(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(contentInsetAdjustmentBehavior: value);

  static bool? _getIsDirectionalLockEnabled(WebViewSettings root) =>
      root.isDirectionalLockEnabled;

  static WebViewSettings _setIsDirectionalLockEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isDirectionalLockEnabled: value);

  static String? _getMediaType(WebViewSettings root) => root.mediaType;

  static WebViewSettings _setMediaType(WebViewSettings root, String? value) =>
      root.copyWith(mediaType: value);

  static double? _getPageZoom(WebViewSettings root) => root.pageZoom;

  static WebViewSettings _setPageZoom(WebViewSettings root, double? value) =>
      root.copyWith(pageZoom: value);

  static bool? _getLimitsNavigationsToAppBoundDomains(WebViewSettings root) =>
      root.limitsNavigationsToAppBoundDomains;

  static WebViewSettings _setLimitsNavigationsToAppBoundDomains(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(limitsNavigationsToAppBoundDomains: value);

  static bool? _getUseOnNavigationResponse(WebViewSettings root) =>
      root.useOnNavigationResponse;

  static WebViewSettings _setUseOnNavigationResponse(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnNavigationResponse: value);

  static bool? _getApplePayAPIEnabled(WebViewSettings root) =>
      root.applePayAPIEnabled;

  static WebViewSettings _setApplePayAPIEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(applePayAPIEnabled: value);

  static String? _getAllowingReadAccessTo(WebViewSettings root) =>
      root.allowingReadAccessTo;

  static WebViewSettings _setAllowingReadAccessTo(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(allowingReadAccessTo: value);

  static bool? _getDisableLongPressContextMenuOnLinks(WebViewSettings root) =>
      root.disableLongPressContextMenuOnLinks;

  static WebViewSettings _setDisableLongPressContextMenuOnLinks(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableLongPressContextMenuOnLinks: value);

  static bool? _getDisableInputAccessoryView(WebViewSettings root) =>
      root.disableInputAccessoryView;

  static WebViewSettings _setDisableInputAccessoryView(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(disableInputAccessoryView: value);

  static int? _getUnderPageBackgroundColor(WebViewSettings root) =>
      root.underPageBackgroundColor;

  static WebViewSettings _setUnderPageBackgroundColor(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(underPageBackgroundColor: value);

  static bool? _getIsTextInteractionEnabled(WebViewSettings root) =>
      root.isTextInteractionEnabled;

  static WebViewSettings _setIsTextInteractionEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isTextInteractionEnabled: value);

  static bool? _getIsSiteSpecificQuirksModeEnabled(WebViewSettings root) =>
      root.isSiteSpecificQuirksModeEnabled;

  static WebViewSettings _setIsSiteSpecificQuirksModeEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isSiteSpecificQuirksModeEnabled: value);

  static bool? _getUpgradeKnownHostsToHTTPS(WebViewSettings root) =>
      root.upgradeKnownHostsToHTTPS;

  static WebViewSettings _setUpgradeKnownHostsToHTTPS(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(upgradeKnownHostsToHTTPS: value);

  static bool? _getIsElementFullscreenEnabled(WebViewSettings root) =>
      root.isElementFullscreenEnabled;

  static WebViewSettings _setIsElementFullscreenEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isElementFullscreenEnabled: value);

  static bool? _getIsFindInteractionEnabled(WebViewSettings root) =>
      root.isFindInteractionEnabled;

  static WebViewSettings _setIsFindInteractionEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(isFindInteractionEnabled: value);

  static String? _getMinimumViewportInset(WebViewSettings root) =>
      root.minimumViewportInset;

  static WebViewSettings _setMinimumViewportInset(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(minimumViewportInset: value);

  static String? _getMaximumViewportInset(WebViewSettings root) =>
      root.maximumViewportInset;

  static WebViewSettings _setMaximumViewportInset(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(maximumViewportInset: value);

  static bool? _getIsInspectable(WebViewSettings root) => root.isInspectable;

  static WebViewSettings _setIsInspectable(WebViewSettings root, bool? value) =>
      root.copyWith(isInspectable: value);

  static bool? _getShouldPrintBackgrounds(WebViewSettings root) =>
      root.shouldPrintBackgrounds;

  static WebViewSettings _setShouldPrintBackgrounds(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(shouldPrintBackgrounds: value);

  static bool? _getAllowBackgroundAudioPlaying(WebViewSettings root) =>
      root.allowBackgroundAudioPlaying;

  static WebViewSettings _setAllowBackgroundAudioPlaying(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(allowBackgroundAudioPlaying: value);

  static String? _getWebViewAssetLoader(WebViewSettings root) =>
      root.webViewAssetLoader;

  static WebViewSettings _setWebViewAssetLoader(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(webViewAssetLoader: value);

  static String? _getIframeAllow(WebViewSettings root) => root.iframeAllow;

  static WebViewSettings _setIframeAllow(WebViewSettings root, String? value) =>
      root.copyWith(iframeAllow: value);

  static bool? _getIframeAllowFullscreen(WebViewSettings root) =>
      root.iframeAllowFullscreen;

  static WebViewSettings _setIframeAllowFullscreen(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(iframeAllowFullscreen: value);

  static String? _getIframeSandbox(WebViewSettings root) => root.iframeSandbox;

  static WebViewSettings _setIframeSandbox(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(iframeSandbox: value);

  static String? _getIframeReferrerPolicy(WebViewSettings root) =>
      root.iframeReferrerPolicy;

  static WebViewSettings _setIframeReferrerPolicy(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(iframeReferrerPolicy: value);

  static String? _getIframeName(WebViewSettings root) => root.iframeName;

  static WebViewSettings _setIframeName(WebViewSettings root, String? value) =>
      root.copyWith(iframeName: value);

  static String? _getIframeCsp(WebViewSettings root) => root.iframeCsp;

  static WebViewSettings _setIframeCsp(WebViewSettings root, String? value) =>
      root.copyWith(iframeCsp: value);

  static bool? _getDismissDialogues(WebViewSettings root) =>
      root.dismissDialogues;

  static WebViewSettings _setDismissDialogues(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(dismissDialogues: value);

  static bool? _getConsoleLogEnabled(WebViewSettings root) =>
      root.consoleLogEnabled;

  static WebViewSettings _setConsoleLogEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(consoleLogEnabled: value);

  static bool? _getPasskeyBridgeEnabled(WebViewSettings root) =>
      root.passkeyBridgeEnabled;

  static WebViewSettings _setPasskeyBridgeEnabled(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(passkeyBridgeEnabled: value);

  static List<String>? _getInsetsForWebContentToIgnore(WebViewSettings root) =>
      root.insetsForWebContentToIgnore;

  static WebViewSettings _setInsetsForWebContentToIgnore(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(insetsForWebContentToIgnore: value);

  static bool? _getUseNetworkCapture(WebViewSettings root) =>
      root.useNetworkCapture;

  static WebViewSettings _setUseNetworkCapture(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(useNetworkCapture: value);

  static int? _getNetworkCaptureMaxBodySize(WebViewSettings root) =>
      root.networkCaptureMaxBodySize;

  static WebViewSettings _setNetworkCaptureMaxBodySize(
    WebViewSettings root,
    int? value,
  ) => root.copyWith(networkCaptureMaxBodySize: value);

  static bool? _getNetworkCaptureBodies(WebViewSettings root) =>
      root.networkCaptureBodies;

  static WebViewSettings _setNetworkCaptureBodies(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBodies: value);

  static bool? _getNetworkCaptureBinaryBodies(WebViewSettings root) =>
      root.networkCaptureBinaryBodies;

  static WebViewSettings _setNetworkCaptureBinaryBodies(
    WebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBinaryBodies: value);

  static List<String>? _getNetworkCaptureUrlPatterns(WebViewSettings root) =>
      root.networkCaptureUrlPatterns;

  static WebViewSettings _setNetworkCaptureUrlPatterns(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureUrlPatterns: value);

  static String? _getNetworkCaptureUrlPatternType(WebViewSettings root) =>
      root.networkCaptureUrlPatternType;

  static WebViewSettings _setNetworkCaptureUrlPatternType(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(networkCaptureUrlPatternType: value);

  static List<String>? _getNetworkCaptureResourceTypes(WebViewSettings root) =>
      root.networkCaptureResourceTypes;

  static WebViewSettings _setNetworkCaptureResourceTypes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureResourceTypes: value);

  static List<String>? _getNetworkCaptureMimeTypes(WebViewSettings root) =>
      root.networkCaptureMimeTypes;

  static WebViewSettings _setNetworkCaptureMimeTypes(
    WebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureMimeTypes: value);

  static String? _getNetworkCapture(WebViewSettings root) =>
      root.networkCapture;

  static WebViewSettings _setNetworkCapture(
    WebViewSettings root,
    String? value,
  ) => root.copyWith(networkCapture: value);
}

/// The reflection-free value descriptor for [WebViewSettings] (arrrrny/zorphy#1167).
final class _WebViewSettingsDescriptor
    implements ZorphyValueDescriptor<WebViewSettings> {
  const _WebViewSettingsDescriptor._();

  String get typeName {
    return 'WebViewSettings';
  }

  List<Field<WebViewSettings, Object?>> get fields {
    return [
      Field<WebViewSettings, Object?>(
        'javaScriptEnabled',
        (entity) => entity.javaScriptEnabled,
        (entity, value) => entity.copyWith(javaScriptEnabled: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'domStorageEnabled',
        (entity) => entity.domStorageEnabled,
        (entity, value) => entity.copyWith(domStorageEnabled: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'userAgent',
        (entity) => entity.userAgent,
        (entity, value) => entity.copyWith(userAgent: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'mediaPlaybackRequiresUserGesture',
        (entity) => entity.mediaPlaybackRequiresUserGesture,
        (entity, value) =>
            entity.copyWith(mediaPlaybackRequiresUserGesture: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'mixedContentMode',
        (entity) => entity.mixedContentMode,
        (entity, value) =>
            entity.copyWith(mixedContentMode: value as MixedContentMode),
      ),
      Field<WebViewSettings, Object?>(
        'supportZoom',
        (entity) => entity.supportZoom,
        (entity, value) => entity.copyWith(supportZoom: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'backgroundColor',
        (entity) => entity.backgroundColor,
        (entity, value) => entity.copyWith(backgroundColor: value as int),
      ),
      Field<WebViewSettings, Object?>(
        'debuggingEnabled',
        (entity) => entity.debuggingEnabled,
        (entity, value) => entity.copyWith(debuggingEnabled: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'bridgeEnabled',
        (entity) => entity.bridgeEnabled,
        (entity, value) => entity.copyWith(bridgeEnabled: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'bridgeAllowedOrigins',
        (entity) => entity.bridgeAllowedOrigins,
        (entity, value) =>
            entity.copyWith(bridgeAllowedOrigins: value as List<String>),
      ),
      Field<WebViewSettings, Object?>(
        'captureEnabled',
        (entity) => entity.captureEnabled,
        (entity, value) => entity.copyWith(captureEnabled: value as bool),
      ),
      Field<WebViewSettings, Object?>(
        'useShouldOverrideUrlLoading',
        (entity) => entity.useShouldOverrideUrlLoading,
        (entity, value) =>
            entity.copyWith(useShouldOverrideUrlLoading: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useOnLoadResource',
        (entity) => entity.useOnLoadResource,
        (entity, value) => entity.copyWith(useOnLoadResource: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useOnDownloadStart',
        (entity) => entity.useOnDownloadStart,
        (entity, value) => entity.copyWith(useOnDownloadStart: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'applicationNameForUserAgent',
        (entity) => entity.applicationNameForUserAgent,
        (entity, value) =>
            entity.copyWith(applicationNameForUserAgent: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'javaScriptCanOpenWindowsAutomatically',
        (entity) => entity.javaScriptCanOpenWindowsAutomatically,
        (entity, value) => entity.copyWith(
          javaScriptCanOpenWindowsAutomatically: value as bool?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'minimumFontSize',
        (entity) => entity.minimumFontSize,
        (entity, value) => entity.copyWith(minimumFontSize: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'verticalScrollBarEnabled',
        (entity) => entity.verticalScrollBarEnabled,
        (entity, value) =>
            entity.copyWith(verticalScrollBarEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'horizontalScrollBarEnabled',
        (entity) => entity.horizontalScrollBarEnabled,
        (entity, value) =>
            entity.copyWith(horizontalScrollBarEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'resourceCustomSchemes',
        (entity) => entity.resourceCustomSchemes,
        (entity, value) =>
            entity.copyWith(resourceCustomSchemes: value as List<String>?),
      ),
      Field<WebViewSettings, Object?>(
        'contentBlockers',
        (entity) => entity.contentBlockers,
        (entity, value) =>
            entity.copyWith(contentBlockers: value as List<String>?),
      ),
      Field<WebViewSettings, Object?>(
        'preferredContentMode',
        (entity) => entity.preferredContentMode,
        (entity, value) =>
            entity.copyWith(preferredContentMode: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'useShouldInterceptAjaxRequest',
        (entity) => entity.useShouldInterceptAjaxRequest,
        (entity, value) =>
            entity.copyWith(useShouldInterceptAjaxRequest: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'interceptOnlyAsyncAjaxRequests',
        (entity) => entity.interceptOnlyAsyncAjaxRequests,
        (entity, value) =>
            entity.copyWith(interceptOnlyAsyncAjaxRequests: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useShouldInterceptFetchRequest',
        (entity) => entity.useShouldInterceptFetchRequest,
        (entity, value) =>
            entity.copyWith(useShouldInterceptFetchRequest: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'incognito',
        (entity) => entity.incognito,
        (entity, value) => entity.copyWith(incognito: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'persistentStoreIdentifier',
        (entity) => entity.persistentStoreIdentifier,
        (entity, value) =>
            entity.copyWith(persistentStoreIdentifier: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'cacheEnabled',
        (entity) => entity.cacheEnabled,
        (entity, value) => entity.copyWith(cacheEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'transparentBackground',
        (entity) => entity.transparentBackground,
        (entity, value) =>
            entity.copyWith(transparentBackground: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'disableVerticalScroll',
        (entity) => entity.disableVerticalScroll,
        (entity, value) =>
            entity.copyWith(disableVerticalScroll: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'disableHorizontalScroll',
        (entity) => entity.disableHorizontalScroll,
        (entity, value) =>
            entity.copyWith(disableHorizontalScroll: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'disableContextMenu',
        (entity) => entity.disableContextMenu,
        (entity, value) => entity.copyWith(disableContextMenu: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'stylusHandwritingEnabled',
        (entity) => entity.stylusHandwritingEnabled,
        (entity, value) =>
            entity.copyWith(stylusHandwritingEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowFileAccessFromFileURLs',
        (entity) => entity.allowFileAccessFromFileURLs,
        (entity, value) =>
            entity.copyWith(allowFileAccessFromFileURLs: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowUniversalAccessFromFileURLs',
        (entity) => entity.allowUniversalAccessFromFileURLs,
        (entity, value) =>
            entity.copyWith(allowUniversalAccessFromFileURLs: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'builtInZoomControls',
        (entity) => entity.builtInZoomControls,
        (entity, value) => entity.copyWith(builtInZoomControls: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'displayZoomControls',
        (entity) => entity.displayZoomControls,
        (entity, value) => entity.copyWith(displayZoomControls: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'databaseEnabled',
        (entity) => entity.databaseEnabled,
        (entity, value) => entity.copyWith(databaseEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useWideViewPort',
        (entity) => entity.useWideViewPort,
        (entity, value) => entity.copyWith(useWideViewPort: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'safeBrowsingEnabled',
        (entity) => entity.safeBrowsingEnabled,
        (entity, value) => entity.copyWith(safeBrowsingEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowContentAccess',
        (entity) => entity.allowContentAccess,
        (entity, value) => entity.copyWith(allowContentAccess: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowFileAccess',
        (entity) => entity.allowFileAccess,
        (entity, value) => entity.copyWith(allowFileAccess: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'blockNetworkImage',
        (entity) => entity.blockNetworkImage,
        (entity, value) => entity.copyWith(blockNetworkImage: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'blockNetworkLoads',
        (entity) => entity.blockNetworkLoads,
        (entity, value) => entity.copyWith(blockNetworkLoads: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'cacheMode',
        (entity) => entity.cacheMode,
        (entity, value) => entity.copyWith(cacheMode: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'cursiveFontFamily',
        (entity) => entity.cursiveFontFamily,
        (entity, value) => entity.copyWith(cursiveFontFamily: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'defaultFixedFontSize',
        (entity) => entity.defaultFixedFontSize,
        (entity, value) => entity.copyWith(defaultFixedFontSize: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'defaultFontSize',
        (entity) => entity.defaultFontSize,
        (entity, value) => entity.copyWith(defaultFontSize: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'defaultTextEncodingName',
        (entity) => entity.defaultTextEncodingName,
        (entity, value) =>
            entity.copyWith(defaultTextEncodingName: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'disabledActionModeMenuItems',
        (entity) => entity.disabledActionModeMenuItems,
        (entity, value) =>
            entity.copyWith(disabledActionModeMenuItems: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'fantasyFontFamily',
        (entity) => entity.fantasyFontFamily,
        (entity, value) => entity.copyWith(fantasyFontFamily: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'fixedFontFamily',
        (entity) => entity.fixedFontFamily,
        (entity, value) => entity.copyWith(fixedFontFamily: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'forceDark',
        (entity) => entity.forceDark,
        (entity, value) => entity.copyWith(forceDark: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'forceDarkStrategy',
        (entity) => entity.forceDarkStrategy,
        (entity, value) => entity.copyWith(forceDarkStrategy: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'geolocationEnabled',
        (entity) => entity.geolocationEnabled,
        (entity, value) => entity.copyWith(geolocationEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'layoutAlgorithm',
        (entity) => entity.layoutAlgorithm,
        (entity, value) => entity.copyWith(layoutAlgorithm: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'loadWithOverviewMode',
        (entity) => entity.loadWithOverviewMode,
        (entity, value) =>
            entity.copyWith(loadWithOverviewMode: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'loadsImagesAutomatically',
        (entity) => entity.loadsImagesAutomatically,
        (entity, value) =>
            entity.copyWith(loadsImagesAutomatically: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'minimumLogicalFontSize',
        (entity) => entity.minimumLogicalFontSize,
        (entity, value) =>
            entity.copyWith(minimumLogicalFontSize: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'needInitialFocus',
        (entity) => entity.needInitialFocus,
        (entity, value) => entity.copyWith(needInitialFocus: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'offscreenPreRaster',
        (entity) => entity.offscreenPreRaster,
        (entity, value) => entity.copyWith(offscreenPreRaster: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'sansSerifFontFamily',
        (entity) => entity.sansSerifFontFamily,
        (entity, value) =>
            entity.copyWith(sansSerifFontFamily: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'serifFontFamily',
        (entity) => entity.serifFontFamily,
        (entity, value) => entity.copyWith(serifFontFamily: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'standardFontFamily',
        (entity) => entity.standardFontFamily,
        (entity, value) =>
            entity.copyWith(standardFontFamily: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'saveFormData',
        (entity) => entity.saveFormData,
        (entity, value) => entity.copyWith(saveFormData: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'thirdPartyCookiesEnabled',
        (entity) => entity.thirdPartyCookiesEnabled,
        (entity, value) =>
            entity.copyWith(thirdPartyCookiesEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'hardwareAcceleration',
        (entity) => entity.hardwareAcceleration,
        (entity, value) =>
            entity.copyWith(hardwareAcceleration: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'initialScale',
        (entity) => entity.initialScale,
        (entity, value) => entity.copyWith(initialScale: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'supportMultipleWindows',
        (entity) => entity.supportMultipleWindows,
        (entity, value) =>
            entity.copyWith(supportMultipleWindows: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'regexToCancelSubFramesLoading',
        (entity) => entity.regexToCancelSubFramesLoading,
        (entity, value) =>
            entity.copyWith(regexToCancelSubFramesLoading: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'regexToCancelOverrideUrlLoading',
        (entity) => entity.regexToCancelOverrideUrlLoading,
        (entity, value) =>
            entity.copyWith(regexToCancelOverrideUrlLoading: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'useHybridComposition',
        (entity) => entity.useHybridComposition,
        (entity, value) =>
            entity.copyWith(useHybridComposition: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useShouldInterceptRequest',
        (entity) => entity.useShouldInterceptRequest,
        (entity, value) =>
            entity.copyWith(useShouldInterceptRequest: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useOnRenderProcessGone',
        (entity) => entity.useOnRenderProcessGone,
        (entity, value) =>
            entity.copyWith(useOnRenderProcessGone: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'overScrollMode',
        (entity) => entity.overScrollMode,
        (entity, value) => entity.copyWith(overScrollMode: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'networkAvailable',
        (entity) => entity.networkAvailable,
        (entity, value) => entity.copyWith(networkAvailable: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'scrollBarStyle',
        (entity) => entity.scrollBarStyle,
        (entity, value) => entity.copyWith(scrollBarStyle: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'verticalScrollbarPosition',
        (entity) => entity.verticalScrollbarPosition,
        (entity, value) =>
            entity.copyWith(verticalScrollbarPosition: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'scrollBarDefaultDelayBeforeFade',
        (entity) => entity.scrollBarDefaultDelayBeforeFade,
        (entity, value) =>
            entity.copyWith(scrollBarDefaultDelayBeforeFade: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'scrollbarFadingEnabled',
        (entity) => entity.scrollbarFadingEnabled,
        (entity, value) =>
            entity.copyWith(scrollbarFadingEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'scrollBarFadeDuration',
        (entity) => entity.scrollBarFadeDuration,
        (entity, value) =>
            entity.copyWith(scrollBarFadeDuration: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'rendererPriorityPolicy',
        (entity) => entity.rendererPriorityPolicy,
        (entity, value) =>
            entity.copyWith(rendererPriorityPolicy: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'disableDefaultErrorPage',
        (entity) => entity.disableDefaultErrorPage,
        (entity, value) =>
            entity.copyWith(disableDefaultErrorPage: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'verticalScrollbarThumbColor',
        (entity) => entity.verticalScrollbarThumbColor,
        (entity, value) =>
            entity.copyWith(verticalScrollbarThumbColor: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'verticalScrollbarTrackColor',
        (entity) => entity.verticalScrollbarTrackColor,
        (entity, value) =>
            entity.copyWith(verticalScrollbarTrackColor: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'horizontalScrollbarThumbColor',
        (entity) => entity.horizontalScrollbarThumbColor,
        (entity, value) =>
            entity.copyWith(horizontalScrollbarThumbColor: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'horizontalScrollbarTrackColor',
        (entity) => entity.horizontalScrollbarTrackColor,
        (entity, value) =>
            entity.copyWith(horizontalScrollbarTrackColor: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'algorithmicDarkeningAllowed',
        (entity) => entity.algorithmicDarkeningAllowed,
        (entity, value) =>
            entity.copyWith(algorithmicDarkeningAllowed: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'paymentRequestEnabled',
        (entity) => entity.paymentRequestEnabled,
        (entity, value) =>
            entity.copyWith(paymentRequestEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'webAuthenticationSupport',
        (entity) => entity.webAuthenticationSupport,
        (entity, value) =>
            entity.copyWith(webAuthenticationSupport: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'enterpriseAuthenticationAppLinkPolicyEnabled',
        (entity) => entity.enterpriseAuthenticationAppLinkPolicyEnabled,
        (entity, value) => entity.copyWith(
          enterpriseAuthenticationAppLinkPolicyEnabled: value as bool?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'defaultVideoPoster',
        (entity) => entity.defaultVideoPoster,
        (entity, value) =>
            entity.copyWith(defaultVideoPoster: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'requestedWithHeaderOriginAllowList',
        (entity) => entity.requestedWithHeaderOriginAllowList,
        (entity, value) => entity.copyWith(
          requestedWithHeaderOriginAllowList: value as List<String>?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'disallowOverScroll',
        (entity) => entity.disallowOverScroll,
        (entity, value) => entity.copyWith(disallowOverScroll: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'enableViewportScale',
        (entity) => entity.enableViewportScale,
        (entity, value) => entity.copyWith(enableViewportScale: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'suppressesIncrementalRendering',
        (entity) => entity.suppressesIncrementalRendering,
        (entity, value) =>
            entity.copyWith(suppressesIncrementalRendering: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowsAirPlayForMediaPlayback',
        (entity) => entity.allowsAirPlayForMediaPlayback,
        (entity, value) =>
            entity.copyWith(allowsAirPlayForMediaPlayback: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowsBackForwardNavigationGestures',
        (entity) => entity.allowsBackForwardNavigationGestures,
        (entity, value) => entity.copyWith(
          allowsBackForwardNavigationGestures: value as bool?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'allowsLinkPreview',
        (entity) => entity.allowsLinkPreview,
        (entity, value) => entity.copyWith(allowsLinkPreview: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'ignoresViewportScaleLimits',
        (entity) => entity.ignoresViewportScaleLimits,
        (entity, value) =>
            entity.copyWith(ignoresViewportScaleLimits: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowsInlineMediaPlayback',
        (entity) => entity.allowsInlineMediaPlayback,
        (entity, value) =>
            entity.copyWith(allowsInlineMediaPlayback: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowsPictureInPictureMediaPlayback',
        (entity) => entity.allowsPictureInPictureMediaPlayback,
        (entity, value) => entity.copyWith(
          allowsPictureInPictureMediaPlayback: value as bool?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'isFraudulentWebsiteWarningEnabled',
        (entity) => entity.isFraudulentWebsiteWarningEnabled,
        (entity, value) =>
            entity.copyWith(isFraudulentWebsiteWarningEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'selectionGranularity',
        (entity) => entity.selectionGranularity,
        (entity, value) =>
            entity.copyWith(selectionGranularity: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'dataDetectorTypes',
        (entity) => entity.dataDetectorTypes,
        (entity, value) =>
            entity.copyWith(dataDetectorTypes: value as List<String>?),
      ),
      Field<WebViewSettings, Object?>(
        'sharedCookiesEnabled',
        (entity) => entity.sharedCookiesEnabled,
        (entity, value) =>
            entity.copyWith(sharedCookiesEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'automaticallyAdjustsScrollIndicatorInsets',
        (entity) => entity.automaticallyAdjustsScrollIndicatorInsets,
        (entity, value) => entity.copyWith(
          automaticallyAdjustsScrollIndicatorInsets: value as bool?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'accessibilityIgnoresInvertColors',
        (entity) => entity.accessibilityIgnoresInvertColors,
        (entity, value) =>
            entity.copyWith(accessibilityIgnoresInvertColors: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'decelerationRate',
        (entity) => entity.decelerationRate,
        (entity, value) => entity.copyWith(decelerationRate: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'alwaysBounceVertical',
        (entity) => entity.alwaysBounceVertical,
        (entity, value) =>
            entity.copyWith(alwaysBounceVertical: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'alwaysBounceHorizontal',
        (entity) => entity.alwaysBounceHorizontal,
        (entity, value) =>
            entity.copyWith(alwaysBounceHorizontal: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'bouncesHorizontally',
        (entity) => entity.bouncesHorizontally,
        (entity, value) => entity.copyWith(bouncesHorizontally: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'bouncesVertically',
        (entity) => entity.bouncesVertically,
        (entity, value) => entity.copyWith(bouncesVertically: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'scrollsToTop',
        (entity) => entity.scrollsToTop,
        (entity, value) => entity.copyWith(scrollsToTop: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'isPagingEnabled',
        (entity) => entity.isPagingEnabled,
        (entity, value) => entity.copyWith(isPagingEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'maximumZoomScale',
        (entity) => entity.maximumZoomScale,
        (entity, value) => entity.copyWith(maximumZoomScale: value as double?),
      ),
      Field<WebViewSettings, Object?>(
        'minimumZoomScale',
        (entity) => entity.minimumZoomScale,
        (entity, value) => entity.copyWith(minimumZoomScale: value as double?),
      ),
      Field<WebViewSettings, Object?>(
        'contentInsetAdjustmentBehavior',
        (entity) => entity.contentInsetAdjustmentBehavior,
        (entity, value) =>
            entity.copyWith(contentInsetAdjustmentBehavior: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'isDirectionalLockEnabled',
        (entity) => entity.isDirectionalLockEnabled,
        (entity, value) =>
            entity.copyWith(isDirectionalLockEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'mediaType',
        (entity) => entity.mediaType,
        (entity, value) => entity.copyWith(mediaType: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'pageZoom',
        (entity) => entity.pageZoom,
        (entity, value) => entity.copyWith(pageZoom: value as double?),
      ),
      Field<WebViewSettings, Object?>(
        'limitsNavigationsToAppBoundDomains',
        (entity) => entity.limitsNavigationsToAppBoundDomains,
        (entity, value) =>
            entity.copyWith(limitsNavigationsToAppBoundDomains: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'useOnNavigationResponse',
        (entity) => entity.useOnNavigationResponse,
        (entity, value) =>
            entity.copyWith(useOnNavigationResponse: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'applePayAPIEnabled',
        (entity) => entity.applePayAPIEnabled,
        (entity, value) => entity.copyWith(applePayAPIEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowingReadAccessTo',
        (entity) => entity.allowingReadAccessTo,
        (entity, value) =>
            entity.copyWith(allowingReadAccessTo: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'disableLongPressContextMenuOnLinks',
        (entity) => entity.disableLongPressContextMenuOnLinks,
        (entity, value) =>
            entity.copyWith(disableLongPressContextMenuOnLinks: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'disableInputAccessoryView',
        (entity) => entity.disableInputAccessoryView,
        (entity, value) =>
            entity.copyWith(disableInputAccessoryView: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'underPageBackgroundColor',
        (entity) => entity.underPageBackgroundColor,
        (entity, value) =>
            entity.copyWith(underPageBackgroundColor: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'isTextInteractionEnabled',
        (entity) => entity.isTextInteractionEnabled,
        (entity, value) =>
            entity.copyWith(isTextInteractionEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'isSiteSpecificQuirksModeEnabled',
        (entity) => entity.isSiteSpecificQuirksModeEnabled,
        (entity, value) =>
            entity.copyWith(isSiteSpecificQuirksModeEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'upgradeKnownHostsToHTTPS',
        (entity) => entity.upgradeKnownHostsToHTTPS,
        (entity, value) =>
            entity.copyWith(upgradeKnownHostsToHTTPS: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'isElementFullscreenEnabled',
        (entity) => entity.isElementFullscreenEnabled,
        (entity, value) =>
            entity.copyWith(isElementFullscreenEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'isFindInteractionEnabled',
        (entity) => entity.isFindInteractionEnabled,
        (entity, value) =>
            entity.copyWith(isFindInteractionEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'minimumViewportInset',
        (entity) => entity.minimumViewportInset,
        (entity, value) =>
            entity.copyWith(minimumViewportInset: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'maximumViewportInset',
        (entity) => entity.maximumViewportInset,
        (entity, value) =>
            entity.copyWith(maximumViewportInset: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'isInspectable',
        (entity) => entity.isInspectable,
        (entity, value) => entity.copyWith(isInspectable: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'shouldPrintBackgrounds',
        (entity) => entity.shouldPrintBackgrounds,
        (entity, value) =>
            entity.copyWith(shouldPrintBackgrounds: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'allowBackgroundAudioPlaying',
        (entity) => entity.allowBackgroundAudioPlaying,
        (entity, value) =>
            entity.copyWith(allowBackgroundAudioPlaying: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'webViewAssetLoader',
        (entity) => entity.webViewAssetLoader,
        (entity, value) =>
            entity.copyWith(webViewAssetLoader: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'iframeAllow',
        (entity) => entity.iframeAllow,
        (entity, value) => entity.copyWith(iframeAllow: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'iframeAllowFullscreen',
        (entity) => entity.iframeAllowFullscreen,
        (entity, value) =>
            entity.copyWith(iframeAllowFullscreen: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'iframeSandbox',
        (entity) => entity.iframeSandbox,
        (entity, value) => entity.copyWith(iframeSandbox: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'iframeReferrerPolicy',
        (entity) => entity.iframeReferrerPolicy,
        (entity, value) =>
            entity.copyWith(iframeReferrerPolicy: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'iframeName',
        (entity) => entity.iframeName,
        (entity, value) => entity.copyWith(iframeName: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'iframeCsp',
        (entity) => entity.iframeCsp,
        (entity, value) => entity.copyWith(iframeCsp: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'dismissDialogues',
        (entity) => entity.dismissDialogues,
        (entity, value) => entity.copyWith(dismissDialogues: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'consoleLogEnabled',
        (entity) => entity.consoleLogEnabled,
        (entity, value) => entity.copyWith(consoleLogEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'passkeyBridgeEnabled',
        (entity) => entity.passkeyBridgeEnabled,
        (entity, value) =>
            entity.copyWith(passkeyBridgeEnabled: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'insetsForWebContentToIgnore',
        (entity) => entity.insetsForWebContentToIgnore,
        (entity, value) => entity.copyWith(
          insetsForWebContentToIgnore: value as List<String>?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'useNetworkCapture',
        (entity) => entity.useNetworkCapture,
        (entity, value) => entity.copyWith(useNetworkCapture: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureMaxBodySize',
        (entity) => entity.networkCaptureMaxBodySize,
        (entity, value) =>
            entity.copyWith(networkCaptureMaxBodySize: value as int?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureBodies',
        (entity) => entity.networkCaptureBodies,
        (entity, value) =>
            entity.copyWith(networkCaptureBodies: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureBinaryBodies',
        (entity) => entity.networkCaptureBinaryBodies,
        (entity, value) =>
            entity.copyWith(networkCaptureBinaryBodies: value as bool?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureUrlPatterns',
        (entity) => entity.networkCaptureUrlPatterns,
        (entity, value) =>
            entity.copyWith(networkCaptureUrlPatterns: value as List<String>?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureUrlPatternType',
        (entity) => entity.networkCaptureUrlPatternType,
        (entity, value) =>
            entity.copyWith(networkCaptureUrlPatternType: value as String?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureResourceTypes',
        (entity) => entity.networkCaptureResourceTypes,
        (entity, value) => entity.copyWith(
          networkCaptureResourceTypes: value as List<String>?,
        ),
      ),
      Field<WebViewSettings, Object?>(
        'networkCaptureMimeTypes',
        (entity) => entity.networkCaptureMimeTypes,
        (entity, value) =>
            entity.copyWith(networkCaptureMimeTypes: value as List<String>?),
      ),
      Field<WebViewSettings, Object?>(
        'networkCapture',
        (entity) => entity.networkCapture,
        (entity, value) => entity.copyWith(networkCapture: value as String?),
      ),
    ];
  }

  Map<String, Object?> toWire(WebViewSettings entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<WebViewSettings> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return WebViewSettings.fromWire(raw, mode: mode);
  }

  Field<WebViewSettings, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }
}
