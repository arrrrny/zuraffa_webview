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

## Rules that stay in force

- Entities and value objects come only from the Zorphy 3.x generator.
- Behaviors are delivered as generated Zuraffa use cases.
- TDD with 100% line coverage.
