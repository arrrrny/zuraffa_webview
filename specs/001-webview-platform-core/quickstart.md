# Quickstart: WebView Platform Core

How to prove feature 001 works once it is implemented. Every command runs from the
repository root unless stated otherwise.

## Prerequisites

- Flutter 3.50.x / Dart 3.14 on PATH (see `README.md` for the supported floor).
- `zfa` from the pub-managed wrapper: `export PATH="$HOME/.pub-cache/bin:$PATH"`
  (see `TOOLCHAIN.md` for why).
- Dependencies resolved: `flutter pub get`.
- For the acceptance tier only: an iOS Simulator or Android emulator, or Chrome.

## 1. Static gate

```bash
flutter analyze
dart format --output=none --set-exit-if-changed lib test
```

Expected: zero warnings, zero errors, no formatting changes.

## 2. Full unit and contract suite (headless, no native code)

```bash
flutter test --concurrency=2
```

Expected: all tests green. The suite covers:

- every Zorphy entity family: round-trip, validation, union exhaustiveness
  (`data-model.md`);
- every generated use case over a fake repository: success plus each failure variant;
- the adapter contract suite for all six adapters over transport doubles
  (`contracts/platform-port.md`);
- the bridge protocol: origin denial, size caps, exactly-once replies, timeouts
  (`contracts/bridge-protocol.md`);
- widget and controller behavior: lifecycle, disposal, no post-dispose events
  (`contracts/public-api.md`).

## 3. Coverage gate

```bash
flutter test --coverage --concurrency=2
# parse coverage/lcov.info and fail below 100% line coverage
```

Expected: 100% line coverage of `lib/`, no exclusions.

## 4. Generated-code provenance

```bash
zfa proof check
# plus: every entity/intent/use case file under lib/src/domain and lib/src/application
# is listed in .zfa/receipts or carries the generated header
```

Expected: zero hand-written domain or application types; zero generated-file drift.

## 5. Architecture boundary

```bash
# repository-provided check (script or dart test) asserting:
#   lib/src/domain/** and lib/src/application/** import no flutter/widgets,
#   no data/platform adapter, and no package:zuraffa_webview native channel
```

Expected: zero violations.

## 6. Secret redaction audit

A test seeds cookies, storage values, Authorization headers and bridge payloads with
recognizable secrets, drives capture and events, then scans every emitted record, log line
and captured exchange.

Expected: zero raw secret occurrences; every redacted field is marked in
`CapturedExchange.redactedFields`.

## 7. Lifecycle and leak proof

A test creates and disposes 1000 headless views through the fake port, including
disposals with in-flight operations.

Expected: live instance count returns to zero each cycle; pending operations settle with
`webview.disposed`; no event arrives after disposal.

## 8. Acceptance on a real engine (optional, device required)

```bash
cd example
flutter test integration_test/webview_core_test.dart -d <device-id>
```

Expected on a supported device: the embedded view loads a bundled local page, evaluates a
script, reads a cookie, navigates back, and disposes cleanly. On Web (Chrome):

```bash
cd example
flutter test integration_test/webview_core_test.dart -d chrome
```

Expected: the same scenarios pass for the iframe adapter, and cross-origin operations return
the typed `unsupported` failure instead of a silent success.

## Definition of done for this feature

- [ ] `flutter analyze` clean, formatting clean
- [ ] Full suite green
- [ ] 100% line coverage
- [ ] Provenance and boundary checks clean
- [ ] Redaction audit clean
- [ ] 1000-cycle leak proof clean
- [ ] Acceptance scenarios pass on at least one native device and on Chrome
- [ ] Public API documented (every operation and every error code)
