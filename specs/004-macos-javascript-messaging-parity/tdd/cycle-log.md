# TDD Cycle Log: macOS JavaScript and Messaging Parity

Commands and outcomes are quoted from runs on this branch.

## Cycle 1 - domain declarations

- Added `InjectionContent`, `UserScriptGroup`, `WebMessage`,
  `WebMessageChannel`, `UserScript.forMainFrameOnly`, `WebMessageReceived`.
- `dart run build_runner build` → `wrote 58 outputs` (all `*.zorphy.dart`
  parts regenerated; only the touched ones changed).
- `flutter analyze --no-fatal-infos` (red):
  `error • The type 'WebViewEvent' isn't exhaustively matched ... does not match the pattern 'WebMessageReceived()'` in
  `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart`.
- Added the leaf to the exhaustive switch → green.

## Cycle 2 - integration tests

- First run of the new unit/contract tests:
  `+78 -8: Some tests failed.`
  Real failures and their causes:
  - `FlutterError` is not a method of `_FakeAssets` → the test double must
    throw `StateError` (or import foundation).
  - `UserScriptGroup group(...)` shadowed the `group` test function → renamed
    the fixture.
  - `everyElement(isA<DocumentStart>())` compared `Type` (runtimeType) with an
    instance → assert the values.
  - `Uri.parse('https://')` is not rejected by `hasAuthority` → the invalid
    case is `https:/no-host`.
  - The fake host did not declare `createWebMessageChannel`, so every channel
    test short-circuited to `webview.unsupported` → the fake host now declares
    it (a capability-less host test overrides it).
  - The user-script channel test removed `s1` before asserting the third add →
    the remove call moved after the assertions.
- Re-run: `+62: All tests passed!`

## Cycle 3 - coverage

- `flutter test --coverage --concurrency=2` then `tool/check_coverage.sh`:
  `coverage (hand-written): 2079/2080` →
  `lib/src/data/platforms/host_webview_adapter.dart: 629/630`.
- `coverage/lcov.info` named the uncovered line: `DA:1133,0` - the rollback in
  the style loop.
- Added `a failed style rolls the group back too` → re-run:
  `coverage (hand-written): 2080/2080` / `coverage: PASS`.

## Cycle 4 - full suite

- `flutter test --coverage --concurrency=2` →
  `+563 ~26 -1: Some tests failed.` The only failure was
  `test/provenance_test.dart`, which reads `git status`: the regenerated parts
  were not committed yet.
- After the commit: `bash tool/check_provenance.sh` → `provenance: PASS`.
- `flutter analyze --no-fatal-infos` → `No issues found!`

## Disclosure

The red phases above are the failures actually met during integration, not a
pre-implementation red for every behavior. Unit tests were written alongside
the implementation in this run.
