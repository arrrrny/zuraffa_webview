# macOS Settings Matrix (first pass)

**Date**: 2026-12-14
**Method**: classify each of the 153 reference settings by its WKWebView mapping target.

Evidence base:
- The reference macOS host reads 26 settings explicitly and parses the rest through KVC `setValue(_:forKey:)` (`InAppWebViewSettings.swift:161-187`), so support is "whatever WKWebView exposes".
- `runtime` = a mutable `WKWebView` property.
- `creationOnly` = a `WKWebViewConfiguration` / `WKPreferences` / data-store value fixed at creation.
- `unsupported` = no documented WKWebView mapping; reason recorded per field.
- This table is the single source of truth for U14-U18; a field must appear exactly once.

Counts: runtime 6, creationOnly 24, unsupported 123.

| # | field | reference type | macOS status | reason |
| --- | --- | --- | --- | --- |
| 1 | `useShouldOverrideUrlLoading` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 2 | `useOnLoadResource` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 3 | `useOnDownloadStart` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 4 | `userAgent` | `String?` | runtime | WKWebView mutable property |
| 5 | `applicationNameForUserAgent` | `String?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 6 | `javaScriptEnabled` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 7 | `javaScriptCanOpenWindowsAutomatically` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 8 | `mediaPlaybackRequiresUserGesture` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 9 | `minimumFontSize` | `int?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 10 | `verticalScrollBarEnabled` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 11 | `horizontalScrollBarEnabled` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 12 | `resourceCustomSchemes` | `List<String>?` | unsupported | no documented WKWebView mapping in this spec |
| 13 | `contentBlockers` | `List<ContentBlocker>?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 14 | `preferredContentMode` | `UserPreferredContentMode?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 15 | `useShouldInterceptAjaxRequest` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 16 | `interceptOnlyAsyncAjaxRequests` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 17 | `useShouldInterceptFetchRequest` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 18 | `incognito` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 19 | `persistentStoreIdentifier` | `String?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 20 | `cacheEnabled` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 21 | `transparentBackground` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 22 | `disableVerticalScroll` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 23 | `disableHorizontalScroll` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 24 | `disableContextMenu` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 25 | `stylusHandwritingEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 26 | `supportZoom` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 27 | `allowFileAccessFromFileURLs` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 28 | `allowUniversalAccessFromFileURLs` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 29 | `builtInZoomControls` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 30 | `displayZoomControls` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 31 | `databaseEnabled` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 32 | `domStorageEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 33 | `useWideViewPort` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 34 | `safeBrowsingEnabled` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 35 | `mixedContentMode` | `MixedContentMode?` | unsupported | Android-only: no WKWebView equivalent |
| 36 | `allowContentAccess` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 37 | `allowFileAccess` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 38 | `blockNetworkImage` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 39 | `blockNetworkLoads` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 40 | `cacheMode` | `CacheMode?` | unsupported | no documented WKWebView mapping in this spec |
| 41 | `cursiveFontFamily` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 42 | `defaultFixedFontSize` | `int?` | unsupported | no documented WKWebView mapping in this spec |
| 43 | `defaultFontSize` | `int?` | unsupported | no documented WKWebView mapping in this spec |
| 44 | `defaultTextEncodingName` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 45 | `disabledActionModeMenuItems` | `ActionModeMenuItem?` | unsupported | no documented WKWebView mapping in this spec |
| 46 | `fantasyFontFamily` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 47 | `fixedFontFamily` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 48 | `forceDark` | `ForceDark?` | unsupported | Android-only: no WKWebView equivalent |
| 49 | `forceDarkStrategy` | `ForceDarkStrategy?` | unsupported | Android-only: no WKWebView equivalent |
| 50 | `geolocationEnabled` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 51 | `layoutAlgorithm` | `LayoutAlgorithm?` | unsupported | no documented WKWebView mapping in this spec |
| 52 | `loadWithOverviewMode` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 53 | `loadsImagesAutomatically` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 54 | `minimumLogicalFontSize` | `int?` | unsupported | no documented WKWebView mapping in this spec |
| 55 | `needInitialFocus` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 56 | `offscreenPreRaster` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 57 | `sansSerifFontFamily` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 58 | `serifFontFamily` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 59 | `standardFontFamily` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 60 | `saveFormData` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 61 | `thirdPartyCookiesEnabled` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 62 | `hardwareAcceleration` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 63 | `initialScale` | `int?` | unsupported | Android-only: no WKWebView equivalent |
| 64 | `supportMultipleWindows` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 65 | `regexToCancelSubFramesLoading` | `String?` | unsupported | Android-only: no WKWebView equivalent |
| 66 | `regexToCancelOverrideUrlLoading` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 67 | `useHybridComposition` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 68 | `useShouldInterceptRequest` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 69 | `useOnRenderProcessGone` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 70 | `overScrollMode` | `OverScrollMode?` | unsupported | Android-only: no WKWebView equivalent |
| 71 | `networkAvailable` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 72 | `scrollBarStyle` | `ScrollBarStyle?` | unsupported | Android-only: no WKWebView equivalent |
| 73 | `verticalScrollbarPosition` | `VerticalScrollbarPosition?` | unsupported | Android-only: no WKWebView equivalent |
| 74 | `scrollBarDefaultDelayBeforeFade` | `int?` | unsupported | no documented WKWebView mapping in this spec |
| 75 | `scrollbarFadingEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 76 | `scrollBarFadeDuration` | `int?` | unsupported | no documented WKWebView mapping in this spec |
| 77 | `rendererPriorityPolicy` | `RendererPriorityPolicy?` | unsupported | Android-only: no WKWebView equivalent |
| 78 | `disableDefaultErrorPage` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 79 | `verticalScrollbarThumbColor` | `Color?` | unsupported | no documented WKWebView mapping in this spec |
| 80 | `verticalScrollbarTrackColor` | `Color?` | unsupported | no documented WKWebView mapping in this spec |
| 81 | `horizontalScrollbarThumbColor` | `Color?` | unsupported | no documented WKWebView mapping in this spec |
| 82 | `horizontalScrollbarTrackColor` | `Color?` | unsupported | no documented WKWebView mapping in this spec |
| 83 | `algorithmicDarkeningAllowed` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 84 | `paymentRequestEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 85 | `webAuthenticationSupport` | `WebAuthenticationSupport?` | unsupported | no documented WKWebView mapping in this spec |
| 86 | `enterpriseAuthenticationAppLinkPolicyEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 87 | `defaultVideoPoster` | `Uint8List?` | unsupported | no documented WKWebView mapping in this spec |
| 88 | `requestedWithHeaderOriginAllowList` | `Set<String>?` | unsupported | no documented WKWebView mapping in this spec |
| 89 | `disallowOverScroll` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 90 | `enableViewportScale` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 91 | `suppressesIncrementalRendering` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 92 | `allowsAirPlayForMediaPlayback` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 93 | `allowsBackForwardNavigationGestures` | `bool?` | runtime | WKWebView mutable property |
| 94 | `allowsLinkPreview` | `bool?` | runtime | WKWebView mutable property |
| 95 | `ignoresViewportScaleLimits` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 96 | `allowsInlineMediaPlayback` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 97 | `allowsPictureInPictureMediaPlayback` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 98 | `isFraudulentWebsiteWarningEnabled` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 99 | `selectionGranularity` | `SelectionGranularity?` | unsupported | iOS-only: no macOS equivalent |
| 100 | `dataDetectorTypes` | `List<DataDetectorTypes>?` | unsupported | iOS-only: no macOS equivalent |
| 101 | `sharedCookiesEnabled` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 102 | `automaticallyAdjustsScrollIndicatorInsets` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 103 | `accessibilityIgnoresInvertColors` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 104 | `decelerationRate` | `ScrollViewDecelerationRate?` | unsupported | iOS-only: no macOS equivalent |
| 105 | `alwaysBounceVertical` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 106 | `alwaysBounceHorizontal` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 107 | `bouncesHorizontally` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 108 | `bouncesVertically` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 109 | `scrollsToTop` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 110 | `isPagingEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 111 | `maximumZoomScale` | `double?` | unsupported | no documented WKWebView mapping in this spec |
| 112 | `minimumZoomScale` | `double?` | unsupported | no documented WKWebView mapping in this spec |
| 113 | `contentInsetAdjustmentBehavior` | `ScrollViewContentInsetAdjustmentBehavior?` | unsupported | iOS-only: no macOS equivalent |
| 114 | `isDirectionalLockEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 115 | `mediaType` | `String?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 116 | `pageZoom` | `double?` | runtime | WKWebView mutable property |
| 117 | `limitsNavigationsToAppBoundDomains` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 118 | `useOnNavigationResponse` | `bool?` | unsupported | Android-only: no WKWebView equivalent |
| 119 | `applePayAPIEnabled` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 120 | `allowingReadAccessTo` | `WebUri?` | unsupported | no documented WKWebView mapping in this spec |
| 121 | `disableLongPressContextMenuOnLinks` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 122 | `disableInputAccessoryView` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 123 | `underPageBackgroundColor` | `Color?` | runtime | WKWebView mutable property |
| 124 | `isTextInteractionEnabled` | `bool?` | unsupported | iOS-only: no macOS equivalent |
| 125 | `isSiteSpecificQuirksModeEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 126 | `upgradeKnownHostsToHTTPS` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 127 | `isElementFullscreenEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 128 | `isFindInteractionEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 129 | `minimumViewportInset` | `EdgeInsets?` | unsupported | no documented WKWebView mapping in this spec |
| 130 | `maximumViewportInset` | `EdgeInsets?` | unsupported | no documented WKWebView mapping in this spec |
| 131 | `isInspectable` | `bool?` | runtime | WKWebView mutable property |
| 132 | `shouldPrintBackgrounds` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 133 | `allowBackgroundAudioPlaying` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 134 | `webViewAssetLoader` | `WebViewAssetLoader?` | unsupported | no documented WKWebView mapping in this spec |
| 135 | `iframeAllow` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 136 | `iframeAllowFullscreen` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 137 | `iframeSandbox` | `Set<Sandbox>?` | unsupported | no documented WKWebView mapping in this spec |
| 138 | `iframeReferrerPolicy` | `ReferrerPolicy?` | unsupported | no documented WKWebView mapping in this spec |
| 139 | `iframeName` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 140 | `iframeCsp` | `String?` | unsupported | no documented WKWebView mapping in this spec |
| 141 | `dismissDialogues` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 142 | `consoleLogEnabled` | `bool?` | creationOnly | WKWebViewConfiguration / preferences at creation |
| 143 | `passkeyBridgeEnabled` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 144 | `insetsForWebContentToIgnore` | `List<AndroidWebViewInsets>?` | unsupported | no documented WKWebView mapping in this spec |
| 145 | `useNetworkCapture` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 146 | `networkCaptureMaxBodySize` | `int?` | unsupported | no documented WKWebView mapping in this spec |
| 147 | `networkCaptureBodies` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 148 | `networkCaptureBinaryBodies` | `bool?` | unsupported | no documented WKWebView mapping in this spec |
| 149 | `networkCaptureUrlPatterns` | `List<String>?` | unsupported | no documented WKWebView mapping in this spec |
| 150 | `networkCaptureUrlPatternType` | `UrlPatternType?` | unsupported | no documented WKWebView mapping in this spec |
| 151 | `networkCaptureResourceTypes` | `List<ResourceType>?` | unsupported | no documented WKWebView mapping in this spec |
| 152 | `networkCaptureMimeTypes` | `List<String>?` | unsupported | no documented WKWebView mapping in this spec |
| 153 | `networkCapture` | `NetworkCaptureController?` | unsupported | no documented WKWebView mapping in this spec |
