# Device acceptance: awaited JavaScript evaluation

Device rows of the [#210] acceptance, re-run for [#233] on a host that drives
both an iOS simulator and an Android emulator. The plugin rows run
`example/integration_test/javascript_acceptance_test.dart`; the worker row runs
`flutter_scraper_worker`'s `integration_test/worker_device_test.dart` from
[arrrrny/dart_scraper_sandbox] against this checkout.

[#210]: https://github.com/arrrrny/zuraffa_webview/issues/210
[#233]: https://github.com/arrrrny/zuraffa_webview/issues/233
[arrrrny/dart_scraper_sandbox]: https://github.com/arrrrny/dart_scraper_sandbox

## Results

| # | Row | iOS simulator | Android emulator |
| - | --- | ------------- | ---------------- |
| 1 | evaluating `1+1` answers a `JavaScriptNumber` 2 | PASS | PASS |
| 2 | `document.documentElement.outerHTML` answers the page HTML as a `JavaScriptString` | PASS | FAIL (one run) |
| 3 | `flutter_scraper_worker`'s `worker_device_test.dart` passes | PASS | NOT RUN |

Host: i9 (macOS 26.7, Xcode 26.5, Flutter 3.50.1, Dart 3.14.0).
Devices: iPhone 17 Pro simulator (iOS 26.5); `zuraffa_test` AVD (Android API
36, x86_64) on `emulator-5556`.

## Evidence

### Rows 1-2 on the iOS simulator

```console
$ cd example
$ flutter test integration_test/javascript_acceptance_test.dart -d <iphone-17-pro>
00:22 +2: All tests passed!
```

### Rows 1-2 on the Android emulator

One full run executed both tests before the emulator became unusable:

```console
$ cd example
$ flutter test integration_test/javascript_acceptance_test.dart -d emulator-5556
02:38 +1 -1: Some tests failed.
  +1 evaluating 1+1 answers a JavaScriptNumber 2
  -1 document.documentElement.outerHTML answers a JavaScriptString
```

The failure's `reason` line (the returned value) was lost: the command's
output was tailed. It was not re-measured, because every later boot failed
(see below).

### Row 3

The worker resolves `zuraffa_webview` through a workspace override pointed at
this checkout:

```yaml
dependency_overrides:
  zuraffa_webview:
    path: <this checkout>
```

```console
$ cd flutter_scraper_worker
$ flutter test integration_test/worker_device_test.dart -d <iphone-17-pro>
00:12 +1: All tests passed!
```

## Android emulator: not reusable on this host (measured)

Five boot attempts over ~2 hours (cold boot, `-wipe-data`, `adb reboot`) never
reached an initialized system, under host load 23-406 produced by other lanes
(a runaway CoreSimulator `mediaanalysisd` at 745-954% CPU, 254 simulator
runtime processes, an orphan `Virtualization.framework` VM):

- `adb install` -> `cmd: Can't find service: package`,
  `Broken pipe (32)`, and `Cannot access system provider: 'settings' before
  system providers are installed!`
- `settings get global adb_enabled` and `pm path android` -> `Can't find
  service`
- the shared `emulator-5554` was already wedged in another lane's
  `adb install` for 1h42m when this task started (it was restarted through its
  console so the host could recover it).

## Notes

- #220's fix is on `master` (`0f41183`, #221 / PR #222). The warm-up
  workaround the acceptance test still carries is removed by #229.
- Row 3's iOS run was unblocked by the `dart_web_scraper_flutter` 8.0.0-dev.15
  pin (`arrrrny/dart_scraper_sandbox#150`, PR #166), which carries the
  previous-document settle fix.
- Source-level pin, green on this checkout:

  ```console
  $ flutter test --concurrency=2 test/architecture/javascript_evaluation_await_test.dart test/architecture/android_evaluation_interface_lifecycle_test.dart
  00:02 +6: All tests passed!
  ```
