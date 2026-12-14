# Cycle Log: macOS Cookie, Storage and Profile Parity

Append only. Newest last. Every entry's `red` block is the evidence that the
test existed and failed before the implementation.

## Baseline

- suite: `flutter test --concurrency=2` -> 496 passed, 26 skipped, 0 failed
- commit: `f486394`
- recorded: cycle 0, before any change

## Cycle 1: U1-U11 profile store registry

- test: `test/data/datasources/profile_store_registry_test.dart` (new, 11 tests)
- red: `flutter test test/data/datasources/profile_store_registry_test.dart --concurrency=2`
  -> `Error: Undefined name 'ProfileStoreRegistry'` (loading failed)
- green: implemented `lib/src/data/datasources/profile_store_registry.dart`
  (named key = name, incognito key = `incognito:<name>:<process nonce>`) -> 11 passed
- refactor: none

## Cycle 2: A6-A9 profile wiring

- test: `test/presentation/webview/webview_profile_test.dart` (new, 8 tests)
- red: `flutter test test/presentation/webview/webview_profile_test.dart --concurrency=2`
  -> `Error: No named parameter with the name 'profiles'` /
  `Error: No named parameter with the name 'incognito'`
- green: `WebViewController.create`/`createHeadless` resolve the store key through the
  registry and refuse an empty name typed; `WebView` forwards `incognito` -> 8 passed
- later: one more test for the headless empty-name refusal (coverage line) -> 9 passed

## Cycle 3: A1-A3, A14-A15, U12-U18 cookie parity

- test: `test/data/platforms/host_webview_adapter_cookie_parity_test.dart` (new, 11 tests)
- red: `flutter test ... --concurrency=2` -> `Error: No named parameter with the name 'clock'`
- partial green: 10 passed, 1 failed - `readCookies` accepted the relative URI
  `not a url` (`Uri.tryParse` returns a valid relative URI). The adapter now requires
  an absolute URL with a scheme and host.
- green: clock injection, expiry filter, attribute mapping, set/delete validation -> 11 passed
- refactor: none

## Cycle 4: A10-A13, U19-U37 storage manager

- test: `test/data/platforms/host_webview_adapter_storage_manager_test.dart` (new, 14 tests)
- red: `Error: The setter 'storageOriginsResult' isn't defined for the type
  'FakeWebViewContentHost'` / `The method 'listStorageOrigins' isn't defined for the type
  'HostWebViewAdapter'`
- green: port + content-host seam + adapter implementation (area/origin validation,
  normalization, dedupe/sort, payload mapping) -> 14 passed

## Cycle 5: U25, U38 channel payloads

- test: added `the storage manager operations send their payloads` to
  `test/data/platforms/channel/method_channel_web_content_host_test.dart`
- green: `flutter test host_webview_adapter_storage_manager_test.dart
  webview_controller_storage_manager_test.dart method_channel_web_content_host_test.dart`
  -> 47 passed (controller group written in the same slice)

## Cycle 6: U39, U40 controller manager API

- test: `test/presentation/webview/webview_controller_storage_manager_test.dart` (new, 5 tests)
- red (same run as cycle 5's first compile): controller had no manager methods
- green: 5 passed; disposed controller refuses all four with `webview.disposed`

## Cycle 7: A17 capability descriptor + Swift host

- test: `the descriptor lists the storage manager operations [A17]` -> 5 passed in
  `test/data/platforms/macos/macos_webview_adapter_test.dart`
- native: `xcrun swiftc -typecheck -sdk <macOS SDK> -target arm64-apple-macos12.0
  -F <FlutterMacOS.framework> ZuraffaWebviewPlugin.swift Messages.g.swift`
  -> compiles with only the pre-existing `createArgsCodec` optionality warning
- native changes: incognito -> `.nonPersistent()`, HTTP-only/same-site cookie
  properties, expired-cookie filter, storage manager via `WKWebsiteDataStore`
  (records, temporary foreign-origin page, origin/all removal)

## Cycle 8: Full gate

- coverage run 1: `flutter test --coverage --concurrency=2` -> 552 passed, 26 skipped;
  `bash tool/check_coverage.sh` -> `coverage: FAIL - required 100%`
  (`webview_controller.dart: 331/332`, line 208 = headless empty-name refusal)
- fix: added the headless empty-name test
- coverage run 2: 554 passed, 26 skipped; `coverage (hand-written): 1972/1972`,
  `coverage: PASS`
- `flutter analyze` -> `No issues found!`
- commit: the feature branch tip
