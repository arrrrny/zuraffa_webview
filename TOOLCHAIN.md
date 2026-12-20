# Toolchain notes (workarounds with upstream links)

This repository develops against the latest Zuraffa 8 prerelease and Zorphy 3.x.
The lockstep train this repository resolves is:

| Package | Constraint |
| --- | --- |
| `zuraffa_core` | `^8.0.0-dev.45` |
| `zuraffa` / `zuraffa_flutter` | `^8.0.0-dev.45` |
| `zorphy` / `zorphy_annotation` | `^3.9.5` |

The `zfa` CLI is the machine's global install (`PATH="$HOME/.pub-cache/bin:$PATH" zfa`),
not a project dev dependency: pinning `zuraffa_codegen` here forced a committed
`dependency_overrides: equatable` (hooksman pins `^2.0.7`, `cli_completion` under
`zuraffa_codegen` requires `^3.0.0`), which `pub publish` refuses. The pinned
version at the time of the notes below was `zuraffa_codegen 8.0.0-dev.43`.

Per the project mandate, each defect below was reported upstream before its
workaround was applied. Workarounds whose trackers have closed were retired
(see the audit table at the end); the ones that still reproduce on the pinned
CLI stay documented.

## 1. `zfa` on PATH is a stale compiled binary

- **Symptom**: `zfa --version` reports an old generator version even after the
  CLI is activated from source, and prints
  `warn: zfa resolves to a different package at ~/.local/bin/zfa`.
- **Cause**: `~/.local/bin/zfa` is an old compiled AOT snapshot that shadows the
  pub-managed wrapper `~/.pub-cache/bin/zfa`.
- **Reported**: https://github.com/arrrrny/zuraffa/issues/2428
  (`scripts/rebuild.sh` in the zuraffa checkout targets `bin/zfa.dart`, which no
  longer exists there; the CLI lives in `zuraffa_codegen`).
- **Status**: the rebuild script was fixed upstream (issue closed 2026-12-12),
  but a `~/.local/bin/zfa` compiled before that fix can still shadow the
  pub-managed wrapper, so preferring the wrapper stays documented.
- **Workaround**: use the pub-managed wrapper explicitly:

  ```bash
  PATH="$HOME/.pub-cache/bin:$PATH" zfa <command>
  ```

## 2. v8 CLI subcommand surface is narrower than the docs

- **Symptom**: `zfa entity create` (the documented canonical first step) is absent
  (`zfa entity --help` lists only `migrate`), and `zfa build` is not a command.
- **Status**: still true on `zuraffa_codegen 8.0.0-dev.44` (measured 2026-12-16).
  The tracker https://github.com/arrrrny/zuraffa_codegen/issues/491 is closed,
  but the subcommands are still missing from the CLI.
- **Workaround**: the same capability is reachable through the plugin system:

  ```bash
  PATH="$HOME/.pub-cache/bin:$PATH" zfa make entity:WebViewHandle \
    --spec '{"principalKey":"id","fields":{"id":"String"}}'
  ```

  Entity field maps are `{"fieldName":"Type"}`; the archetype is selectable with
  `"archetype":"entity|value|union|state|intent"`. When `make` does not finish the
  Zorphy part generation, run `dart run build_runner build --delete-conflicting-outputs`
  as the documented fallback (never hand-edit a `.zorphy.dart` part).

## 3. Flutter Web lane: resolved upstream (kept for history)

- **Symptom (past)**: `flutter test --platform chrome` failed to compile any test that
  transitively imports the published `zuraffa_core`:
  `The integer literal 0xcbf29ce484222325 can't be represented exactly in JavaScript`
  (`zuraffa_core/lib/src/durable/canonical_json.dart`).
- **Reported**: https://github.com/arrrrny/zuraffa/issues/2434
- **Resolution**: the fix shipped in `zuraffa_core` 8.0.0-dev.35, and the temporary
  git `dependency_overrides` block was removed; the package resolves from pub.dev.
- `flutter test --platform chrome test/web/dom_web_content_host_browser.dart` passes
  and CI runs it in the `test-web` job. The file has no `_test.dart` suffix on
  purpose, so the default VM suite never loads it.
- One additional fix was ours: the JS compiler rejects a tear-off of the interop
  `setItem` extension member, so the Web host calls it through a closure.

## 4. Intent fields are limited to the command wire envelope

- **Symptom**: an intent field typed with a project union fails generation:
  `ZORPHY_E004: intent field "method" has type "WebViewHttpMethod" with no canonical
  command wire envelope` (`--> fix: replace with a @ZorphyValue command payload`).
- **Status**: still enforced when last measured on zorphy 3.9.1 (retried
  2026-12-13, also with a `@ZorphyValue` union root - still refused); not
  re-measured on the current 3.9.4 pin.
- **Workaround**: intents carry primitives (the union case as a `String`); the typed
  unions live on the domain entities and the adapter converts at the boundary.

## 5. zuraffa_core 8.0.0-dev.41 was not adoptable until zuraffa caught up (resolved in dev.44)

- **Symptom**: with `zuraffa_core 8.0.0-dev.41` resolved, every test importing
  `package:zuraffa` fails to compile:
  `lib/src/persistence/sqlite_store_datasource.dart:50:33: Error: The method 'SqliteStoreDataSource.decode' has fewer named arguments than those of overridden method 'ZfaStoreAdapter.decode'`
  (`--> Context: zuraffa_core/lib/src/durable/store/zfa_store_adapter.dart:85:33`).
- **Cause**: dev.41 added `{ZfaComputePool? computePool}` to
  `ZfaStoreAdapter.decode`; the newest published `zuraffa` (8.0.0-dev.40) still
  implements `decode(Map<String, Object?>)`.
- **Status**: RESOLVED 2026-12-16. `zuraffa 8.0.0-dev.44` now implements
  `decode(Map<String, Object?> raw, {ZfaComputePool? computePool})`, so the
  dev.44 pair (`zuraffa` / `zuraffa_core` / `zuraffa_flutter`) resolves and
  compiles. Original tracker: https://github.com/arrrrny/zuraffa/issues/2454.
- **Impact**: `ZfaPlatformConformanceSuite` is wired in
  `test/data/platforms/platform_conformance_test.dart` (arrrrny/zuraffa_webview#78).
- **Workaround**: none needed; the package resolves the dev.44 train.

## 8. Sip and hooksman gates

- **`sip_cli` 0.20.1** owns the gate definitions in `scripts.yaml`. A sip script
  key cannot contain `:` (its key pattern is
  `^_?([a-z][a-z0-9_.\-]*)?(?<=[a-z0-9_])$`), so the issue's `build:macos`,
  `release:clean-gate` and friends are spelled as nested scripts:
  `sip run build macos`, `sip run release clean-gate`. `sip validate` is the
  gate on the file itself and runs in CI.
- **`hooksman` 3.3.1** owns the Git hooks in `hooks/`. The compiled hooks live in
  `.dart_tool/hooksman/executables/` and the shims in `hooks/_/` (managed,
  gitignored), so **every clone must run `dart run hooksman register` once**
  after `flutter pub get`. `hooks/_/.gitignore` and `hooks/_/README.md` are
  committed; the shims are not.
- **`sip run proof` is green and gated**: `zfa proof check` passes on the
  package tree, `zfa plugin verify` is ZFA019-clean, and `zfa doctor --strict`
  exits 0. The CI `proof` job runs the same chain alongside
  `proof check --app example` (arrrrny/zuraffa_webview#49).
- **`sip run build macos|ios` needs a macOS host.** The native example builds
  run on the CI runners (macOS/Windows); only `build android` is exercisable on
  a Linux host.

## Audit of the filed reports (2026-12-13)
## Retired workarounds

These six are gone because their upstream trackers are closed and the pinned
train no longer reproduces them:

| Retired | Upstream | Replacement |
| --- | --- | --- |
| package/plugin scaffold command | zuraffa_codegen#491/#517 | use the v8 `make` plugins |
| generated seed test imports `package:test` | zuraffa_codegen#495/#518 | scaffold emits the Flutter test import |
| explicit `serviceField` | zuraffa_codegen#502/#519 | the default field is emitted |
| primitive `outputType` | zuraffa_codegen#505 | a primitive return type is accepted |
| durable-use-case-only scaffold | zuraffa_codegen#574 | ephemeral use cases are emitted |
| mutable value-object collections | zorphy#1040 | zorphy 3.9.1 emits `Map.unmodifiable`; behavior `U16` (`test/domain/entities/web_view_request/web_view_request_invariants_test.dart`) is DONE |

## Audit of the filed reports (2026-12-15)

| Report | Latest source | Action |
| --- | --- | --- |
| zuraffa#2428 rebuild script | fixed | keep documented (§1: a pre-fix binary can still shadow the wrapper) |
| zuraffa#2434 web compile | fixed in the published zuraffa_core | no override; web lane green from pub.dev |
| zuraffa_codegen#491/#517 package command | closed | retired |
| zuraffa_codegen#495/#518 test import | closed | retired |
| zuraffa_codegen#502/#519 serviceField | closed | retired |
| zuraffa_codegen#505 primitive outputType | closed | retired |
| zuraffa_codegen#574 ephemeral use case scaffold | closed | retired |
| zuraffa_codegen#577 tdd verify crash on non-Dart evidence | open | cite only Dart test files in the test column |
| zorphy#1040 mutable collection fields | closed | retired; U16 is DONE |
| zuraffa#2454 dev.41 store decode | closed in dev.44 | retired; §5 resolved |

## Held packages (declared ↔ resolved)

`flutter pub outdated` on the 8.0.0-dev.52 train (issue #170). Every row is
either resolvable and bumped, or held by an upstream pin named here with the
exact constraint that holds it. No row is left unclassified, and no
`dependency_overrides` entry is added to move one.

| Package | Current | Latest | Class | Held by |
| --- | --- | --- | --- | --- |
| `zuraffa_core` | 8.0.0-dev.52 | 8.0.0-dev.52 | Resolvable | bumped in `pubspec.lock` (direct) |
| `zuraffa_ci` | 1.5.0 | 1.5.0 | Resolvable | bumped in `pubspec.lock` (direct dev; `^1.4.0` allows it) |
| `zuraffa_mutation_gate` | 0.17.0 | 0.18.0 | Latest-only (migration) | 0.18.0's gate runs `zuraffa_mutation_test` 2.0.0 as its engine; this repo depends on `mutation_test` 1.8.1, so the engine swap (plus the pinned reusable workflow commit) is the migration |
| `test` | 1.32.0 | 1.34.0 | Latest-only | Flutter SDK 3.50.1: `flutter_test` pins `test_api 0.7.14` |
| `test_api` | 0.7.14 | 0.7.16 | Latest-only | Flutter SDK 3.50.1: `packages/flutter_test/pubspec.yaml` pins `0.7.14` |
| `test_core` | 0.6.20 | 0.6.22 | Latest-only | `test 1.32.0`, itself held by the SDK's `test_api` pin |
| `material_color_utilities` | 0.13.0 | 0.13.1 | Latest-only | Flutter SDK 3.50.1: `packages/flutter/pubspec.yaml` pins `0.13.0` |
| `nocterm` | 0.8.0 | 0.9.0 | Latest-only | `hooksman 3.3.1` (latest): `nocterm: ^0.8.0` |
| `ansi_escape_codes` | 2.2.1 | 4.0.1 | Latest-only | `hooksman 3.3.1` → `nocterm 0.8.0` (`ansi_escape_codes: ^2.0.3`) |
| `equatable` | 2.1.0 | 3.0.0 | Latest-only | `hooksman 3.3.1` (`^2.0.7`) and `nocterm 0.8.0` (`^2.0.3`) |
| `scoped_deps` | 0.1.0+2 | 0.2.1 | Latest-only | `hooksman 3.3.1`: `scoped_deps: ^0.1.0+2` |

Evidence: `flutter pub outdated` lists the current/latest columns above, and
`flutter pub upgrade test` answers `No dependencies changed.` The mutation gate
was evaluated with
`dart run zuraffa_mutation_gate:zmutation_gate --measure-weights <file> --allow-dirty`
(841 mutants across 36 scoped files) and a graded survey of
`lib/src/data/datasources/navigation_scheme_policy.dart` (4 mutants, 0
survivors, `mutation_gate: pass`). A row moves only when its holder moves (an
SDK bump or a `hooksman` release), never by widening this repo's constraint
around it.

## Rules that stay in force

- Entities and value objects come only from the Zorphy 3.x generator.
- Behaviors are delivered as generated Zuraffa use cases.
- TDD with 100% line coverage.
