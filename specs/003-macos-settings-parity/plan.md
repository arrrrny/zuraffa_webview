# Implementation Plan: macOS Settings Parity

**Branch**: `003-macos-settings-parity` | **Date**: 2026-12-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/003-macos-settings-parity/spec.md`

## Summary

Expand the settings surface from 11 hand-picked fields to the reference's full
shared settings model, with documented defaults, validation, runtime diffing,
and an explicit applied/unsupported report. The macOS host maps every setting it
can honor onto `WKWebViewConfiguration` / `WKWebView`; the rest are reported by
name. The technical approach keeps the domain model Zorphy-generated, the
mapping behind the platform port, and proves completeness with a
classification test that walks every field.

## Technical Context

**Language/Version**: Dart 3.x (Flutter 3.50.1+), Swift 5.x for the macOS host
**Primary Dependencies**: `zuraffa_core` 8.0.0-dev.38, `zorphy` 3.8.2,
`zuraffa_codegen` 8.0.0-dev.27 (pinned per `TOOLCHAIN.md`)
**Storage**: N/A (settings are in-memory per view; persistence is the app's job)
**Testing**: `flutter test --concurrency=2`, `flutter test --coverage` +
`tool/check_coverage.sh` (100% of hand-written Dart), analyzer, provenance
**Target Platform**: macOS first (Swift host), with the platform-neutral model
shared by Android, iOS, Web, Windows, Linux
**Project Type**: Flutter plugin library
**Performance Goals**: Applying a settings profile is O(number of changed
fields); a full profile apply completes within one platform round-trip
**Constraints**: No native code or devices required for the unit suite; no
setting may be silently dropped; creation-only settings must be reported, not
faked
**Scale/Scope**: 154 shared settings fields, 4 settings concerns per view
(create, update, read effective, validate), 1 macOS host mapping

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Gate | Status |
| --- | --- | --- |
| I. Generated domain model | Settings and report types are Zorphy entities; no hand-written entity | PASS (planned: `zfa entity create` + build_runner) |
| II. Use-case-centric delivery | Apply/read settings are Zuraffa use cases; no hand-written application layer | PASS (extend the existing `ApplySettings` use case) |
| III. Clean architecture | Mapping lives in the macOS/data adapter; domain imports no platform library | PASS (port owns the operation) |
| IV. Test-first, 100% coverage | Every behavior red first; hand-written Dart 100% | PASS (enforced by `/skill:speckit-tdd-run`) |
| V. Typed failure taxonomy | Invalid settings and unsupported settings are typed, never raw exceptions | PASS (validation errors + unsupported report) |
| VI. Platform isolation | One port; capability descriptor declares support | PASS (existing `WebViewPlatformPort`) |
| VII. Upstream-first misfire | Any `zfa`/`zorphy` limitation is reported upstream first | PASS (process, not code) |
| VIII. Observable, bounded, private | Settings reports redact no sensitive values but are bounded | PASS |

No violations; no complexity justification needed.

## Project Structure

### Documentation (this feature)

```text
specs/003-macos-settings-parity/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   └── settings-port.md
├── tdd/
│   ├── test-list.md
│   └── cycle-log.md
└── tasks.md
```

### Source Code (repository root)

```text
lib/src/
├── domain/
│   ├── entities/
│   │   ├── web_view_settings/          # extended Zorphy settings entity
│   │   ├── effective_settings/         # requested vs applied vs unsupported
│   │   └── settings_report/           # per-field outcome
│   ├── intents/
│   │   ├── apply_settings_intent.dart  # exists
│   │   └── read_effective_settings_intent.dart
│   ├── ports/
│   │   └── webview_platform_port.dart  # add readEffectiveSettings
│   └── usecases/                      # generated only
├── data/platforms/
│   ├── host_webview_adapter.dart      # apply + report
│   ├── macos/macos_webview_adapter.dart
│   └── channel/method_channel_webview_content_host.dart
└── presentation/webview/              # controller surface

macos/zuraffa_webview/Sources/zuraffa_webview/
└── ZuraffaWebviewPlugin.swift         # WKWebViewConfiguration mapping

test/
├── domain/entities/web_view_settings/
├── data/platforms/
└── presentation/webview/
```

**Structure Decision**: Single Flutter plugin package with the existing Clean
Architecture layout. The settings model is domain; the mapping table is data;
the host is Swift. No new top-level projects.

## Complexity Tracking

No constitution violations.
