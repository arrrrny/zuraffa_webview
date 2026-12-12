---
detected_at: 988520a
ecosystems: [dart]
default: dart
stacks:
  dart:
    cwd: .
    runner: flutter_test
    single: 'flutter test --plain-name "{name}" --concurrency=2'
    file: 'flutter test {file} --concurrency=2'
    suite: 'flutter test --concurrency=2'
    watch: null
    coverage: 'flutter test --coverage --concurrency=2'
    mutation: null
    acceptance: 'cd example && flutter test integration_test/{file} -d <device>'
    property: null
    approval: null
    contract: null
    test_glob: "test/**/*_test.dart"
    exemplar:
      unit: test/zuraffa_webview_test.dart
      acceptance: example/integration_test/plugin_integration_test.dart
    helpers: []
verified: [single, file, suite, coverage]
suite_baseline: green
suite_seconds: 15
---

# TDD Stack Profile

## Conventions to match

- The plugin is a Flutter package: tests live under `test/**/*_test.dart` and use
  `package:flutter_test/flutter_test.dart`. Mirror the source layout under
  `test/` (for example `lib/src/domain/entities/cookie/cookie.dart` →
  `test/domain/entities/cookie/cookie_test.dart`).
- Assertions use `expect(...)` with matchers (`equals`, `isTrue`, `throwsA`,
  `same`, …). Group behaviors with `group(...)` and name each test after the
  behavior; reference spec FR/US ids in the group name (for example
  `group('cookie mapping (FR-018)', ...)`).
- There is no mocking library. Use real objects or small hand-written fakes. The
  scaffold exemplar `test/zuraffa_webview_test.dart` shows the accepted style: a
  hand-written `MockZuraffaWebviewPlatform` implementing the platform interface
  through `MockPlatformInterfaceMixin` from `plugin_platform_interface`.
- No shared test-helper package exists yet (`helpers: []`). If one is added,
  record it here and reuse it instead of hand-rolling fixtures.
- Never call `DateTime.now()`, start real timers, or hit the network in unit
  tests. Inject a clock and use `fake_async` (already available transitively via
  `flutter_test`) where time matters.
- Exemplars to imitate: `test/zuraffa_webview_test.dart` for a unit/widget test;
  `example/integration_test/plugin_integration_test.dart` for the acceptance
  layer (requires a device or simulator).

## Notes and constraints

- The full suite is ~15 s including startup; a full run per red-green cycle is
  fine.
- `example/` is a separate pub root. Its tests do not run from the repository
  root; run them with `cd example` first. Integration tests need a device
  (`-d <device>`), so they are not part of the headless loop.
- Mutation testing has no tool in this repository (`mutation_test` is absent
  from the lockfile). The audit must use deliberate mutants instead: break one
  behavior, confirm a test fails, restore exactly, and record which behaviors
  were sampled.
- Property-based testing has no library (`glados` is absent). Invariants become
  boundary example tests and are marked sampled, not proven.
- `flutter test` has no watch mode in this toolchain; `watch` is `null`.
- Coverage is collected into `coverage/lcov.info`. The project constitution
  requires 100% line coverage, so the coverage gate is part of every feature's
  acceptance.
- `--plain-name` with a non-matching name exits 0 but prints
  `No tests ran.` / `No tests match "<name>".` The loop must treat that output as
  "no test ran", never as a green.
- Concurrency is capped at 2 (fleet guard); keep `--concurrency=2` on every run.
- No CI workflow exists in this repository yet; when one is added, its suite
  command becomes the authoritative gate and this profile must be refreshed.
- A generated durable use case is exercised with
  `ZfaTaskRunner(storage: InMemoryTaskStorage(), ownerId: 'test')` and `ZfaContext.root(traceId: ...)`;
  `useCase.call(intent, context)` returns `Result<T, AppFailure>`. The runner rehydrates the intent
  from its wire form, so assert payload fields rather than object identity.
- Intents expose plain named constructors; entities expose only `fromTrusted`/`fromWire`.
