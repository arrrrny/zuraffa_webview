# Tasks: WebView Platform Core

**Input**: Design documents from `/specs/001-webview-platform-core/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, quickstart.md

**Tests**: REQUIRED. The constitution makes TDD non-negotiable, so every behavior task is
preceded by a red test task. Test tasks are the red half of the cycle; the generation or
implementation task that follows is the green half.

**Organization**: Tasks are grouped by user story (US1–US8 per spec.md) so each story is
independently implementable and testable. Generator work always uses the v8 contract:
`zfa entity create` → `zfa make repository|usecase|di` → `zfa build`.

**Paths**: Single Flutter plugin package. Generated domain code lands under
`lib/src/domain/...`, generated application code under `lib/src/application/usecases/...`,
data/presentation under `lib/src/data/` and `lib/src/presentation/`. Tests mirror `lib/`
under `test/`.

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Make the scaffold a governed Zuraffa project.

- [ ] T001 Verify toolchain: `PATH="$HOME/.pub-cache/bin:$PATH" zfa --version` reports 8.0.0-dev.26+, `zorphy --version` reports 3.x, and record the result in TOOLCHAIN.md
- [ ] T002 Configure pubspec metadata in `pubspec.yaml`: description, homepage, repository, issue_tracker, `version: 0.1.0`, `publish_to: none` removed only when publishable
- [ ] T003 [P] Harden `analysis_options.yaml`: enable `strict-casts`, `strict-raw-types`, `strict-inference` and document the tolerated infos
- [ ] T004 [P] Remove the scaffold pigeon demo surface: `pigeon/`, `lib/src/messages.g.dart`, `lib/zuraffa_webview_pigeon.dart`, `lib/zuraffa_webview_platform_interface.dart`, and their tests
- [ ] T005 [P] Create the Clean Architecture directory skeleton under `lib/src/` (domain/entities, domain/intents, domain/repositories, application/usecases, data/datasources, data/repositories, data/platforms, presentation, di)
- [x] T006 [P] Add the dependency-rule test `test/architecture/dependency_rule_test.dart` (domain/application import no Flutter widgets, no data, no platform) [A42]
- [ ] T007 [P] Add the coverage gate `tool/check_coverage.sh` (parses `coverage/lcov.info`, fails below 100% of `lib/`) [U133]
- [ ] T008 [P] Add the provenance gate `tool/check_provenance.sh` (generated domain/application files carry the generator header or a `.zfa/receipts` entry) [U129]
- [ ] T009 [P] Add CI `.github/workflows/ci.yml`: analyze, format check, test, coverage gate, dependency rule, provenance
- [ ] T010 [P] Add `README.md`: product overview, six platforms, install, architecture summary, links to specs and contracts
- [ ] T011 [P] Add shared test doubles in `test/helpers/` (fake clock, recording logger, seeded-secret fixtures)
- [ ] T012 Document the generation workflow in `CONTRIBUTING.md` (entity → make → build; never hand-edit generated parts)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The typed vocabulary, the port and the lifecycle kernel every story uses.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

### Core entities (Zorphy-generated only)

- [x] T013 TEST [red] `test/domain/entities/webview_handle/webview_handle_test.dart`: non-empty id, equality, wire round-trip [U1]
- [x] T014 Generate `WebViewHandle` via `zfa entity create -n WebViewHandle --field id:String` at `lib/src/domain/entities/webview_handle/webview_handle.dart` [U1]
- [x] T015 TEST [red] `test/domain/entities/web_resource_error/web_resource_error_test.dart`: every union leaf is constructible and exhaustively switchable [U3]
- [x] T016 Generate `WebResourceError` union (`zfa entity create --archetype union`) with the leaves in data-model.md §7 [U3]
- [x] T017 TEST [red] `test/domain/entities/navigation_state/navigation_state_test.dart`: progress bounds 0..1, equality, copyWith [U7]
- [x] T018 Generate `NavigationState` via `zfa entity create -n NavigationState` [U7]
- [x] T019 TEST [red] `test/domain/entities/webview_event/webview_event_test.dart`: union exhaustiveness and ordering helpers (created first, disposed last) [U9]
- [x] T020 Generate `WebViewEvent` union with the leaves in data-model.md §8 [U9]
- [x] T021 TEST [red] `test/domain/entities/webview_settings/webview_settings_test.dart`: documented defaults, bridge requires an allowed origin, structural equality [U12]
- [x] T022 Generate `WebViewSettings` and `MixedContentMode` via `zfa entity create` [U12]
- [ ] T023 TEST [red] `test/domain/entities/webview_request/webview_request_test.dart`: exactly one payload matches the load type, POST requires a body, remote requires an absolute URI [U13][U14][U15][U16]
- [ ] T024 Generate `WebViewRequest`, `WebViewLoadType`, `WebViewHttpMethod` via `zfa entity create` [U13][U14][U15][U16]
- [ ] T025 TEST [red] `test/domain/entities/webview_configuration/webview_configuration_test.dart`: composition and validation delegation [U17][U18]
- [ ] T026 Generate `WebViewConfiguration` via `zfa entity create` [U17][U18]
- [x] T027 TEST [red] `test/domain/entities/platform_capabilities/platform_capabilities_test.dart`: unsupported operation gating [U19][U20]
- [x] T028 Generate `PlatformCapabilities` via `zfa entity create` [U19][U20]

### Port, envelope and failure mapping

- [ ] T029 TEST [red] `test/data/datasources/platform_port_contract_test.dart`: the parameterized contract harness (capabilities, id correlation, double-settle, post-dispose silence, timeout, cancellation) [U35][U36][U37][U38]
- [ ] T030 Define `WebViewPlatformPort` and the `WebViewCommand` Zorphy union in `lib/src/data/datasources/webview_platform_port.dart` [U35][U36][U37][U38]
- [ ] T031 TEST [red] `test/data/datasources/webview_channel_envelope_test.dart`: encode/decode, unknown version, malformed reply, unknown id [U39][U40][U41][U42][U43][U44]
- [ ] T032 Implement `WebViewChannelEnvelope` in `lib/src/data/datasources/webview_channel_envelope.dart` [U39][U40][U41][U42][U43][U44]
- [ ] T033 TEST [red] `test/data/datasources/webview_failure_mapper_test.dart`: one row per native code covering the full taxonomy in data-model.md §7 [U45][U46][U47][U48]
- [ ] T034 Implement `WebViewFailureMapper` in `lib/src/data/datasources/webview_failure_mapper.dart` [U45][U46][U47][U48]
- [ ] T035 TEST [red] `test/data/datasources/secret_redactor_test.dart`: seeded secrets are redacted from headers, query params, cookies and storage [U49][U50][U51][U52][U53]
- [ ] T036 Implement `SecretRedactor` in `lib/src/data/datasources/secret_redactor.dart` [U49][U50][U51][U52][U53]
- [ ] T037 TEST [red] `test/helpers/fake_webview_platform_port_test.dart`: records commands, emits scripted events, honors capabilities
- [ ] T038 Implement `FakeWebViewPlatformPort` in `test/helpers/fake_webview_platform_port.dart`

### Repository, DI and lifecycle kernel

- [ ] T039 Generate `WebViewRepository` interface over the port via `zfa make repository:WebView` at `lib/src/domain/repositories/webview_repository.dart` [U63][U64]
- [ ] T040 Generate DI registration via `zfa make di` and add the `WebViewModule` entrypoint test in `test/di/webview_module_test.dart` (red first) [U127][U128]
- [ ] T041 Implement `WebViewModule` in `lib/src/di/webview_module.dart` (registers repository, use cases, adapters) until T040 is green [U127][U128]
- [ ] T042 TEST [red] `test/data/datasources/webview_command_queue_test.dart`: call order preserved, ids never cross-wired, superseded navigation cancels [U54][U55][U56][U57][U58]
- [ ] T043 Implement `WebViewCommandQueue` in `lib/src/data/datasources/webview_command_queue.dart` [U54][U55][U56][U57][U58]
- [ ] T044 TEST [red] `test/data/datasources/webview_lifecycle_owner_test.dart`: double dispose, in-flight settle with `webview.disposed`, no post-dispose events, timers cancelled [U59][U60][U61][U62]
- [ ] T045 Implement `WebViewLifecycleOwner` in `lib/src/data/datasources/webview_lifecycle_owner.dart` [U59][U60][U61][U62]
- [ ] T046 Wire `DataWebViewRepository` over the port at `lib/src/data/repositories/data_webview_repository.dart` and prove it with `test/data/repositories/data_webview_repository_test.dart` (test first) [U63][U64]

**Checkpoint**: Foundation ready. Every story below can now run independently.

---

## Phase 3: User Story 1 - Embedded WebView with a Typed Controller (Priority: P1) 🎯 MVP

**Goal**: A developer embeds a WebView and drives it through one typed controller.

**Independent Test**: Widget test against `FakeWebViewPlatformPort` driving every controller
operation and asserting commands plus event order; plus one acceptance run on a device.

- [ ] T047 [P] [US1] TEST [red] `test/application/usecases/create_webview_usecase_test.dart`: create resolves a handle and emits `created` [A1][U97][U2]
- [ ] T048 [US1] Generate `CreateWebViewIntent` + `CreateWebViewUseCase` via `zfa entity create --archetype intent` and `zfa make usecase:CreateWebView` [U97]
- [ ] T049 [P] [US1] TEST [red] `test/application/usecases/load_request_usecase_test.dart`: request forwarded, `loadStarted` emitted, invalid request fails typed [A2][U98]
- [ ] T050 [US1] Generate `LoadRequestIntent` + `LoadRequestUseCase` [U98]
- [ ] T051 [P] [US1] TEST [red] `test/application/usecases/reload_stop_usecases_test.dart`: exactly one command each, order preserved [A5][U99]
- [ ] T052 [US1] Generate `ReloadIntent`, `StopLoadingIntent` and their use cases [U99]
- [ ] T053 [P] [US1] TEST [red] `test/application/usecases/history_usecases_test.dart`: back/forward dispatch and state updates only from events [A5][U100][U101]
- [ ] T054 [US1] Generate `GoBackIntent`, `GoForwardIntent`, `ReadNavigationStateIntent` and their use cases [U100][U101]
- [ ] T055 [P] [US1] TEST [red] `test/application/usecases/dispose_webview_usecase_test.dart`: idempotent, in-flight settles, no post-dispose event [A6][A7][U102]
- [ ] T056 [US1] Generate `DisposeWebViewIntent` + `DisposeWebViewUseCase` [U102]
- [ ] T057 [P] [US1] TEST [red] `test/application/usecases/apply_settings_usecase_test.dart`: diff only, reload report correct [A8][U103]
- [ ] T058 [US1] Generate `ApplySettingsIntent` + `ApplySettingsUseCase` + `SettingsApplyReport` [U103]
- [ ] T059 [P] [US1] TEST [red] `test/presentation/webview/webview_controller_test.dart`: controller exposes handle, events, navigation state, capabilities and disposes exactly once [A1][A5][A6][U114][U115][U116]
- [ ] T060 [US1] Implement `WebViewController` facade in `lib/src/presentation/webview/webview_controller.dart` [U114][U115][U116]
- [x] T061 [US1] TEST [red] `test/presentation/webview/webview_widget_test.dart`: mount issues one create with the resolved config; unmount does not dispose a caller-owned controller [U117][U118][U119]
- [x] T062 [US1] Implement `WebView` widget in `lib/src/presentation/webview/webview_widget.dart` [U117][U118][U119][U120]
- [x] T063 [P] [US1] TEST [red] `test/data/platforms/web_adapter_test.dart`: iframe adapter passes the port contract with a fake DOM host [U90]
- [x] T064 [US1] Implement the Web adapter in `lib/src/data/platforms/web/web_webview_adapter.dart` over an injected `WebContentHost` [U90]
- [ ] T065 [P] [US1] TEST [red] `test/data/platforms/apple_adapter_test.dart`: shared Apple channel adapter passes the contract with a transport double [U86][U88]
- [ ] T066 [US1] Implement the Apple adapters in `lib/src/data/platforms/ios/ios_webview_adapter.dart` and `lib/src/data/platforms/macos/macos_webview_adapter.dart` [U86][U88]
- [ ] T067 [P] [US1] TEST [red] `test/data/platforms/android_adapter_test.dart`: Android channel adapter passes the contract [U84]
- [ ] T068 [US1] Implement the Android adapter in `lib/src/data/platforms/android/android_webview_adapter.dart` [U84]
- [ ] T069 [US1] Native Android host: create/load/stop/reload/back/forward and event forwarding in `android/src/main/java/dev/zuraffa/zuraffa_webview/`
- [ ] T070 [US1] Native iOS host: `WKWebView` lifecycle and navigation in `ios/zuraffa_webview/Sources/zuraffa_webview/`
- [ ] T071 [US1] Native macOS host: `WKWebView` lifecycle and navigation in `macos/zuraffa_webview/Sources/zuraffa_webview/`
- [ ] T072 [US1] Native Web host: iframe creation and event bridging in `lib/src/data/platforms/web/web_content_host.dart` [A46]
- [ ] T073 [US1] Example app demo page `example/lib/main.dart` loading a bundled local page
- [ ] T074 [US1] Acceptance test `example/integration_test/webview_core_test.dart` (load, navigate, back, dispose) [A1][A2][A3][A4][A5][A6]
- [ ] T075 [US1] Validate US1 independently: `flutter test test/presentation test/application/usecases test/data/platforms` plus the device run

**Checkpoint**: US1 is a demonstrable MVP on a device.

---

## Phase 4: User Story 2 - JavaScript Evaluation and Script Injection (Priority: P1)

**Goal**: Typed JS evaluation and per-view user scripts.

**Independent Test**: Fake port returns every JSON shape; errors and size caps are typed; script registry is per view.

- [ ] T076 [P] [US2] TEST [red] `test/domain/entities/javascript_result/javascript_result_test.dart`: one leaf per JSON shape, exhaustive switch [U21][U22]
- [ ] T077 [US2] Generate `JavaScriptResult` union via `zfa entity create` [U21][U22]
- [ ] T078 [P] [US2] TEST [red] `test/domain/entities/user_script/user_script_test.dart`: injection time union, non-empty source, unique id [U23][U24]
- [ ] T079 [US2] Generate `UserScript` + `ScriptInjectionTime` union [U23][U24]
- [ ] T080 [P] [US2] TEST [red] `test/application/usecases/evaluate_javascript_usecase_test.dart`: every shape round-trips; exception, too-large and disposed are typed [A9][A10][A11][A14][U104]
- [ ] T081 [US2] Generate `EvaluateJavaScriptIntent` + `EvaluateJavaScriptUseCase` [U104]
- [ ] T082 [P] [US2] TEST [red] `test/application/usecases/user_script_usecases_test.dart`: add/list/remove, per-view isolation [A12][A13][U105]
- [ ] T083 [US2] Generate `AddUserScriptIntent`, `RemoveUserScriptIntent` and their use cases [U105]
- [ ] T084 [P] [US2] TEST [red] `test/data/platforms/script_transport_test.dart`: each adapter forwards script payloads and maps native JS errors [A9][A10][A11]
- [ ] T085 [US2] Implement script evaluation in every adapter (`lib/src/data/platforms/*/`) [A9][A10][A11]
- [ ] T086 [US2] Native script bridges: Android `evaluateJavascript`, iOS/macOS `evaluateJavaScript`, Web iframe eval guarded by same-origin, Windows `ExecuteScriptAsync`, Linux WPE script eval
- [ ] T087 [US2] Add a script demo to `example/lib/main.dart` and extend `example/integration_test/webview_core_test.dart` [A9][A10][A12]
- [ ] T088 [US2] Validate US2 independently

---

## Phase 5: User Story 3 - Cookies and Web Storage (Priority: P2)

**Goal**: Typed cookie CRUD with attributes, origin-guarded web storage, redaction everywhere.

**Independent Test**: In-memory cookie store and storage port; seeded-secret audit scans every emitted record.

- [ ] T089 [P] [US3] TEST [red] `test/domain/entities/cookie/cookie_test.dart`: identity is (name, domain, path), expired cookies are excluded, attributes round-trip [U25][U26][U27]
- [ ] T090 [US3] Generate `Cookie` and `SameSitePolicy` via `zfa entity create` [U25][U26][U27]
- [ ] T091 [P] [US3] TEST [red] `test/application/usecases/cookie_usecases_test.dart`: read/set/delete/clear with typed failures [A15][A16][A17][A18][U106]
- [ ] T092 [US3] Generate `ReadCookiesIntent`, `SetCookieIntent`, `DeleteCookieIntent`, `ClearCookiesIntent` and their use cases [U106]
- [ ] T093 [P] [US3] TEST [red] `test/application/usecases/storage_usecases_test.dart`: read/write/clear per area, origin mismatch refused [A19][U107]
- [ ] T094 [US3] Generate `ReadStorageIntent`, `WriteStorageIntent`, `ClearStorageIntent` and their use cases, plus `StorageArea` [U107]
- [ ] T095 [P] [US3] TEST [red] `test/data/platforms/cookie_transport_test.dart`: every adapter maps native cookie attributes and errors [A15][A16][A17][A18]
- [ ] T096 [US3] Implement cookie/storage operations in every adapter [A15][A16][A17][A18][A19]
- [ ] T097 [US3] Native cookie/storage hosts: Android CookieManager, iOS/macOS WKHTTPCookieStore and WKWebsiteDataStore, Web document.cookie with origin guard, Windows WebView2 CookieManager, Linux WPE cookie manager
- [ ] T098 [P] [US3] TEST [red] `test/data/datasources/redaction_audit_test.dart`: seeded secrets never appear in events, logs or exchanges [A20][U53]
- [ ] T099 [US3] Validate US3 independently

---

## Phase 6: User Story 4 - Headless WebView Automation (Priority: P2)

**Goal**: A UI-less view with the same contract, a live-instance cap and deterministic teardown.

- [ ] T100 [P] [US4] TEST [red] `test/application/usecases/create_headless_usecase_test.dart`: no widget tree, same controller contract [A21][A22][U108]
- [ ] T101 [US4] Generate `CreateHeadlessWebViewIntent` + `CreateHeadlessWebViewUseCase` [U108]
- [ ] T102 [P] [US4] TEST [red] `test/data/datasources/headless_capacity_test.dart`: cap enforcement, LRU release, typed capacity failure [A23][U65][U66][U67]
- [ ] T103 [US4] Implement `HeadlessInstanceRegistry` in `lib/src/data/datasources/headless_instance_registry.dart` [U65][U66][U67][U68]
- [ ] T104 [P] [US4] TEST [red] `test/presentation/headless_webview_settings_test.dart`: rejects <1 and changes after a live instance [U121][U122][U123]
- [ ] T105 [US4] Implement `HeadlessWebViewSettings` in `lib/src/presentation/webview/headless_webview.dart` [U121][U122][U123]
- [ ] T106 [P] [US4] TEST [red] `test/data/datasources/headless_leak_test.dart`: 1000 create/dispose cycles leave zero instances [A24][A25][U59][U60][U61][U62]
- [ ] T107 [US4] Implement headless teardown until T106 is green [A24]
- [ ] T108 [US4] Validate US4 independently

---

## Phase 7: User Story 8 - One Platform Port, Six Adapters (Priority: P2)

**Goal**: The complete adapter matrix passes one contract suite; capabilities are honest.

**Independent Test**: Parameterized contract suite over all six adapters plus the dependency-rule test.

- [ ] T109 [P] [US8] TEST [red] `test/data/platforms/capability_matrix_test.dart`: each adapter's descriptor matches the operations it dispatches (table check) [A44][U36]
- [ ] T110 [US8] Implement the Windows adapter in `lib/src/data/platforms/windows/windows_webview_adapter.dart` [U93]
- [ ] T111 [US8] Implement the Linux adapter in `lib/src/data/platforms/linux/linux_webview_adapter.dart` [U95]
- [ ] T112 [US8] Native Windows host (WebView2) in `windows/`
- [ ] T113 [US8] Native Linux host (WPE WebKit) in `linux/`
- [ ] T114 [P] [US8] TEST [red] `test/data/platforms/unsupported_operations_test.dart`: every operation outside capabilities fails `webview.unsupported` [A44][U36]
- [ ] T115 [US8] Implement typed unsupported handling across adapters [A44][U36]
- [ ] T116 [P] [US8] TEST [red] `test/data/platforms/channel_failure_test.dart`: timeout, garbage reply and native crash map to typed failures [A45][U42][U43][U44][U45][U46][U47][U48]
- [ ] T117 [US8] Harden the transports until T116 is green [A45]
- [ ] T118 [US8] Run the full six-adapter contract suite and record the parity matrix in `docs/platform-parity.md` [A43][A46]
- [ ] T119 [US8] Validate US8 independently

---

## Phase 8: User Story 5 - In-App Browser Window (Priority: P3)

**Goal**: A complete browser surface over the same controller.

- [ ] T120 [P] [US5] TEST [red] `test/domain/entities/browser_chrome_options/browser_chrome_options_test.dart`: defaults and equality [U33]
- [ ] T121 [US5] Generate `BrowserChromeOptions` via `zfa entity create` [U33]
- [ ] T122 [P] [US5] TEST [red] `test/application/usecases/browser_usecases_test.dart`: open/close, close disposes once, scheme allowlist [A29][U109]
- [ ] T123 [US5] Generate `OpenBrowserIntent`, `CloseBrowserIntent` and their use cases [U109]
- [ ] T124 [P] [US5] TEST [red] `test/presentation/browser/in_app_browser_test.dart`: toolbar reflects URL, title, progress, back/forward; close disposes [A26][A27][A28][U124][U125][U126]
- [ ] T125 [US5] Implement `InAppBrowser` in `lib/src/presentation/browser/in_app_browser.dart` [U124][U125][U126]
- [ ] T126 [US5] Implement the browser chrome with `zuraffa_ui` skins [A28]
- [ ] T127 [US5] Add the browser demo to `example/lib/main.dart`
- [ ] T128 [US5] Validate US5 independently

---

## Phase 9: User Story 6 - JavaScript Bridge (Priority: P3)

**Goal**: Opt-in, origin-checked, exactly-once typed messaging.

- [ ] T129 [P] [US6] TEST [red] `test/domain/entities/bridge_message/bridge_message_test.dart`: payload validity, direction, reply correlation [U28][U29]
- [ ] T130 [US6] Generate `BridgeMessage`, `BridgeDirection` via `zfa entity create` [U28][U29]
- [ ] T131 [P] [US6] TEST [red] `test/application/usecases/bridge_usecases_test.dart`: register/unregister/send, handler-gone settle, origin denial [A30][A31][A32][U110]
- [ ] T132 [US6] Generate `RegisterBridgeHandlerIntent`, `UnregisterBridgeHandlerIntent`, `SendBridgeMessageIntent` and their use cases [U110]
- [ ] T133 [P] [US6] TEST [red] `test/data/platforms/bridge_transport_test.dart`: the bridge is absent when disabled; the shim is injected once when enabled [A35]
- [ ] T134 [US6] Implement the bridge shim and transport in every adapter (`assets/bridge_shim.js` + `lib/src/data/platforms/*/`) [A30][A35]
- [ ] T135 [P] [US6] TEST [red] `test/data/datasources/bridge_protocol_test.dart`: origin allowlist, name grammar, size cap, duplicate-id settlement, 30 s timeout [A30][A31][A32][A33][A34][U77][U78][U79][U80][U81][U82][U83]
- [ ] T136 [US6] Implement `BridgeProtocol` in `lib/src/data/datasources/bridge_protocol.dart` [A30][A31][A32][A33][A34][U77][U78][U79][U80][U81][U82][U83]
- [ ] T137 [US6] Native bridge registration on all six hosts
- [ ] T138 [US6] Add a bridge demo page to `example/`
- [ ] T139 [US6] Validate US6 independently

---

## Phase 10: User Story 7 - Network Capture and Interception (Priority: P4)

**Goal**: Opt-in bounded capture with redaction and ordered interception.

- [ ] T140 [P] [US7] TEST [red] `test/domain/entities/captured_exchange/captured_exchange_test.dart`: required fields, redaction markers [U30][U31]
- [ ] T141 [US7] Generate `CapturedExchange`, `CaptureOptions` via `zfa entity create` [U30][U31]
- [ ] T142 [P] [US7] TEST [red] `test/domain/entities/interception_rule/interception_rule_test.dart`: ordering, first match, default allow [U32]
- [ ] T143 [US7] Generate `InterceptionRule` + `InterceptionAction` union [U32]
- [ ] T144 [P] [US7] TEST [red] `test/application/usecases/capture_usecases_test.dart`: start/stop/read, typed failures [A36][A37][A41][U111][U112]
- [ ] T145 [US7] Generate `StartCaptureIntent`, `StopCaptureIntent`, `ReadCapturedExchangesIntent`, `SetInterceptionRulesIntent` and their use cases [U111][U112]
- [ ] T146 [P] [US7] TEST [red] `test/data/datasources/capture_buffer_test.dart`: bounded ring, oldest-first eviction, body cap, newest-first read [A40][A41][U69][U70][U71][U72]
- [ ] T147 [US7] Implement `CaptureBuffer` in `lib/src/data/datasources/capture_buffer.dart` [U69][U70][U71][U72]
- [ ] T148 [P] [US7] TEST [red] `test/data/datasources/interception_evaluator_test.dart`: ordered rules, allow/block/redirect, no mutation when disabled [A38][A39][U73][U74][U75][U76]
- [ ] T149 [US7] Implement `InterceptionEvaluator` in `lib/src/data/datasources/interception_evaluator.dart` [U73][U74][U75][U76]
- [ ] T150 [US7] Native capture hooks per platform (Android shouldInterceptRequest, WKURLSchemeHandler/navigation delegate, WebView2 resource events, WPE resource load)
- [ ] T151 [US7] Validate US7 independently

---

## Phase 11: Polish & Cross-Cutting Concerns

- [ ] T152 [P] Enforce 100% line coverage: `flutter test --coverage --concurrency=2 && tool/check_coverage.sh` [U133]
- [ ] T153 [P] Run `zfa proof check` and `tool/check_provenance.sh`; fix any drift [U129]
- [ ] T154 [P] Run `test/architecture/dependency_rule_test.dart`; fix any violation [A42]
- [ ] T155 [P] Document the public API and every error code in `docs/api.md` [U132]
- [ ] T156 [P] Add `docs/architecture.md` (layers, port, generation workflow, decision links)
- [ ] T157 [P] Add `docs/platform-parity.md` (capability matrix, cross-origin Web notes)
- [ ] T158 [P] Write per-platform READMEs under `android/ ios/ macos/ windows/ linux/` where native setup is non-obvious
- [ ] T159 Run the entire `quickstart.md` validation and record results
- [ ] T160 [P] Performance pass: confirm no UI-isolate blocking calls, all buffers bounded, disposal leak-free
- [ ] T161 [P] Security pass: re-audit bridge, navigation guards, redaction, and file access
- [ ] T162 Final acceptance: `cd example && flutter test integration_test -d <ios-simulator>` and `-d chrome` [A46]
- [ ] T163 Commit and push the feature branch; open the PR against `master`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: no dependencies.
- **Foundational (Phase 2)**: depends on Setup; blocks every user story.
- **US1 (Phase 3)**: after Foundational. Delivers the MVP.
- **US2 (Phase 4)**: after Foundational; uses US1's controller but is testable with fakes.
- **US3, US4, US8 (Phases 5–7)**: after Foundational; independent of each other.
- **US5, US6 (Phases 8–9)**: after US1; independent of each other.
- **US7 (Phase 10)**: after US1.
- **Polish (Phase 11)**: after every desired story.

### Within Each Story

1. Domain test → entity generation (Zorphy).
2. Use-case test → intent generation → use-case generation (Zuraffa).
3. Adapter test → adapter implementation → native host.
4. Story validation before moving on.

### Parallel Opportunities

- Setup tasks T003–T012 are independent.
- Foundational entity families T013–T028 are independent pairs.
- After Foundational, US2, US3, US4 and US8 can run in parallel.
- Within a story, `[P]` test tasks for different files can be written together, but a test always precedes its implementation.

---

## Implementation Strategy

### MVP First

1. Phase 1 + Phase 2.
2. Phase 3 (US1) only.
3. Validate on a device, then continue.

### Incremental Delivery

Each story phase ends at a checkpoint where the plugin is still fully testable and the
suite is green. Stories are delivered in priority order: US1 → US2 → US3 → US4 → US8 →
US5 → US6 → US7, with Polish last.

### Notes

- Every generator task names the exact `zfa` command and the expected output path.
- Never hand-edit a `.zorphy.dart` part; regenerate with `zfa build`.
- A red test is a prerequisite, not an optional step: the TDD loop in
  `specs/001-webview-platform-core/tdd/cycle-log.md` records it.
- `[P]` marks different files with no incomplete dependency.

## TDD remediation

- [ ] Remediate finding 1 (HIGH): A26 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 2 (HIGH): U19 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 3 (HIGH): U20 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 4 (HIGH): U22 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 5 (HIGH): U25 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 6 (HIGH): U26 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 7 (HIGH): U27 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 8 (HIGH): U30 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 9 (HIGH): U30 traces to a missing test — see test/data/datasources/capture_buffer_test.dart`, `capture_recorder_test.dart
- [ ] Remediate finding 10 (HIGH): U36 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 11 (HIGH): U38 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 12 (HIGH): U45 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 13 (HIGH): U46 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 14 (HIGH): U47 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 15 (HIGH): U48 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 16 (HIGH): U49 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 17 (HIGH): U50 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 18 (HIGH): U51 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 19 (HIGH): U52 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 20 (HIGH): U53 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 21 (HIGH): U60 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 22 (HIGH): U62 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 23 (HIGH): U62 traces to a missing test — see test/data/datasources/webview_lifecycle_owner_test.dart`, `webview_event_stream_test.dart
- [ ] Remediate finding 24 (HIGH): U65 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 25 (HIGH): U66 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 26 (HIGH): U67 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 27 (HIGH): U68 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 28 (HIGH): U69 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 29 (HIGH): U70 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 30 (HIGH): U71 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 31 (HIGH): U72 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 32 (HIGH): U73 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 33 (HIGH): U74 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 34 (HIGH): U75 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 35 (HIGH): U76 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 36 (HIGH): U77 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 37 (HIGH): U78 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 38 (HIGH): U79 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 39 (HIGH): U80 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 40 (HIGH): U81 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 41 (HIGH): U82 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 42 (HIGH): U83 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 43 (HIGH): U90 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 44 (HIGH): U102 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 45 (HIGH): U102 traces to a missing test — see test/domain/usecases/dispose_webview_usecase_test.dart`, `test/data/datasources/webview_lifecycle_owner_test.dart
- [ ] Remediate finding 46 (HIGH): U104 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 47 (HIGH): U104 traces to a missing test — see test/domain/usecases/evaluate_javascript_usecase_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart
- [ ] Remediate finding 48 (HIGH): U114 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 49 (HIGH): U114 traces to a missing test — see test/presentation/webview/webview_controller_events_test.dart`, `webview_controller_test.dart
- [ ] Remediate finding 50 (HIGH): U115 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 51 (HIGH): U117 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 52 (HIGH): U118 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 53 (HIGH): U119 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 54 (HIGH): U121 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 55 (HIGH): U122 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 56 (HIGH): U123 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 57 (HIGH): U124 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 58 (HIGH): U125 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 59 (HIGH): U126 is DONE with no red-phase entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 60 (MED): A1 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 61 (MED): A2 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 62 (MED): A3 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 63 (MED): A4 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 64 (MED): A5 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 65 (MED): A6 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 66 (MED): A7 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 67 (MED): A8 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 68 (MED): A9 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 69 (MED): A10 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 70 (MED): A11 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 71 (MED): A12 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 72 (MED): A13 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 73 (MED): A14 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 74 (MED): A15 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 75 (MED): A16 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 76 (MED): A17 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 77 (MED): A18 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 78 (MED): A19 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 79 (MED): A20 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 80 (MED): A21 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 81 (MED): A22 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 82 (MED): A23 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 83 (MED): A24 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 84 (MED): A25 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 85 (MED): A26 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 86 (MED): A27 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 87 (MED): A28 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 88 (MED): A29 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 89 (MED): A30 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 90 (MED): A31 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 91 (MED): A32 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 92 (MED): A33 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 93 (MED): A34 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 94 (MED): A35 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 95 (MED): A36 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 96 (MED): A37 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 97 (MED): A38 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 98 (MED): A39 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 99 (MED): A40 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 100 (MED): A41 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 101 (MED): A42 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 102 (MED): A43 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 103 (MED): A44 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 104 (MED): A45 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 105 (MED): A46 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 106 (MED): U4 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 107 (MED): U8 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 108 (MED): U10 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 109 (MED): U11 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 110 (MED): U13 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 111 (MED): U14 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 112 (MED): U15 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 113 (MED): U16 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 114 (MED): U17 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 115 (MED): U18 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 116 (MED): U19 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 117 (MED): U20 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 118 (MED): U21 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 119 (MED): U22 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 120 (MED): U23 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 121 (MED): U24 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 122 (MED): U25 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 123 (MED): U26 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 124 (MED): U27 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 125 (MED): U28 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 126 (MED): U29 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 127 (MED): U30 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 128 (MED): U31 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 129 (MED): U32 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 130 (MED): U33 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 131 (MED): U34 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 132 (LOW): U34 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 133 (MED): U35 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 134 (MED): U36 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 135 (MED): U37 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 136 (MED): U38 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 137 (MED): U39 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 138 (MED): U40 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 139 (MED): U41 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 140 (MED): U42 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 141 (MED): U43 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 142 (MED): U44 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 143 (MED): U45 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 144 (MED): U46 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 145 (MED): U47 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 146 (MED): U48 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 147 (MED): U49 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 148 (MED): U50 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 149 (MED): U51 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 150 (MED): U52 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 151 (MED): U53 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 152 (MED): U54 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 153 (MED): U55 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 154 (MED): U56 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 155 (MED): U57 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 156 (MED): U58 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 157 (MED): U60 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 158 (MED): U62 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 159 (MED): U63 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 160 (MED): U64 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 161 (MED): U65 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 162 (MED): U66 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 163 (MED): U67 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 164 (MED): U68 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 165 (MED): U69 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 166 (MED): U70 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 167 (MED): U71 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 168 (MED): U72 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 169 (MED): U73 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 170 (MED): U74 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 171 (MED): U75 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 172 (MED): U76 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 173 (MED): U77 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 174 (MED): U78 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 175 (MED): U79 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 176 (MED): U80 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 177 (MED): U81 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 178 (MED): U82 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 179 (MED): U83 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 180 (MED): U84 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 181 (MED): U85 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 182 (LOW): U85 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 183 (MED): U86 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 184 (MED): U87 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 185 (LOW): U87 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 186 (MED): U88 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 187 (MED): U89 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 188 (LOW): U89 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 189 (MED): U90 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 190 (MED): U91 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 191 (LOW): U91 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 192 (MED): U92 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 193 (LOW): U92 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 194 (MED): U93 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 195 (MED): U94 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 196 (LOW): U94 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 197 (MED): U95 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 198 (MED): U96 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 199 (LOW): U96 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 200 (MED): U2 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 201 (MED): U5 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 202 (MED): U6 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 203 (MED): U97 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 204 (MED): U98 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 205 (MED): U99 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 206 (MED): U100 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 207 (MED): U102 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 208 (MED): U103 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 209 (MED): U104 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 210 (MED): U105 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 211 (MED): U106 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 212 (MED): U107 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 213 (MED): U108 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 214 (MED): U109 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 215 (MED): U110 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 216 (MED): U111 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 217 (MED): U112 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 218 (MED): U113 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 219 (LOW): U113 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 220 (MED): U114 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 221 (MED): U115 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 222 (MED): U116 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 223 (MED): U117 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 224 (MED): U118 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 225 (MED): U119 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 226 (MED): U120 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 227 (MED): U121 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 228 (MED): U122 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 229 (MED): U123 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 230 (MED): U124 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 231 (MED): U125 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 232 (MED): U126 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 233 (MED): U127 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 234 (MED): U128 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 235 (MED): U129 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 236 (MED): U130 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 237 (LOW): U130 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 238 (MED): U131 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 239 (LOW): U131 has no tasks.md task — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md
- [ ] Remediate finding 240 (MED): U132 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
- [ ] Remediate finding 241 (MED): U133 has no cycle-log entry — see /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md
