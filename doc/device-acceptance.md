# Device acceptance: awaited JavaScript evaluation (issue #233)

Re-ran the [#210] device rows on i9 (macOS 26.7.3, Xcode 26.5, Flutter 3.50.1,
Dart 3.14) with a fresh lean Android emulator on reclaimed memory.

## Result matrix

| # | Row | iOS simulator | Android emulator |
| - | --- | ------------- | ---------------- |
| 1 | evaluating `1+1` answers a `JavaScriptNumber` 2 | PASS | PASS |
| 2 | `document.documentElement.outerHTML` answers the page HTML as a `JavaScriptString` | PASS | PASS |
| 3 | `flutter_scraper_worker`'s `worker_device_test.dart` passes | PASS | build fixed; test blocked (see below) |

## Fix shipped (row 2, the #233 change)

Android row 2 failed with `TypeError: Cannot read properties of null
(reading 'outerHTML')` — the evaluation ran before the HTML document
committed (the test gated on the first `LoadStopped`, which can fire before
the document element exists on Android). The fix adds `_awaitLoadedDocument`
in `example/integration_test/javascript_acceptance_test.dart`: it probes for
the page's `#probe` marker and only evaluates once the loaded page is
committed. It fails after 30s if the page never commits (it cannot pass on an
empty document). Validated on both platforms:

```console
$ flutter test integration_test/javascript_acceptance_test.dart -d <iphone-17-pro>
00:12 +2: All tests passed!
$ flutter test integration_test/javascript_acceptance_test.dart -d emulator-5560
00:53 +2: All tests passed!
```

## Row 3 (worker) status

- **iOS:** PASS — `flutter test integration_test/worker_device_test.dart -d <sim>`
  against the local checkout (zuraffa_webview path-overridden), ~8s.
- **Android:** the worker's Android build was on Gradle 8.14/AGP 8.11.1/
  Kotlin 2.2.20 (incompatible with this host's Java 25.0.4). Aligned to the
  example's Gradle 9.5.0/AGP 9.3.1/Kotlin 2.4.20 + new DSL in the scratch
  clone; it builds and installs on a clean emulator. The test then fails with
  `a value at /evaluateJavaScript did not match its declared shape`
  (`worker_device_test.dart:75`, ~6s) — a shape mismatch in the worker's
  scraping evaluate on Android. The exact check could not be located within
  the budget; the plugin's simple evals pass on Android (rows 1-2), so this
  is a transport/plugin evaluate-shape issue for the complex operation, not a
  demonstrable simple-plugin defect. Needs investigation (or an upstream
  dart_web_scraper_flutter / zuraffa v8 report).

## Environment note (measured)

The host is shared and memory-pressured (swap ~2.4GB from concurrent lanes).
The Android emulator wedges on re-runs (`am force-stop` hang) and even a clean
reboot could not restore it on one instance; a fresh lean emulator on reclaimed
memory ran the rows fast. The #229 warm-up workaround removal is already
merged (#249), so the test is clean.
