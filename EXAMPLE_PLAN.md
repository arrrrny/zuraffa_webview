---
schema_version: 1
repo: arrrrny/zuraffa_webview
layout: single-flutter
primary_package: zuraffa_webview@8.0.0-dev.58
generated_from_commit: 7b2e611
existing_example_status: partial
packages:
  - name: zuraffa_webview
    path: .
    kind: flutter
    example_dir: example
    entrypoint: example/lib/main.dart
total_requirements: 20
---

# Example Plan — zuraffa_webview

## 1. Package Mission, Ecosystem Role & Repo Rules

- **Mission**: Enterprise-grade Flutter WebView plugin built on Zuraffa 8 and Zorphy 3.x with Clean Architecture boundaries — a single `WebViewPlatformPort`, Zorphy-generated domain entities/events/intents/settings/errors, generated Zuraffa use cases, host-backed platform adapters (Android, iOS, macOS, Web, Windows, Linux), page bridge, capture/redaction, portable sessions, print jobs, and Flutter presentation widgets (`WebView`, `EmbeddedWebView`, `InAppBrowser`, `HeadlessWebView`, context menu, file drop, input relay, pull-to-refresh).
- **Ecosystem role**: Sole v8 WebView successor for the ecosystem (replacing `zikzak_inappwebview` and `zuraffa_inappwebview` per Oracle Decision 4). Flutter plugin (`8.0.0-dev.58`, Dart SDK `^3.14.0`, Flutter `>=3.50.0`). Depends on `zuraffa_core: ^8.0.0-dev.66`, `zuraffa_flutter: ^8.0.0-dev.65`, `zuraffa: ^8.0.0-dev.65`, `zorphy_annotation: ^3.11.3`, `webview_windows: ^0.4.0`, `plugin_platform_interface: ^2.0.2`, `web: ^1.0.0`.
- **Package & barrel inventory**:
  - Package: `zuraffa_webview` (`8.0.0-dev.58`, at repository root `.`)
  - Public barrel: `lib/zuraffa_webview.dart` (1,373 total symbols, 560 primary, 232 companion parents / 813 companions across `data` [37], `di` [1], `domain` [486], and `presentation` [36])
  - CLI executables: none
- **Mandatory repo rules** (from `AGENTS.md`, `README.md`, and `~/.agents/AGENTS.md`):
  - Entities and value objects are Zorphy-generated only; never hand-write `$Entity` or hand-edit `*.zorphy.dart` files.
  - Behaviors are generated Zuraffa use cases (`zfa make`), never hand-rolled application layers.
  - Domain never imports Flutter, data, or platform code; line coverage target is 100%.
  - **Import prefix rule**: union leaves `WebViewLoadType.File` (shadows `dart:io`'s `File`) and `WebViewHttpMethod.Get`/`Post` (shadow GetX/chopper) must be kept unrenamed — prefix competing imports (`import 'dart:io' as io;`).
  - Test concurrency cap: always pass `flutter test --concurrency=2` (`arrrrny/forklift#176`).
  - Misfire rule: stop on first misfire, report upstream with evidence, apply minimal documented workaround, continue.
  - Spelling rule: GitHub owner is `arrrrny` (exactly four `r`s).

## 2. Current Example Audit & Pub.dev Compliance Gap

An `example/` Flutter app already exists with `pubspec.yaml` (`publish_to: 'none'`, `path: ../`), `lib/main.dart` (164 lines), and 5 `integration_test/*.dart` files (928 lines; 1,092 total Dart lines across 6 files). However:
1. Only **20 / 560 primary symbols (3.6%)** are referenced across the existing example.
2. `example/README.md` (17 lines) is unmodified Flutter boilerplate.
3. There is **no** headless `example/test/example_verification_test.dart` runnable offline without a native WebView device/simulator.
4. Version skew probe: `example/pubspec.yaml` declares `zuraffa_core: ^8.0.0-dev.51` while root `pubspec.yaml` requires `zuraffa_core: ^8.0.0-dev.66`.

| Check | Current State | Required Target | Gap? |
| ----- | ------------- | --------------- | ---- |
| Example directory location | `example/` at repo root | Pub.dev-discoverable `example/` at repo root | No |
| `example/pubspec.yaml` | Present (`publish_to: 'none'`, `path: ../`, skewed `zuraffa_core: ^8.0.0-dev.51`) | Aligned `zuraffa_core` constraint matching root package | Yes |
| `example/README.md` | 17-line default Flutter template boilerplate | Full feature × surface × assertion table + offline & integration commands | Yes |
| Entrypoint (`example/lib/main.dart`) | Present (164 lines; basic URL bar + nav toolbar) | Keep working demo + add headless verification coverage | No |
| Headless verification test (`example/test/example_verification_test.dart`) | Missing (only 5 `integration_test/*.dart` requiring real engines) | Passing offline under `flutter test --concurrency=2` | Yes |
| Primary API coverage | 20 / 560 primary symbols covered (3.6%) | 560 / 560 primary symbols covered (100% of `data`/`di`/`presentation` individually + grouped `domain` clusters) | Yes |

### Existing 6-File Example Audit

| Existing File | Lines | What It Covers | Missing / Outdated |
| ------------- | ----- | -------------- | ------------------ |
| `example/lib/main.dart` | 164 | `createWebViewAdapterForPlatform`, `WebViewController`, `WebView`, `WebViewPlatformPort` | No bridge, capture, cookies, find, PDF, context menu, file drop, pull-to-refresh, or headless/browser demos |
| `example/integration_test/example_app_e2e_test.dart` | 80 | Basic app E2E boot | Requires live device/engine |
| `example/integration_test/headless_order_fetch_darwin_test.dart` | 204 | Darwin headless fetch flow | Platform-locked (Darwin only), requires live engine |
| `example/integration_test/javascript_acceptance_test.dart` | 147 | `JavaScriptResult` subtypes, `UserScript`, `DocumentStart`, `DocumentEnd` | Requires live engine |
| `example/integration_test/webview_core_test.dart` | 465 | Core navigation, `LoadStopped`, `File`, platform adapters | Requires live engine |
| `example/integration_test/webview_embed_test.dart` | 32 | `platformWebViewSurface`, `InAppBrowser` | Minimal smoke only; requires live engine |

Already covered (20 primary symbols):
- `data` (4): `createWebViewAdapterForPlatform`, `createAndroidWebViewAdapter`, `createIosWebViewAdapter`, `createMacosWebViewAdapter`
- `domain` (12): `JavaScriptResult`, `JavaScriptString`, `JavaScriptNumber`, `JavaScriptBoolean`, `JavaScriptNull`, `JavaScriptException`, `DocumentStart`, `DocumentEnd`, `UserScript`, `LoadStopped`, `File`, `WebViewPlatformPort`
- `presentation` (4): `WebViewController`, `platformWebViewSurface`, `WebView`, `InAppBrowser`

## 3. Execution & Verification Harness

All 20 requirements verify **offline** via a fake `WebViewPlatformPort`, fake `TestDefaultBinaryMessengerBinding` MethodChannel handlers (for Android/iOS/macOS/Linux/Windows adapter creation and dispatch), synthetic bytes/cookies/events, and Flutter `WidgetTester` inside `example/test/example_verification_test.dart`.

```bash
cd example
# 1. Resolve local path dependencies
flutter pub get

# 2. Format & static analysis
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos

# 3. Run offline headless verification suite (covers all 20 REQs)
flutter test --concurrency=2 test/example_verification_test.dart
```

*(Existing `integration_test/*.dart` files remain intact for real-engine CI/device acceptance: `flutter test integration_test/webview_core_test.dart -d <device>`.)*

- **Exit-code & output contract**: Prints `[PASS] REQ-XX: <title>` for each requirement, `[WORKAROUND arrrrny/<repo>#N]` or `[BLOCKED arrrrny/<repo>#N]` if an issue was filed, and ends with `ALL CHECKS PASSED` (exit 0). Any unexpected assertion failure exits non-zero.
- **Offline determinism strategy**: Use an in-memory fake `WebViewPlatformPort` emitting ordered `WebViewEvent` streams, fake MethodChannel handlers for all 5 native channel names (`androidWebViewChannelName`, `iosWebViewChannelName`, `macosWebViewChannelName`, `linuxWebViewChannelName`, `windowsWebViewCapabilities`), zero real HTTP/WebView traffic, and `WidgetTester` for all presentation widgets.

## 4. Exhaustive Requirements Matrix

| ID | Package / Barrel | Feature Area | Public Surface | Core Assertions | Status |
| -- | ---------------- | ------------ | -------------- | --------------- | ------ |
| REQ-01 | `zuraffa_webview` / `zuraffa_webview.dart` | DI Module | `WebViewModule` | Registers plugin bindings cleanly offline | PASS |
| REQ-02 | `zuraffa_webview` / `zuraffa_webview.dart` | Platform Adapter Factories & Channel Constants | `HostWebViewAdapter`, `createWebViewAdapterForPlatform`, `resolveWebViewAdapterForPlatform`, Android/iOS/Linux/Windows/macOS constants & factories (17 `data` symbols) | Every platform factory & capability descriptor resolves offline via fake channels | PASS |
| REQ-03 | `zuraffa_webview` / `zuraffa_webview.dart` | Data Runtime: Events, Bridge & Capture | `WebViewEventStream`, `BridgeProtocol`, `BridgeRuntime`, `CaptureBuffer`, `CaptureRecorder`, `CaptureSession`, `mapJavaScriptResult`, `SecretRedactor` | Event stream ordering, bridge framing, capture buffer/redaction, JS result mapping | PASS |
| REQ-04 | `zuraffa_webview` / `zuraffa_webview.dart` | Data Runtime: Cookies, Pool, Interception & Sessions | `CookieJar`, `ProfileStoreRegistry`, `HeadlessViewState`, `HeadlessViewPool`, `InterceptionEvaluator`, `UrlContentFetcher`, `InjectionContentResolver`, `WebViewFailureMapper`, `WebViewLifecycleOwner`, `PortableSession`, `WebViewSessionDataSource`, `PrintJobManager` | Cookie jar, pool limits, interception rules, failure mapping, portable session & print jobs | PASS |
| REQ-05 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Auth, Trust, Bridge & Interception Unions | `AuthChallengeResponse` (+10 leaves + companions), `BridgeDirection` (+2 + companions), `BridgeMessage`, `InterceptionAction` (+3 + companions), `InterceptionRule`, `InjectionContent` (+3 + companions), `MixedContentMode` (+3 + companions) | Wire round-trip, `*WhenE`, `*Morphing`, exhaustive switches | PASS |
| REQ-06 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: JS Dialogs, Results, Scripts & Web Messaging | `JavaScriptDialog`, `JavaScriptDialogResponse`, `JavaScriptResult` (+9 + companions), `ScriptInjectionTime` (+2 + companions), `UserScript`, `UserScriptGroup`, `WebMessage`, `WebMessageChannel` | Every JS result & injection-time leaf round-trips via wire codecs | PASS |
| REQ-07 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Navigation, Settings, Cookies, Downloads & History | `BrowserChromeOptions`, `CapturedExchange`, `ContextMenuEntry`, `ContextMenuRequest`, `ContentBlockerRule`, `ConsoleMessage`, `DownloadProgress`, `DownloadRequest` (+Key/KeyField/migrate), `DroppedFile`, `EmbeddedViewSize`, `FileChooserRequest`, `PermissionRequest`, `WindowRequest`, `KeepAliveConfig`, `Cookie` (+Key/KeyField/migrate), `CookieCollection`, `NavigationState`, `EffectiveSettings`, `PageInfo`, `SettingsReport`, `UnsupportedSetting`, `PlatformCapabilities`, `SameSitePolicy` (+4 + companions), `WebHistory`, `WebHistoryEntry`, `WebViewConfiguration`, `WebViewHandle`, `WebViewHttpMethod` (+2 + companions), `WebViewLoadType` (+4 + companions), `WebViewRequest`, `WebViewSettings`, `WebViewPlatformPort` | Wire round-trips, migrations (`migrateDownloadRequestWire`, `migrateCookieWire`), `dart:io as io` prefix safety | PASS |
| REQ-08 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Notifications & Passkeys | `NotificationPermission` (+3 + companions), `PasskeyRequest`, `PasskeyResult` (+3 + companions), `WebNotification` | Exhaustive union switches + wire round-trips | PASS |
| REQ-09 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: `WebResourceError` Taxonomy | `WebResourceError` + all 12 leaves + companions | Every error subtype round-trips cleanly and preserves error metadata | PASS |
| REQ-10 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: `WebViewEvent` Sealed Hierarchy | `WebViewEvent` + all 38 event leaves + companions | Representative & exhaustive wire round-trip across all 38 event variants | PASS |
| REQ-11 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Core WebView Intents & Use Cases | 8 intents (`CreateWebView`, `DisposeWebView`, `GoBack`, `GoForward`, `LoadRequest`, `ReadNavigationState`, `Reload`, `StopLoading`) + `*WireCodecs` + 8 UCs | All 8 intent wire round-trips + UC execution over fake port | PASS |
| REQ-12 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: History, Settings & Page Info Intents/UCs | 5 intents (`GoToHistoryEntry`, `ReadEffectiveSettings`, `ReadPageInfo`, `ReadWebHistory`, `ReloadFromOrigin`) + `*WireCodecs` + 5 UCs | All 5 intent wire round-trips + UC execution | PASS |
| REQ-13 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Headless, Cookies, Storage, Capture, Browser & JS Eval Intents/UCs | `CaptureLog`, `StorageSnapshot`, 13 intents (`CreateHeadlessWebView`..`EvaluateJavaScript`) + `*WireCodecs` + 13 UCs | All 13 intent wire round-trips + UC execution | PASS |
| REQ-14 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Media, PDF, Print, Find, Screenshot & WebArchive | `FindSession`, `MediaCaptureState` (+3 + companions), `PdfDocument`, `PdfMargins`, `PdfOptions`, `PdfPageSize`, `PrintJob` (+Key/KeyField/migrate), `PrintJobState` (+4 + companions), `PrintSettings`, `Screenshot`, `WebArchive`, 11 intents + `*WireCodecs` + 11 UCs | All union/intent wire round-trips, `migratePrintJobWire`, all 11 UCs | PASS |
| REQ-15 | `zuraffa_webview` / `zuraffa_webview.dart` | Domain: Credentials, Localhost, Proxy, Service Workers, Tracing & WebAuth | `AuthCredentials` (+Key/KeyField/migrate), `LocalhostServer`, `PrintJobInfo`, `PrintJobList`, `ProxySettings`, `ServiceWorkerInfo`, `ServiceWorkerList`, `TraceEvent`, `TracingSettings`, `WebAuthSessionResult`, 16 intents + `*WireCodecs` + 16 UCs | `migrateAuthCredentialsWire`, all 16 intent wire round-trips + UC execution | PASS |
| REQ-16 | `zuraffa_webview` / `zuraffa_webview.dart` | Presentation: Controller, Core Surface & Embedded Widgets | `WebViewController`, `wkWebViewPlatformViewType`, `platformWebViewSurface`, `WebViewSurfaceBuilder`, `WebView`, `EmbeddedSurfaceBuilder`, `EmbeddedWebView`, `KeepAliveViewRegistry` | Pump `WebView` & `EmbeddedWebView` offline, reactive state updates, keep-alive registry | PASS |
| REQ-17 | `zuraffa_webview` / `zuraffa_webview.dart` | Presentation: Context Menu & File Drop | `WebViewContextMenuHandler`, `ControllerContextMenuHandler`, `contextMenuEntriesOf`, `WebViewContextMenuStandard`, `WebViewContextMenuAction`, `WebViewContextMenuRegion`, `webViewContextMenuLabel`, `FileDropController`, `WebViewFileDropRegion` | Resolve labels/entries, pump regions, dispatch synthetic actions & drops | PASS |
| REQ-18 | `zuraffa_webview` / `zuraffa_webview.dart` | Presentation: Input Relay, Pull-to-Refresh & Scroll Policy | `WebViewInputRelay`, `WebViewKeyStroke`, `WebViewInputField`, `resolveWebViewKeyStroke`, `PullToRefreshPhase`, `PullToRefreshController`, `WebViewPullToRefresh`, `WebViewScrollPolicy`, `WebViewScrollPolicyBehavior` | Keystroke resolution, pull-to-refresh phases, scroll policy widget pump | PASS |
| REQ-19 | `zuraffa_webview` / `zuraffa_webview.dart` | Presentation: `InAppBrowser` & `HeadlessWebView` | `BrowserPresentationStyle`, `BrowserAction`, `BrowserMenuItem`, `BrowserEvent`, `BrowserOpened`, `BrowserClosed`, `BrowserPageChanged`, `InAppBrowser`, `HeadlessWebViewSettings`, `HeadlessWebView` | Open/close/event stream on `InAppBrowser`, headless create/eval/dispose | PASS |
| REQ-20 | `zuraffa_webview` / `example/` Hygiene | Example README, `pubspec.yaml` Skew Check & `dart:io` Prefix Proof | `example/README.md`, `example/pubspec.yaml` (`zuraffa_core` alignment), existing `example/lib/main.dart` & 5 `integration_test/*.dart` | Boilerplate README replaced, version alignment probed, `flutter analyze --fatal-infos` clean | PASS |

### REQ-01: DI Module (`di`)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebViewModule`
- **Scenario to Implement**: Register `WebViewModule` into a `ZfaContainer` / `ZuraffaEngine` context offline and verify registered dependencies resolve without invoking native platform code.
- **Assertions Required**:
  - `WebViewModule` completes registration cleanly and exposes expected bindings.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe version compatibility between `example/pubspec.yaml` (`zuraffa_core: ^8.0.0-dev.51`) and root `pubspec.yaml` (`zuraffa_core: ^8.0.0-dev.66`).

### REQ-02: Platform Adapter Factories & Channel Constants (`data`)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `HostWebViewAdapter`, `createWebViewAdapterForPlatform`, `resolveWebViewAdapterForPlatform`, `androidWebViewChannelName`, `androidWebViewCapabilities`, `createAndroidWebViewAdapter`, `iosWebViewChannelName`, `iosWebViewCapabilities`, `createIosWebViewAdapter`, `linuxWebViewChannelName`, `linuxWebViewCapabilities`, `createLinuxWebViewAdapter`, `createWindowsWebViewAdapter`, `windowsWebViewCapabilities`, `macosWebViewChannelName`, `macosWebViewCapabilities`, `createMacosWebViewAdapter`
- **Scenario to Implement**: Inspect all 4 channel name constants and all 5 platform capability descriptors, instantiate `createAndroidWebViewAdapter`, `createIosWebViewAdapter`, `createMacosWebViewAdapter`, `createLinuxWebViewAdapter`, and `createWindowsWebViewAdapter` offline (with fake MethodChannel handlers where applicable), and exercise `resolveWebViewAdapterForPlatform` and `createWebViewAdapterForPlatform` across simulated target platforms (including unsupported fallback).
- **Assertions Required**:
  - Channel name constants are non-empty and unique.
  - All 5 capability descriptors report valid `PlatformCapabilities` flags.
  - Platform resolution returns the matching `HostWebViewAdapter` or `null` when unsupported.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check whether `createWindowsWebViewAdapter` or `createLinuxWebViewAdapter` throws on macOS when only instantiated without starting native WebView2/WebKitGTK.

### REQ-03: Data Runtime — Events, Bridge, Capture & Redaction (`data`)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebViewEventStream`, `BridgeProtocol`, `BridgeRuntime`, `CaptureBuffer`, `CaptureRecorder`, `CaptureSession`, `mapJavaScriptResult`, `SecretRedactor`
- **Scenario to Implement**: Push ordered events through `WebViewEventStream`, encode/decode frames via `BridgeProtocol` and dispatch through `BridgeRuntime`, record synthetic HTTP exchanges in `CaptureBuffer` / `CaptureRecorder` / `CaptureSession`, scrub headers/tokens with `SecretRedactor`, and convert raw JS outputs via `mapJavaScriptResult`.
- **Assertions Required**:
  - `WebViewEventStream` preserves ordering and closes cleanly.
  - `SecretRedactor` masks authorization/cookie secrets deterministically.
  - `mapJavaScriptResult` maps String, num, bool, List, Map, null, and error shapes to exact `JavaScriptResult` leaves.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe malformed `BridgeProtocol` JSON frames and oversized `CaptureBuffer` eviction.

### REQ-04: Data Runtime — Cookies, Pool, Interception, Sessions & Print Jobs (`data`)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `CookieJar`, `ProfileStoreRegistry`, `HeadlessViewState`, `HeadlessViewPool`, `InterceptionEvaluator`, `UrlContentFetcher`, `InjectionContentResolver`, `WebViewFailureMapper`, `WebViewLifecycleOwner`, `PortableSession`, `WebViewSessionDataSource`, `PrintJobManager`
- **Scenario to Implement**: Exercise `CookieJar`, `ProfileStoreRegistry`, `HeadlessViewPool` (checking `HeadlessViewState` transitions), `InterceptionEvaluator`, `InjectionContentResolver`, `UrlContentFetcher` (with fake fetcher/loopback server), `WebViewFailureMapper`, `WebViewLifecycleOwner`, `PortableSession` + `WebViewSessionDataSource`, and `PrintJobManager` offline.
- **Assertions Required**:
  - `HeadlessViewPool` enforces capacity and disposes cleanly.
  - `InterceptionEvaluator` applies `Allow`/`Block`/`Redirect` accurately.
  - `WebViewFailureMapper` converts every `WebResourceError` into a typed `AppFailure`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe `CookieJar` domain/path matching edge cases (`example.com` vs `evil-example.com`).

### REQ-05: Domain — Auth, Trust, Bridge & Interception Unions

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `AuthChallengeResponse`, `HttpAuthProvided`, `HttpAuthCancelled`, `ClientCertProvided`, `ClientCertCancelled`, `ServerTrustAccepted`, `ServerTrustRejected`, `SslErrorProceeded`, `SslErrorCancelled`, `SafeBrowsingAllowed`, `SafeBrowsingBlocked`, `AuthChallengeResponseWireCodecs`, `AuthChallengeResponseWhenE`, `HttpAuthProvidedMorphing`, `HttpAuthCancelledMorphing`, `ClientCertProvidedMorphing`, `ClientCertCancelledMorphing`, `ServerTrustAcceptedMorphing`, `ServerTrustRejectedMorphing`, `SslErrorProceededMorphing`, `SslErrorCancelledMorphing`, `SafeBrowsingAllowedMorphing`, `SafeBrowsingBlockedMorphing`, `BridgeDirection`, `PageToApp`, `AppToPage`, `BridgeDirectionWireCodecs`, `BridgeDirectionWhenE`, `PageToAppMorphing`, `AppToPageMorphing`, `BridgeMessage`, `InterceptionAction`, `Allow`, `Block`, `Redirect`, `InterceptionActionWireCodecs`, `InterceptionActionWhenE`, `AllowMorphing`, `BlockMorphing`, `RedirectMorphing`, `InterceptionRule`, `InjectionContent`, `StringInjection`, `AssetInjection`, `UrlInjection`, `InjectionContentWireCodecs`, `InjectionContentWhenE`, `StringInjectionMorphing`, `AssetInjectionMorphing`, `UrlInjectionMorphing`, `MixedContentMode`, `NeverAllow`, `CompatibilityMode`, `AlwaysAllow`, `MixedContentModeWireCodecs`, `MixedContentModeWhenE`, `NeverAllowMorphing`, `CompatibilityModeMorphing`, `AlwaysAllowMorphing`
- **Scenario to Implement**: Round-trip every leaf of all 5 sealed unions (`AuthChallengeResponse`, `BridgeDirection`, `InterceptionAction`, `InjectionContent`, `MixedContentMode`) through `*WireCodecs`, `*WhenE`, and `*Morphing`, plus construct/round-trip `BridgeMessage` and `InterceptionRule`.
- **Assertions Required**:
  - Every union leaf survives `toWire()` → `fromWire()` with value equality.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe `AuthChallengeResponse` credential clearing and `BridgeMessage` non-ASCII payload round-trip.

### REQ-06: Domain — JS Dialogs, Results, Scripts & Web Messaging

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `JavaScriptDialog`, `JavaScriptDialogResponse`, `JavaScriptResult`, `JavaScriptString`, `JavaScriptNumber`, `JavaScriptBoolean`, `JavaScriptList`, `JavaScriptMap`, `JavaScriptNull`, `JavaScriptException`, `JavaScriptResultTooLarge`, `JavaScriptDisposed`, `JavaScriptResultWireCodecs`, `JavaScriptResultWhenE`, `JavaScriptStringMorphing`, `JavaScriptNumberMorphing`, `JavaScriptBooleanMorphing`, `JavaScriptListMorphing`, `JavaScriptMapMorphing`, `JavaScriptNullMorphing`, `JavaScriptExceptionMorphing`, `JavaScriptResultTooLargeMorphing`, `JavaScriptDisposedMorphing`, `ScriptInjectionTime`, `DocumentStart`, `DocumentEnd`, `ScriptInjectionTimeWireCodecs`, `ScriptInjectionTimeWhenE`, `DocumentStartMorphing`, `DocumentEndMorphing`, `UserScript`, `UserScriptGroup`, `WebMessage`, `WebMessageChannel`
- **Scenario to Implement**: Round-trip all 9 `JavaScriptResult` leaves, both `ScriptInjectionTime` leaves, `JavaScriptDialog`/`JavaScriptDialogResponse`, `UserScript`, `UserScriptGroup`, `WebMessage`, and `WebMessageChannel`.
- **Assertions Required**:
  - Every union leaf survives wire codec round-trip, `*WhenE`, and `*Morphing`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe nested `JavaScriptList`/`JavaScriptMap` values containing nulls/booleans/numbers.

### REQ-07: Domain — Navigation, Settings, Cookies, Downloads & Request Entities

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `BrowserChromeOptions`, `CapturedExchange`, `ContextMenuEntry`, `ContextMenuRequest`, `ContentBlockerRule`, `ConsoleMessage`, `DownloadProgress`, `DownloadRequestKey`, `DownloadRequest`, `DownloadRequestKeyField`, `migrateDownloadRequestWire`, `DroppedFile`, `EmbeddedViewSize`, `FileChooserRequest`, `PermissionRequest`, `WindowRequest`, `KeepAliveConfig`, `CookieKey`, `Cookie`, `CookieKeyField`, `migrateCookieWire`, `CookieCollection`, `NavigationState`, `EffectiveSettings`, `PageInfo`, `SettingsReport`, `UnsupportedSetting`, `PlatformCapabilities`, `SameSitePolicy`, `NonePolicy`, `LaxPolicy`, `StrictPolicy`, `UnspecifiedPolicy`, `SameSitePolicyWireCodecs`, `SameSitePolicyWhenE`, `NonePolicyMorphing`, `LaxPolicyMorphing`, `StrictPolicyMorphing`, `UnspecifiedPolicyMorphing`, `WebHistory`, `WebHistoryEntry`, `WebViewConfiguration`, `WebViewHandle`, `WebViewHttpMethod`, `Get`, `Post`, `WebViewHttpMethodWireCodecs`, `WebViewHttpMethodWhenE`, `GetMorphing`, `PostMorphing`, `WebViewLoadType`, `Remote`, `Asset`, `File`, `HtmlString`, `WebViewLoadTypeWireCodecs`, `WebViewLoadTypeWhenE`, `RemoteMorphing`, `AssetMorphing`, `FileMorphing`, `HtmlStringMorphing`, `WebViewRequest`, `WebViewSettings`, `WebViewPlatformPort`
- **Scenario to Implement**: Construct and wire-round-trip every entity/value object above, invoke `migrateDownloadRequestWire` and `migrateCookieWire` on legacy maps, exercise `SameSitePolicy`, `WebViewHttpMethod`, and `WebViewLoadType` unions (specifically verifying `import 'dart:io' as io;` coexistence with `WebViewLoadType.File`), and test `Cookie`/`DownloadRequest` typed `Key`/`KeyField`.
- **Assertions Required**:
  - Every value object and union leaf round-trips cleanly via wire codecs.
  - Both wire migration helpers upgrade legacy maps without dropping fields.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `File` union leaf does not conflict when `dart:io` is prefixed per `README.md`.

### REQ-08: Domain — Notifications & Passkeys

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `NotificationPermission`, `NotificationGranted`, `NotificationDenied`, `NotificationDefault`, `NotificationPermissionWireCodecs`, `NotificationPermissionWhenE`, `NotificationGrantedMorphing`, `NotificationDeniedMorphing`, `NotificationDefaultMorphing`, `PasskeyRequest`, `PasskeyResult`, `PasskeyCredential`, `PasskeyCancelled`, `PasskeyFailed`, `PasskeyResultWireCodecs`, `PasskeyResultWhenE`, `PasskeyCredentialMorphing`, `PasskeyCancelledMorphing`, `PasskeyFailedMorphing`, `WebNotification`
- **Scenario to Implement**: Round-trip all 3 `NotificationPermission` leaves, all 3 `PasskeyResult` leaves, `PasskeyRequest`, and `WebNotification` via wire codecs, `*WhenE`, and `*Morphing`.
- **Assertions Required**:
  - All leaves survive wire round-trip and exhaustive switching.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `PasskeyFailed` preserves error code/message fields across wire round-trip.

### REQ-09: Domain — `WebResourceError` Taxonomy

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebResourceError`, `NetworkError`, `TimeoutError`, `HttpError`, `CancelledError`, `TlsError`, `PlatformUnsupportedError`, `PermissionError`, `DisposedError`, `CapacityExceededError`, `ResultTooLargeError`, `BridgeOriginDeniedError`, `UnknownPlatformError`, `WebResourceErrorWireCodecs`, `WebResourceErrorWhenE`, `NetworkErrorMorphing`, `TimeoutErrorMorphing`, `HttpErrorMorphing`, `CancelledErrorMorphing`, `TlsErrorMorphing`, `PlatformUnsupportedErrorMorphing`, `PermissionErrorMorphing`, `DisposedErrorMorphing`, `CapacityExceededErrorMorphing`, `ResultTooLargeErrorMorphing`, `BridgeOriginDeniedErrorMorphing`, `UnknownPlatformErrorMorphing`
- **Scenario to Implement**: Construct every single one of the 12 `WebResourceError` subtypes, round-trip via `WebResourceErrorWireCodecs`, switch with `WebResourceErrorWhenE`, exercise all 12 `*Morphing` companions, and feed each into `WebViewFailureMapper`.
- **Assertions Required**:
  - All 12 error leaves preserve subtype identity and error details across wire round-trip and map cleanly to `AppFailure`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check whether `UnknownPlatformError` safely handles empty/null platform detail maps.

### REQ-10: Domain — `WebViewEvent` Sealed Hierarchy (38 Variants)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebViewEvent`, `Created`, `LoadStarted`, `ProgressChanged`, `LoadStopped`, `LoadFailed`, `NavigationStateChanged`, `BridgeMessageReceived`, `CaptureRecorded`, `Disposed`, `PageTitleChanged`, `PageUrlChanged`, `HistoryChanged`, `WebMessageReceived`, `PrintJobStateChanged`, `MediaCaptureStateChanged`, `PasskeyRequested`, `NotificationPermissionRequested`, `NotificationClicked`, `JavaScriptDialogRequested`, `ConsoleMessageLogged`, `HttpErrorReceived`, `NetworkErrorReceived`, `ProcessTerminated`, `ProcessUnresponsive`, `PermissionRequested`, `WindowRequested`, `NavigationRequested`, `FileChooserRequested`, `FullscreenChanged`, `DownloadRequested`, `DownloadProgressChanged`, `ContextMenuRequested`, `ContextMenuEntrySelected`, `HttpAuthRequested`, `ClientCertRequested`, `ServerTrustRequested`, `SslErrorOccurred`, `SafeBrowsingHitOccurred`, `WebViewEventWireCodecs`, `WebViewEventWhenE`, `CreatedMorphing`, `LoadStartedMorphing`, `ProgressChangedMorphing`, `LoadStoppedMorphing`, `LoadFailedMorphing`, `NavigationStateChangedMorphing`, `BridgeMessageReceivedMorphing`, `CaptureRecordedMorphing`, `DisposedMorphing`, `PageTitleChangedMorphing`, `PageUrlChangedMorphing`, `HistoryChangedMorphing`, `WebMessageReceivedMorphing`, `PrintJobStateChangedMorphing`, `MediaCaptureStateChangedMorphing`, `PasskeyRequestedMorphing`, `NotificationPermissionRequestedMorphing`, `NotificationClickedMorphing`, `JavaScriptDialogRequestedMorphing`, `ConsoleMessageLoggedMorphing`, `HttpErrorReceivedMorphing`, `NetworkErrorReceivedMorphing`, `ProcessTerminatedMorphing`, `ProcessUnresponsiveMorphing`, `PermissionRequestedMorphing`, `WindowRequestedMorphing`, `NavigationRequestedMorphing`, `FileChooserRequestedMorphing`, `FullscreenChangedMorphing`, `DownloadRequestedMorphing`, `DownloadProgressChangedMorphing`, `ContextMenuRequestedMorphing`, `ContextMenuEntrySelectedMorphing`, `HttpAuthRequestedMorphing`, `ClientCertRequestedMorphing`, `ServerTrustRequestedMorphing`, `SslErrorOccurredMorphing`, `SafeBrowsingHitOccurredMorphing`
- **Scenario to Implement**: Instantiate all 38 `WebViewEvent` variants, round-trip every single one through `WebViewEventWireCodecs`, exercise `WebViewEventWhenE` and `*Morphing` companions, and stream representative variants through `WebViewEventStream`.
- **Assertions Required**:
  - All 38 event variants survive `toWire()` → `fromWire()` with zero discriminator loss.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check whether any nested union field inside an event (e.g., `LoadFailed`, `PrintJobStateChanged`, `MediaCaptureStateChanged`) drops subtype data across wire round-trip.

### REQ-11: Domain — Core WebView Intents & Use Cases (8 pairs)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `CreateWebViewIntent`, `CreateWebViewIntentWireCodecs`, `DisposeWebViewIntent`, `DisposeWebViewIntentWireCodecs`, `GoBackIntent`, `GoBackIntentWireCodecs`, `GoForwardIntent`, `GoForwardIntentWireCodecs`, `LoadRequestIntent`, `LoadRequestIntentWireCodecs`, `ReadNavigationStateIntent`, `ReadNavigationStateIntentWireCodecs`, `ReloadIntent`, `ReloadIntentWireCodecs`, `StopLoadingIntent`, `StopLoadingIntentWireCodecs`, `CreateWebViewUseCase`, `DisposeWebViewUseCase`, `GoBackUseCase`, `GoForwardUseCase`, `LoadRequestUseCase`, `ReadNavigationStateUseCase`, `ReloadUseCase`, `StopLoadingUseCase`
- **Scenario to Implement**: Round-trip all 8 intents via `*WireCodecs` and execute all 8 generated use cases against the fake `WebViewPlatformPort`.
- **Assertions Required**:
  - All 8 intents survive wire round-trip and all 8 use cases return typed `Result.ok` (plus `Result.err` on simulated port failure).
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe `LoadRequestIntent` with custom headers and `WebViewHttpMethod.Post`.

### REQ-12: Domain — History, Settings & Page Info Intents & Use Cases (5 pairs)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `GoToHistoryEntryIntent`, `GoToHistoryEntryIntentWireCodecs`, `ReadEffectiveSettingsIntent`, `ReadEffectiveSettingsIntentWireCodecs`, `ReadPageInfoIntent`, `ReadPageInfoIntentWireCodecs`, `ReadWebHistoryIntent`, `ReadWebHistoryIntentWireCodecs`, `ReloadFromOriginIntent`, `ReloadFromOriginIntentWireCodecs`, `GoToHistoryEntryUseCase`, `ReadEffectiveSettingsUseCase`, `ReadPageInfoUseCase`, `ReadWebHistoryUseCase`, `ReloadFromOriginUseCase`
- **Scenario to Implement**: Round-trip all 5 intents via `*WireCodecs` and execute all 5 generated use cases against the fake `WebViewPlatformPort`.
- **Assertions Required**:
  - All 5 intents round-trip and all 5 use cases return typed `WebHistory`, `EffectiveSettings`, `PageInfo`, and reload outcomes.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe out-of-range history entry index error mapping.

### REQ-13: Domain — Headless, Cookies, Storage, Capture, Browser & JS Eval (13 pairs)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `CaptureLog`, `StorageSnapshot`, `CreateHeadlessWebViewIntent`, `CreateHeadlessWebViewIntentWireCodecs`, `ReadCookiesIntent`, `ReadCookiesIntentWireCodecs`, `SetCookieIntent`, `SetCookieIntentWireCodecs`, `DeleteCookieIntent`, `DeleteCookieIntentWireCodecs`, `WriteStorageIntent`, `WriteStorageIntentWireCodecs`, `ReadStorageIntent`, `ReadStorageIntentWireCodecs`, `ClearStorageIntent`, `ClearStorageIntentWireCodecs`, `StartCaptureIntent`, `StartCaptureIntentWireCodecs`, `StopCaptureIntent`, `StopCaptureIntentWireCodecs`, `ReadCapturedExchangesIntent`, `ReadCapturedExchangesIntentWireCodecs`, `OpenBrowserIntent`, `OpenBrowserIntentWireCodecs`, `CloseBrowserIntent`, `CloseBrowserIntentWireCodecs`, `EvaluateJavaScriptIntent`, `EvaluateJavaScriptIntentWireCodecs`, `CreateHeadlessWebViewUseCase`, `ReadCookiesUseCase`, `SetCookieUseCase`, `DeleteCookieUseCase`, `WriteStorageUseCase`, `ReadStorageUseCase`, `ClearStorageUseCase`, `StartCaptureUseCase`, `StopCaptureUseCase`, `ReadCapturedExchangesUseCase`, `OpenBrowserUseCase`, `CloseBrowserUseCase`, `EvaluateJavaScriptUseCase`
- **Scenario to Implement**: Round-trip `CaptureLog`, `StorageSnapshot`, and all 13 intents via `*WireCodecs`, then execute all 13 use cases over the fake `WebViewPlatformPort`.
- **Assertions Required**:
  - All 13 intents survive wire round-trip; all 13 use cases complete cleanly and return typed results/failures.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe `EvaluateJavaScriptUseCase` returning `JavaScriptException` and `JavaScriptResultTooLarge`.

### REQ-14: Domain — Media, PDF, Print, Find, Screenshot & WebArchive (11 pairs)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `FindSession`, `MediaCaptureState`, `MediaCaptureStarted`, `MediaCaptureStopped`, `MediaCaptureFailed`, `MediaCaptureStateWireCodecs`, `MediaCaptureStateWhenE`, `MediaCaptureStartedMorphing`, `MediaCaptureStoppedMorphing`, `MediaCaptureFailedMorphing`, `PdfDocument`, `PdfMargins`, `PdfOptions`, `PdfPageSize`, `PrintJobKey`, `PrintJob`, `PrintJobKeyField`, `migratePrintJobWire`, `PrintJobState`, `PrintJobQueued`, `PrintJobPrinting`, `PrintJobCompleted`, `PrintJobFailed`, `PrintJobStateWireCodecs`, `PrintJobStateWhenE`, `PrintJobQueuedMorphing`, `PrintJobPrintingMorphing`, `PrintJobCompletedMorphing`, `PrintJobFailedMorphing`, `PrintSettings`, `Screenshot`, `WebArchive`, `CaptureScreenshotIntent`, `CaptureScreenshotIntentWireCodecs`, `ClearFindIntent`, `ClearFindIntentWireCodecs`, `CreatePdfIntent`, `CreatePdfIntentWireCodecs`, `FindInPageIntent`, `FindInPageIntentWireCodecs`, `FindNextIntent`, `FindNextIntentWireCodecs`, `FindPreviousIntent`, `FindPreviousIntentWireCodecs`, `OpenWebArchiveIntent`, `OpenWebArchiveIntentWireCodecs`, `PrintPageIntent`, `PrintPageIntentWireCodecs`, `SaveWebArchiveIntent`, `SaveWebArchiveIntentWireCodecs`, `StopMediaCaptureIntent`, `StopMediaCaptureIntentWireCodecs`, `CaptureScreenshotUseCase`, `ClearFindUseCase`, `CreatePdfUseCase`, `FindInPageUseCase`, `FindNextUseCase`, `FindPreviousUseCase`, `OpenWebArchiveUseCase`, `PrintPageUseCase`, `SaveWebArchiveUseCase`, `StopMediaCaptureUseCase`
- **Scenario to Implement**: Round-trip all entities/unions (`MediaCaptureState`, `PrintJobState`, `PrintJob` + Key/KeyField + `migratePrintJobWire`, PDF/Find/Screenshot/WebArchive value types) and all 11 intents via `*WireCodecs`, then execute all 11 use cases offline.
- **Assertions Required**:
  - `migratePrintJobWire` upgrades legacy map cleanly; all union leaves and intents round-trip; all 11 use cases succeed offline.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe empty `Screenshot` / `PdfDocument` byte handling.

### REQ-15: Domain — Credentials, Localhost, Proxy, Service Workers, Tracing & WebAuth (16 pairs)

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `AuthCredentialsKey`, `AuthCredentials`, `AuthCredentialsKeyField`, `migrateAuthCredentialsWire`, `LocalhostServer`, `PrintJobInfo`, `PrintJobList`, `ProxySettings`, `ServiceWorkerInfo`, `ServiceWorkerList`, `TraceEvent`, `TracingSettings`, `WebAuthSessionResult`, `CancelPrintJobIntent`, `CancelPrintJobIntentWireCodecs`, `ClearProxyIntent`, `ClearProxyIntentWireCodecs`, `ConfigureTracingIntent`, `ConfigureTracingIntentWireCodecs`, `DeleteCredentialsIntent`, `DeleteCredentialsIntentWireCodecs`, `ListPrintJobsIntent`, `ListPrintJobsIntentWireCodecs`, `ListServiceWorkersIntent`, `ListServiceWorkersIntentWireCodecs`, `ReadCredentialsIntent`, `ReadCredentialsIntentWireCodecs`, `ReadProxyIntent`, `ReadProxyIntentWireCodecs`, `SetProxyIntent`, `SetProxyIntentWireCodecs`, `StartLocalhostServerIntent`, `StartLocalhostServerIntentWireCodecs`, `StartTracingIntent`, `StartTracingIntentWireCodecs`, `StartWebAuthSessionIntent`, `StartWebAuthSessionIntentWireCodecs`, `StopLocalhostServerIntent`, `StopLocalhostServerIntentWireCodecs`, `StopTracingIntent`, `StopTracingIntentWireCodecs`, `StoreCredentialsIntent`, `StoreCredentialsIntentWireCodecs`, `UnregisterServiceWorkerIntent`, `UnregisterServiceWorkerIntentWireCodecs`, `CancelPrintJobUseCase`, `ClearProxyUseCase`, `ConfigureTracingUseCase`, `DeleteCredentialsUseCase`, `ListPrintJobsUseCase`, `ListServiceWorkersUseCase`, `ReadCredentialsUseCase`, `ReadProxyUseCase`, `SetProxyUseCase`, `StartLocalhostServerUseCase`, `StartTracingUseCase`, `StartWebAuthSessionUseCase`, `StopLocalhostServerUseCase`, `StopTracingUseCase`, `StoreCredentialsUseCase`, `UnregisterServiceWorkerUseCase`
- **Scenario to Implement**: Exercise `AuthCredentials` (+ Key/KeyField + `migrateAuthCredentialsWire`), all 9 value types (`LocalhostServer`..`WebAuthSessionResult`), all 16 intents via `*WireCodecs`, and all 16 use cases against the fake `WebViewPlatformPort`.
- **Assertions Required**:
  - `migrateAuthCredentialsWire` upgrades legacy map cleanly; all 16 intents round-trip and all 16 use cases execute cleanly offline.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe `AuthCredentials` redaction in `toString()` / diagnostics.

### REQ-16: Presentation — Controller, Core Surface & Embedded Widgets

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/lib/main.dart`, `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebViewController`, `wkWebViewPlatformViewType`, `platformWebViewSurface`, `WebViewSurfaceBuilder`, `WebView`, `EmbeddedSurfaceBuilder`, `EmbeddedWebView`, `KeepAliveViewRegistry`
- **Scenario to Implement**: Pump `WebView` and `EmbeddedWebView` with injected `WebViewSurfaceBuilder` / `EmbeddedSurfaceBuilder` fakes over `WebViewController` + fake port; verify `wkWebViewPlatformViewType`, `platformWebViewSurface`, and `KeepAliveViewRegistry` registration/eviction/disposal.
- **Assertions Required**:
  - Widgets render cleanly offline, react to navigation events on `WebViewController`, and dispose with zero leaked effects.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `KeepAliveViewRegistry` disposes detached views without leaking controller listeners.

### REQ-17: Presentation — Context Menu & File Drop

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebViewContextMenuHandler`, `ControllerContextMenuHandler`, `contextMenuEntriesOf`, `WebViewContextMenuStandard`, `WebViewContextMenuAction`, `WebViewContextMenuRegion`, `webViewContextMenuLabel`, `FileDropController`, `WebViewFileDropRegion`
- **Scenario to Implement**: Enumerate `WebViewContextMenuStandard` labels via `webViewContextMenuLabel`, build entries with `contextMenuEntriesOf`, wire `ControllerContextMenuHandler` (`WebViewContextMenuHandler`) and `WebViewContextMenuAction`, pump `WebViewContextMenuRegion`, and pump `WebViewFileDropRegion` driven by `FileDropController`.
- **Assertions Required**:
  - Every standard action yields a non-empty label.
  - Context menu actions and synthetic file drop callbacks invoke cleanly under `WidgetTester`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `WebViewFileDropRegion` handles empty file list drops safely.

### REQ-18: Presentation — Input Relay, Pull-to-Refresh & Scroll Policy

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `WebViewInputRelay`, `WebViewKeyStroke`, `WebViewInputField`, `resolveWebViewKeyStroke`, `PullToRefreshPhase`, `PullToRefreshController`, `WebViewPullToRefresh`, `WebViewScrollPolicy`, `WebViewScrollPolicyBehavior`
- **Scenario to Implement**: Resolve synthetic key events via `resolveWebViewKeyStroke` (`WebViewKeyStroke`), pump `WebViewInputField` + `WebViewInputRelay`, drive `PullToRefreshController` across every `PullToRefreshPhase` inside `WebViewPullToRefresh`, and pump `WebViewScrollPolicy` for every `WebViewScrollPolicyBehavior`.
- **Assertions Required**:
  - Keystroke resolution maps platform modifier keys deterministically.
  - Pull-to-refresh phases transition cleanly and scroll policy applies expected physics.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `PullToRefreshController` cancels cleanly when disposed mid-refresh.

### REQ-19: Presentation — `InAppBrowser` & `HeadlessWebView`

- **Package & Barrel(s)**: `zuraffa_webview` — `package:zuraffa_webview/zuraffa_webview.dart`
- **Target Example File(s)**: `example/test/example_verification_test.dart`
- **Public Surface Covered**: `BrowserPresentationStyle`, `BrowserAction`, `BrowserMenuItem`, `BrowserEvent`, `BrowserOpened`, `BrowserClosed`, `BrowserPageChanged`, `InAppBrowser`, `HeadlessWebViewSettings`, `HeadlessWebView`
- **Scenario to Implement**: Open `InAppBrowser` with every `BrowserPresentationStyle`, `BrowserAction`, and `BrowserMenuItem` over the fake port; observe `BrowserOpened`, `BrowserPageChanged`, and `BrowserClosed` (`BrowserEvent`); then create, evaluate JS on, and dispose `HeadlessWebView` with `HeadlessWebViewSettings`.
- **Assertions Required**:
  - `InAppBrowser` emits all 3 `BrowserEvent` subtypes cleanly.
  - `HeadlessWebView` completes full lifecycle offline without native UI.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Probe double `dispose()` on both `InAppBrowser` and `HeadlessWebView`.

### REQ-20: Example README, `pubspec.yaml` Alignment & Hygiene

- **Package & Barrel(s)**: `zuraffa_webview` — `example/` package metadata & docs
- **Target Example File(s)**: `example/README.md`, `example/pubspec.yaml`
- **Public Surface Covered**: Full offline verification documentation for all 560 primary symbols + existing 6-file `example/` app & integration test references
- **Scenario to Implement**: Replace default Flutter boilerplate in `example/README.md` with the feature × surface × assertion table, offline verification command (`flutter test --concurrency=2 test/example_verification_test.dart`), and real-engine acceptance commands (`integration_test/*.dart`). Audit `example/pubspec.yaml` `zuraffa_core` constraint skew (`^8.0.0-dev.51` vs root `^8.0.0-dev.66`) and file an issue if mismatch blocks resolution or analysis.
- **Assertions Required**:
  - `example/README.md` contains zero default Flutter template text.
  - `flutter analyze --fatal-infos` and `dart format --output=none --set-exit-if-changed .` pass in `example/`.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Check whether `example/pubspec.lock` pins stale `zuraffa_core` or `material_ui` versions relative to root `pubspec.yaml`.

## 5. Public API Coverage Accounting

| Package | Barrel | Total Symbols | Primary Symbols | Zorphy Companions (Parents) | Covered by REQs | Unaccounted |
| ------- | ------ | ------------- | --------------- | --------------------------- | --------------- | ----------- |
| `zuraffa_webview` | `zuraffa_webview.dart` | 1373 | 560 | 813 (232) | `REQ-01..REQ-20` | `0` |

Group-level accounting for `zuraffa_webview.dart` (560 primary symbols):
- `di` (1): `REQ-01`
- `data` (37): `REQ-02` (17), `REQ-03` (8), `REQ-04` (12)
- `domain` (486): `REQ-05` (59), `REQ-06` (34), `REQ-07` (64), `REQ-08` (20), `REQ-09` (27), `REQ-10` (79), `REQ-11` (24), `REQ-12` (15), `REQ-13` (41), `REQ-14` (62), `REQ-15` (61)
- `presentation` (36): `REQ-16` (8), `REQ-17` (9), `REQ-18` (9), `REQ-19` (10)

*(Total primary: 1 + 37 + 486 + 36 = 560; `REQ-20` covers `example/` README & `pubspec.yaml` hygiene.)*

## 6. Gap & Workaround Log

Appended in real time by `package-example-build` whenever a real package or ecosystem misfire is discovered and filed via `/oracle-create-issue`.

| Req ID | Owning Repo | Misfire Summary | Issue (`/oracle-create-issue`) | Workaround / Status |
| ------ | ----------- | --------------- | ------------------------------ | ------------------- |
| REQ-01, 03, 04, 07, 11–19 (fake port/host harness) | `arrrrny/zuraffa_webview` | Public `WebViewPlatformPort` / `BridgeRuntime` signatures name non-exported types (`SweptStoresResult`, `ApplySettingsIntent`, `SweepOrphanedStoresIntent`, `WebViewContentHost`); the offline fakes must import `package:zuraffa_webview/src/...` directly | [#287](https://github.com/arrrrny/zuraffa_webview/issues/287) | WORKAROUND(#287) — see `.workarounds/zuraffa-webview-287/workaround.md`; revert when the #287 barrel-completion/opt-out decision lands |
