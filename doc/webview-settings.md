# WebView settings reference

Generated from `lib/src/data/datasources/web_view_settings_catalog.dart`
by `dart run tool/settings_reference.dart`. Do not edit by hand.

The model is platform-neutral (FR-015): the macOS columns are the one platform mapped today; every other platform receives the same profile through its port and reports what it cannot honor.

## contentBlockers

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `useShouldOverrideUrlLoading` | boolean | `false` | — | runtime-mutable |
| `useOnLoadResource` | boolean | `false` | — | unsupported |
| `useOnDownloadStart` | boolean | `false` | — | unsupported |
| `regexToCancelOverrideUrlLoading` | text | platform default | — | unsupported |
| `useOnNavigationResponse` | boolean | `false` | — | unsupported |
| `resourceCustomSchemes` | stringList | `[]` | — | unsupported |
| `contentBlockers` | stringList | `[]` | — | unsupported |
| `useShouldInterceptAjaxRequest` | boolean | `false` | — | unsupported |
| `interceptOnlyAsyncAjaxRequests` | boolean | `true` | — | unsupported |
| `useShouldInterceptFetchRequest` | boolean | `false` | — | unsupported |
| `regexToCancelSubFramesLoading` | text | platform default | — | unsupported |
| `useShouldInterceptRequest` | boolean | `false` | — | unsupported |
| `useOnRenderProcessGone` | boolean | `false` | — | unsupported |

## userAgent

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `userAgent` | text | platform default | — | runtime-mutable |
| `applicationNameForUserAgent` | text | `` | — | creation-only |

## scrolling

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `verticalScrollBarEnabled` | boolean | `true` | — | unsupported |
| `horizontalScrollBarEnabled` | boolean | `true` | — | unsupported |
| `disableVerticalScroll` | boolean | `false` | — | unsupported |
| `disableHorizontalScroll` | boolean | `false` | — | unsupported |
| `supportZoom` | boolean | `true` | — | unsupported |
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
| `disallowOverScroll` | boolean | `false` | — | unsupported |
| `enableViewportScale` | boolean | `false` | — | unsupported |
| `ignoresViewportScaleLimits` | boolean | `false` | — | unsupported |
| `automaticallyAdjustsScrollIndicatorInsets` | boolean | `false` | — | unsupported |
| `decelerationRate` | text | `NORMAL` | NORMAL, FAST | unsupported |
| `alwaysBounceVertical` | boolean | `false` | — | unsupported |
| `alwaysBounceHorizontal` | boolean | `false` | — | unsupported |
| `bouncesHorizontally` | boolean | `true` | — | unsupported |
| `bouncesVertically` | boolean | `true` | — | unsupported |
| `scrollsToTop` | boolean | `true` | — | unsupported |
| `isPagingEnabled` | boolean | `false` | — | unsupported |
| `contentInsetAdjustmentBehavior` | text | `NEVER` | AUTOMATIC, SCROLLABLE_AXES, NEVER, ALWAYS | unsupported |
| `isDirectionalLockEnabled` | boolean | `false` | — | unsupported |
| `suppressesIncrementalRendering` | boolean | `false` | — | creation-only |
| `maximumZoomScale` | decimal | `1.0` | 0.0..∞ | unsupported |
| `minimumZoomScale` | decimal | `1.0` | 0.0..∞ | unsupported |
| `pageZoom` | decimal | `1.0` | 0.1..10.0 | runtime-mutable |

## platform

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `initialScale` | integer | `0` | 0..100 | unsupported |
| `supportMultipleWindows` | boolean | `false` | — | unsupported |
| `verticalScrollbarThumbColor` | integer | `0` | — | unsupported |
| `verticalScrollbarTrackColor` | integer | `0` | — | unsupported |
| `horizontalScrollbarThumbColor` | integer | `0` | — | unsupported |
| `horizontalScrollbarTrackColor` | integer | `0` | — | unsupported |
| `allowsBackForwardNavigationGestures` | boolean | `true` | — | runtime-mutable |
| `minimumViewportInset` | numberList | platform default | — | unsupported |
| `maximumViewportInset` | numberList | platform default | — | unsupported |
| `requestedWithHeaderOriginAllowList` | stringList | platform default | — | unsupported |
| `minimumFontSize` | integer | `0` | 0..∞ | creation-only |
| `cursiveFontFamily` | text | platform default | — | unsupported |
| `defaultFixedFontSize` | integer | `16` | 0..∞ | unsupported |
| `defaultFontSize` | integer | `16` | 0..∞ | unsupported |
| `defaultTextEncodingName` | text | platform default | — | unsupported |
| `fantasyFontFamily` | text | platform default | — | unsupported |
| `fixedFontFamily` | text | platform default | — | unsupported |
| `layoutAlgorithm` | text | platform default | NORMAL, SINGLE_COLUMN, NARROW_COLUMNS, TEXT_AUTOSIZING | unsupported |
| `loadsImagesAutomatically` | boolean | `true` | — | unsupported |
| `minimumLogicalFontSize` | integer | `8` | 0..∞ | unsupported |
| `offscreenPreRaster` | boolean | `false` | — | unsupported |
| `sansSerifFontFamily` | text | platform default | — | unsupported |
| `serifFontFamily` | text | platform default | — | unsupported |
| `standardFontFamily` | text | platform default | — | unsupported |
| `stylusHandwritingEnabled` | boolean | `false` | — | unsupported |
| `disabledActionModeMenuItems` | text | platform default | — | unsupported |
| `geolocationEnabled` | boolean | `true` | — | unsupported |
| `needInitialFocus` | boolean | `true` | — | unsupported |
| `hardwareAcceleration` | boolean | `false` | — | unsupported |
| `useHybridComposition` | boolean | `false` | — | unsupported |
| `rendererPriorityPolicy` | text | platform default | — | unsupported |
| `disableDefaultErrorPage` | boolean | `false` | — | unsupported |
| `allowsLinkPreview` | boolean | `true` | — | runtime-mutable |
| `webViewAssetLoader` | text | platform default | — | unsupported |
| `insetsForWebContentToIgnore` | stringList | platform default | — | unsupported |
| `debuggingEnabled` | boolean | `false` | — | unsupported |
| `bridgeEnabled` | boolean | `false` | — | creation-only |
| `bridgeAllowedOrigins` | stringList | `[]` | exact origin, `*` glob, or `*` | creation-only |
| `captureEnabled` | boolean | `false` | — | creation-only |

> **`bridgeAllowedOrigins` matching is literal.** Entries are compared
> case-sensitively against the normalized page origin, so `https://*.Example.com`
> never matches (origins arrive lowercase) and silently denies. Wildcard globs
> are anchored end to end, so a non-default port must be spelled out:
> `https://*.example.com` does **not** serve `https://idp.example.com:8443`.
> `*` also serves opaque origin strings such as `null`, and a subdomain glob
> trusts **every** matching subdomain, including user-content subdomains an
> attacker may control.

## security

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `incognito` | boolean | `false` | — | creation-only |
| `persistentStoreIdentifier` | text | platform default | — | unsupported |
| `cacheEnabled` | boolean | `true` | — | unsupported |
| `safeBrowsingEnabled` | boolean | `true` | — | unsupported |
| `mixedContentMode` | text | `neverAllow` | neverAllow, alwaysAllow, compatibilityMode | unsupported |
| `blockNetworkImage` | boolean | `false` | — | unsupported |
| `blockNetworkLoads` | boolean | `false` | — | unsupported |
| `cacheMode` | text | `LOAD_DEFAULT` | LOAD_DEFAULT, LOAD_NO_CACHE, LOAD_CACHE_ELSE_NETWORK, LOAD_CACHE_ONLY | unsupported |
| `thirdPartyCookiesEnabled` | boolean | `false` | — | unsupported |
| `paymentRequestEnabled` | boolean | `false` | — | unsupported |
| `webAuthenticationSupport` | text | `NONE` | NONE, FOR_APP, FOR_BROWSER | creation-only |
| `enterpriseAuthenticationAppLinkPolicyEnabled` | boolean | `false` | — | unsupported |
| `isFraudulentWebsiteWarningEnabled` | boolean | `true` | — | unsupported |
| `sharedCookiesEnabled` | boolean | `false` | — | unsupported |
| `limitsNavigationsToAppBoundDomains` | boolean | `false` | — | creation-only |
| `applePayAPIEnabled` | boolean | `false` | — | unsupported |
| `upgradeKnownHostsToHTTPS` | boolean | `true` | — | creation-only |
| `passkeyBridgeEnabled` | boolean | `true` | — | unsupported |

## fileAccess

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `allowFileAccessFromFileURLs` | boolean | `false` | — | creation-only |
| `allowUniversalAccessFromFileURLs` | boolean | `false` | — | creation-only |
| `allowContentAccess` | boolean | `true` | — | unsupported |
| `allowFileAccess` | boolean | `true` | — | unsupported |
| `allowingReadAccessTo` | text | platform default | — | unsupported |

## javascript

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `databaseEnabled` | boolean | `false` | — | unsupported |
| `domStorageEnabled` | boolean | `true` | — | unsupported |
| `saveFormData` | boolean | `true` | — | unsupported |
| `javaScriptEnabled` | boolean | `true` | — | creation-only |
| `javaScriptCanOpenWindowsAutomatically` | boolean | `false` | — | creation-only |
| `dismissDialogues` | boolean | `true` | — | unsupported |
| `consoleLogEnabled` | boolean | `true` | — | unsupported |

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

## media

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `mediaPlaybackRequiresUserGesture` | boolean | `true` | — | creation-only |
| `defaultVideoPoster` | text | platform default | — | unsupported |
| `allowsAirPlayForMediaPlayback` | boolean | `true` | — | creation-only |
| `allowsInlineMediaPlayback` | boolean | `false` | — | unsupported |
| `allowsPictureInPictureMediaPlayback` | boolean | `true` | — | unsupported |
| `mediaType` | text | platform default | — | runtime-mutable |
| `allowBackgroundAudioPlaying` | boolean | `false` | — | unsupported |

## appearance

| Setting | Kind | Default | Range / values | macOS |
| --- | --- | --- | --- | --- |
| `preferredContentMode` | text | `RECOMMENDED` | RECOMMENDED, MOBILE, DESKTOP | unsupported |
| `transparentBackground` | boolean | `false` | — | runtime-mutable |
| `disableContextMenu` | boolean | `false` | — | unsupported |
| `forceDark` | text | platform default | AUTO, FORCE_DARK_ON, FORCE_DARK_OFF | unsupported |
| `forceDarkStrategy` | text | platform default | WEB_CONTENT_ONLY, USER_AGENT_DARKENING_ONLY, ALL | unsupported |
| `algorithmicDarkeningAllowed` | boolean | `false` | — | unsupported |
| `selectionGranularity` | text | `DYNAMIC` | DYNAMIC, CHARACTER | unsupported |
| `accessibilityIgnoresInvertColors` | boolean | `false` | — | unsupported |
| `disableLongPressContextMenuOnLinks` | boolean | `false` | — | unsupported |
| `underPageBackgroundColor` | integer | platform default | — | runtime-mutable |
| `isTextInteractionEnabled` | boolean | `true` | — | creation-only |
| `isElementFullscreenEnabled` | boolean | `true` | — | creation-only (macOS 12.3 / iOS 15.4) |
| `shouldPrintBackgrounds` | boolean | `false` | — | creation-only |
| `backgroundColor` | integer | `0` | — | unsupported |
| `dataDetectorTypes` | stringList | `[NONE]` | NONE, PHONE_NUMBER, LINK, ADDRESS, CALENDAR_EVENT, TRACKING_NUMBER, LOOKUP_SUGGESTION, ALL | unsupported |
| `disableInputAccessoryView` | boolean | `false` | — | unsupported |
| `isSiteSpecificQuirksModeEnabled` | boolean | `true` | — | unsupported |
| `isFindInteractionEnabled` | boolean | `false` | — | unsupported |
| `isInspectable` | boolean | `false` | — | runtime-mutable |


