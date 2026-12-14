# Cycle Log: macOS Media, Print and Capture

Append only. Every `red` line below is output of a command that actually ran.

## Baseline

- commit: `76a1ff8` (origin/master before this change)
- suite: `flutter test --coverage --concurrency=2` -> 911 passed, 36 skipped, 1 failed
  (`test/provenance_test.dart`: the new `.zorphy.dart` parts were still uncommitted)
- coverage: `bash tool/check_coverage.sh` -> `coverage (hand-written): 3509/3509`,
  `coverage: PASS`

## Red evidence against the pre-change tree

Run in a clean `HEAD` worktree (`git worktree add … HEAD`) with only the new test
file and the extended fake host copied in:

`flutter test --concurrency=2 test/data/platforms/host_webview_adapter_print_capture_test.dart`

```
test/data/platforms/host_webview_adapter_print_capture_test.dart:6:8: Error: Error when reading 'lib/src/domain/entities/media_capture_state/media_capture_state.dart': No such file or directory
test/data/platforms/host_webview_adapter_print_capture_test.dart:7:8: Error: Error when reading 'lib/src/domain/entities/pdf_margins/pdf_margins.dart': No such file or directory
test/data/platforms/host_webview_adapter_print_capture_test.dart:8:8: Error: Error when reading 'lib/src/domain/entities/pdf_options/pdf_options.dart': No such file or directory
test/data/platforms/host_webview_adapter_print_capture_test.dart:9:8: Error: Error when reading 'lib/src/domain/entities/pdf_page_size/pdf_page_size.dart': No such file or directory
```

The tests cannot pass before the change; they pass after it.

## Green evidence

- `flutter test --concurrency=2 test/data/platforms/host_webview_adapter_print_capture_test.dart`
  -> 56 passed
- `flutter test --concurrency=2 test/data/datasources/print_job_manager_test.dart`
  -> 9 passed
- `flutter test --concurrency=2 test/data/platforms/channel/method_channel_web_content_host_print_capture_test.dart`
  -> 3 passed
- `flutter test --concurrency=2 test/presentation/webview/webview_controller_print_capture_test.dart`
  -> 12 passed
- `flutter test --concurrency=2 test/data/platforms/macos/macos_webview_adapter_test.dart`
  -> 9 passed
- generated use-case seed tests (`print_page`, `create_pdf`, `capture_screenshot`,
  `save_web_archive`, `open_web_archive`, `find_in_page`, `find_next`,
  `find_previous`, `clear_find`, `stop_media_capture`) -> 10 passed, 10 skipped
  (the generator's scaffold skips)

## Deviations

- The domain vocabulary was generated (`zfa make entity:…`) before the tests were
  written in this run; the red evidence above is a run against the pre-change
  tree, not a chronological red-first run.
- The macOS Swift host cannot be compiled or tested on this Linux host. The Dart
  contract tests pin the channel protocol it speaks; the Swift handlers are
  macOS-runner validation.
