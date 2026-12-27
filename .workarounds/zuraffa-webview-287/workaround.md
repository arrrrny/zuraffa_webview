# Workaround: `zuraffa_webview` #287 — non-public types in public port signatures

- **Slug**: `zuraffa-webview-287`
- **Opened issue**: https://github.com/arrrrny/zuraffa_webview/issues/287
- **Opened by**: `package-example-build` (EXAMPLE_PLAN.md §6)
- **Status**: ACTIVE (upstream issue OPEN, decision pending)

## Why (misfire + root cause)

`dart run api_summary --check` is red on master because the public
`WebViewPlatformPort` interface names non-exported types:

- `SweptStoresResult` (`src/domain/entities/swept_stores_result/swept_stores_result.dart`)
- `ApplySettingsIntent` (`src/domain/intents/apply_settings_intent.dart`)
- `SweepOrphanedStoresIntent` (`src/domain/intents/sweep_orphaned_stores_intent.dart`)

(#287 lists 16 such types across two groups: 9 public-named-but-unexported and
7 `_`-private implementation details. This workaround only touches the three
the fake port/host must implement.)

Until the owner decides (#287 options A/B/C) and either completes the barrel
(option A) or records a scoped opt-out (option B), any test double that
implements `WebViewPlatformPort` cannot reference those types through the
public barrel alone. The example's fakes therefore import them from `src/`.

## What (exact files / symbols changed)

- `example/test/support/fake_port.dart` — added imports of
  `swept_stores_result.dart`, `apply_settings_intent.dart`,
  `sweep_orphaned_stores_intent.dart` from `package:zuraffa_webview/src/...`
  so `FakeWebViewPlatform implements WebViewPlatformPort` compiles.
- `example/test/support/fake_host.dart` — same treatment for the
  `WebViewContentHost`/bridge types the fake host implements.

No production `lib/` code is modified. The imports are test-only.

## Proper implementation plan (once #287 is decided)

1. Owner picks #287 option A (barrel completion — export the 9 public-named
   types from `zuraffa_webview.dart`) or B (scoped `allowNonPublicTypes`
   opt-out limited to the 7 `_`-private details).
2. If A: add the exports, then drop the `src/` imports in
   `fake_port.dart` / `fake_host.dart` and switch them to the public barrel.
3. If B: record the scoped opt-out, then drop the `src/` imports the same way.
4. Delete this workaround and its inline markers; land the proper import.

## Exit criteria

- #287 resolved with a recorded decision (A or B).
- `fake_port.dart` / `fake_host.dart` implement `WebViewPlatformPort` using
  only the public barrel (no `src/` imports).
- Zero `WORKAROUND(...287...)` markers remain; `.workarounds/zuraffa-webview-287/`
  removed via `/skill:workaround-whole zuraffa-webview-287`.
- `flutter analyze --fatal-infos` and the full example suite still green.