# Toolchain notes (workarounds with upstream links)

This repository develops against the latest Zuraffa 8 prerelease and Zorphy 3.x.
Two upstream defects currently require a documented workaround. Per the project
mandate, each was reported before the workaround was applied.

## 1. `zfa` on PATH is a stale compiled binary

- **Symptom**: `zfa --version` reports `v8.0.0-dev.1` even after the CLI is
  activated from source, and prints
  `warn: zfa resolves to a different package (zfa v8.0.0-dev.1) at ~/.local/bin/zfa`.
- **Cause**: `~/.local/bin/zfa` is an old compiled AOT snapshot that shadows the
  pub-managed wrapper `~/.pub-cache/bin/zfa`.
- **Reported**: https://github.com/arrrrny/zuraffa/issues/2428
  (`scripts/rebuild.sh` in the zuraffa checkout targets `bin/zfa.dart`, which no
  longer exists there; the CLI lives in `zuraffa_codegen`).
- **Workaround**: use the pub-managed wrapper explicitly, or prepend it to PATH:

  ```bash
  PATH="$HOME/.pub-cache/bin:$PATH" zfa <command>
  # or
  ~/.pub-cache/bin/zfa <command>
  ```

  The wrapper was activated from the local `zuraffa_codegen` checkout
  (`dart pub global activate --source path ~/Developer/zuraffa_codegen`).

## 2. No package/plugin scaffold command in the v8 CLI

- **Symptom**: `zfa package create-plugin` (present in 8.0.0-dev.1 and documented
  in zuraffa's `docs/writing_zuraffa_packages.md`) is absent from 8.0.0-dev.26;
  `zfa make package` answers `plugin "package" is not wired for make yet
  (tracked in zuraffa_codegen#124)` while #124 is closed.
- **Reported**: https://github.com/arrrrny/zuraffa_codegen/issues/491
- **Workaround**: scaffold the Flutter plugin with
  `flutter create --template=plugin --platforms=android,ios,macos,web,windows,linux`,
  then wire the v8 architecture contract from a `zfa init` template
  (`zuraffa_core` + Zorphy dependencies, `build.yaml`, `chain.yaml`).
  Entities, repositories and use cases are still generated only through
  `zfa entity create` / `zfa make` / `zfa build`.

## 3. v8 CLI subcommand surface is narrower than the docs

- **Symptom**: `zfa entity create` (the documented canonical first step) is gone in
  8.0.0-dev.26 (`zfa entity --help` lists only `migrate`), `zfa build` is not a
  command, and `zfa entity create --help` hangs until killed.
- **Evidence**: posted on https://github.com/arrrrny/zuraffa_codegen/issues/491
- **Workaround**: the same capability is reachable through the plugin system:

  ```bash
  PATH="$HOME/.pub-cache/bin:$PATH" zfa make entity:WebViewHandle \
    --spec '{"principalKey":"id","fields":{"id":"String"}}'
  ```

  Entity field maps are `{"fieldName":"Type"}`; the archetype is selectable with
  `"archetype":"entity|value|union|state|intent"`. When `make` does not finish the
  Zorphy part generation, run `dart run build_runner build --delete-conflicting-outputs`
  as the documented fallback (never hand-edit a `.zorphy.dart` part).

## 4. Generated entity seed test imports `package:test`

- **Symptom**: the seed test emitted by `zfa make entity:<Name>` starts with
  `import 'package:test/test.dart';`, and `flutter test` fails with
  `Couldn't resolve the package 'test'` / `Method not found: 'expect'`.
- **Cause**: the emitter does not distinguish a Flutter package (which ships
  `flutter_test`) from a pure Dart one.
- **Reported**: https://github.com/arrrrny/zuraffa_codegen/issues/495
- **Workaround**: `flutter pub add --dev test` so the generated import resolves.
  Do not edit the generated seed test by hand.

## Rules that stay in force

- Entities and value objects come only from the Zorphy 3.x generator.
- Behaviors are delivered as generated Zuraffa use cases.
- TDD with 100% line coverage.

## 5. Flutter Web lane: RESOLVED in the published framework

- **Symptom (past)**: `flutter test --platform chrome` failed to compile any test that
  transitively imports the published `zuraffa_core`:
  `The integer literal 0xcbf29ce484222325 can't be represented exactly in JavaScript`
  (`zuraffa_core/lib/src/durable/canonical_json.dart`).
- **Reported**: https://github.com/arrrrny/zuraffa/issues/2434
- **Resolution**: the fix ships in the published `zuraffa_core` 8.0.0-dev.35, so the
  temporary git `dependency_overrides` block was removed and the package is resolved from
  pub.dev again (zuraffa / zuraffa_core / zuraffa_flutter 8.0.0-dev.35, zorphy 3.7.0).
- `flutter test --platform chrome test/web/dom_web_content_host_browser.dart` passes
  (11 tests) and CI runs it in the `test-web` job. The file has no `_test.dart` suffix on
  purpose, so the default VM suite never loads it.
- One additional fix was ours: the JS compiler rejects a tear-off of the interop
  `setItem` extension member, so the Web host calls it through a closure.

## 6. Value-object collection fields stay mutable

- **Symptom**: a `@ZorphyValue` field of type `Map<String, String>` is emitted as
  `Map<String, String>.of(headers)` - a copy, but still mutable, so the value object can be
  mutated after construction.
- **Reported**: https://github.com/arrrrny/zorphy/issues/1040
- **Workaround**: none inside the entity (generated code must not be hand-edited).
  Consumers copy before use; the test-list behavior U16 stays PENDING until Zorphy offers
  an immutable-collection option.

## 7. Intent fields are limited to the command wire envelope

- **Symptom**: an intent field typed with a project union fails generation:
  `ZORPHY_E004: intent field "method" has type "WebViewHttpMethod" with no canonical
  command wire envelope` (`--> fix: replace with a @ZorphyValue command payload`).
- **Status**: still enforced in zorphy 3.7.0 (retried 2026-12-13, also with a
  `@ZorphyValue` union root - still refused).
- **Workaround**: intents carry primitives (the union case as a `String`); the typed
  unions live on the domain entities and the adapter converts at the boundary.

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
- **`sip run proof` is defined but red on `master`**: `zfa proof check`
  reports presentation-layer ZFA004/ZFA006/ZFA007 findings that
  arrrrny/zuraffa_webview#40 (PR #48) repairs. CI does not gate `proof` until
  that lands; the `pre_push` hook does run it, so a push is blocked while the
  tree is red.
- **`sip run build macos|ios` needs a macOS host.** The native example builds
  run on the CI runners (macOS/Windows); only `build android` is exercisable on
  a Linux host.

## Audit of the filed reports (2026-12-13)

| Report | Latest source | Action |
| --- | --- | --- |
| zuraffa#2428 rebuild script | fixed | none |
| zuraffa#2434 web compile | fixed in the published zuraffa_core 8.0.0-dev.35 | git override removed; web lane green from pub.dev |
| zuraffa_codegen#498 sibling types | fixed | flattening already reverted |
| zuraffa_codegen#495/#518 test import | still `package:test` in scaffolds emitted by the installed dev.27 | keep the `test` dev dependency until the CLI is upgraded and the scaffolds regenerated |
| zuraffa_codegen#491/#517 package command | still broken in dev.27 | manual `flutter create` scaffold |
| zuraffa_codegen#502/#519 serviceField | still broken | pass `serviceField` explicitly |
| zuraffa_codegen#505 primitive outputType | still open | return a domain type instead |
| zuraffa_codegen#574 ephemeral use case scaffold | open | keep durable use cases, identity by nonce |
| zuraffa_codegen#577 tdd verify crash on non-Dart evidence | open | cite only Dart test files in the test column |
| zorphy#1040 mutable collection fields | open | copy before use; U16 stays PENDING |

Also fixed by the 2026-12-13 upgrade (no workaround left): `WebViewConfiguration`'s
nullable `initialRequest` is now emitted as a truly optional field by zorphy 3.7.0.
