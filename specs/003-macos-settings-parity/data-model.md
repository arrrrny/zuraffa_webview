# Data Model: macOS Settings Parity

**Date**: 2026-12-14

All entities are Zorphy-generated declarations (`zfa entity create`), never
hand-written. Generated companions (`*.zorphy.dart`) are excluded from the
coverage gate.

## WebViewSettings (extended)

The full shared settings profile. The existing 11 fields keep their names and
semantics; the remaining reference fields are added in concern groups.

| Field group | Examples | Notes |
| --- | --- | --- |
| JavaScript & DOM | `javaScriptEnabled`, `domStorageEnabled`, `javaScriptCanOpenWindowsAutomatically`, `databaseEnabled` | existing core |
| Media & content | `mediaPlaybackRequiresUserGesture`, `allowsInlineMediaPlayback`, `mediaTypesRequiringUserActionForPlayback`, `allowsAirPlayForMediaPlayback` | macOS honors several |
| Scrolling & overscroll | `supportZoom`, `alwaysBounceVertical`, `alwaysBounceHorizontal`, `overScrollMode`, `scrollBarStyle`, `verticalScrollBarEnabled`, `horizontalScrollBarEnabled`, `disableVerticalScroll`, `disableHorizontalScroll` | mixed |
| User agent & appearance | `userAgent`, `applicationNameForUserAgent`, `backgroundColor`, `forceDark`, `forceDarkStrategy`, `useHybridComposition` | mixed |
| File access | `allowFileAccess`, `allowContentAccess`, `allowFileAccessFromFileURLs`, `allowUniversalAccessFromFileURLs` | macOS honors a subset |
| Iframe & sandbox | `iframeAllow`, `iframeAllowFullscreen`, `sandbox` | macOS subset |
| Content blockers & network | `contentBlockers`, `blockNetworkLoads`, `blockNetworkImage`, `cacheEnabled`, `cacheMode`, `thirdPartyCookiesEnabled`, `useShouldInterceptRequest`, `useOnDownloadStart`, ... | mixed |
| Security & auth | `mixedContentMode`, `webAuthenticationEnabled`, `isFraudulentWebsiteWarningEnabled`, `safeBrowsingEnabled`, `hasOnlySecureContentRelated...` | mixed |
| Debug & capture | `debuggingEnabled`, `useOnLoadResource`, `useOnReceivedIcon`, `useShouldOverrideUrlLoading`, `useOnNavigationResponse`, `networkCaptureEnabled` | mixed |
| Bridge (zuraffa-specific) | `bridgeEnabled`, `bridgeAllowedOrigins`, `captureEnabled` | existing, kept |

Validation rules (per field, applied before the platform call):
- Numeric ranges (for example progress-like values in `[0, 1]`, non-negative timeouts).
- Enum membership for every enum-typed field.
- URL syntax where a URL is accepted.
- Cross-field conflicts resolved by documented precedence and reported.

Defaults: the reference's initializer values, recorded in a checked-in defaults table.

## SettingsReport

The outcome of applying a profile to one view.

| Field | Type | Meaning |
| --- | --- | --- |
| `applied` | `List<String>` | Field names applied successfully |
| `immutable` | `List<String>` | Fields that are creation-only and were requested at runtime |
| `unsupported` | `List<UnsupportedSetting>` | Fields the platform cannot honor, with a reason |
| `unchanged` | `List<String>` | Fields equal to the current value (runtime diff only) |

## UnsupportedSetting

| Field | Type | Meaning |
| --- | --- | --- |
| `name` | `String` | Field name |
| `reason` | `String` | Human-readable platform reason |

## EffectiveSettings

| Field | Type | Meaning |
| --- | --- | --- |
| `settings` | `WebViewSettings` | The last requested profile merged with what was applied |
| `report` | `SettingsReport` | The last apply outcome |

## State transitions

- **Created**: settings applied from the create intent; report carries unsupported fields.
- **Live**: `ApplySettings` diffs, applies runtime fields, records immutable/unsupported.
- **Disposed**: any apply or read returns `webview.disposed`; no platform call.
