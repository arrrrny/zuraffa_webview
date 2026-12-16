# Gap Analysis: `zikzak_inappwebview` vs `zuraffa_webview`

**Created**: 2026-12-14  
**Updated**: 2026-12-15 (post-PR #39 `master` audit & v8 transition review)  
**Reference**: `arrrrny/zikzak_inappwebview` monorepo (`6.7.1`).  
**Subject**: `zuraffa_webview` `8.0.0-dev.38` on `master` (specs `001`–`014` merged).  
**Related**: [`zikzak-parity-roadmap.md`](./zikzak-parity-roadmap.md) | [`v8-transition-implementation-plan.md`](./v8-transition-implementation-plan.md)

---

## 1. Method

Every figure below was measured from source on `origin/master` (2026-12-15) and `~/Developer/zik_zak`:

- Reference surfaces come from `zikzak_inappwebview` `6.7.1`.
- Subject surfaces come from `arrrrny/zuraffa_webview` `master` (`doc/platform-parity.md`, `lib/src/domain/ports/webview_platform_port.dart`, `lib/src/domain/usecases/`, `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`).
- Consumer demand comes from `~/Developer/zik_zak/lib/` (30 `zikzak_inappwebview` touchpoints) and `~/Developer/scraper_configs/configs/` (1,773 endpoint configs).
- "Parity" is judged at the **capability** level, not the API level.

---

## 2. Executive Summary

Specs `002` through `014` (PRs #13, #26–#39) landed on `zuraffa_webview` `master`, expanding the plugin from 35 port operations / 843 Swift lines to **88 `WebViewPlatformPort` operations**, **52 generated use cases**, and **4,016 macOS Swift lines**. On **macOS**, `zuraffa_webview` has reached near-complete capability parity (87/88 port operations; only `setContextMenuEntries` is unsupported).

**Verdict (2026-12-15)**: macOS parity is effectively closed, **but three critical gaps remain before `zikzak_inappwebview` can be retired from `dart_web_scraper` and `zik_zak`**:

1. **iOS & Android native parity gap**: Per `doc/platform-parity.md` on `master`, iOS and Android still refuse ~37–42 of the 88 port operations with `webview.unsupported` (most critically Android `startCapture`/`registerBridgeHandler` for Phase 1 scraping, and iOS/Android `readPageInfo`/history/dialogs/windows/auth/downloads/screenshots/content-blockers for Phase 2 interactive screens).
2. **`zuraffa_core` / `zuraffa_codegen` / `zorphy` v3.9.1 under-adoption**: Every one of the 52 use cases is generated as `ZfaDurableUseCase` with a synthetic `requestNonce` workaround (`zuraffa_codegen#574`, now closed); `WebViewModule` has an empty `configure()`, omits ~15 use cases, and hand-rolls `HeadlessInstanceRegistry` instead of `ZfaPool`, `ZfaStore`, `ZfaPipeline`, `ZfaReactionBus`, `@ZorphyRedacted()`, `ZorphyPatch`, and `ZfaController`/`ZfaSignal`.
3. **`dart_web_scraper` `BrowserTransport` integration gap**: No v8 `dart_web_scraper_flutter` package exists yet over `zuraffa_webview`, and `dws_contract.BrowserRequest`/`BrowserPage` + `FetchExecutor._openBrowser` drop headers, user-agent, cookies, POST body, and captured network response bodies.

---

## 3. Measured Surface Metrics (`master` 2026-12-15)

| Measure | `zikzak_inappwebview` (`6.7.1`) | `zuraffa_webview` (`master` 2026-12-15) | Remaining Gap |
| --- | --- | --- | --- |
| Platform hosts | Android, iOS, macOS, Web, Windows, Linux, OHOS | Android, iOS, macOS, Web, Windows (WebView2), Linux (channel adapter) | iOS/Android native parity behind macOS; OHOS out of scope |
| Port / controller operations | ~109–112 | 88 `WebViewPlatformPort` operations; 52 generated use cases | ~15 use cases missing from `WebViewModule` registration; mobile host handlers |
| macOS Swift host | 10,274 lines (80 files) | 4,016 lines (`ZuraffaWebviewPlugin.swift`) | macOS near-complete (87/88 port ops) |
| iOS & Android hosts | Full mobile parity | Headless/nav/settings/cookies/storage/scripts live; UI delegates, auth, history, page-info, capture/bridge (Android) missing | **Blocks `zik_zak` Phase 1 (Android capture/bridge) & Phase 2 (interactive screens)** |
| `zik_zak` `BrowserTransport` bridge | `dart_web_scraper_flutter` 5.11.4 + `HeadlessWebViewSlots` | None (`flutter/` still v5.11.4 on `zikzak_inappwebview`) | **Blocks `dart_web_scraper` detachment from `zikzak_inappwebview`** |
| Zuraffa v8 / Zorphy v3 adoption | v7 / hand-written | `zuraffa_core ^8.0.0-dev.37` / `zorphy ^3.8.2`; durable-only `requestNonce` | **Specs 015–019** (lockstep `dev.40`/`3.9.1`, `ZfaUseCase`/`ZfaStreamUseCase`, `ZfaPool`, `ZfaStore`, `ZfaController`, `@ZorphyRedacted`, `ZorphyPatch`) |

---

## 4. Detailed Remaining Gaps (Prioritized for `dart_web_scraper` & `zik_zak`)

### 4.1 Mobile Scraping Parity — Phase 1 Blocker (`zik_zak#1069`)

In `~/Developer/scraper_configs/configs/` (1,773 endpoints):
- `434` (`24.5%`) use `PUPPETEER_CLIENT` (falls back to on-device WebView on mobile, `zik_zak#759`).
- `35` (`2.0%`) use `WEB_VIEW_CLIENT`.
- `533` (`30.1%`) use `AUTO` (escalates to WebView on `403`/JS-challenge).

**What works today across macOS, iOS, and Android**: `createHeadlessView`, `loadRequest`, `evaluateJavaScript`, `applySettings`, `addUserScript`, `injectStyle`, `injectJavaScript`, `setCookie`/`readCookies`/`deleteCookie`/`clearCookies`, `readStorage`/`writeStorage`/`clearStorage`.

**What is missing for Phase 1**:
1. **Android network capture & JS bridge**: `ZuraffaWebviewPlugin.kt` / `AndroidWebViewAdapter` currently refuses `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, and `unregisterBridgeHandler`.
2. **`dws_contract.BrowserTransport` richness**: `BrowserRequest` / `BrowserPage` / `BrowserNetworkEntry` and `FetchExecutor._openBrowser` must carry headers, user-agent, cookies/`sessionScope`, HTTP method/body, wait selectors, and network response bodies.
3. **Thin v8 `dart_web_scraper_flutter`**: A new `ZuraffaWebViewBrowserTransport implements BrowserTransport` backed by `zuraffa_webview` + `ZfaPool` + `SessionService`, replacing `SharedWebViewPool` (`zikzak_inappwebview`) and `HeadlessWebViewSlots` (`zik_zak`).

### 4.2 Mobile Interactive Parity — Phase 2 Blocker (`zik_zak#1072` -> `#1071`)

`zik_zak` currently has 30 `zikzak_inappwebview` touchpoints across ~15 visible interactive screens (`in_app_web_view_page`, `account_connect_web_view`, `custom_recipe_recorder_screen`, `custom_retailer_setup_screen`, `price_check_verification_view`, `order_agent_run_page`, `WebViewSessionDataSource`).

**Missing on iOS & Android (`doc/platform-parity.md` on `master`)**:
- Navigation & page info: `readPageInfo`, `readWebHistory`, `goToHistoryEntry`, `reloadFromOrigin`.
- Interactive delegates: `respondToJavaScriptDialog`, `respondToWindow` (OAuth popups), `respondToAuthChallenge`, `respondToDownload`, `respondToPermission`, `respondToFileChooser`.
- UX & filtering: `setPullToRefresh`, `captureScreenshot`, `addContentBlockerRules` / `removeContentBlockerRules`, origin storage enumeration (`listStorageOrigins`/`readOriginStorage`/`deleteOriginStorage`/`deleteAllStorage`).
- Session harvest/restore: `WebViewSessionDataSource` adapter over `zuraffa_webview` + `zuraffa_core.SessionService` (replacing v7 `zuraffa_session` + `zikzak_inappwebview`).

### 4.3 Zuraffa v8 / Zorphy v3.9.1 Maximization Gap (Specs `015`–`019`)

1. **All 52 use cases use `ZfaDurableUseCase` + `requestNonce`**: Every command/read (`goBack`, `readCookies`, `evaluateJavaScript`) persists durable task records and adds a synthetic `requestNonce` field. Now that `zuraffa_codegen#574` is closed, ephemeral commands/reads belong on `ZfaUseCase<I, O>`, streams on `ZfaStreamUseCase<I, O>`, and pure checks on `ZfaSyncUseCase<I, O>`.
2. **`WebViewModule` under-wired**: Implements rather than extends `ZfaModule`; `configure(ZfaBootstrapBuilder)` is empty; registers only `WebViewHandle.descriptor`; omits ~15 spec 002–012 use cases; does not hook `WebViewFailureMapper` into `ZfaChainedFailureClassifier` or `ZfaReactionBus`.
3. **Zorphy v3.9.1 features unused**: Secrets (`Cookie.value`, `AuthCredentials.password`/`username`) lack `@ZorphyRedacted()`; `WebViewController` parses `_settingsReportJson` with `jsonDecode` instead of typed `SettingsReport` + `ZorphyPatch<WebViewSettings>`; persisted entities lack composite `principalKey` and `schemaVersion`/`migrateWire`.
4. **Hand-rolled runtime/testing primitives**: `HeadlessInstanceRegistry` duplicates `ZfaPool`; `ProfileStoreRegistry`/`PrintJobManager` duplicate `ZfaStore` + `zfaStoreIndex`; `WebViewController` is not a `ZfaController` with `ZfaSignal`/`ZfaComputed`/`AsyncSlice` + `ZfaSignalLeakDetector`; tests do not yet use `ZfaVirtualClock`, `ZfaBoundaryFuzzRunner`, `MockScenarioPolicy`, `FaultInjectingStoreAdapter`, or `zuraffa_mutation_gate`.

---

## 5. Recommended Sequence (`015`–`020`)

Full details live in [`v8-transition-implementation-plan.md`](./v8-transition-implementation-plan.md) and [`zikzak-parity-roadmap.md`](./zikzak-parity-roadmap.md):

1. **Spec 015 (`v8-toolchain-lockstep-alignment`)** + **Spec 020A (Android capture/bridge + v8 `dart_web_scraper_flutter`)** -> unblocks `zik_zak#1069` Phase 1 cutover (removes `zikzak_inappwebview` from `dart_web_scraper`).
2. **Specs 016 -> 017 -> 018 -> 019** -> maximizes `zuraffa_core`, `zuraffa_codegen`, and `zorphy` v3.9.1 across `zuraffa_webview`.
3. **Spec 020B** -> iOS & Android interactive parity + `SessionService` bridge -> unblocks `zik_zak#1072` & `#1071` Phase 2 cutover (deletes `zikzak_inappwebview` completely).
