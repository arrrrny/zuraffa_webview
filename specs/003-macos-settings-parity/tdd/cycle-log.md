# Cycle Log: macOS Settings Parity

Append only. Newest last. Every entry's `red` block is the evidence that the test
existed and failed before the implementation.

## Baseline

- suite: `flutter test --concurrency=2` -> 496 passed, 26 skipped, 0 failed
- commit: `5300049`
- recorded: cycle 0, before any change

## Cycle 1: A1 a created view with a custom user agent sends it to the host

- test: `test/acceptance/settings_acceptance_test.dart::A1 a created view with a custom user agent sends it to the host` (new)
- red: passed on first run (existing passthrough already delivered the setting), so the
  deliberate-mutant check was applied: `lib/src/data/platforms/host_webview_adapter.dart:141`
  changed `settingsJson: settings.valueOrNull!` to `settingsJson: '{}'` ->
  `00:00 +0 -1: Some tests failed` (A1). Mutant restored exactly; file diff empty.
- green: no production change needed; the existing policy resolution + passthrough at
  `host_webview_adapter.dart:137-141` delivers the user agent. Suite baseline stays green.
- refactor: none
- commit: pending

## Cycle 2: A2 a created view with JavaScript disabled sends it to the host

- test: `test/acceptance/settings_acceptance_test.dart::A2 ...` (new)
- red: passed on first run; deliberate mutant at `host_webview_adapter.dart:141`
  (`settingsJson: '{}'`) -> A2 failed. Mutant restored exactly; diff empty.
- green: no production change; existing passthrough delivers the flag.
- refactor: none
- commit: pending
