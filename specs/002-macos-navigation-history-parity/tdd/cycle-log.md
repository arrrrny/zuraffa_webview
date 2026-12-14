# Cycle Log: macOS Navigation and History Parity

Append only. Newest last. Every entry's `red` block is the evidence that the test
existed and failed before the implementation.

## Baseline

- suite: `flutter test --concurrency=2` -> 439 passed, 22 skipped, 0 failed
- commit: `0909a51`
- recorded: cycle 0, before any change

## Cycle 1: U7-U9 PageInfo value object

- test: `test/domain/entities/page_info/page_info_invariants_test.dart` (new, 4 tests)
- red: `flutter test test/domain/entities/page_info/page_info_invariants_test.dart --concurrency=2`
  -> `Error: Type 'PageInfo' not found` (1 failed)
- green: `zfa make entity:PageInfo --spec '{"archetype":"value","fields":{"url":"Uri?","originalUrl":"Uri?","title":"String?","progress":"double","isLoading":"bool","hasOnlySecureContent":"bool"}}'`
  + `dart run build_runner build` -> 4 passed
- refactor: none
- deviation: T005 in tasks.md carried no behavior marker (a tdd-plan omission); it was given
  [U7][U8][U9] and ticked together with T025 so `/skill:speckit-implement` cannot regenerate the
  entity over the loop's work.
- commit: 552f8bd

## Cycle 2: U1-U6 history value objects

- test: `test/domain/entities/web_history_entry/web_history_entry_invariants_test.dart`,
  `test/domain/entities/web_history/web_history_invariants_test.dart` (new, 6 tests)
- red: `flutter test test/domain/entities/web_history_entry test/domain/entities/web_history`
  -> `Error: Undefined name 'WebHistory'` / `'WebHistoryEntry'` (2 files failed)
- green: `zfa make entity:WebHistoryEntry`, `zfa make entity:WebHistory`,
  `dart run build_runner build`; the generated `WebHistory` library could not see its sibling
  type, fixed with the documented import workaround (`zuraffa_codegen#498`) -> 6 passed
- refactor: none
- commit: e4fad82

## Cycle 3: U14-U20 intents and use cases

- test: `test/domain/usecases/{go_to_history_entry,read_web_history,reload_from_origin,read_page_info}_usecase_test.dart`
- red: the four intent and use-case libraries did not exist; the recording port had no recorders
- green: `zfa make usecase:<Name> --only --spec '{"intentType":...,"outputType":...,"dependencies":["WebViewPlatformPort"],"identityFields":["webViewId","requestNonce"],"phases":[{"name":"run","inputType":...,"outputType":...,"serviceField":"_webViewPlatformPort","executeMethod":...}]}'`
  for all four + `dart run build_runner build` -> 8 passed
- refactor: the fake port grew the four recorders; hand tests renamed `*_usecase_test.dart` so the
  generator's seed tests cannot overwrite them
- deviation: the generator emits `@ZorphyIntent` sources under `domain/entities/`; they were moved
  to `domain/intents/` to match the existing architecture
- commit: a932e23

## Cycle 4: U21-U28 host adapter mapping

- test: `test/data/platforms/host_webview_adapter_test.dart` (new, 8 tests)
- red: `HostWebViewAdapter` was missing the four port members; the fake host lacked the recorders
- green: extended `WebViewContentHost`, the fake, and `HostWebViewAdapter` (raw-map decoding for
  history and page info, capability gating through `_run`) -> 8 passed
- refactor: none
- commit: b02dc7a

## Cycle 5: U29-U32 channel host envelopes

- test: envelope assertions appended to `test/data/platforms/channel/method_channel_web_content_host_test.dart`
- red: the four channel implementations were missing (the file did not compile)
- green: restored the four `_invoke`/`_void` operations -> 20 passed in the file
- admission: the channel ops were first written together with the interface in cycle 4
  (test-after). They were reverted, the test was written and observed red, then restored.
- commit: b02dc7a

## Cycle 6: U35-U41 and A1-A10 controller surface

- test: history/page-info group appended to `test/presentation/webview/webview_controller_test.dart`
- red: `The method 'goToHistoryEntry' isn't defined for the type 'WebViewController'` (and the other three)
- green: added `readWebHistory` (with caching), `goToHistoryEntry` (index validated before dispatch),
  `reloadFromOrigin`, `readPageInfo` -> 40 passed
- refactor: none
- commit: fbfb947

## Cycle 7: U10-U13, U34 and A11-A14 live events

- test: `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart`,
  `test/presentation/webview/webview_controller_events_test.dart`,
  `test/data/platforms/channel/method_channel_web_content_host_test.dart`
- red: `'PageTitleChanged' isn't a type`; after the union change, the controller switch was
  non-exhaustive (`doesn't match 'PageTitleChanged()'`)
- green: regenerated `WebViewEvent` with the full 12-leaf hierarchy (backup diff showed only the
  three new leaves added), `dart run build_runner build`, folded title/URL/history into
  `_onEvent`, mapped the native event names -> 34 passed across the three files
- refactor: none
- commit: fd482e7

## Cycle 8: U42-U43 and A15-A18 macOS adapter host parity

- test: capability and channel round-trip tests appended to
  `test/data/platforms/macos/macos_webview_adapter_test.dart`
- red: the macOS descriptor did not contain `goToHistoryEntry`; the operation was refused
  `webview.unsupported`
- green: declared the four operations; implemented `goToHistoryEntry`, `readWebHistory`,
  `reloadFromOrigin`, `readPageInfo`, KVO `title`/`url` events and `didUpdateVisitedHistory`
  in the Swift host; `cd example && flutter build macos --debug` succeeded
- blocker during the cycle: `WKWebView.originalURL` does not exist on macOS; replaced with a
  per-navigation tracked original URL in the host
- commit: 49d3d90

## Cycle 9: coverage closure on the host decode branches

- test: `readWebHistory degrades a non-map reply to an empty history [U25a]`,
  `readWebHistory defaults the current index to 0 when absent [U25b]`,
  `readPageInfo degrades a non-map reply to documented defaults [U25c]`
  in `test/data/platforms/host_webview_adapter_test.dart`
- note: test-after coverage closure on defensive branches written in an earlier cycle
  (characterization of pre-existing code, allowed by constitution IV)
- green: `flutter test --coverage --concurrency=2` -> 487 passed; `tool/check_coverage.sh`
  -> 1833/1833, PASS

## Quickstart validation (T049)

1. Unit and contract suite: `flutter test --concurrency=2` -> 487 passed, 26 skipped;
   `flutter test --coverage --concurrency=2 && bash tool/check_coverage.sh` -> 1833/1833 PASS.
2. History navigation against the fake port: A1-A5 and U14-U18, U21, U35-U39 green.
3. Back-forward list round-trip: U22 green (index, URL, title, isCurrent in order).
4. Page info snapshot: U25 and A6-A10 green (url != originalUrl, mixed content, progress clamp).
5. Event ordering and post-disposal silence: A11-A14, U10-U13, U34 green.
6. macOS example build: `cd example && flutter build macos --debug` -> succeeded.

## Cycle 10: PR #13 review findings

- test: `goToHistoryEntry reports the host navigation state, not a guess [U21a]`,
  `reloadFromOrigin reports the host navigation state [U24a]` in
  `test/data/platforms/host_webview_adapter_test.dart`; `HistoryChanged invalidates the
  cached history [A2] [U41]`, `a successful goToHistoryEntry invalidates the cache [A2] [U42]`
  in `test/presentation/webview/webview_controller_test.dart`; the `invalidRequest` mapper
  expectation in `test/data/datasources/webview_failure_mapper_test.dart`; and
  `test/architecture/public_api_test.dart` for the barrel exports
- red: idle-state result (`url: null`), stale cached history (read count 1, expected 2),
  `webview.unknown` for `invalidRequest`, undefined `PageInfo`/`WebHistory`/`WebHistoryEntry`
  from the barrel
- green: `_thenRead` reads the engine state back after a command; the history cache is
  cleared on `HistoryChanged` and after a successful go-to; the mapper recognizes
  `invalidRequest`; the barrel exports the three value objects; the macOS host emits
  `historyChanged` from `didCommit` (a real navigation-delegate callback), reports
  `currentIndex: -1` for an empty back-forward list, and returns no stale snapshot after
  the asynchronous `go(to:)`/`reloadFromOrigin()`
- note: the Swift host changes cannot be compiled on this Linux lane (no macOS SDK); the
  macOS example build is deferred to a macOS runner
- green slices: `flutter test --concurrency=2 test/data test/presentation/webview` -> 322
  passed; `test/architecture test/web` -> 5 passed; `flutter analyze` -> no issues
