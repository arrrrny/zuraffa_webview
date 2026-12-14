---
description: "Task list for macOS navigation and history parity"
---

# Tasks: macOS Navigation and History Parity

**Input**: Design documents from `/specs/002-macos-navigation-history-parity/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/

**Tests**: TDD is mandatory in this repository (constitution IV). No implementation task starts before its failing-test task is observed red. Behavior ids in brackets (`[U3]`, `[A1]`) come from `tdd/test-list.md`.

**Organization**: Tasks are grouped by user story so each story is independently testable.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: US1–US4 from spec.md
- Every task names its exact file path

## Phase 1: Setup

**Purpose**: Confirm the baseline before any change.

- [X] T001 Run `flutter test --concurrency=2` on branch `002-macos-navigation-history-parity` and record the green baseline (439 passed, 22 skipped) in `specs/002-macos-navigation-history-parity/tdd/cycle-log.md`
- [X] T002 [P] Confirm the pinned `zfa`/`zorphy` toolchain per `TOOLCHAIN.md` (`PATH="$HOME/.pub-cache/bin:$PATH" zfa --version`)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Generated vocabulary shared by every story.

**⚠️ CRITICAL**: No user story work begins until this phase is complete.

- [X] T003 Generate `WebHistoryEntry` [U1] [U2] [U3] with `zfa entity create` at `lib/src/domain/entities/web_history_entry/web_history_entry.dart`
- [X] T004 Generate `WebHistory` [U4] [U5] [U6] with `zfa entity create` at `lib/src/domain/entities/web_history/web_history.dart`
- [X] T005 Generate `PageInfo` [U7] [U8] [U9] at `lib/src/domain/entities/page_info/page_info.dart`
- [X] T006 Add `PageTitleChanged`, `PageUrlChanged`, `HistoryChanged` union variants at `lib/src/domain/entities/web_view_event/web_view_event.dart`
- [X] T007 Generate `GoToHistoryEntryIntent` [U14] [U17] [U18] [U19], `ReadWebHistoryIntent`, `ReloadFromOriginIntent`, `ReadPageInfoIntent` under `lib/src/domain/intents/`
- [X] T008 Extend `WebViewPlatformPort` with the four operations at `lib/src/domain/ports/webview_platform_port.dart`
- [X] T009 Extend `WebViewContentHost` with the four operations at `lib/src/data/platforms/webview_content_host.dart`
- [X] T010 Export the new entities and intents from `lib/zuraffa_webview.dart`

---

## Phase 3: User Story 1 - History Navigation and Introspection (Priority: P1) 🎯 MVP

**Goal**: go to a history entry, read the back-forward list, reload from origin.

**Independent Test**: Against a recording fake port, assert one command per call, a full history round-trip, and a typed refusal for an out-of-range index.

### Tests first (must be observed failing)

- [X] T011 [P] [US1] Write failing invariants test for `WebHistoryEntry` [U1] [U2] [U3] at `test/domain/entities/web_history_entry/web_history_entry_invariants_test.dart`
- [X] T012 [P] [US1] Write failing invariants test for `WebHistory` [U4] [U5] [U6] at `test/domain/entities/web_history/web_history_invariants_test.dart`
- [X] T013 [US1] Write failing use-case test `go_to_history_entry` [U14] [U15] [U16] at `test/domain/usecases/go_to_history_entry_test.dart`
- [X] T014 [US1] Write failing use-case test `read_web_history` [U17] at `test/domain/usecases/read_web_history_test.dart`
- [X] T015 [US1] Write failing use-case test `reload_from_origin` [U18] at `test/domain/usecases/reload_from_origin_test.dart`
- [X] T016 [US1] Write failing controller and acceptance tests for history navigation [A1] [A2] [A3] [A4] [A5] [U35] [U36] [U37] [U38] [U39] [U41] at `test/presentation/webview/webview_controller_test.dart`

### Implementation (only after the tests above are red)

- [X] T017 [US1] Generate `GoToHistoryEntry` use case [U14] [U15] [U16] at `lib/src/domain/usecases/go_to_history_entry.dart`
- [X] T018 [US1] Generate `ReadWebHistory` use case [U17] at `lib/src/domain/usecases/read_web_history.dart`
- [X] T019 [US1] Generate `ReloadFromOrigin` use case [U18] at `lib/src/domain/usecases/reload_from_origin.dart`
- [X] T020 [US1] Implement the three operations in `HostWebViewAdapter` [U21] [U22] [U23] [U24] [U28] at `lib/src/data/platforms/host_webview_adapter.dart`
- [X] T021 [US1] Implement the three channel ops in `MethodChannelWebViewContentHost` [U29] [U30] [U31] at `lib/src/data/platforms/channel/method_channel_webview_content_host.dart`
- [X] T022 [US1] Add `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin` to `WebViewController` [U35] [U36] [U37] [U38] [U39] [U41] at `lib/src/presentation/webview/webview_controller.dart`
- [X] T023 [US1] Write failing adapter contract test for the three operations [A15] [A17] at `test/data/platforms/macos/macos_adapter_contract_test.dart`
- [X] T024 [US1] Implement `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin` in the macOS host at `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`

**Checkpoint**: US1 is independently demonstrable against the fake port.

---

## Phase 4: User Story 2 - Page Metadata (Priority: P1)

**Goal**: one atomic snapshot of URL, original URL, title, progress, loading and secure content.

**Independent Test**: A populated snapshot round-trips every field; an empty page yields documented defaults; a port failure stays typed.

- [X] T025 [P] [US2] Write failing invariants test for `PageInfo` [U7] [U8] [U9] at `test/domain/entities/page_info/page_info_invariants_test.dart`
- [X] T026 [US2] Write failing use-case test `read_page_info` [U19] [U20] at `test/domain/usecases/read_page_info_test.dart`
- [X] T027 [US2] Write failing controller and acceptance tests for page metadata [A6] [A7] [A8] [A9] [A10] [U40] at `test/presentation/webview/webview_controller_test.dart`
- [X] T028 [US2] Generate `ReadPageInfo` use case [U19] [U20] at `lib/src/domain/usecases/read_page_info.dart`
- [X] T029 [US2] Implement `readPageInfo` in `HostWebViewAdapter` [U25] at `lib/src/data/platforms/host_webview_adapter.dart`
- [X] T030 [US2] Implement `readPageInfo` in `MethodChannelWebViewContentHost` [U32] at `lib/src/data/platforms/channel/method_channel_webview_content_host.dart`
- [X] T031 [US2] Add `readPageInfo` to `WebViewController` [U40] at `lib/src/presentation/webview/webview_controller.dart`
- [X] T032 [US2] Extend the failing adapter contract test for `readPageInfo` [A15] [A17] at `test/data/platforms/macos/macos_adapter_contract_test.dart`
- [X] T033 [US2] Implement `readPageInfo` in the macOS host at `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`

**Checkpoint**: US2 delivers the metadata surface independently.

---

## Phase 5: User Story 3 - Live Page-State Events (Priority: P2)

**Goal**: typed title, URL and history events in engine order, stopping at disposal.

**Independent Test**: Push a scripted event sequence and assert the observed order and values; dispose and assert silence.

- [X] T034 [US3] Write failing event-mapping tests for the three new variants [U10] [U11] [U12] [U13] at `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart`
- [X] T035 [US3] Write failing controller tests for event order and post-disposal silence [A11] [A12] [A13] [A14] at `test/presentation/webview/webview_controller_events_test.dart`
- [X] T036 [US3] Handle the new variants in `WebViewController._onEvent` [U10] [U11] [U12] [U13] at `lib/src/presentation/webview/webview_controller.dart`
- [X] T037 [US3] Map the new event names in the channel envelope [U34] at `lib/src/data/datasources/webview_event_stream.dart`
- [X] T038 [US3] Forward KVO `title`/`url` and `didUpdateVisitedHistory` as events in the macOS host at `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`

**Checkpoint**: US3 makes the UI live without polling.

---

## Phase 6: User Story 4 - macOS Host Parity and Capability Honesty (Priority: P2)

**Goal**: the macOS adapter declares and passes every operation; every other adapter passes or fails typed.

**Independent Test**: The shared contract suite runs against all adapters; undeclared operations fail `unsupported`.

- [X] T039 [US4] Extend the shared adapter contract suite with the four operations [A15] [A16] at `test/helpers/platform_port_contract.dart`
- [X] T040 [US4] Write failing capability-descriptor test listing the four operations [U42] at `test/data/platforms/macos/macos_webview_adapter_test.dart`
- [X] T041 [US4] Declare the four operations in `macosWebViewCapabilities()` [U42] at `lib/src/data/platforms/macos/macos_webview_adapter.dart`
- [X] T042 [US4] Write failing unsupported-refusal test for adapters that do not declare an operation [A16] [U26] at `test/data/platforms/platform_adapter_selector_test.dart`
- [X] T043 [US4] Implement the typed `webview.unsupported` refusal in `HostWebViewAdapter` [U26] at `lib/src/data/platforms/host_webview_adapter.dart`
- [X] T044 [US4] Write failing native-failure mapping test [A18] [U27] at `test/data/platforms/native_error_mapping_test.dart`
- [X] T045 [US4] Validate the macOS example build with `cd example && flutter build macos --debug`

**Checkpoint**: All four stories are independently complete and the macOS host is honest.

---

## Phase 7: Polish & Cross-Cutting Concerns

- [X] T046 Run `flutter test --coverage --concurrency=2 && bash tool/check_coverage.sh` and close every uncovered line
- [X] T047 Run `flutter analyze` with zero warnings and zero errors
- [X] T048 Run `bash tool/check_provenance.sh` and the dependency-rule test
- [X] T049 Execute the `quickstart.md` scenarios and record the results
- [X] T050 Commit the feature and open the pull request
- [X] T051 Confirm every US1 acceptance behavior is green [A1] [A2] [A3] [A4] [A5] before closing US1
- [X] T052 Confirm every US2 acceptance behavior is green [A6] [A7] [A8] [A9] [A10] before closing US2
- [X] T053 Confirm every US3 acceptance behavior is green [A11] [A12] [A13] [A14] before closing US3
- [X] T054 Confirm every US4 acceptance behavior is green [A15] [A16] [A17] [A18] before closing US4

---

## Dependencies & Execution Order

- Setup (T001–T002) → Foundational (T003–T010) → US1 (T011–T024) → US2 (T025–T033) → US3 (T034–T038) → US4 (T039–T045) → Polish (T046–T054).
- US2 depends on the port extensions from T008; US3 depends on the event variants from T006; US4 depends on all operations existing.
- Within each story, every test task precedes its implementation task.

## Parallel Execution Examples

- T011 + T012 run together (different entity test files).
- T025 runs while T026 is being written (different files).
- T039 and T042 touch different test files and can run together.

## Implementation Strategy

**MVP first**: deliver US1 (history navigation) end-to-end on macOS, then US2 (metadata), then the event layer (US3) and the host-parity matrix (US4).
