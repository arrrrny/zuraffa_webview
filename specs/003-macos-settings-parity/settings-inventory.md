# Settings Inventory: reference settings model

**Date**: 2026-12-14
**Source**: `zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart`
**Fields measured**: 153 (the reference declares them nullable; a null means the platform default)

## Representation decision

- Every reference field is represented as a **nullable** field. Null means "platform default", exactly as in the reference; documented defaults are recorded here rather than hard-coded into the entity.
- Non-primitive reference types map to primitives as below, with enum-valued settings carrying their wire name as `String?` and validated by the settings validator.
- The existing 11 non-null zuraffa fields stay unchanged; the reference fields are added alongside them.

| reference type | zuraffa type | note |
| --- | --- | --- |
| `bool?` | `bool?` | direct |
| `String?` | `String?` | direct |
| `int?` | `int?` | direct |
| `List<String>?` | `List<String>?` | direct |
| `List<ContentBlocker>?` | `List<String>?` | wire names |
| `UserPreferredContentMode?` | `String?` | enum wire name, validated |
| `MixedContentMode?` | `String?` | enum wire name, validated |
| `CacheMode?` | `String?` | enum wire name, validated |
| `ActionModeMenuItem?` | `String?` | enum wire name, validated |
| `ForceDark?` | `String?` | enum wire name, validated |
| `ForceDarkStrategy?` | `String?` | enum wire name, validated |
| `LayoutAlgorithm?` | `String?` | enum wire name, validated |
| `OverScrollMode?` | `String?` | enum wire name, validated |
| `ScrollBarStyle?` | `String?` | enum wire name, validated |
| `VerticalScrollbarPosition?` | `String?` | enum wire name, validated |
| `RendererPriorityPolicy?` | `String?` | opaque JSON; not applicable on macOS |
| `Color?` | `int?` | ARGB integer |
| `WebAuthenticationSupport?` | `String?` | enum wire name, validated |
| `Uint8List?` | `String?` | base64 |
| `Set<String>?` | `List<String>?` | order not significant |
| `SelectionGranularity?` | `String?` | enum wire name, validated |
| `List<DataDetectorTypes>?` | `List<String>?` | wire names |
| `ScrollViewDecelerationRate?` | `String?` | enum wire name, validated |
| `double?` | `double?` | direct |
| `ScrollViewContentInsetAdjustmentBehavior?` | `String?` | enum wire name, validated |
| `WebUri?` | `String?` | absolute URL |
| `EdgeInsets?` | `String?` | JSON {"top","right","bottom","left"} |
| `WebViewAssetLoader?` | `String?` | opaque JSON; not applicable on macOS |
| `Set<Sandbox>?` | `String?` | enum wire name, validated |
| `ReferrerPolicy?` | `String?` | enum wire name, validated |
| `List<AndroidWebViewInsets>?` | `List<String>?` | wire names |
| `UrlPatternType?` | `String?` | enum wire name, validated |
| `List<ResourceType>?` | `List<String>?` | wire names |
| `NetworkCaptureController?` | `String?` | opaque JSON; not applicable on macOS |

## Fields

| # | field | reference type | zuraffa type |
| --- | --- | --- | --- |
| 1 | `useShouldOverrideUrlLoading` | `bool?` | `bool?` |
| 2 | `useOnLoadResource` | `bool?` | `bool?` |
| 3 | `useOnDownloadStart` | `bool?` | `bool?` |
| 4 | `userAgent` | `String?` | `String?` |
| 5 | `applicationNameForUserAgent` | `String?` | `String?` |
| 6 | `javaScriptEnabled` | `bool?` | `bool?` |
| 7 | `javaScriptCanOpenWindowsAutomatically` | `bool?` | `bool?` |
| 8 | `mediaPlaybackRequiresUserGesture` | `bool?` | `bool?` |
| 9 | `minimumFontSize` | `int?` | `int?` |
| 10 | `verticalScrollBarEnabled` | `bool?` | `bool?` |
| 11 | `horizontalScrollBarEnabled` | `bool?` | `bool?` |
| 12 | `resourceCustomSchemes` | `List<String>?` | `List<String>?` |
| 13 | `contentBlockers` | `List<ContentBlocker>?` | `List<String>?` |
| 14 | `preferredContentMode` | `UserPreferredContentMode?` | `String?` |
| 15 | `useShouldInterceptAjaxRequest` | `bool?` | `bool?` |
| 16 | `interceptOnlyAsyncAjaxRequests` | `bool?` | `bool?` |
| 17 | `useShouldInterceptFetchRequest` | `bool?` | `bool?` |
| 18 | `incognito` | `bool?` | `bool?` |
| 19 | `persistentStoreIdentifier` | `String?` | `String?` |
| 20 | `cacheEnabled` | `bool?` | `bool?` |
| 21 | `transparentBackground` | `bool?` | `bool?` |
| 22 | `disableVerticalScroll` | `bool?` | `bool?` |
| 23 | `disableHorizontalScroll` | `bool?` | `bool?` |
| 24 | `disableContextMenu` | `bool?` | `bool?` |
| 25 | `stylusHandwritingEnabled` | `bool?` | `bool?` |
| 26 | `supportZoom` | `bool?` | `bool?` |
| 27 | `allowFileAccessFromFileURLs` | `bool?` | `bool?` |
| 28 | `allowUniversalAccessFromFileURLs` | `bool?` | `bool?` |
| 29 | `builtInZoomControls` | `bool?` | `bool?` |
| 30 | `displayZoomControls` | `bool?` | `bool?` |
| 31 | `databaseEnabled` | `bool?` | `bool?` |
| 32 | `domStorageEnabled` | `bool?` | `bool?` |
| 33 | `useWideViewPort` | `bool?` | `bool?` |
| 34 | `safeBrowsingEnabled` | `bool?` | `bool?` |
| 35 | `mixedContentMode` | `MixedContentMode?` | `String?` |
| 36 | `allowContentAccess` | `bool?` | `bool?` |
| 37 | `allowFileAccess` | `bool?` | `bool?` |
| 38 | `blockNetworkImage` | `bool?` | `bool?` |
| 39 | `blockNetworkLoads` | `bool?` | `bool?` |
| 40 | `cacheMode` | `CacheMode?` | `String?` |
| 41 | `cursiveFontFamily` | `String?` | `String?` |
| 42 | `defaultFixedFontSize` | `int?` | `int?` |
| 43 | `defaultFontSize` | `int?` | `int?` |
| 44 | `defaultTextEncodingName` | `String?` | `String?` |
| 45 | `disabledActionModeMenuItems` | `ActionModeMenuItem?` | `String?` |
| 46 | `fantasyFontFamily` | `String?` | `String?` |
| 47 | `fixedFontFamily` | `String?` | `String?` |
| 48 | `forceDark` | `ForceDark?` | `String?` |
| 49 | `forceDarkStrategy` | `ForceDarkStrategy?` | `String?` |
| 50 | `geolocationEnabled` | `bool?` | `bool?` |
| 51 | `layoutAlgorithm` | `LayoutAlgorithm?` | `String?` |
| 52 | `loadWithOverviewMode` | `bool?` | `bool?` |
| 53 | `loadsImagesAutomatically` | `bool?` | `bool?` |
| 54 | `minimumLogicalFontSize` | `int?` | `int?` |
| 55 | `needInitialFocus` | `bool?` | `bool?` |
| 56 | `offscreenPreRaster` | `bool?` | `bool?` |
| 57 | `sansSerifFontFamily` | `String?` | `String?` |
| 58 | `serifFontFamily` | `String?` | `String?` |
| 59 | `standardFontFamily` | `String?` | `String?` |
| 60 | `saveFormData` | `bool?` | `bool?` |
| 61 | `thirdPartyCookiesEnabled` | `bool?` | `bool?` |
| 62 | `hardwareAcceleration` | `bool?` | `bool?` |
| 63 | `initialScale` | `int?` | `int?` |
| 64 | `supportMultipleWindows` | `bool?` | `bool?` |
| 65 | `regexToCancelSubFramesLoading` | `String?` | `String?` |
| 66 | `regexToCancelOverrideUrlLoading` | `String?` | `String?` |
| 67 | `useHybridComposition` | `bool?` | `bool?` |
| 68 | `useShouldInterceptRequest` | `bool?` | `bool?` |
| 69 | `useOnRenderProcessGone` | `bool?` | `bool?` |
| 70 | `overScrollMode` | `OverScrollMode?` | `String?` |
| 71 | `networkAvailable` | `bool?` | `bool?` |
| 72 | `scrollBarStyle` | `ScrollBarStyle?` | `String?` |
| 73 | `verticalScrollbarPosition` | `VerticalScrollbarPosition?` | `String?` |
| 74 | `scrollBarDefaultDelayBeforeFade` | `int?` | `int?` |
| 75 | `scrollbarFadingEnabled` | `bool?` | `bool?` |
| 76 | `scrollBarFadeDuration` | `int?` | `int?` |
| 77 | `rendererPriorityPolicy` | `RendererPriorityPolicy?` | `String?` |
| 78 | `disableDefaultErrorPage` | `bool?` | `bool?` |
| 79 | `verticalScrollbarThumbColor` | `Color?` | `int?` |
| 80 | `verticalScrollbarTrackColor` | `Color?` | `int?` |
| 81 | `horizontalScrollbarThumbColor` | `Color?` | `int?` |
| 82 | `horizontalScrollbarTrackColor` | `Color?` | `int?` |
| 83 | `algorithmicDarkeningAllowed` | `bool?` | `bool?` |
| 84 | `paymentRequestEnabled` | `bool?` | `bool?` |
| 85 | `webAuthenticationSupport` | `WebAuthenticationSupport?` | `String?` |
| 86 | `enterpriseAuthenticationAppLinkPolicyEnabled` | `bool?` | `bool?` |
| 87 | `defaultVideoPoster` | `Uint8List?` | `String?` |
| 88 | `requestedWithHeaderOriginAllowList` | `Set<String>?` | `List<String>?` |
| 89 | `disallowOverScroll` | `bool?` | `bool?` |
| 90 | `enableViewportScale` | `bool?` | `bool?` |
| 91 | `suppressesIncrementalRendering` | `bool?` | `bool?` |
| 92 | `allowsAirPlayForMediaPlayback` | `bool?` | `bool?` |
| 93 | `allowsBackForwardNavigationGestures` | `bool?` | `bool?` |
| 94 | `allowsLinkPreview` | `bool?` | `bool?` |
| 95 | `ignoresViewportScaleLimits` | `bool?` | `bool?` |
| 96 | `allowsInlineMediaPlayback` | `bool?` | `bool?` |
| 97 | `allowsPictureInPictureMediaPlayback` | `bool?` | `bool?` |
| 98 | `isFraudulentWebsiteWarningEnabled` | `bool?` | `bool?` |
| 99 | `selectionGranularity` | `SelectionGranularity?` | `String?` |
| 100 | `dataDetectorTypes` | `List<DataDetectorTypes>?` | `List<String>?` |
| 101 | `sharedCookiesEnabled` | `bool?` | `bool?` |
| 102 | `automaticallyAdjustsScrollIndicatorInsets` | `bool?` | `bool?` |
| 103 | `accessibilityIgnoresInvertColors` | `bool?` | `bool?` |
| 104 | `decelerationRate` | `ScrollViewDecelerationRate?` | `String?` |
| 105 | `alwaysBounceVertical` | `bool?` | `bool?` |
| 106 | `alwaysBounceHorizontal` | `bool?` | `bool?` |
| 107 | `bouncesHorizontally` | `bool?` | `bool?` |
| 108 | `bouncesVertically` | `bool?` | `bool?` |
| 109 | `scrollsToTop` | `bool?` | `bool?` |
| 110 | `isPagingEnabled` | `bool?` | `bool?` |
| 111 | `maximumZoomScale` | `double?` | `double?` |
| 112 | `minimumZoomScale` | `double?` | `double?` |
| 113 | `contentInsetAdjustmentBehavior` | `ScrollViewContentInsetAdjustmentBehavior?` | `String?` |
| 114 | `isDirectionalLockEnabled` | `bool?` | `bool?` |
| 115 | `mediaType` | `String?` | `String?` |
| 116 | `pageZoom` | `double?` | `double?` |
| 117 | `limitsNavigationsToAppBoundDomains` | `bool?` | `bool?` |
| 118 | `useOnNavigationResponse` | `bool?` | `bool?` |
| 119 | `applePayAPIEnabled` | `bool?` | `bool?` |
| 120 | `allowingReadAccessTo` | `WebUri?` | `String?` |
| 121 | `disableLongPressContextMenuOnLinks` | `bool?` | `bool?` |
| 122 | `disableInputAccessoryView` | `bool?` | `bool?` |
| 123 | `underPageBackgroundColor` | `Color?` | `int?` |
| 124 | `isTextInteractionEnabled` | `bool?` | `bool?` |
| 125 | `isSiteSpecificQuirksModeEnabled` | `bool?` | `bool?` |
| 126 | `upgradeKnownHostsToHTTPS` | `bool?` | `bool?` |
| 127 | `isElementFullscreenEnabled` | `bool?` | `bool?` |
| 128 | `isFindInteractionEnabled` | `bool?` | `bool?` |
| 129 | `minimumViewportInset` | `EdgeInsets?` | `String?` |
| 130 | `maximumViewportInset` | `EdgeInsets?` | `String?` |
| 131 | `isInspectable` | `bool?` | `bool?` |
| 132 | `shouldPrintBackgrounds` | `bool?` | `bool?` |
| 133 | `allowBackgroundAudioPlaying` | `bool?` | `bool?` |
| 134 | `webViewAssetLoader` | `WebViewAssetLoader?` | `String?` |
| 135 | `iframeAllow` | `String?` | `String?` |
| 136 | `iframeAllowFullscreen` | `bool?` | `bool?` |
| 137 | `iframeSandbox` | `Set<Sandbox>?` | `String?` |
| 138 | `iframeReferrerPolicy` | `ReferrerPolicy?` | `String?` |
| 139 | `iframeName` | `String?` | `String?` |
| 140 | `iframeCsp` | `String?` | `String?` |
| 141 | `dismissDialogues` | `bool?` | `bool?` |
| 142 | `consoleLogEnabled` | `bool?` | `bool?` |
| 143 | `passkeyBridgeEnabled` | `bool?` | `bool?` |
| 144 | `insetsForWebContentToIgnore` | `List<AndroidWebViewInsets>?` | `List<String>?` |
| 145 | `useNetworkCapture` | `bool?` | `bool?` |
| 146 | `networkCaptureMaxBodySize` | `int?` | `int?` |
| 147 | `networkCaptureBodies` | `bool?` | `bool?` |
| 148 | `networkCaptureBinaryBodies` | `bool?` | `bool?` |
| 149 | `networkCaptureUrlPatterns` | `List<String>?` | `List<String>?` |
| 150 | `networkCaptureUrlPatternType` | `UrlPatternType?` | `String?` |
| 151 | `networkCaptureResourceTypes` | `List<ResourceType>?` | `List<String>?` |
| 152 | `networkCaptureMimeTypes` | `List<String>?` | `List<String>?` |
| 153 | `networkCapture` | `NetworkCaptureController?` | `String?` |
