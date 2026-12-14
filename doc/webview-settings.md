# WebView settings reference

Generated from `lib/src/data/datasources/web_view_settings_catalog.dart`
by `dart run tool/settings_reference.dart`. Do not edit by hand.

The model is platform-neutral (FR-015): the macOS columns are the one platform mapped today; every other platform receives the same profile through its port and reports what it cannot honor.

## contentBlockers

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `useShouldOverrideUrlLoading` | boolean | `false` | — | creation-only |
| `useOnLoadResource` | boolean | `false` | — | creation-only |
| `useOnDownloadStart` | boolean | `false` | — | creation-only |
| `resourceCustomSchemes` | stringList | `[]` | — | creation-only |
| `contentBlockers` | stringList | `[]` | — | runtime-mutable |
| `useShouldInterceptAjaxRequest` | boolean | `false` | — | creation-only |
| `interceptOnlyAsyncAjaxRequests` | boolean | `true` | — | creation-only |
| `useShouldInterceptFetchRequest` | boolean | `false` | — | creation-only |
| `regexToCancelSubFramesLoading` | text | platform default | — | unsupported |
| `regexToCancelOverrideUrlLoading` | text | platform default | — | unsupported |
| `useShouldInterceptRequest` | boolean | `false` | — | unsupported |
| `useOnRenderProcessGone` | boolean | `false` | — | unsupported |
| `useOnNavigationResponse` | boolean | `false` | — | creation-only |

## userAgent

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `userAgent` | text | platform default | — | runtime-mutable |
| `applicationNameForUserAgent` | text | `` | — | runtime-mutable |

## javascript

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `javaScriptEnabled` | boolean | `true` | — | runtime-mutable |
| `javaScriptCanOpenWindowsAutomatically` | boolean | `false` | — | runtime-mutable |
| `databaseEnabled` | boolean | `false` | — | unsupported |
| `domStorageEnabled` | boolean | `true` | — | creation-only |
| `saveFormData` | boolean | `true` | — | unsupported |
| `dismissDialogues` | boolean | `true` | — | creation-only |
| `consoleLogEnabled` | boolean | `true` | — | creation-only |

## media

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `mediaPlaybackRequiresUserGesture` | boolean | `true` | — | runtime-mutable |
| `defaultVideoPoster` | text | platform default | — | unsupported |
| `allowsAirPlayForMediaPlayback` | boolean | `true` | — | runtime-mutable |
| `allowsInlineMediaPlayback` | boolean | `false` | — | creation-only |
| `allowsPictureInPictureMediaPlayback` | boolean | `true` | — | creation-only |
| `mediaType` | text | platform default | — | runtime-mutable |
| `allowBackgroundAudioPlaying` | boolean | `false` | — | unsupported |

## platform

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `minimumFontSize` | integer | `0` | 0..∞ | runtime-mutable |
| `stylusHandwritingEnabled` | boolean | `false` | — | unsupported |
| `cursiveFontFamily` | text | platform default | — | unsupported |
| `defaultFixedFontSize` | integer | `16` | 0..∞ | unsupported |
| `defaultFontSize` | integer | `16` | 0..∞ | unsupported |
| `defaultTextEncodingName` | text | platform default | — | unsupported |
| `disabledActionModeMenuItems` | text | platform default | — | unsupported |
| `fantasyFontFamily` | text | platform default | — | unsupported |
| `fixedFontFamily` | text | platform default | — | unsupported |
| `geolocationEnabled` | boolean | `true` | — | unsupported |
| `layoutAlgorithm` | text | platform default | NORMAL, SINGLE_COLUMN, NARROW_COLUMNS, TEXT_AUTOSIZING | unsupported |
| `loadsImagesAutomatically` | boolean | `true` | — | unsupported |
| `minimumLogicalFontSize` | integer | `8` | 0..∞ | unsupported |
| `needInitialFocus` | boolean | `true` | — | unsupported |
| `offscreenPreRaster` | boolean | `false` | — | unsupported |
| `sansSerifFontFamily` | text | platform default | — | unsupported |
| `serifFontFamily` | text | platform default | — | unsupported |
| `standardFontFamily` | text | platform default | — | unsupported |
| `hardwareAcceleration` | boolean | `false` | — | unsupported |
| `initialScale` | integer | `0` | 0..100 | unsupported |
| `supportMultipleWindows` | boolean | `false` | — | unsupported |
| `useHybridComposition` | boolean | `false` | — | unsupported |
| `rendererPriorityPolicy` | text | platform default | — | unsupported |
| `disableDefaultErrorPage` | boolean | `false` | — | unsupported |
| `verticalScrollbarThumbColor` | integer | `0` | — | unsupported |
| `verticalScrollbarTrackColor` | integer | `0` | — | unsupported |
| `horizontalScrollbarThumbColor` | integer | `0` | — | unsupported |
| `horizontalScrollbarTrackColor` | integer | `0` | — | unsupported |
| `requestedWithHeaderOriginAllowList` | stringList | platform default | — | unsupported |
| `allowsBackForwardNavigationGestures` | boolean | `true` | — | runtime-mutable |
| `allowsLinkPreview` | boolean | `true` | — | runtime-mutable |
| `minimumViewportInset` | numberList | platform default | — | unsupported |
| `maximumViewportInset` | numberList | platform default | — | unsupported |
| `webViewAssetLoader` | text | platform default | — | unsupported |
| `insetsForWebContentToIgnore` | stringList | platform default | — | unsupported |
| `debuggingEnabled` | boolean | `false` | — | runtime-mutable |
| `bridgeEnabled` | boolean | `false` | — | creation-only |
| `bridgeAllowedOrigins` | stringList | `[]` | — | creation-only |
| `captureEnabled` | boolean | `false` | — | creation-only |

## scrolling

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `verticalScrollBarEnabled` | boolean | `true` | — | unsupported |
| `horizontalScrollBarEnabled` | boolean | `true` | — | unsupported |
| `disableVerticalScroll` | boolean | `false` | — | creation-only |
| `disableHorizontalScroll` | boolean | `false` | — | creation-only |
| `supportZoom` | boolean | `true` | — | creation-only |
| `builtInZoomControls` | boolean | `false` | — | unsupported |
| `displayZoomControls` | boolean | `true` | — | unsupported |
| `useWideViewPort` | boolean | `false` | — | unsupported |
| `loadWithOverviewMode` | boolean | `false` | — | unsupported |
| `overScrollMode` | text | `ALWAYS` | ALWAYS, IF_CONTENT_SCROLLS, NEVER | unsupported |
| `scrollBarStyle` | text | platform default | INSIDE_OVERLAY, INSIDE_INSET, OUTSIDE_OVERLAY, OUTSIDE_INSET | unsupported |
| `verticalScrollbarPosition` | text | platform default | POSITION_UNSPECIFIED, POSITION_LEFT, POSITION_RIGHT | unsupported |
| `scrollBarDefaultDelayBeforeFade` | integer | `0` | 0..∞ | unsupported |
| `scrollbarFadingEnabled` | boolean | `true` | — | unsupported |
| `scrollBarFadeDuration` | integer | `0` | 0..∞ | unsupported |
| `disallowOverScroll` | boolean | `false` | — | creation-only |
| `enableViewportScale` | boolean | `false` | — | creation-only |
| `suppressesIncrementalRendering` | boolean | `false` | — | runtime-mutable |
| `ignoresViewportScaleLimits` | boolean | `false` | — | creation-only |
| `automaticallyAdjustsScrollIndicatorInsets` | boolean | `false` | — | unsupported |
| `decelerationRate` | text | `NORMAL` | NORMAL, FAST | unsupported |
| `alwaysBounceVertical` | boolean | `false` | — | creation-only |
| `alwaysBounceHorizontal` | boolean | `false` | — | creation-only |
| `bouncesHorizontally` | boolean | `true` | — | unsupported |
| `bouncesVertically` | boolean | `true` | — | unsupported |
| `scrollsToTop` | boolean | `true` | — | unsupported |
| `isPagingEnabled` | boolean | `false` | — | creation-only |
| `maximumZoomScale` | decimal | `1.0` | 0.0..∞ | creation-only |
| `minimumZoomScale` | decimal | `1.0` | 0.0..∞ | creation-only |
| `contentInsetAdjustmentBehavior` | text | `NEVER` | AUTOMATIC, SCROLLABLE_AXES, NEVER, ALWAYS | creation-only |
| `isDirectionalLockEnabled` | boolean | `false` | — | creation-only |
| `pageZoom` | decimal | `1.0` | 0.1..10.0 | runtime-mutable |

## appearance

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `preferredContentMode` | text | `RECOMMENDED` | RECOMMENDED, MOBILE, DESKTOP | creation-only |
| `transparentBackground` | boolean | `false` | — | runtime-mutable |
| `disableContextMenu` | boolean | `false` | — | creation-only |
| `forceDark` | text | platform default | AUTO, FORCE_DARK_ON, FORCE_DARK_OFF | unsupported |
| `forceDarkStrategy` | text | platform default | WEB_CONTENT_ONLY, USER_AGENT_DARKENING_ONLY, ALL | unsupported |
| `algorithmicDarkeningAllowed` | boolean | `false` | — | unsupported |
| `selectionGranularity` | text | `DYNAMIC` | DYNAMIC, CHARACTER | creation-only |
| `dataDetectorTypes` | stringList | `[NONE]` | NONE, PHONE_NUMBER, LINK, ADDRESS, CALENDAR_EVENT, TRACKING_NUMBER, LOOKUP_SUGGESTION, ALL | creation-only |
| `accessibilityIgnoresInvertColors` | boolean | `false` | — | creation-only |
| `disableLongPressContextMenuOnLinks` | boolean | `false` | — | creation-only |
| `disableInputAccessoryView` | boolean | `false` | — | unsupported |
| `underPageBackgroundColor` | integer | platform default | — | runtime-mutable |
| `isTextInteractionEnabled` | boolean | `true` | — | runtime-mutable |
| `isSiteSpecificQuirksModeEnabled` | boolean | `true` | — | creation-only |
| `isElementFullscreenEnabled` | boolean | `true` | — | runtime-mutable |
| `isFindInteractionEnabled` | boolean | `false` | — | creation-only |
| `isInspectable` | boolean | `false` | — | runtime-mutable |
| `shouldPrintBackgrounds` | boolean | `false` | — | runtime-mutable |
| `backgroundColor` | integer | `0` | — | runtime-mutable |

## security

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `incognito` | boolean | `false` | — | runtime-mutable |
| `persistentStoreIdentifier` | text | platform default | — | unsupported |
| `cacheEnabled` | boolean | `true` | — | runtime-mutable |
| `safeBrowsingEnabled` | boolean | `true` | — | unsupported |
| `mixedContentMode` | text | `neverAllow` | neverAllow, alwaysAllow, compatibilityMode | unsupported |
| `blockNetworkImage` | boolean | `false` | — | unsupported |
| `blockNetworkLoads` | boolean | `false` | — | unsupported |
| `cacheMode` | text | `LOAD_DEFAULT` | LOAD_DEFAULT, LOAD_NO_CACHE, LOAD_CACHE_ELSE_NETWORK, LOAD_CACHE_ONLY | unsupported |
| `thirdPartyCookiesEnabled` | boolean | `false` | — | unsupported |
| `paymentRequestEnabled` | boolean | `false` | — | unsupported |
| `webAuthenticationSupport` | text | `NONE` | NONE, FOR_APP, FOR_BROWSER | runtime-mutable |
| `enterpriseAuthenticationAppLinkPolicyEnabled` | boolean | `false` | — | unsupported |
| `isFraudulentWebsiteWarningEnabled` | boolean | `true` | — | creation-only |
| `sharedCookiesEnabled` | boolean | `false` | — | creation-only |
| `limitsNavigationsToAppBoundDomains` | boolean | `false` | — | runtime-mutable |
| `applePayAPIEnabled` | boolean | `false` | — | creation-only |
| `upgradeKnownHostsToHTTPS` | boolean | `true` | — | runtime-mutable |
| `passkeyBridgeEnabled` | boolean | `true` | — | creation-only |

## fileAccess

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `allowFileAccessFromFileURLs` | boolean | `false` | — | runtime-mutable |
| `allowUniversalAccessFromFileURLs` | boolean | `false` | — | runtime-mutable |
| `allowContentAccess` | boolean | `true` | — | unsupported |
| `allowFileAccess` | boolean | `true` | — | unsupported |
| `allowingReadAccessTo` | text | platform default | — | creation-only |

## networkCapture

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `networkAvailable` | boolean | `false` | — | unsupported |
| `useNetworkCapture` | boolean | `false` | — | unsupported |
| `networkCaptureMaxBodySize` | integer | `0` | 0..∞ | unsupported |
| `networkCaptureBodies` | boolean | `false` | — | unsupported |
| `networkCaptureBinaryBodies` | boolean | `false` | — | unsupported |
| `networkCaptureUrlPatterns` | stringList | platform default | — | unsupported |
| `networkCaptureUrlPatternType` | text | platform default | WILDCARD, REGEXP | unsupported |
| `networkCaptureResourceTypes` | stringList | platform default | — | unsupported |
| `networkCaptureMimeTypes` | stringList | platform default | — | unsupported |
| `networkCapture` | text | platform default | — | unsupported |

## iframe

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `iframeAllow` | text | platform default | — | unsupported |
| `iframeAllowFullscreen` | boolean | `false` | — | unsupported |
| `iframeSandbox` | stringList | platform default | — | unsupported |
| `iframeReferrerPolicy` | text | platform default | NO_REFERRER, ORIGIN, UNSAFE_URL | unsupported |
| `iframeName` | text | platform default | — | unsupported |
| `iframeCsp` | text | platform default | — | unsupported |


