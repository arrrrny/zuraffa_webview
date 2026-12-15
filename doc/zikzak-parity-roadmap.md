# Parity Roadmap with `zikzak_inappwebview` & v8 Transition Plan

**Updated**: 2026-12-15  
**Reference**: `arrrrny/zikzak_inappwebview` monorepo (`6.7.1`).  
**Target**: `zuraffa_webview` `8.0.0-dev.38+` -> `zuraffa_core ^8.0.0-dev.40` / `zorphy ^3.9.1` / `zuraffa_codegen ^8.0.0-dev.42`.  
**Related**: [`v8-transition-implementation-plan.md`](./v8-transition-implementation-plan.md) | [`zikzak-parity-gap-analysis.md`](./zikzak-parity-gap-analysis.md)

## Goal

Make `zuraffa_webview` the complete v8 replacement for `zikzak_inappwebview` across `zik_zak` and `dart_web_scraper` — delivering the same user-facing capability set on a clean Zuraffa 8 / Zorphy 3 architecture while retiring `zikzak_inappwebview` in two explicit phases:

- **Phase 1 (`zik_zak#1069`)**: Replace all headless/background scraping (`dart_web_scraper` + `dart_web_scraper_flutter` v8 over `zuraffa_webview`) so `dart_web_scraper` carries **zero** `zikzak_inappwebview` dependency.
- **Phase 2 (`zik_zak#1072` -> `#1071`)**: Close iOS & Android interactive parity so `zik_zak` retires `ZikZakInAppWebViewAdapter` and drops `zikzak_inappwebview` completely.

Compatibility is at the **capability** level, not the API level: the public API stays the typed, use-case-driven Zuraffa surface (constitution: no backward compatibility with `zikzak_inappwebview` is required or attempted).

## Evidence base (`master` 2026-12-15)

| Measure | `zikzak_inappwebview` (6.7.1) | `zuraffa_webview` (`master`, post-PR #39) |
| --- | --- | --- |
| macOS native host | ~10,274 Swift lines across ~80 files | 4,016 Swift lines (`ZuraffaWebviewPlugin.swift`) |
| Port / controller surface | ~112 public methods | 88 `WebViewPlatformPort` operations; 52 generated use cases |
| Platform parity | Android, iOS, macOS, Web, Windows, Linux, OHOS | macOS near-complete (87/88 ops); iOS & Android partial (per `doc/platform-parity.md` on `master`) |
| Core v8 adoption | v7 / imperative plugin | `ZfaDurableUseCase` + `requestNonce` on all 52 ops; `WebViewModule` not yet wired to `ZfaReactionBus`/`ZfaPool`/`ZfaStore` |

## Capability matrix (Post-Specs 002–014)

Legend: **Y** complete, **P** partial, **N** absent.

| Area | macOS (`master`) | iOS (`master`) | Android (`master`) | Next Spec |
| --- | --- | --- | --- | --- |
| Embedded view + platform view + keep-alive/input | Y (012) | P | P | 020B |
| Headless view + live cap | Y (009) | Y (`createHeadlessView`) | Y (`createHeadlessView`) | 018 (`ZfaPool`) |
| In-app browser window/chrome | Y (009) | Y | Y | 018 |
| Navigation: URL/file/data/POST/goTo/history | Y (002) | P (`goToHistoryEntry`/`readWebHistory`/`reloadFromOrigin` missing) | P (same) | 020B |
| Page state: title/url/progress/canGoBack/canGoForward | Y (002) | P (`readPageInfo` missing) | P (`readPageInfo` missing) | 020B |
| Settings applied to native WebView | Y (003) | P | P | 017 (`ZorphyPatch`) |
| JavaScript evaluation + user scripts + CSS/JS injection | Y (004) | P (no web message channel) | P (no web message channel) | 020B |
| Network capture + JS bridge handlers | Y (001/004) | Y | N (`startCapture`/`registerBridgeHandler` missing) | **020A** |
| Cookies + Web storage + profiles/incognito | Y (005) | P (no origin storage queries) | P (no origin storage queries) | 020B |
| UI delegate: dialogs, console, file chooser, permissions, fullscreen, download, content blockers | Y (006) | N | N | 020B |
| Auth: HTTP auth, client cert, server trust, SSL | Y (007) | N | N | 020B |
| Media capture, print, PDF, screenshot, archive, find-in-page | Y (008) | N | N | 020B |
| Platform services (proxy, credential DB, localhost, SW, tracing, web-auth, print jobs) | Y (010) | N | N | 020B |
| Passkeys, web notifications | Y (011) | N | N | 020B |
| Windows / Linux hosts | — | — | — | 014 (merged baseline; deferred) |

## Completed Specs (`001`–`014`, Merged on `master`)

| # | Slug | Status (`master`) | PR |
| --- | --- | --- | --- |
| 001 | `webview-platform-core` | Merged | #1, #7 |
| 002 | `macos-navigation-history-parity` | Merged | #13 |
| 003 | `macos-settings-parity` | Merged (`003-macos-settings-parity` open locally; PR #27 merged on `master`) | #27 |
| 004 | `macos-javascript-messaging-parity` | Merged | #28 |
| 005 | `macos-cookie-storage-profile-parity` | Merged | #26 |
| 006 | `macos-ui-delegate-events` | Merged | #38 |
| 007 | `macos-authentication-security` | Merged | #37 |
| 008 | `macos-media-print-capture` | Merged | #36 |
| 009 | `macos-browser-headless-parity` | Merged | #35 |
| 010 | `macos-platform-services` | Merged | #34 |
| 011 | `macos-passkeys-notifications` | Merged | #33 |
| 012 | `macos-embedding-input-ux` | Merged | #32 |
| 013 | `cross-platform-parity-contract` | Merged | #31 |
| 014 | `windows-linux-hosts` | Merged (baseline; deferred) | #30 |

## Next Phase — v8 Architecture Maximization & Mobile Cutover (`015`–`021`)

See [`v8-transition-implementation-plan.md`](./v8-transition-implementation-plan.md) for the full specification and cross-repo GitHub dependency graph.

| # | Slug | GitHub Issue | Scope | Priority |
| --- | --- | --- | --- | --- |
| 015 | `v8-toolchain-lockstep-alignment` | [`#40`](https://github.com/arrrrny/zuraffa_webview/issues/40) | Lockstep `zuraffa_core ^8.0.0-dev.40` / `zorphy ^3.9.1` / `zuraffa_codegen ^8.0.0-dev.42`, retire all 6 closed workarounds, add `.zfa.json` + `zfa proof check` + `zfa doctor --strict` | P0 |
| 016 | `ephemeral-stream-sync-usecases` | [`#41`](https://github.com/arrrrny/zuraffa_webview/issues/41) | Regenerate ephemeral commands/reads as `ZfaUseCase` (delete `requestNonce`), add `ZfaStreamUseCase` (events/capture/downloads) and `ZfaSyncUseCase`, reserve `ZfaDurableUseCase` for crash-resumable jobs | P0 |
| 017 | `zorphy-v3-redaction-patch-entities` | [`#42`](https://github.com/arrrrny/zuraffa_webview/issues/42) | `@ZorphyRedacted()` on secrets, `ZorphyPatch<WebViewSettings>` + `PatchDraft`, composite `@ZorphyEntity` keys + `schemaVersion`/`migrateWire`, accurate `replaySafe` + `@ZorphyMock` | P1 |
| 018 | `zuraffa-core-module-pool-store-pipeline` | [`#45`](https://github.com/arrrrny/zuraffa_webview/issues/45) | `WebViewModule extends ZfaModule`, `ZfaChainedFailureClassifier` (`NetworkFailureReason`), `ZfaReactionBus` cleanup, `ZfaPool` replacing `HeadlessInstanceRegistry`, `ZfaStore` + `zfaStoreIndex`, `ZfaPipeline` middlewares, `ClockService`/`RandomIdService`/`SessionService` | P1 |
| 019 | `reactive-controller-and-six-plane-proofs` | [`#46`](https://github.com/arrrrny/zuraffa_webview/issues/46) | `WebViewController extends ZfaController` (`ZfaSignal`/`ZfaComputed`/`AsyncSlice`) + `ZfaSignalLeakDetector`; adopt `ZfaVirtualClock`, `ZfaBoundaryFuzzRunner`, `MockScenarioPolicy`, `FaultInjectingStoreAdapter`, `zuraffa_mutation_gate` | P1 |
| 020 | `mobile-parity-and-dws-browser-transport` | [`#43`](https://github.com/arrrrny/zuraffa_webview/issues/43) (20A), [`#47`](https://github.com/arrrrny/zuraffa_webview/issues/47) (20B) | **20A (Phase 1)**: Android capture/bridge + v8 `dart_web_scraper_flutter` ([`dart_web_scraper#510`](https://github.com/arrrrny/dart_web_scraper/issues/510)) for `zik_zak#1069`. **20B (Phase 2)**: iOS & Android interactive parity + `SessionService` bridge for `zik_zak#1072`/`#1071` | P0 |
| 021 | `sip-cli-and-hooksman-release-dx` | [`#44`](https://github.com/arrrrny/zuraffa_webview/issues/44) | `sip_cli` (`scripts.yaml`) + `hooksman` (`hooks/`) unified plugin/example gates, provenance/coverage hooks, and fleet clean-checkout release gate (paired with [`dart_web_scraper#511`](https://github.com/arrrrny/dart_web_scraper/issues/511)) | P1 |

## Delivery rules per spec

1. `/skill:speckit-specify` creates the branch, `spec.md`, and the quality checklist.
2. `/skill:spec-whole` drives plan -> tasks -> TDD plan -> red-green loop -> non-behavior implementation -> TDD verification.
3. The constitution gates apply: generated Zorphy entities, generated Zuraffa use cases, 100% line coverage of hand-written Dart, `zfa proof check`, dependency and provenance checks.
4. A spec is PR-ready only when the suite is green, coverage passes, and macOS/iOS/Android example builds pass where touched.
5. One PR per spec, linked to the spec directory.
