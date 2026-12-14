# Tasks: macOS Settings Parity

**Input**: Design documents from `/specs/003-macos-settings-parity/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/settings-port.md, quickstart.md

**Tests**: REQUIRED. The constitution (IV) mandates test-first delivery with 100% line coverage of hand-written Dart.

**Organization**: Tasks are grouped by user story so each story is independently implementable and testable.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: US1, US2, US3 or US4
- Every task names its exact file path.

## Path Conventions

Single Flutter plugin package: `lib/`, `test/`, `macos/`, `specs/003-macos-settings-parity/`.

---

## Phase 1: Setup

**Purpose**: Confirm the baseline before any change.

- [ ] T001 Run `flutter test --concurrency=2` on branch `003-macos-settings-parity` and record the green baseline in `specs/003-macos-settings-parity/tdd/cycle-log.md`
- [ ] T002 [P] Confirm the pinned toolchain per `TOOLCHAIN.md` (`PATH="$HOME/.pub-cache/bin:$PATH" zfa --version`)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The vocabulary every story shares.

**⚠️ CRITICAL**: No user story work starts until this phase completes.

- [X] T003 [P] Extract the reference settings inventory (field name, type, default, platform note) from `~/Developer/zikzak_inappwebview/zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart` into `specs/003-macos-settings-parity/settings-inventory.md`
- [X] T004 [P] Record the macOS mutability classification (runtime / creation-only / unsupported + reason) per field in `specs/003-macos-settings-parity/settings-macos-matrix.md`
- [ ] T005 Extend `WebViewSettings` with the full field set via `zfa entity create` and `dart run build_runner build` at `lib/src/domain/entities/web_view_settings/web_view_settings.dart` (keep the existing 11 fields untouched)
- [ ] T006 Generate `UnsupportedSetting`, `SettingsReport` and `EffectiveSettings` entities at `lib/src/domain/entities/settings_report/` and `lib/src/domain/entities/effective_settings/`
- [ ] T007 Generate `ReadEffectiveSettingsIntent` at `lib/src/domain/intents/read_effective_settings_intent.dart`
- [ ] T008 Generate the `ReadEffectiveSettings` use case with `zfa make` at `lib/src/domain/usecases/read_effective_settings.dart`
- [ ] T009 Extend `WebViewPlatformPort` with `readEffectiveSettings` at `lib/src/domain/ports/webview_platform_port.dart` (contract in `specs/003-macos-settings-parity/contracts/settings-port.md`)
- [ ] T010 Extend `WebViewContentHost` with `readEffectiveSettings` at `lib/src/data/platforms/webview_content_host.dart`
- [ ] T011 Implement `readEffectiveSettings` in `HostWebViewAdapter` at `lib/src/data/platforms/host_webview_adapter.dart`
- [ ] T012 Implement the `readEffectiveSettings` channel op in `MethodChannelWebViewContentHost` at `lib/src/data/platforms/channel/method_channel_webview_content_host.dart`
- [ ] T013 Add the Swift applier dispatch skeleton (per-setting closures, report assembly) in `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`
- [ ] T014 Export the new entities, intent and use case from `lib/zuraffa_webview.dart`

**Checkpoint**: The settings vocabulary exists end to end; stories can start.

---

## Phase 3: User Story 1 - Apply a complete settings profile at creation (Priority: P1) 🎯 MVP

**Goal**: A full profile takes effect when the view is created; unsupported fields are reported by name.

**Independent Test**: Create a view with JavaScript disabled and a custom user agent; read back and assert both applied and unsupported fields reported.

### Tests first (must be observed failing)

- [ ] T015 [P] [US1] [U1] [U4] Write the defaults parity test comparing every field default with the recorded reference default at `test/domain/entities/web_view_settings/settings_defaults_test.dart`
- [ ] T016 [P] [US1] [U2] [U13] Write the full-profile serialization round-trip test at `test/domain/entities/web_view_settings/settings_roundtrip_test.dart`
- [ ] T017 [US1] [A1] [A2] [A3] [U21] Write the create-time apply test (JavaScript off, custom user agent, unsupported field reported) at `test/data/platforms/host_webview_adapter_test.dart`
- [ ] T018 [US1] [U32] [U33] Write the channel envelope test for the applySettings report shape at `test/data/platforms/channel/method_channel_web_content_host_test.dart`

### Implementation

- [ ] T019 [US1] [U14] [U18] Encode the macOS classification table (one entry per field, exactly once) at `lib/src/data/platforms/macos/settings_macos_matrix.dart`
- [ ] T020 [US1] Map creation-time settings onto `WKWebViewConfiguration` in `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`
- [ ] T021 [US1] [U19] [U20] Build the typed `SettingsReport` from the native reply at `lib/src/data/platforms/host_webview_adapter.dart`
- [ ] T022 [US1] [U21] Apply the settings profile in the `createView` path at `lib/src/data/platforms/host_webview_adapter.dart`

**Checkpoint**: US1 is independently demonstrable against the fake host.

---

## Phase 4: User Story 2 - Update settings at runtime (Priority: P1)

**Goal**: Runtime changes apply as a diff; creation-only fields are reported; loads are not cancelled.

**Independent Test**: Change the user agent on a live view (applied), change a creation-only field (reported immutable), keep a pending load alive.

### Tests first

- [ ] T023 [P] [US2] [A5] [U22] [U23] Write the runtime-diff test (only changed fields sent, user agent applied) at `test/domain/usecases/apply_settings_test.dart`
- [ ] T024 [P] [US2] [A6] [U16] [U25] Write the creation-only-reported-immutable test at `test/data/platforms/host_webview_adapter_test.dart`
- [ ] T025 [US2] [A7] [U26] Write the in-flight-load-not-cancelled test at `test/presentation/webview/webview_controller_test.dart`

### Implementation

- [ ] T026 [US2] [U22] [U23] Implement the settings diff (requested vs current) at `lib/src/domain/entities/web_view_settings/settings_diff.dart`
- [ ] T027 [US2] Add Swift runtime appliers for every mutable field in `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`
- [ ] T028 [US2] [U24] Merge applied values into the per-view effective settings at `lib/src/data/platforms/host_webview_adapter.dart`

**Checkpoint**: US1 and US2 both work independently.

---

## Phase 5: User Story 3 - Read back the effective settings (Priority: P2)

**Goal**: The app can read requested vs applied vs unsupported for a live view.

**Independent Test**: Read after creation and after a runtime change; read on a disposed view.

### Tests first

- [ ] T029 [P] [US3] [U28] Write the read-after-create test at `test/data/platforms/host_webview_adapter_test.dart`
- [ ] T030 [P] [US3] [U29] Write the read-after-update test at `test/data/platforms/host_webview_adapter_test.dart`
- [ ] T031 [US3] [U30] Write the disposed-read typed-failure test at `test/data/platforms/host_webview_adapter_test.dart`

### Implementation

- [ ] T032 [US3] [U28] [U29] Track effective settings per view handle at `lib/src/data/platforms/host_webview_adapter.dart`
- [ ] T033 [US3] [U34] Implement the native `readEffectiveSettings` reply in `macos/zuraffa_webview/Sources/zuraffa_webview/ZuraffaWebviewPlugin.swift`
- [ ] T034 [US3] [A8] [A9] Expose `readEffectiveSettings` on the controller at `lib/src/presentation/webview/webview_controller.dart`

**Checkpoint**: All three surface stories work independently.

---

## Phase 6: User Story 4 - Validation and platform defaults (Priority: P2)

**Goal**: Invalid values are rejected with one typed error naming every bad field; omitted values use documented defaults.

**Independent Test**: Submit an out-of-range number and an unknown enum; assert one error naming both.

### Tests first

- [ ] T035 [P] [US4] [A10] [U7] [U8] Write the out-of-range validation test at `test/domain/entities/web_view_settings/settings_validation_test.dart`
- [ ] T036 [P] [US4] [A11] [U10] Write the unknown-enum validation test at `test/domain/entities/web_view_settings/settings_validation_test.dart`
- [ ] T037 [US4] [U11] Write the aggregated-error test (both fields named in one failure) at `test/domain/entities/web_view_settings/settings_validation_test.dart`
- [ ] T038 [US4] [A4] [U4] Write the omitted-platform-setting default test at `test/domain/entities/web_view_settings/settings_defaults_test.dart`

### Implementation

- [ ] T039 [US4] [U9] [U7] [U8] [U10] Implement the per-field validator registry at `lib/src/domain/entities/web_view_settings/settings_validation.dart`
- [ ] T040 [US4] [U11] Wire validation into the create and apply paths at `lib/src/data/platforms/host_webview_adapter.dart`
- [ ] T041 [US4] [U12] Implement conflict precedence and conflict reporting at `lib/src/domain/entities/web_view_settings/settings_validation.dart`

**Checkpoint**: Every story is independently functional.

---

## Phase 7: Polish & Cross-Cutting Concerns

- [ ] T042 Run `flutter test --coverage --concurrency=2 && bash tool/check_coverage.sh` and close every uncovered line
- [ ] T043 Run `flutter analyze` with zero warnings and zero errors
- [ ] T044 Run `bash tool/check_provenance.sh` and the dependency-rule test
- [ ] T045 Validate the macOS example build with `cd example && flutter build macos --debug`
- [ ] T046 Execute the `quickstart.md` scenarios and record the results in `specs/003-macos-settings-parity/tdd/cycle-log.md`
- [ ] T047 Update public API documentation for the settings entities and typed error codes in `doc/api/`
- [ ] T048 Commit the feature and open the pull request linked to issue #14

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: starts immediately.
- **Foundational (Phase 2)**: needs Setup; BLOCKS all stories.
- **US1 (Phase 3)**: needs Foundational.
- **US2 (Phase 4)**: needs Foundational and US1's apply path.
- **US3 (Phase 5)**: needs Foundational and US1.
- **US4 (Phase 6)**: needs Foundational; validation is used by US1/US2.
- **Polish (Phase 7)**: needs every story.

### User Story Dependencies

- **US1 (P1)**: independent after Foundational.
- **US2 (P1)**: integrates with US1's apply path.
- **US3 (P2)**: integrates with US1/US2 state.
- **US4 (P2)**: independent validators; wired into US1/US2.

### Parallel Opportunities

- T003 and T004 (different documents).
- T015 and T016 (different test files).
- T023 and T024 (different test files).
- T029 and T030 share a file, so they are sequential.
- T035 and T036 share a file, so they are sequential in practice.

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Setup → Foundational → US1.
2. **STOP and VALIDATE**: create-time apply with unsupported reporting.
3. US2 (runtime), then US3 (readback), then US4 (validation).

### Incremental Delivery

Each story ends green and independently demonstrable. The TDD loop (`/skill:speckit-tdd-run`) drives the behavior-marked tasks; `/skill:speckit-implement` covers scaffolding/wiring tasks.

---

## Notes

- Never hand-write entities; T005/T006/T007/T008 are generator tasks.
- Generated companions are excluded from the coverage gate.
- Commit after each green cycle.

---

## Phase 8: Acceptance verification (outer loop)

One task per acceptance criterion: the outer-loop test must be green before the
story counts as complete.

- [X] T049 [A1] Verify A1 through the controller: a custom user agent reaches the page
- [X] T050 [A2] Verify A2 through the controller: JavaScript disabled blocks page scripts
- [ ] T051 [A3] Verify A3 through the controller: an unsupported setting is reported by name
- [ ] T052 [A4] Verify A4 through the controller: no profile applies the documented defaults
- [ ] T053 [A5] Verify A5 through the controller: a runtime user-agent change takes effect
- [ ] T054 [A6] Verify A6 through the controller: a creation-only change reports immutable
- [ ] T055 [A7] Verify A7 through the controller: a settings change does not cancel a load
- [ ] T056 [A8] Verify A8 through the controller: effective settings after creation
- [ ] T057 [A9] Verify A9 through the controller: effective settings after a change
- [ ] T058 [A10] Verify A10 through the controller: out-of-range rejected typed
- [ ] T059 [A11] Verify A11 through the controller: unknown enum rejected typed
- [ ] T060 [A12] Verify A12 through the controller: an omitted setting uses its default

## Phase 9: Remaining inner-loop behaviors

- [ ] T061 [U3] Write the test that the existing 11 fields keep their names, defaults and semantics at `test/domain/entities/web_view_settings/web_view_settings_invariants_test.dart`
- [ ] T062 [U15] Write the test that a runtime-classified field is applied and reported at `test/data/platforms/macos/settings_macos_matrix_test.dart`
- [ ] T063 [U17] Write the test that an unsupported field is reported with a reason at `test/data/platforms/macos/settings_macos_matrix_test.dart`
- [ ] T064 [U31] Write the test that a host failure surfaces typed with its code at `test/data/platforms/host_webview_adapter_test.dart`
- [ ] T065 [U35] Write the test that a malformed settings reply becomes a typed failure at `test/data/platforms/channel/method_channel_web_content_host_test.dart`
