# Zuraffa v8 Transition & Implementation Plan

**Created**: 2026-12-15  
**Scope**: `dart_web_scraper` (3-package design & `zik_zak` use cases), `zikzak_inappwebview` vs `zuraffa_webview` cutover, and maximizing `zuraffa_core` / `zuraffa_codegen` / `zorphy` adoption in `zuraffa_webview`.  
**Related**: [`zikzak-parity-roadmap.md`](./zikzak-parity-roadmap.md) | [`zikzak-parity-gap-analysis.md`](./zikzak-parity-gap-analysis.md) | [`architecture.md`](./architecture.md)

> **Snapshot alignment note**: Local checkouts of `zuraffa_webview` (currently on branch `003-macos-settings-parity`) and `dart_web_scraper` trail `origin/master`. All baseline counts and package versions below were verified against GitHub `master` on 2026-12-15 (`zuraffa_webview` post-PR #39, `dart_web_scraper` `8.0.0-dev.1` post-PR #503).

---

## 1. Executive Summary & Architectural Decisions

The transition from Zuraffa v7 to v8 is a structural split across three clean layers:
- **`zuraffa_core` (`^8.0.0-dev.40`)**: lean hand-written kernel owning execution seams (`ZfaContext`, `ZfaUseCase` / `ZfaSyncUseCase` / `ZfaStreamUseCase` / `ZfaDurableUseCase`, `ZfaPool`, `ZfaPipeline` middlewares, `ZfaReactionBus`, `ZfaController` / `ZfaSignal`, `ZfaStore` + `zfaStoreIndex`, `ZfaModule`, `AppFailure` / `ZfaChainedFailureClassifier`, kernel services `ClockService`, `RandomIdService`, `SessionService`, `KeyValueStore`) and deterministic proof harnesses (`package:zuraffa_core/testing.dart`).
- **`zuraffa_codegen` (`^8.0.0-dev.42`) & `zorphy` (`^3.9.1`)**: 100% `code_builder` emitters and zero-toggle v3 archetypes (`@ZorphyEntity` with composite `principalKey` and `schemaVersion`/`migrateWire`, `@ZorphyState`, `@ZorphyUnion`, `@ZorphyIntent`, `@ZorphyValue`, `@ZorphyRedacted`, `ZorphyPatch`).
- **`zuraffa` (`^8.0.0-dev.38`) & `zuraffa_flutter` (`^8.0.0-dev.38`)**: generated Layer 3 runtime packages (`ZuraffaBootstrap`, `ZfaContainer`, `ZfaSyncCoordinator`, `IsolateZfaLink`).

This plan establishes two core architectural rules and one maximization program:

1. **`dart_web_scraper` stays 100% pure Dart and NEVER depends on `zikzak_inappwebview`.**  
   The 3-package pure-Dart workspace (`dws_contract <- dart_web_scraper <- dws_testing`) is sound and should be preserved. A **4th thin Flutter-only adapter package** (a clean v8 rewrite of `dart_web_scraper_flutter`) must implement `dws_contract.BrowserTransport` over `zuraffa_webview` and `dws_contract.HttpTransport` over `dart_curl_flutter` — completely severing `dart_web_scraper` from `zikzak_inappwebview`, `zuraffa_browser` git pins, and v7 `zuraffa_session`.
2. **`zikzak_inappwebview` -> `zuraffa_webview` cutover runs in two phases.**  
   - **Phase 1 (Immediate, unblocks `zik_zak#1069`):** Headless/background scraping cutover via `ZuraffaWebViewBrowserTransport` once Android capture/bridge ops and `dws_contract.BrowserTransport` enrichment land.
   - **Phase 2 (Blocks `zik_zak#1072`/`#1071`):** iOS and Android interactive parity (`readPageInfo`, history, JS dialogs, OAuth popups/`respondToWindow`, auth challenges, downloads, permissions, pull-to-refresh, screenshots, content blockers, and `SessionService`-backed `WebViewSessionDataSource`) to delete `ZikZakInAppWebViewAdapter` completely.
3. **Maximize `zuraffa_core`, `zuraffa_codegen`, and `zorphy` inside `zuraffa_webview` (Specs `015`–`020`).**  
   `zuraffa_webview` currently under-utilizes v8 capabilities (every command/read is wrapped as a `ZfaDurableUseCase` with a `requestNonce` workaround, `WebViewModule` implements rather than extends `ZfaModule` with an empty `configure`, `HeadlessInstanceRegistry` hand-rolls what `ZfaPool` provides, and secrets lack `@ZorphyRedacted()`). Specs `015`–`020` close this gap.

---

## 2. Final Review of `dart_web_scraper` (`8.0.0-dev.1`, post-PR #503)

### 2.1 Synthesis of Recent Closed Issues (`#431`–`#503`)

| Issue / PR | Outcome on `master` | Architectural Significance |
| --- | --- | --- |
| `#431` (`S1`) | Contract v2: `ScraperConfigDocument`, `SlotBinding`, `SlotSource`, `ParserBinding`, `DocumentLink`, `RequestProfile` | Replaces monolithic `Parser` trees with a typed document graph and compiled request profiles. |
| `#433` (`S2`) | Pure `RequestPlanner` -> immutable `HttpRequestPlan` | Separates pure request planning from secret binding and network I/O; secrets stay references until `FetchExecutor`. |
| `#435` (`S3`) | `DwsFailureClassifier` -> `AppFailure`, 5 ports, `FetchExecutor` | Eliminates split failure enums and raw exception leaks at the fetch boundary. |
| `#445` (`S0`) | Consolidated 8 `dws_*` sub-packages into 3 (`dws_contract <- dart_web_scraper <- dws_testing`) | Eliminated over-fragmented package overhead and cross-package duplication. |
| `#447` (`S4`) | `StreamHydratePricesUseCase` + `IsolateZfaLink<ListingDocument>`, `ZfaPool`, `RetryMiddleware`/`DedupeMiddleware`, `AiExtractorPort` + `ZfaCostLedger`, `ZfaPluginContract` | Moves bulk price hydration off the UI isolate with bounded concurrency, deduplication, and AI budget caps. |
| `#448` (`S6`) | `ScrapePageUseCase` + `ScrapeProductUseCase` (`ZfaDurableUseCase`), `ZfaStore` + `zfaStoreIndex` + `ZfaStoreCacheMiddleware(15m)`, `DwsModule` | Deleted bespoke `ScrapeRunLedger`, `ScrapePhaseService`, `ListingStoreCache`, `StalePriceQuery` in favor of native `zuraffa_core` primitives. |
| `#474`–`#481` | Retired 62 trust-boundary TODOs / 177 `getOrThrow` calls; green `--fatal-infos` | Hardened boundary decoding via `ZorphyBoundaryResult` (`BoundaryOk`/`BoundaryErr`). |
| `#489` (PR `#490`) | Migrated `Clock`, `IdGenerator`, `SessionPort`, `PersistencePort` onto `zuraffa_core` (`ClockService`, `RandomIdService`, `SessionService`, `ZfaStore`) | Eliminated duplicate kernel ports; only `Telemetry` remains pending `arrrrny/zuraffa#2455`. |
| `#492` (PR `#494`) | Deleted listing UI projection (`zik_zak` owns projections) | Keeps `dart_web_scraper` focused on scraping, parsing, and normalized listing documents. |
| `#383` (PR `#493`) | `ZfaWorldDifferentialGate` v7-vs-v8 parity proof + lockstep `zuraffa_core ^8.0.0-dev.40` & `zorphy ^3.9.1` | Proved 100% extraction parity across `legacy_goldens.json` before removing v7 code. |
| `#382` (PR `#495`) | Deleted v7 monolith (`lib/dart_web_scraper/`, 59 files), kept isolated `LegacyConfigImporter` | Completed v7 retirement while preserving `scraper_configs` JSON import compatibility. |
| `#384` (PR `#500`) & `#499` (PR `#503`) | Cut `8.0.0-dev.1` for all 3 packages to `https://pub.zuzu.dev`; dropped `dart_curl` override via `6.0.0-dev.2` | Clean workspace resolution on `zuraffa_core ^8.0.0-dev.40` + `zorphy ^3.9.1`. |

### 2.2 Actual `zik_zak` Use Cases: Multi-Site Price Scraping & Building Listings

Analysis of `~/Developer/scraper_configs/configs/` (1,773 configured endpoints) and `~/Developer/zik_zak/lib/` establishes the exact runtime workload `dart_web_scraper` must serve:

| Transport (`clientType`) | Endpoints in `scraper_configs` | Share | Mobile Execution Reality in `zik_zak` |
| --- | --- | --- | --- |
| `CURL_CLIENT` | 764 | 43.1% | Executed via `HttpTransport` backed by `dart_curl_flutter` (TLS fingerprinting). |
| `AUTO` | 533 | 30.1% | Starts on `HttpTransport`, escalates to `BrowserTransport` on `403` / bot challenge / JS shell. |
| `PUPPETEER_CLIENT` | 434 | 24.5% | No desktop Puppeteer bridge on mobile (`zik_zak#759`); **falls back to on-device `BrowserTransport`**. |
| `WEB_VIEW_CLIENT` | 35 | 2.0% | Direct on-device headless `BrowserTransport`. |
| `HTTP_CLIENT` | 7 | 0.4% | Standard `HttpTransport`. |

**Key implication**: `469` endpoints (`26.5%`) unconditionally require `BrowserTransport` on iOS/Android, and up to `533` `AUTO` endpoints (`30.1%`) escalate to `BrowserTransport` — **over 56% of the retailer corpus depends on an on-device headless WebView transport.**

The concrete `zik_zak` application flows over this engine are:
1. **Building Listings (`ScrapePageUseCase` -> `ScrapeProductUseCase`)**:
   - Triggered by URL shares, barcode/GTIN scans, and marketplace search queries.
   - `ScrapePageUseCase` executes durable `fetch` -> `parse` (`ArtifactStore` memo prevents re-hitting the retailer if parsing/normalization retries).
   - `ScrapeProductUseCase` adds `normalize` (`ListingNormalizer` + `ZorphyWireMode.strict`), upserting `ListingDocument`, `OfferSnapshot`, and `PriceSnapshot` atomically into `ZfaStore` keyed by composite `(sellerId, sku)`.
2. **Multi-Site Price Scraping & 15-Minute Hydration (`StreamHydratePricesUseCase`)**:
   - Fans out across N retailers inside `ZfaPool` with per-retailer `ctx.child(deadline:)` so one slow/blocked site yields `TimeoutFailure` without aborting sibling quotes.
   - Runs pure-Dart `ParseExecutor` + `ListingNormalizer` in a worker isolate via `IsolateZfaLink<ListingDocument>` under `StreamBackpressurePolicy.dropOldest`, streaming `ZorphyPatch<ListingDocument>` price/stock deltas into `ZfaStore`.
   - `ZfaStoreCacheMiddleware(CachePolicy.staleWhileRevalidate(maxAge: Duration(minutes: 15)))` + `zfaStoreIndex` on `(sellerId, sku)` and `observedAtMillis` rebuilds only stale price leaves.
3. **Session Continuity & Bounded Headless Concurrency**:
   - In v7, `zik_zak` wrote a 419-line `HeadlessWebViewSlots` FIFO semaphore (`lib/src/data/providers/scrape/headless_webview_slots.dart`) to stop `zikzak_inappwebview#371` (`headless_cap_exceeded`) from burning endpoint timeouts during fan-out, and used `WarmupService` + `SharedCookieJar` for Google Shopping / Cloudflare sites.
   - In v8, `dart_web_scraper` owns `ZfaPool` concurrency and `SessionSnapshotStore` (`zuraffa_core.SessionService`), while `zuraffa_webview` owns the native headless pool cap.

### 2.3 Verdict on the 3-Package Design (`dws_contract` <- `dart_web_scraper` <- `dws_testing`)

**Verdict: KEEP the 3 pure-Dart packages, and ADD a 4th thin Flutter transport adapter package (`dart_web_scraper_flutter` v8).**

- **`dws_contract` (Keep)**: Pure Dart, zero I/O, zero Flutter. Letting `zik_zak` and transport packages depend on `dws_contract` keeps domain models, intents, `DwsFailureClassifier`, and the 4 port interfaces (`HttpTransport`, `BrowserTransport`, `ArtifactStore`, `Telemetry`) cleanly decoupled from parser/compiler internals.
- **`dart_web_scraper` (Keep, trim runtime bloat)**: Pure-Dart engine (`config/`, `request/`, `parser/`, `listing/`, `engine/`, `DwsModule`). Keeping it pure Dart lets CLI tools, backend workers, `scraper_configs` validation, and pure-Dart Linux CI tests run without the Flutter SDK.
- **`dws_testing` (Keep)**: Pure-Dart fakes and conformance suites on `package:zuraffa_core/testing.dart`. Keeping it separate prevents test fakes and `MockScenarioPolicy` harnesses from shipping in production apps.
- **`dart_web_scraper_flutter` v8 (New thin 4th package — replaces abandoned v5.11.4)**:
  - **Depends on**: `flutter`, `dws_contract`, `zuraffa_core`, `zuraffa_webview`, `dart_curl_flutter` (and `html_to_markdown_ffi_flutter` / `path_provider` if still required by markdown/device artifact paths).
  - **Contains NO scraping logic, NO `zikzak_inappwebview`, NO `zuraffa_browser` git pin, NO v7 `zuraffa_session`.**
  - **Exports**: `DwsFlutterModule extends ZfaModule`, `ZuraffaWebViewBrowserTransport implements BrowserTransport`, `DartCurlHttpTransport implements HttpTransport`, and `FlutterArtifactStore implements ArtifactStore`.

### 2.4 Five Critical Gaps in `dart_web_scraper` `8.0.0-dev.1` That Must Be Closed

Even after PR #503, inspection of `dart_web_scraper` `master` revealed five gaps that block clean `zik_zak#1069` integration:

1. **`dws_contract.BrowserTransport` is under-specified for real retailer scraping (Blocking):**
   - `dws_contract/lib/src/ports/browser_transport.dart`: `BrowserRequest` only carries `uri`, `waitUntil`, `timeout`, and `captureNetwork`.
   - `lib/src/engine/exchange/fetch_executor.dart` (`_openBrowser`) passes **only `plan.uri` and `timeout`** — silently dropping `plan.headers`, `plan.identity.userAgent`, `plan.cookies` / `sessionScope`, `plan.method` / `plan.payload` (needed for POST endpoints), wait selectors, and post-load scripts.
   - `BrowserNetworkEntry` omits captured response body and headers (needed by configs that scrape XHR/fetch responses via `captureNetwork`), and `BrowserPage` omits response headers and harvested cookies (`SessionSnapshot` write-back).
   - **Action**: Extend `BrowserRequest` (headers, userAgent, method, body, sessionScope/cookies, waitForSelector, evaluateScript, captureResponseBodies) and `BrowserPage` / `BrowserNetworkEntry` (headers, cookies, responseBody), and wire `FetchExecutor._openBrowser` + `SessionSnapshotStore` to populate and persist them.
2. **Public barrel `lib/dart_web_scraper.dart` omits the v8 engine and leaks legacy symbols (Blocking):**
   - `lib/dart_web_scraper.dart` exports `DwsModule`, but does **not** export `lib/src/engine/engine.dart` (`ScrapePageUseCase`, `ScrapeProductUseCase`, `StreamHydratePricesUseCase`, `FetchExecutor`, `ScrapeEngine`) or `ConfigCompiler`, `RequestPlanner`, `ParseExecutor`, `ListingNormalizer`. Consumers cannot use the v8 engine without violating the `no src/ imports` rule.
   - Meanwhile, `lib/dart_web_scraper.dart` still exports v7/retired surfaces (`DartWebScraperModule`, `HttpClientRegistry`, `CookieManagerRegistry`, `UserAgentRegistry`, `TaskRunObserver`, `ScraperLifecycle`, `puppeteer`, `http_client`, `src/compat/compat.dart`).
   - **Action**: Export the full v8 pure-Dart public API from `lib/dart_web_scraper.dart` and remove legacy v7 barrel exports.
3. **Runtime dependency bloat in `dart_web_scraper/pubspec.yaml`:**
   - `dependencies:` still pulls CLI/codegen/desktop packages (`puppeteer`, `analyzer`, `code_builder`, `dart_style`, `args`, `cli_util`, `http_client`, `json_annotation`) into mobile Flutter builds.
   - **Action**: Move CLI, Dart codegen emitter, and desktop `puppeteer` transport into an optional package (`dws_cli` / `dws_puppeteer`) so `dart_web_scraper` runtime dependencies stay minimal (`collection`, `html`, `json_path`, `xml`, `zikzak_json`, `crypto`, `logging`, `dws_contract`, `zuraffa_core`, `zuraffa`, `zorphy_annotation`).
4. **Residual UI AST files in `lib/src/engine/screen/`:**
   - 10 UI schema files (`ui_node.dart`, `ui_screen_document.dart`, `ui_patch_frame.dart`, `projection_guard.dart`, etc.) remain in `dart_web_scraper` and are coupled into `DwsModule.classify`, pending `arrrrny/zuraffa_ui#167`.
   - **Action**: Once `zuraffa_ui#167` lands, delete `lib/src/engine/screen/` and remove UI error branches from `DwsModule.classify`.
5. **Stale `flutter/` directory (`dart_web_scraper_flutter` `5.11.4`):**
   - Still depends on `dart_web_scraper: ^5.11.4`, `zikzak_inappwebview: ^6.7.1`, `zuraffa: ^7.6.1`, `zuraffa_session: ^7.6.1`, and `zuraffa_browser` git SHA.
   - **Action**: Replace `flutter/` with the thin v8 `dart_web_scraper_flutter` (`8.0.0-dev.1`) over `zuraffa_webview`, add it to the root workspace (or Flutter CI job), and publish it to `https://pub.zuzu.dev`.

---

## 3. `zikzak_inappwebview` vs `zuraffa_webview`: Updated Two-Phase Cutover Plan

### 3.1 Verified Status of `zuraffa_webview` on `master` (2026-12-15)

Specs `001`–`014` (PRs #1, #4, #13, #26–#39) are merged on `master`:
- **88** `WebViewPlatformPort` operations, **52** generated use cases, **4,016** lines of macOS Swift (`ZuraffaWebviewPlugin.swift`).
- **macOS** has near-complete parity (only `setContextMenuEntries` is unsupported).
- **iOS and Android lag significantly** (verified from `doc/platform-parity.md` on `master`):
  - **iOS missing (`webview.unsupported`)**: `readPageInfo`, `readWebHistory`, `goToHistoryEntry`, `reloadFromOrigin`, `listStorageOrigins` / `readOriginStorage` / `deleteOriginStorage` / `deleteAllStorage`, `createWebMessageChannel` / `postWebMessage` / `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules` / `removeContentBlockerRules`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive` / `openWebArchive`, `findInPage` / `findNext` / `findPrevious` / `clearFind`, `stopMediaCapture`.
  - **Android missing**: all of the above **PLUS** `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`.

### 3.2 Inventory of `zikzak_inappwebview` Usage in `zik_zak` (30 Touchpoints)

Every `zikzak_inappwebview` reference in `~/Developer/zik_zak/lib/` falls into one of two distinct categories:

1. **Category A — Headless / Background Scraping & Session Plumbing (Eliminatable in Phase 1):**
   - `headless_webview_slots.dart` (419-line semaphore for `zikzak_inappwebview#371`) -> replaced by `zuraffa_webview` + `ZfaPool`.
   - `native_web_cookie_source.dart` -> replaced by `zuraffa_webview` cookie operations (`setCookie`/`readCookies`/`deleteCookie`).
   - `dart_web_scraper_flutter` `webview_client.dart` / `SharedWebViewPool` -> replaced by `ZuraffaWebViewBrowserTransport`.
2. **Category B — Visible Interactive WebView Screens & Connected-Account Flows (Eliminatable in Phase 2):**
   - `order_agent/inappwebview_order_browser_port.dart`, `order_agent/order_agent_di.dart`
   - `data/services/webview_session_service.dart` (session harvest/restore via `zuraffa_session`)
   - `presentation/pages/common/in_app_web_view_page.dart`, `webview_navigation_policy.dart`, `webview_banner_dismissal.dart`, `webview_teardown.dart`
   - `presentation/pages/connected_account/account_connect_web_view.dart`, `connect_browser_backend.dart`, `connect_user_agent.dart`, `embedded_zuraffa_engine_port.dart`
   - `presentation/pages/custom_retailer/custom_recipe_recorder_screen.dart`, `custom_recipe_overlay.dart`, `dismiss_config.dart`, `custom_retailer_setup_screen.dart`, `custom_recipe_factory.dart`
   - `presentation/pages/orders/agent_run/order_agent_run_launcher.dart`, `order_agent_run_page.dart`
   - `presentation/pages/price_check_verification/price_check_verification_view.dart`
   - `presentation/pages/test/webview_test_view.dart`

### 3.3 Two-Phase Cutover Strategy

| Phase | Target Gate | What Moves to `zuraffa_webview` | What Remains on `zikzak_inappwebview` | Prerequisites |
| --- | --- | --- | --- | --- |
| **Phase 1: Headless Scraping Cutover** | `zik_zak#1069` | All headless/background scraping (`469` Puppeteer/WebView + `533` AUTO endpoints), cookie injection/warmup for scrapers, `ZuraffaWebViewBrowserTransport` in v8 `dart_web_scraper_flutter`. `dart_web_scraper` ecosystem has **0** `zikzak_inappwebview` deps. | Category B interactive screens isolated behind a single `ZikZakInAppWebViewAdapter implements WebViewPort` + `ZfaSlotNode` in `zik_zak` (zero leakage into domain/application layers). | 1. Enrich `dws_contract.BrowserTransport` + `FetchExecutor._openBrowser`.<br>2. Add Android `startCapture` / `stopCapture` / `readCapturedExchanges` + `registerBridgeHandler` / `unregisterBridgeHandler` in `ZuraffaWebviewPlugin.kt` (Spec 020A).<br>3. Ship v8 `dart_web_scraper_flutter` over `zuraffa_webview`. |
| **Phase 2: Interactive Mobile Cutover** | `zik_zak#1072` & `#1071` | All Category B interactive screens (`in_app_web_view_page`, `account_connect_web_view`, recipe recorder, verification view, order agent) + `WebViewSessionDataSource` on `zuraffa_core.SessionService`. **Delete `zikzak_inappwebview` from `zik_zak/pubspec.yaml`.** | **None — `zikzak_inappwebview` fully retired.** | iOS & Android host parity (Spec 020B): `readPageInfo`, `readWebHistory`/`goToHistoryEntry`, `respondToJavaScriptDialog`, `respondToWindow`, `respondToAuthChallenge`, `respondToDownload`, `respondToPermission`, `setPullToRefresh`, `captureScreenshot`, `addContentBlockerRules`, verified by `visual-verify` on iOS + Android + macOS. |

---

## 4. Deep Audit & Maximization Plan for `zuraffa_webview`

### 4.1 Current Adoption Audit (`master` 2026-12-15)

| Layer / Capability | Current State on `zuraffa_webview` `master` | Target v8 Capability (`zuraffa_core ^8.0.0-dev.40`, `zuraffa_codegen ^8.0.0-dev.42`, `zorphy ^3.9.1`) | Why Maximizing It Matters |
| --- | --- | --- | --- |
| **Toolchain & Workarounds** | Pins `zuraffa_core ^8.0.0-dev.37`, `zorphy ^3.8.2`; retains 6 workarounds from `TOOLCHAIN.md` (all 6 upstream issues now closed). No `.zfa.json` manifest or `zfa proof check`. | Lockstep `zuraffa_core ^8.0.0-dev.40` (track `dev.41`), `zuraffa ^8.0.0-dev.38`, `zorphy ^3.9.1`, `zuraffa_codegen ^8.0.0-dev.42`; `.zfa.json` + `zfa proof check` + `zfa doctor --strict` in CI. | Unlocks ephemeral/stream/sync emitters, primitive `outputType`, immutable value collections, and automated architectural proof gating. |
| **Use-Case Shapes** | All **52** use cases extend `ZfaDurableUseCase` with a synthetic `requestNonce` field (`LoadRequestIntent`, `ReadCookiesIntent`, etc.) as a workaround for closed `zuraffa_codegen#574`. | Ephemeral commands & reads -> **`ZfaUseCase<I, O>`** (zero `requestNonce`, zero WAL disk overhead); event/capture/download streams -> **`ZfaStreamUseCase<I, O>`** with `StreamBackpressurePolicy`; pure diff/policy checks -> **`ZfaSyncUseCase<I, O>`**; only crash-resumable multi-phase jobs (portable session export/restore, downloads/print jobs) stay **`ZfaDurableUseCase`**. | Eliminates unnecessary WAL persistence/replay overhead on every `goBack` or `readCookies` call, removes fake `requestNonce` fields, and gives consumers typed reactive streams with built-in cancellation & backpressure. |
| **Zorphy v3.9.1 Modeling** | `Cookie.value` & `AuthCredentials.password`/`username` print raw secrets in `toString()`; `WebViewController` parses `_settingsReportJson` with `jsonDecode`; `ProfileStoreRegistry`/`PrintJob` use hand-rolled `Map` keys; `U16` collection immutability test skipped for closed `zorphy#1040`. | **`@ZorphyRedacted()`** on all secret fields; **`ZorphyPatch<WebViewSettings>`** + **`ZorphyPatch.diff()`** + **`PatchDraft`** for runtime settings updates; composite **`@ZorphyEntity(principalKey: [#profileId, #domain, #name])`** + **`schemaVersion`/`migrateWire`** for persisted profiles/cookies/jobs; accurate **`@ZorphyIntent(replaySafe: ...)`** + **`@ZorphyMock(preset: ...)`**. | Enforces zero-leak redaction at the generated model layer, removes stringly-typed JSON round-trips, and gives diff-driven settings application for free. |
| **Module, DI & Failure Chain** | `WebViewModule implements ZfaModule` with empty `configure(builder) {}`, registers only `WebViewHandle.descriptor`, omits ~15 spec 002–012 use cases; `WebViewFailureMapper` uses `AppFailure.unexpected` for unsupported/invalidRequest and ignores `NetworkFailureReason` / `vendorCode`. | **`WebViewModule extends ZfaModule`**; registers all entity descriptors; wires `WebViewFailureMapper` into **`builder.registerFailureClassifier`** (`ZfaChainedFailureClassifier`) with `NetworkFailureReason` + `vendorCode`; registers **`ZfaReactionBus`** cleanup cascades (e.g. dispose -> stop capture + release pool slot); registers 100% of use cases; owns and closes **`ZfaPool`** in `stop()`. | Makes `zuraffa_webview` plug-and-play in `ZuraffaBootstrap.run(modules: [WebViewModule(...)])` with full failure normalization and leak-free teardown. |
| **Concurrency, Pipelines & Services** | Hand-rolled `HeadlessInstanceRegistry` (`LinkedHashSet` + `StreamController`), hand-rolled `ProfileStoreRegistry` & `PrintJobManager`, no `ZfaPipeline` middlewares, no `ClockService` / `RandomIdService` / `SessionService`. | Replace `HeadlessInstanceRegistry` with **`ZfaPool`** (FIFO + `ZfaContext` cancellation/timeout); compose **`ZfaPipeline`** (`DedupeMiddleware`, `RetryMiddleware`/`ZfaTaskRetryPolicy`, `TelemetryMiddleware`); store profiles/jobs/credentials in **`ZfaStore` + `zfaStoreIndex`**; inject **`ClockService`**, **`RandomIdService`**, and **`SessionService`**. | Retires custom concurrency/storage plumbing, connects WebView operations to OpenTelemetry/traces via `TelemetryMiddleware`, and gives `SessionService` native cookie/storage persistence. |
| **Presentation & Testing** | `WebViewController` is a plain class holding `ZfaTaskRunner` and raw `StreamController`s; test suite does not use `package:zuraffa_core/testing.dart` harnesses or `zuraffa_mutation_gate`. | **`WebViewController extends ZfaController`** exposing `ZfaSignal<NavigationState>`, `ZfaSignal<PageInfo>`, `ZfaComputed<bool>` (`canGoBack`/`canGoForward`/`isLoading`), `AsyncSlice<T>`, verified by **`ZfaSignalLeakDetector`**; tests adopt **`ZfaVirtualClock`**, **`ZfaBoundaryFuzzRunner`**, **`MockScenarioPolicy`**, **`FaultInjectingStoreAdapter`**, **`RecordingTelemetrySink`**, and **`zuraffa_mutation_gate`**. | Gives Flutter UI reactive fine-grained rebuilds without boilerplate, guarantees zero listener leaks, and puts `zuraffa_webview` on the same 6-plane proof standard as `dart_web_scraper` and `zik_zak`. |

### 4.2 Sequenced Implementation Program (Specs `015`–`020`)

Every spec below follows the repo constitution: `/skill:speckit-specify` -> `/skill:spec-whole` (TDD red-green-refactor, 100% hand-written line coverage, `tool/check_provenance.sh`, `flutter analyze --no-fatal-infos`, native build checks).

#### Spec 015: `v8-toolchain-lockstep-alignment` (Priority: P0)
- **Scope**:
  - Upgrade `zuraffa_webview/pubspec.yaml` to lockstep `zuraffa_core: ^8.0.0-dev.40` (or latest `dev.41` train), `zuraffa: ^8.0.0-dev.38`, `zuraffa_flutter: ^8.0.0-dev.38`, `zorphy_annotation: ^3.9.1`, `zorphy: ^3.9.1`, and `zuraffa_codegen: ^8.0.0-dev.42` (plus `zuraffa_mutation_gate`).
  - Retire all 6 closed workarounds documented in [`TOOLCHAIN.md`](../TOOLCHAIN.md) (`#491/#517`, `#495/#518`, `#502/#519`, `#505`, `#574`, `zorphy#1040`).
  - Enable `U16` (immutable value-object collections) and add `.zfa.json` manifest + `zfa proof check` + `zfa doctor --strict` to `.github/workflows/ci.yml`.
- **Exit Criteria**: Clean `flutter pub get`, `zfa doctor --strict`, `zfa proof check`, `flutter analyze --no-fatal-infos`, and `flutter test --concurrency=2`.

#### Spec 016: `ephemeral-stream-sync-usecases` (Priority: P0)
- **Depends on**: Spec 015.
- **Scope**:
  - Re-classify all 52+ behaviors by true execution semantics and regenerate via `zfa make usecase`:
    - **Ephemeral `ZfaUseCase<I, O>`** (no durability, no `requestNonce`): `LoadRequest`, `Reload`, `ReloadFromOrigin`, `StopLoading`, `GoBack`, `GoForward`, `GoToHistoryEntry`, `ReadNavigationState`, `ReadPageInfo`, `ReadWebHistory`, `EvaluateJavaScript`, `ApplySettings`, `ReadEffectiveSettings`, `SetCookie`, `ReadCookies`, `DeleteCookie`, `ClearCookies`, `ReadStorage`, `WriteStorage`, `ClearStorage`, `CreateWebView`, `CreateHeadlessWebView`, `DisposeWebView`, `OpenBrowser`, `CloseBrowser`, `StartCapture`, `StopCapture`, `ReadCapturedExchanges`, etc.
    - **`ZfaStreamUseCase<I, O>`**: `WatchWebViewEventsUseCase`, `WatchCapturedExchangesUseCase` (`StreamBackpressurePolicy.dropOldest`), `WatchDownloadProgressUseCase`.
    - **`ZfaSyncUseCase<I, O>`**: `ResolveSettingsDiffUseCase`, `EvaluateInterceptionRuleUseCase`, `ValidateNavigationSchemeUseCase`.
    - **`ZfaDurableUseCase<I, O>` (retained only where crash recovery is real)**: `ExportPortableSessionUseCase`, `RestorePortableSessionUseCase`, and multi-step persisted download/print jobs.
  - Remove `ZfaTaskRunner` dependency from `WebViewController` for ephemeral calls; keep `ZfaTaskRunner` optional/scoped to `WebViewModule` for durable jobs only.
- **Exit Criteria**: Zero `requestNonce` workarounds left in `lib/src/domain/intents/`; all use cases regenerated with `GENERATED BY zuraffa_codegen` header.

#### Spec 017: `zorphy-v3-redaction-patch-entities` (Priority: P1)
- **Depends on**: Spec 015.
- **Scope**:
  - Annotate all sensitive fields with **`@ZorphyRedacted()`** (`Cookie.value`, `AuthCredentials.password`/`username`, `PasskeyResult`, sensitive storage/capture header fields) and prove redaction in `toString()` tests (complementing `SecretRedactor`).
  - Refactor `WebViewSettings` + `SettingsReport` into structured Zorphy value objects and adopt **`ZorphyPatch<WebViewSettings>`** + **`ZorphyPatch.diff()`** + **`PatchDraft<WebViewSettings>`** so `applySettings` sends minimal diffs and `WebViewController.settingsReport` uses typed `SettingsReport` directly (deleting the `jsonDecode(_settingsReportJson)` workaround).
  - Model persisted cookies, profiles, credentials, and print/download jobs with composite **`@ZorphyEntity(principalKey: ...)`** and **`schemaVersion` + `migrateWire`**.
  - Set accurate **`@ZorphyIntent(replaySafe: ...)`** values across all intents and add **`@ZorphyMock(preset: ...)`** hints for deterministic test data generation.
- **Exit Criteria**: All entity/value/intent tests pass; `toString()` leak audit green; zero stringly-typed `SettingsReport` JSON parsing in `WebViewController`.

#### Spec 018: `zuraffa-core-module-pool-store-pipeline` (Priority: P1)
- **Depends on**: Specs 016, 017.
- **Scope**:
  - Change `WebViewModule` to **`extends ZfaModule`**:
    - Register every `@ZorphyEntity` descriptor in `registerDescriptors`.
    - Register `WebViewFailureMapper` in `configure(ZfaBootstrapBuilder)` via `builder.registerFailureClassifier(...)`, adopting `NetworkFailureReason` (`.dns`, `.tls`, `.reset`, `.offline`) + `vendorCode` and mapping unsupported/validation errors to `AppFailure.policyDenied` / `boundaryViolation` / `conflict` appropriately.
    - Register **100% of use cases** (closing the ~15 un-registered spec 002–012 use cases).
    - Wire `ZfaReactionBus` lifecycle cleanup cascades (disposing a view automatically stops capture, cancels pending dialogs/auth challenges, and releases pool slots).
  - Replace `HeadlessInstanceRegistry` with **`ZfaPool`** (FIFO bounded slots respecting `ZfaContext` cancellation & deadline).
  - Replace `ProfileStoreRegistry`, `PrintJobManager`, and in-memory credential maps with **`ZfaStore` + `zfaStoreIndex` + `ZfaStoreAdapter`**.
  - Compose **`ZfaPipeline`** (`DedupeMiddleware`, `RetryMiddleware` + `ZfaTaskRetryPolicy`, `TelemetryMiddleware`) around port/use-case execution, thread `ZfaContext.cancellation` through `WebViewCommandQueue`, and inject `ClockService`, `RandomIdService`, and `SessionService`.
- **Exit Criteria**: `WebViewModule` boots inside `ZuraffaBootstrap.run`, passes `ZfaStore` adapter conformance, and leaves zero orphaned `ZfaPool` slots or capture feeds after `stop()`.

#### Spec 019: `reactive-controller-and-six-plane-proofs` (Priority: P1)
- **Depends on**: Specs 016, 018.
- **Scope**:
  - Refactor `WebViewController` to **`extends ZfaController`** exposing reactive `ZfaSignal` / `ZfaComputed` / `AsyncSlice` state (`navigationState`, `pageInfo`, `webHistory`, `canGoBack`, `canGoForward`, `isLoading`, `progress`), while keeping backward-compatible convenience getters/streams for widget bindings.
  - Add **`ZfaSignalLeakDetector`** assertions to widget/controller tests.
  - Adopt `package:zuraffa_core/testing.dart` across the test suite:
    - **`ZfaVirtualClock`** for timeouts, queue superseding, and retry backoffs (zero real-time sleeps).
    - **`ZfaBoundaryFuzzRunner`** for platform channel envelopes, bridge JSON payloads, and settings wire maps.
    - **`MockScenarioPolicy`** (`happyPath`, `empty`, `failure`, `timeout`, `cancelled`) for every controller/use-case surface.
    - **`FaultInjectingStoreAdapter`** for profile/session/job persistence fault recovery.
    - **`RecordingTelemetrySink`** + **`zuraffa_mutation_gate`** (`mutation-scope.xml`) on `lib/src/domain/` and `lib/src/data/datasources/`.
- **Exit Criteria**: 100% hand-written line coverage + 6-plane proof suite green + mutation gate green.

#### Spec 020: `mobile-parity-and-dws-browser-transport` (Priority: P0 for `zik_zak` cutover)
- **Depends on**: Spec 018 (can execute Milestone 20A in parallel with Specs 017/019 to unblock `zik_zak#1069`).
- **Milestone 20A — Phase 1 Blocker (Headless Scraping Cutover)**:
  - Implement `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, and `unregisterBridgeHandler` on Android (`ZuraffaWebviewPlugin.kt` + `AndroidWebViewAdapter`), updating `doc/platform-parity.md`.
  - In `dart_web_scraper` (`dws_contract` + `dart_web_scraper`), enrich `BrowserRequest`/`BrowserPage`/`BrowserNetworkEntry` and `FetchExecutor._openBrowser`.
  - Ship v8 `dart_web_scraper_flutter` implementing `ZuraffaWebViewBrowserTransport implements BrowserTransport` on `zuraffa_webview` + `ZfaPool` + `SessionService` (zero `zikzak_inappwebview`).
- **Milestone 20B — Phase 2 Blocker (Interactive Mobile Cutover)**:
  - Implement mobile-critical operations on iOS (`ZuraffaWebviewPlugin.swift`) and Android (`ZuraffaWebviewPlugin.kt`):
    - `readPageInfo`, `readWebHistory`, `goToHistoryEntry`, `reloadFromOrigin`
    - `respondToJavaScriptDialog` (alert/confirm/prompt), `respondToWindow` (OAuth/popup windows), `respondToAuthChallenge` (HTTP auth / server trust)
    - `respondToDownload`, `respondToPermission`, `respondToFileChooser`
    - `setPullToRefresh`, `captureScreenshot`, `addContentBlockerRules` / `removeContentBlockerRules`
    - Origin storage queries (`listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`)
  - Expose `WebViewSessionDataSource` / `PortableSession` adapter over `zuraffa_webview` + `zuraffa_core.SessionService` so `zik_zak#1072` can certify interactive parity and `zik_zak#1071` can delete `zikzak_inappwebview`.

#### Spec 021 & `[DWS-V8-023]`: Monorepo Release Automation with `sip_cli` (`scripts.yaml`) & `hooksman` (`hooks/`)
- **In `zuraffa_webview` (`arrrrny/zuraffa_webview#44`, depends on `#40`)**:
  - Add root `scripts.yaml` for **`sip_cli`** unifying plugin + `example/` tasks: `sip run format`, `sip run analyze`, `sip run test` (`--concurrency=2`), `sip run coverage`, `sip run provenance`, `sip run proof` (`zfa proof check` + `zfa doctor --strict`), `sip run build:macos|ios|android`, `sip run release:clean-gate` (fleet clean-checkout CI simulation before publish), and `sip run release:publish`.
  - Add **`hooksman`** (`dev_dependencies`) with Dart Git hooks under `hooks/` (`pre_commit.dart`, `pre_push.dart`, `commit_msg.dart`), and gate `sip validate` in CI.
- **In `dart_web_scraper` (`arrrrny/dart_web_scraper#511`, depends on `#510`, `#509`)**:
  - Add root `scripts.yaml` for **`sip_cli`** orchestrating all workspace packages (`dws_contract`, `dart_web_scraper`, `dws_testing`, `dart_web_scraper_flutter`, optional `dws_cli`): `sip pub get`, `sip run format`, `sip run analyze`, `sip run test` (`-j 2` / `--concurrency=2`), `sip run mutation` (`zuraffa_mutation_gate`), `sip run align`, `sip run release:preflight`, `sip run release:clean-gate`, and topological `sip run release:publish` (`dws_contract` -> `dart_web_scraper` -> `dws_testing` -> `dart_web_scraper_flutter`).
  - Add **`hooksman`** (`dev_dependencies`) with Dart Git hooks under `hooks/` (`pre_commit.dart`, `pre_push.dart`, `commit_msg.dart`) and update `PUBLISH.md` + CI workflows to delegate to `sip run ...`.

---

## 5. GitHub Issues & Dependency Graph

| Issue | Repo | Summary | `Depends on:` |
| --- | --- | --- | --- |
| [`zuraffa_webview#40`](https://github.com/arrrrny/zuraffa_webview/issues/40) | `arrrrny/zuraffa_webview` | Spec 015: Lockstep toolchain (`dev.40` / `3.9.1` / `dev.42`), retire 6 closed workarounds, `.zfa.json` + `zfa proof check` | None |
| [`zuraffa_webview#41`](https://github.com/arrrrny/zuraffa_webview/issues/41) | `arrrrny/zuraffa_webview` | Spec 016: Regenerate `ZfaUseCase` / `ZfaStreamUseCase` / `ZfaSyncUseCase` and retire `requestNonce` | `zuraffa_webview#40` |
| [`zuraffa_webview#42`](https://github.com/arrrrny/zuraffa_webview/issues/42) | `arrrrny/zuraffa_webview` | Spec 017: Zorphy v3.9.1 (`@ZorphyRedacted`, `ZorphyPatch`, composite keys, `schemaVersion`, `replaySafe`, `@ZorphyMock`) | `zuraffa_webview#40` |
| [`zuraffa_webview#43`](https://github.com/arrrrny/zuraffa_webview/issues/43) | `arrrrny/zuraffa_webview` | Spec 020A: Android network capture & JS bridge handlers (Phase 1 scraping parity) | `zuraffa_webview#40` |
| [`zuraffa_webview#44`](https://github.com/arrrrny/zuraffa_webview/issues/44) | `arrrrny/zuraffa_webview` | Spec 021: `sip_cli` (`scripts.yaml`) + `hooksman` (`hooks/`) gates & clean-checkout release flow | `zuraffa_webview#40` |
| [`zuraffa_webview#45`](https://github.com/arrrrny/zuraffa_webview/issues/45) | `arrrrny/zuraffa_webview` | Spec 018: `extends ZfaModule`, `ZfaPool`, `ZfaStore`, `ZfaPipeline`, `ZfaReactionBus`, `ZfaChainedFailureClassifier` | `zuraffa_webview#41`, `zuraffa_webview#42` |
| [`zuraffa_webview#46`](https://github.com/arrrrny/zuraffa_webview/issues/46) | `arrrrny/zuraffa_webview` | Spec 019: `ZfaController`/`ZfaSignal` + 6-plane `zuraffa_core/testing.dart` proofs & mutation gate | `zuraffa_webview#41`, `zuraffa_webview#45` |
| [`zuraffa_webview#47`](https://github.com/arrrrny/zuraffa_webview/issues/47) | `arrrrny/zuraffa_webview` | Spec 020B: iOS & Android interactive parity + `SessionService` bridge (Phase 2 cutover) | `zuraffa_webview#45`, `zuraffa_webview#43` |
| [`dart_web_scraper#506`](https://github.com/arrrrny/dart_web_scraper/issues/506) | `arrrrny/dart_web_scraper` | `DWS-V8-018`: Enrich `dws_contract.BrowserTransport` & `FetchExecutor._openBrowser` | None |
| [`dart_web_scraper#507`](https://github.com/arrrrny/dart_web_scraper/issues/507) | `arrrrny/dart_web_scraper` | `DWS-V8-019`: Export full v8 engine from `lib/dart_web_scraper.dart` & remove v7 barrel residue | None |
| [`dart_web_scraper#508`](https://github.com/arrrrny/dart_web_scraper/issues/508) | `arrrrny/dart_web_scraper` | `DWS-V8-021`: Delete remaining 10 UI AST files in `lib/src/engine/screen/` & `DwsModule.classify` | `zuraffa_ui#167` |
| [`dart_web_scraper#509`](https://github.com/arrrrny/dart_web_scraper/issues/509) | `arrrrny/dart_web_scraper` | `DWS-V8-020`: Split CLI/codegen/puppeteer out of `dart_web_scraper` runtime deps | `dart_web_scraper#507` |
| [`dart_web_scraper#510`](https://github.com/arrrrny/dart_web_scraper/issues/510) | `arrrrny/dart_web_scraper` | `DWS-V8-022`: Rewrite `dart_web_scraper_flutter` over `zuraffa_webview` & `dart_curl_flutter` (0 `zikzak_inappwebview`) | `dart_web_scraper#506`, `dart_web_scraper#507`, `zuraffa_webview#43`, `zuraffa_webview#45` |
| [`dart_web_scraper#511`](https://github.com/arrrrny/dart_web_scraper/issues/511) | `arrrrny/dart_web_scraper` | `DWS-V8-023`: `sip_cli` (`scripts.yaml`) + `hooksman` (`hooks/`) workspace CI & topological releases | `dart_web_scraper#510`, `dart_web_scraper#509` |
| [`zik_zak#1069`](https://github.com/arrrrny/zik_zak/issues/1069) | `arrrrny/zik_zak` | `ZZ-V8-004`: Phase 1 cutover — wire `ZuraffaWebViewBrowserTransport` for headless scraping | `+ dart_web_scraper#510`, `zuraffa_webview#43` |
| [`zik_zak#1072`](https://github.com/arrrrny/zik_zak/issues/1072) | `arrrrny/zik_zak` | `ZZ-V8-007`: Phase 2 certification — 6-plane proofs + interactive WebView parity (`#1071` deletes `zikzak_inappwebview`) | `+ zuraffa_webview#47` |

---

## 6. Cross-Repo Dependency Order (Execution Sequence)

```text
1. [zuraffa_webview] #40 (Spec 015 toolchain lockstep) + #43 (Spec 020A Android capture/bridge)
         │
         ├──► 2. [dart_web_scraper] #506 (BrowserTransport) + #507 (barrel) -> #509 (slim deps)
         │       -> #510 (v8 dart_web_scraper_flutter over zuraffa_webview) -> #511 (sip_cli + hooksman)
         │            │
         │            └──► 3. [zik_zak#1069] Bind ZuraffaWebViewBrowserTransport for all
         │                    headless/background scraping (Phase 1 complete; 0 zikzak_inappwebview in DWS)
         │
         └──► 4. [zuraffa_webview] #41 (016) + #42 (017) -> #45 (018) -> #46 (019) & #47 (020B iOS/Android parity)
                      │
                      └──► 5. [zik_zak#1072 -> #1071] Certify visual-verify on iOS/Android/macOS
                              & delete ZikZakInAppWebViewAdapter + zikzak_inappwebview (Phase 2 complete)
```
