# TDD Cycle Log: macOS Settings Parity

Commands run from the repository root with `--concurrency=2` (fleet guard).
Each cycle records the failing evidence first, then the passing run.

## Cycle 1 — closed enumerations on list-valued settings

- **Behavior**: `SettingDescriptor.validate` rejects an unknown element of a
  closed enumeration list (U09).
- **red**: `flutter test test/tmp_debug_test.dart` →
  `UnexpectedFailure(message: invalid setting "dataDetectorTypes": must be one of NONE, PHONE_NUMBER, …)`
  on the second creation. The default `['NONE']` failed because the allowed
  values were compared against the whole list instead of its elements.
- **change**: validate every element of a list against `allowedValues`.
- **green**: `00:00 +1: All tests passed!` (debug probe);
  `flutter test --concurrency=2 test/data/datasources/web_view_settings_catalog_test.dart`
  green.

## Cycle 2 — runtime settings split

- **Behavior**: at runtime a creation-only setting is reported as ignored and
  is not sent; a runtime-mutable one is applied (U12).
- **red**: `flutter test test/data/datasources/web_view_settings_policy_profile_test.dart --plain-name "runtime changes are split by mutability"`
  → `Expected: contains 'dataDetectorTypes' Actual: []`: the probe value
  equalled the default, so nothing was requested.
- **change**: the probe picks a value that differs from the documented default.
- **green**: the same command passes; the whole file is green.

## Cycle 3 — creation-only report through the adapter

- **Behavior**: a creation-only setting changed on a live view is reported and
  the host is not called (A02).
- **red**: `flutter test test/data/platforms/web/web_webview_adapter_test.dart --plain-name "a creation-only setting changed at runtime is reported, not sent"`
  → `Expected: contains 'suppressesIncrementalRendering' Actual: []`; the
  chosen field was runtime-mutable on macOS, so it was applied instead.
- **change**: the test uses `allowsInlineMediaPlayback`, a creation-only field.
- **green**: the adapter file is green
  (`00:01 +87: All tests passed!` together with the catalog and policy files).

## Deliberate mutants (test strength audit)

The profile has no mutation-testing tool; the audit breaks one behavior at a
time, confirms a test fails, and restores the source exactly.

| Mutant | Expected failing test | Result |
| --- | --- | --- |
| `pageZoom` maximum 10.0 → 100.0 | numeric bounds test | killed: `Expected: 'must be at most 10.0' Actual: <null>` |
| list elements skipped in the allowed-value check | closed enumeration test | killed: `Expected: contains 'NONE' Actual: <null>` |
| `bridgeEnabled` precedence removed | precedence test | killed: `Expected: contains 'bridgeEnabled overridden by javaScriptEnabled' Actual: []` |
