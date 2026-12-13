# Implementation Plan: WebView Platform Core

**Branch**: `001-webview-platform-core` | **Date**: 2026-12-12 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/001-webview-platform-core/spec.md`

## Summary

Build the first delivery of `zuraffa_webview`: a six-platform Flutter WebView plugin whose
domain model, intents, repositories and use cases are generated from Zorphy 3.x and Zuraffa 8
descriptors, and whose every platform engine sits behind one `WebViewPlatformPort`.

The technical approach: a single Flutter plugin package (Dart core plus per-platform native
hosts) organized in Clean Architecture layers. The domain declares Zorphy entities and intent
archetypes only; the application layer is a set of generated `ZfaUseCase` subclasses; the data
layer implements the generated repository over the one port; the platform adapters are thin,
injected-channel implementations of that port, each with a capability descriptor. Presentation
is a Flutter widget and a controller facade that dispatch use cases. Every layer is testable on
the Dart VM with hand-written fakes; native hosts are the only un-coverable edge.

## Technical Context

**Language/Version**: Dart 3.14, Flutter 3.50.1 (the `environment` floor is pinned by the resolved
dependency set; it is lowered only if a resolution proves a lower floor)

**Primary Dependencies**: `zuraffa_core` 8.0.0-dev.27 (runtime kernel: `ZfaUseCase`,
`AppFailure`, `Result`, `ZfaContext`), `zuraffa_flutter` 8.0.0-dev.22 (Flutter bridges),
`zuraffa_ui` 0.3.1 (skins), `zorphy`/`zorphy_annotation` 3.6.0 (entity generation),
`plugin_platform_interface` 2.x (adapter registration), `web` 1.x (web adapter),
`meta` 1.19 (annotations)

**Storage**: Platform-owned cookie jars and web storage (read/written through the port); an
in-memory bounded ring buffer for network capture. No database of our own.

**Testing**: `flutter_test`; coverage via `flutter test --coverage` (lcov); no mutation-testing
tool is present, so the audit uses deliberate mutants; the acceptance layer is
`example/integration_test` on a device/simulator

**Target Platform**: Flutter plugin for Android (API 24+), iOS (15+), macOS (12+), Web,
Windows 10+ (WebView2), Linux (WPE WebKit 2.50+)

**Project Type**: Flutter plugin library with native hosts and an example application

**Performance Goals**: Platform commands never block the UI isolate; every long-lived buffer is
bounded (capture ring, bridge payloads, script results); a headless instance cap is enforced;
disposal returns the live-instance count to zero.

**Constraints**: The full unit and contract suite runs with zero native code, zero devices, and
zero network; tests are deterministic (injected clock, no real timers); sensitive values are
redacted from every event and log; every raw platform failure maps to a typed `AppFailure`.

**Scale/Scope**: One platform port, six adapters, ~50 public operations, 14 entity families,
8 prioritized user stories (P1–P4).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Gate | Principle | Pre-research verdict | Post-design verdict |
| --- | --- | --- | --- |
| G1 | I. Generated Domain Model | PASS — all entity work goes through `zfa entity create` | PASS — data model lists only Zorphy archetypes |
| G2 | II. Use-Case Centric Delivery | PASS — behavior work goes through `zfa make usecase` | PASS — every operation is a use case over an intent |
| G3 | III. Clean Architecture and SOLID | PASS — one port owns platform access | PASS — dependency direction recorded in the structure |
| G4 | IV. Test-First, 100% Coverage | PASS — TDD profile verified | PASS — coverage strategy in research R4 |
| G5 | V. Typed Failure Taxonomy | PASS — `AppFailure` is the only failure type | PASS — contracts define the mapping |
| G6 | VI. Platform Isolation | PASS — adapters behind one port | PASS — contract suite per adapter |
| G7 | VII. Upstream-First Misfire Protocol | PASS — two issues already filed (#2428, #491) | PASS |
| G8 | VIII. Observable, Bounded, Private | PASS — caps and redaction are requirements | PASS |

No violations require justification (Complexity Tracking stays empty).

## Project Structure

### Documentation (this feature)

```text
specs/001-webview-platform-core/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
│   ├── public-api.md
│   ├── platform-port.md
│   └── bridge-protocol.md
└── tasks.md             # Phase 2 output (/skill:speckit-tasks)
```

### Source Code (repository root)

```text
lib/
├── zuraffa_webview.dart              # public barrel (app-facing API)
└── src/
    ├── domain/
    │   ├── ports/
    │   │   └── webview_platform_port.dart  # inward-facing platform abstraction
    │   ├── usecases/               # Zuraffa-generated use cases (its convention)
    │   ├── entities/               # Zorphy-generated only (one folder per family)
    │   │   ├── cookie/
    │   │   ├── webview_settings/
    │   │   ├── webview_request/
    │   │   ├── webview_event/       # @ZorphyUnion lifecycle events
    │   │   ├── web_resource_error/
    │   │   ├── navigation_state/
    │   │   ├── javascript_result/
    │   │   ├── user_script/
    │   │   ├── bridge_message/
    │   │   ├── captured_exchange/
    │   │   ├── interception_rule/
    │   │   ├── platform_capabilities/
    │   │   ├── browser_chrome_options/
    │   │   └── webview_handle/
    │   ├── intents/                 # Zorphy intent archetypes, one per use case
    │   └── repositories/
    │       └── webview_repository.dart   # generated interface over the port
    ├── data/
    │   ├── datasources/
    │   │   └── webview_channel_envelope.dart  # typed request/response envelope
    │   ├── repositories/
    │   │   └── data_webview_repository.dart   # generated implementation over the port
    │   └── platforms/
    │       ├── android/
    │       ├── ios/
    │       ├── macos/
    │       ├── web/
    │       ├── windows/
    │       └── linux/
    ├── presentation/
    │   ├── webview/
    │   │   ├── webview_widget.dart
    │   │   └── webview_controller.dart
    │   └── browser/
    │       └── in_app_browser.dart
    └── di/
        └── webview_module.dart

android/  ios/  macos/  web/  windows/  linux/     # native hosts (hand-written, per-platform norm)
test/
├── domain/            # entity invariants
├── application/       # use cases over fakes
├── data/              # port contract suite, adapter tests, envelope tests
├── presentation/      # widget and controller tests
└── helpers/           # hand-written fakes/builders shared by the suite
example/
└── integration_test/  # acceptance layer on a device/simulator
```

**Structure Decision**: One Flutter plugin package at the repository root, with Clean Architecture
folders. A federated monorepo (as the predecessor project used) was rejected: it multiplies pub
roots, splits coverage across packages, and weakens the "one port, one contract suite" guarantee.
It can be split later if a platform needs an independent release cadence. The example app remains
the only second pub root, and it exists only for acceptance tests.

## Complexity Tracking

No constitution violations.
