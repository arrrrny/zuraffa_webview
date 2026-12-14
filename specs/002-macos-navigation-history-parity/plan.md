# Implementation Plan: macOS Navigation and History Parity

**Branch**: `002-macos-navigation-history-parity` | **Date**: 2026-12-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/002-macos-navigation-history-parity/spec.md`

## Summary

Extend the existing clean-architecture WebView core with four navigation
behaviors the macOS reference implementation exposes: go to a history entry,
read the back-forward list, reload from origin, and read an atomic page-info
snapshot (current URL, original URL, title, progress, loading, secure content).
Add typed title/URL/history events to the existing event union. Implement the
macOS side against `WKWebView` and `WKBackForwardList`; every other adapter
either implements the operation or refuses it with a typed `unsupported`
failure.

The approach preserves the current architecture: Zorphy entities and intents,
Zuraffa-generated use cases, one platform port, host-backed adapters, and a
thin controller facade. `NavigationState` is deliberately unchanged; new
values live in new value objects to avoid a breaking ripple through the
existing 100%-covered suite.

## Technical Context

**Language/Version**: Dart 3.14, Flutter 3.50.1, Swift 5 (macOS host), Kotlin/Swift for other hosts

**Primary Dependencies**: `zuraffa_core` 8.0.0-dev.35, `zuraffa_codegen` 8.0.0-dev.27, `zorphy` 3.7.0, `plugin_platform_interface` 2.x, WebKit (`WKWebView`, `WKBackForwardList`)

**Storage**: none new; history and page info are read from the live engine

**Testing**: `flutter test --concurrency=2`; coverage via `flutter test --coverage`; macOS native validation via `flutter build macos` on the example

**Target Platform**: macOS 12+ first; the shared core stays platform-agnostic and other adapters declare support honestly

**Project Type**: Flutter plugin library with native hosts

**Performance Goals**: one engine read per metadata call; no polling; events forwarded as the engine emits them

**Constraints**: no new native dependency; 100% line coverage of hand-written Dart; no device required for the unit suite; disposed views fail typed

**Scale/Scope**: 4 new use cases, 4 new intents, 3 new entities, 3 new event variants, 4 port operations, 4 macOS native operations, 2 macOS delegate/KVO sources

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Gate | Principle | Pre-research verdict | Post-design verdict |
| --- | --- | --- | --- |
| G1 | I. Generated Domain Model | PASS — all entities/intents via `zfa` | PASS — data model lists Zorphy archetypes only |
| G2 | II. Use-Case Centric Delivery | PASS — four generated use cases | PASS — controller stays a thin dispatch facade |
| G3 | III. Clean Architecture and SOLID | PASS — operations extend the one port | PASS — no platform import enters domain/application |
| G4 | IV. Test-First, 100% Coverage | PASS — TDD profile verified | PASS — every behavior has a unit test on a fake port |
| G5 | V. Typed Failure Taxonomy | PASS — `AppFailure` only | PASS — invalid index, unsupported, disposed, native cause |
| G6 | VI. Platform Isolation | PASS — capability descriptor per adapter | PASS — contract suite runs against the macOS double |
| G7 | VII. Upstream-First Misfire Protocol | PASS — no known misfire | PASS |
| G8 | VIII. Observable, Bounded, Private | PASS — snapshots are bounded values | PASS — no new buffer; history list is engine-bounded |

No violations require justification (Complexity Tracking stays empty).

## Project Structure

### Documentation (this feature)

```text
specs/002-macos-navigation-history-parity/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/
│   ├── platform-port.md
│   └── public-api.md
├── tdd/                 # /skill:speckit-tdd-plan output
│   ├── test-list.md
│   └── cycle-log.md
└── tasks.md             # /skill:speckit-tasks output
```

### Source Code (repository root)

```text
lib/src/
├── domain/
│   ├── entities/
│   │   ├── web_history_entry/          # new Zorphy value object
│   │   ├── web_history/                # new Zorphy value object
│   │   ├── page_info/                  # new Zorphy value object
│   │   └── web_view_event/             # add 3 union variants
│   ├── intents/
│   │   ├── go_to_history_entry_intent.dart
│   │   ├── read_web_history_intent.dart
│   │   ├── reload_from_origin_intent.dart
│   │   └── read_page_info_intent.dart
│   ├── usecases/
│   │   ├── go_to_history_entry.dart
│   │   ├── read_web_history.dart
│   │   ├── reload_from_origin.dart
│   │   └── read_page_info.dart
│   └── ports/webview_platform_port.dart
├── data/
│   ├── platforms/host_webview_adapter.dart
│   ├── platforms/webview_content_host.dart
│   ├── platforms/channel/method_channel_webview_content_host.dart
│   └── platforms/macos/macos_webview_adapter.dart
└── presentation/webview/webview_controller.dart

macos/zuraffa_webview/Sources/zuraffa_webview/
└── ZuraffaWebviewPlugin.swift

test/
├── domain/entities/{web_history_entry,web_history,page_info}/
├── domain/usecases/{go_to_history_entry,read_web_history,reload_from_origin,read_page_info}_test.dart
├── data/platforms/macos/…
├── data/platforms/host_webview_adapter_test.dart
└── presentation/webview/webview_controller_test.dart
```

**Structure Decision**: Extend the existing single-plugin layout. New domain
values are one folder per family; new behaviors follow the existing
intent/use-case pairs; the macOS host stays in the one Swift plugin file.
