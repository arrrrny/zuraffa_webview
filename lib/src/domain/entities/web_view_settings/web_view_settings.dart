import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_webview/src/domain/entities/mixed_content_mode/mixed_content_mode.dart';

part 'web_view_settings.zorphy.dart';

/// The cross-platform settings profile: every setting any host accepts.
///
/// One flat entity by design. It mirrors the reference
/// `InAppWebViewSettings` model field for field (provenance per field:
/// `specs/003-macos-settings-parity/settings-inventory.md`), so every host
/// receives the same payload and a null field means "the platform default".
/// The 11 non-null fields are the legacy surface every host honors.
///
/// Which field means anything on which platform is a host property, not an
/// entity one: each host reads the fields it implements, and the settings
/// policy reports every other requested field as unsupported or ignored for
/// that platform (see `WebViewSettingsCatalog` for the per-field concern,
/// documented default, and the macOS support/mutability matrix). Splitting
/// the entity per platform would fork the wire contract; the generated
/// codec's size is the accepted cost of keeping it single.
@ZorphyValue()
abstract class $WebViewSettings {
  bool get javaScriptEnabled;
  bool get domStorageEnabled;
  String? get userAgent;
  bool get mediaPlaybackRequiresUserGesture;
  MixedContentMode get mixedContentMode;
  bool get supportZoom;
  int get backgroundColor;
  bool get debuggingEnabled;
  bool get bridgeEnabled;
  List<String> get bridgeAllowedOrigins;
  bool get captureEnabled;
  bool? get useShouldOverrideUrlLoading;
  bool? get useOnLoadResource;
  bool? get useOnDownloadStart;
  String? get applicationNameForUserAgent;
  bool? get javaScriptCanOpenWindowsAutomatically;
  int? get minimumFontSize;
  bool? get verticalScrollBarEnabled;
  bool? get horizontalScrollBarEnabled;
  List<String>? get resourceCustomSchemes;
  List<String>? get contentBlockers;
  String? get preferredContentMode;
  bool? get useShouldInterceptAjaxRequest;
  bool? get interceptOnlyAsyncAjaxRequests;
  bool? get useShouldInterceptFetchRequest;
  bool? get incognito;
  String? get persistentStoreIdentifier;
  bool? get cacheEnabled;
  bool? get transparentBackground;
  bool? get disableVerticalScroll;
  bool? get disableHorizontalScroll;
  bool? get disableContextMenu;
  bool? get stylusHandwritingEnabled;
  bool? get allowFileAccessFromFileURLs;
  bool? get allowUniversalAccessFromFileURLs;
  bool? get builtInZoomControls;
  bool? get displayZoomControls;
  bool? get databaseEnabled;
  bool? get useWideViewPort;
  bool? get safeBrowsingEnabled;
  bool? get allowContentAccess;
  bool? get allowFileAccess;
  bool? get blockNetworkImage;
  bool? get blockNetworkLoads;
  String? get cacheMode;
  String? get cursiveFontFamily;
  int? get defaultFixedFontSize;
  int? get defaultFontSize;
  String? get defaultTextEncodingName;
  String? get disabledActionModeMenuItems;
  String? get fantasyFontFamily;
  String? get fixedFontFamily;
  String? get forceDark;
  String? get forceDarkStrategy;
  bool? get geolocationEnabled;
  String? get layoutAlgorithm;
  bool? get loadWithOverviewMode;
  bool? get loadsImagesAutomatically;
  int? get minimumLogicalFontSize;
  bool? get needInitialFocus;
  bool? get offscreenPreRaster;
  String? get sansSerifFontFamily;
  String? get serifFontFamily;
  String? get standardFontFamily;
  bool? get saveFormData;
  bool? get thirdPartyCookiesEnabled;
  bool? get hardwareAcceleration;
  int? get initialScale;
  bool? get supportMultipleWindows;
  String? get regexToCancelSubFramesLoading;
  String? get regexToCancelOverrideUrlLoading;
  bool? get useHybridComposition;
  bool? get useShouldInterceptRequest;
  bool? get useOnRenderProcessGone;
  String? get overScrollMode;
  bool? get networkAvailable;
  String? get scrollBarStyle;
  String? get verticalScrollbarPosition;
  int? get scrollBarDefaultDelayBeforeFade;
  bool? get scrollbarFadingEnabled;
  int? get scrollBarFadeDuration;
  String? get rendererPriorityPolicy;
  bool? get disableDefaultErrorPage;
  int? get verticalScrollbarThumbColor;
  int? get verticalScrollbarTrackColor;
  int? get horizontalScrollbarThumbColor;
  int? get horizontalScrollbarTrackColor;
  bool? get algorithmicDarkeningAllowed;
  bool? get paymentRequestEnabled;
  String? get webAuthenticationSupport;
  bool? get enterpriseAuthenticationAppLinkPolicyEnabled;
  String? get defaultVideoPoster;
  List<String>? get requestedWithHeaderOriginAllowList;
  bool? get disallowOverScroll;
  bool? get enableViewportScale;
  bool? get suppressesIncrementalRendering;
  bool? get allowsAirPlayForMediaPlayback;
  bool? get allowsBackForwardNavigationGestures;
  bool? get allowsLinkPreview;
  bool? get ignoresViewportScaleLimits;
  bool? get allowsInlineMediaPlayback;
  bool? get allowsPictureInPictureMediaPlayback;
  bool? get isFraudulentWebsiteWarningEnabled;
  String? get selectionGranularity;
  List<String>? get dataDetectorTypes;
  bool? get sharedCookiesEnabled;
  bool? get automaticallyAdjustsScrollIndicatorInsets;
  bool? get accessibilityIgnoresInvertColors;
  String? get decelerationRate;
  bool? get alwaysBounceVertical;
  bool? get alwaysBounceHorizontal;
  bool? get bouncesHorizontally;
  bool? get bouncesVertically;
  bool? get scrollsToTop;
  bool? get isPagingEnabled;
  double? get maximumZoomScale;
  double? get minimumZoomScale;
  String? get contentInsetAdjustmentBehavior;
  bool? get isDirectionalLockEnabled;
  String? get mediaType;
  double? get pageZoom;
  bool? get limitsNavigationsToAppBoundDomains;
  bool? get useOnNavigationResponse;
  bool? get applePayAPIEnabled;
  String? get allowingReadAccessTo;
  bool? get disableLongPressContextMenuOnLinks;
  bool? get disableInputAccessoryView;
  int? get underPageBackgroundColor;
  bool? get isTextInteractionEnabled;
  bool? get isSiteSpecificQuirksModeEnabled;
  bool? get upgradeKnownHostsToHTTPS;
  bool? get isElementFullscreenEnabled;
  bool? get isFindInteractionEnabled;
  String? get minimumViewportInset;
  String? get maximumViewportInset;
  bool? get isInspectable;
  bool? get shouldPrintBackgrounds;
  bool? get allowBackgroundAudioPlaying;
  String? get webViewAssetLoader;
  String? get iframeAllow;
  bool? get iframeAllowFullscreen;
  String? get iframeSandbox;
  String? get iframeReferrerPolicy;
  String? get iframeName;
  String? get iframeCsp;
  bool? get dismissDialogues;
  bool? get consoleLogEnabled;
  bool? get passkeyBridgeEnabled;
  List<String>? get insetsForWebContentToIgnore;
  bool? get useNetworkCapture;
  int? get networkCaptureMaxBodySize;
  bool? get networkCaptureBodies;
  bool? get networkCaptureBinaryBodies;
  List<String>? get networkCaptureUrlPatterns;
  String? get networkCaptureUrlPatternType;
  List<String>? get networkCaptureResourceTypes;
  List<String>? get networkCaptureMimeTypes;
  String? get networkCapture;
}
