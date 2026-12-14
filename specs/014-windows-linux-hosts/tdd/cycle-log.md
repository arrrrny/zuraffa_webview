# TDD Cycle Log: Windows and Linux Hosts

## Cycle 1 - WebView2 script helpers (U1-U6)

- **Red**: `flutter test test/data/platforms/windows/webview2_scripts_test.dart`
  → compile failure, `Error: Method not found: 'decodePageInfo'`,
  `Undefined name 'pageInfoScript'`, `Undefined name 'historyDelta'`.
- **Green**: after adding `lib/src/data/platforms/windows/webview2_scripts.dart`,
  `00:00 +7: All tests passed!`.
- **Correction**: the first run of the missing-field test expected `progress`
  0 with no `loading` key; the documented default is "not loading", so
  progress is 1. The expectation was corrected (not the implementation).

## Cycle 2 - Tagged JSON JavaScript results (U7-U8)

- **Red**: `flutter test test/data/platforms/channel/method_channel_web_content_host_test.dart`
  → `Expected: {'a': 1, 'b': [true, null], 'c': 's'}`
  `Actual: {'__zuraffaJson': '{"a":1,"b":[true,null],"c":"s"}'}` and
  `Expected: 'not json' Actual: {'__zuraffaJson': 'not json'}`.
- **Green**: after decoding `__zuraffaJson` in
  `MethodChannelWebViewContentHost.evaluateJavaScript`,
  `00:00 +37: All tests passed!`.

## Mutant check - descriptor drift (A3)

- Deliberately removed `readPageInfo` from the Linux descriptor and ran
  `flutter test test/data/platforms/linux/linux_descriptor_drift_test.dart`:
  it failed with
  `linux_webview_adapter.dart and linux/webview_host.cc disagree: update both in the same change`.
- Restored the file exactly; the test is green again.

## Reconciled changes (implemented first, pinned by tests after)

- The Windows and Linux descriptor edits and the platform matrix test were
  written in the same change rather than red-first. The matrix and drift tests
  now pin both descriptors, and the mutant check above shows the drift test
  actually fails on a one-sided edit.

## Verification

- `flutter test --concurrency=2` → `+521 ~26: All tests passed!`
- `flutter test --coverage --concurrency=2 && bash tool/check_coverage.sh` →
  `coverage (hand-written): 1877/1877`, `coverage: PASS`
- `flutter analyze --no-fatal-infos` → `No issues found!`
- `bash tool/check_provenance.sh` → `provenance: PASS`
