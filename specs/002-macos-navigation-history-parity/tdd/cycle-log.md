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
