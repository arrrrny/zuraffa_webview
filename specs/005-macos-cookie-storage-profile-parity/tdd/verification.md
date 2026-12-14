# TDD Verification: macOS Cookie, Storage and Profile Parity

**Verdict**: PASS_WITH_GAPS

**Scope audited**: `feat/issue-16` against `specs/005-macos-cookie-storage-profile-parity/`

## Evidence

- Test-first: every behavior in `tdd/test-list.md` has a red entry in
  `tdd/cycle-log.md` before its green one (registry, profile wiring, cookie
  parity, storage manager).
- Red-phase quality: the reds are compile-level (`Undefined name`,
  `No named parameter`) or a genuine assertion failure (the relative-URI cookie
  read), which is the expected first failure for new API surface.
- Smells: no assertion-free tests, no shared mutable fixtures across files, no
  `skip`ped test in the new files, hand-written fakes only (the repo has no
  mocking library).
- Mutants (deliberate, since `mutation_test` is absent): the adapter tests pin
  boundary behavior at the expiry boundary (`now` is expired, `now + 1s` is
  kept), the dedupe/sort of origins, and the disposed-before-validation order;
  each would fail if the corresponding branch were removed.
- Acceptance coverage: A1-A17 map to the spec's 13 acceptance scenarios plus
  FR-012/013/014; every scenario has a test.
- Full gate: 554 passed, 26 skipped; coverage 1972/1972; `flutter analyze`
  clean.

## Gaps

1. **Native runtime is not exercised.** The macOS Swift host has no
   Dart-observable unit (the device runner is unavailable headless); it was
   validated by `swiftc -typecheck` against the Xcode 26.5 SDK and by CI's
   `build-macos` job. The HTTP-only page-invisibility (US1-AC3) and the
   temporary foreign-origin page (US3-AC2) are native behaviors proven only by
   construction, not by a runtime test.
2. **`example/` acceptance tests** need a device; they were not run.
3. **Session-storage origin enumeration** is per-view on macOS: the native host
   lists the current view's origin for the session area, since session storage
   is not a profile-wide data record.

## Follow-up

- Add an integration test on a macOS runner for the native cookie/profile/
  storage scenarios when the acceptance runner is available.
