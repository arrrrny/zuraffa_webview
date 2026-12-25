# Chore Assessment: split webview_module.dart into cohesive part files

- **Slug**: webview-module-split
- **Created**: 2026-12-25T08:56:29Z
- **Source**: https://github.com/arrrrny/zuraffa_webview/issues/259 (pasted issue text; parent epic #253)
- **Verdict**: in scope
- **Size**: small

## Report (verbatim or summarized)

Issue #259 (label `chore`) asks for a 1-PR-sized split bringing
`lib/src/di/webview_module.dart` (689 LOC on `master`) under the ecosystem's
strict 600-LOC ceiling on hand-written `.dart` files. Verified symbols:
`WebViewModule` (line 144) and `_PipelineUseCase` (line 673). The issue's rigid
plan: keep `webview_module.dart` as the single library root (zero public import
paths / exported symbols / API signatures change), extract cohesive sibling
`part` / `part of` files under `lib/src/di/webview_module/` (target 200–500 LOC
per file, hard cap 600), move no unrelated behavior, do not refactor logic or
rename public types, register new files in the mutation manifests atomically if
committed, and verify with `wc -l`, `flutter format --output=none
--set-exit-if-changed .`, `flutter analyze --fatal-infos`, `dart run api_summary
--check`, `flutter test --concurrency=2`.

Pre-flight (§2a/§3a of the work order): no `feat/issue-259` PR, issue 259 open,
no `Closes #259` commit on `master`, and the split is not on `master`
(`webview_module.dart` still 689 LOC, no `lib/src/di/webview_module/` directory;
`git log -S "class WebViewModule"` shows only the original introducing commit).
No existing chore assessment for this issue in `.specify/chores/`.

## Summary

Pure structural split: the 689-LOC library root becomes an imports + `part`
directives root, and its two top-level declarations move verbatim into cohesive
sibling part files under `lib/src/di/webview_module/`. No behavior, logic, name,
or import path changes. `WebViewModule` (the ZfaModule that registers every
WebView use case) moves to `webview_module/webview_module.dart`; the private
`_PipelineUseCase` pipeline wrapper moves to
`webview_module/pipeline_use_case.dart`. A Dart class cannot span parts, so the
two declarations are the smallest cohesive units; the registration call sites
stay inside `WebViewModule.register` because hoisting them would be a logic
refactor the issue forbids.

## Constitution Check

- **I (generated domain model)**: untouched — no entities/value objects involved.
- **II (use-case centric)**: untouched — the use cases and their registration are
  moved verbatim, not reimplemented.
- **III (clean architecture / boundaries)**: untouched — imports and the
  library's dependency direction are identical; only file placement changes.
- **IV (test-first, 100% line coverage)**: no new behavior is added, so there is
  no new production line to precede with a failing test; the change is a pure
  move of existing, already-tested code. Proof of zero behavior change is the
  green suite before/after plus `dart run api_summary --check` (public API
  identical) and a diff containing only moves + `part` directives. Coverage of
  the moved code is unchanged (same library, same declarations).
- **V (typed failures)**: untouched — no failure paths change.
- **VI (platform isolation)**: untouched — the platform port and its use are
  unchanged.
- **VII (upstream-first)**: no misfire expected; if the toolchain misfires, stop
  and report per §5b/§7.
- **VIII (private by default)**: `_PipelineUseCase` stays library-private
  (leading underscore) in its part; no new public surface.

## Affected Paths

- `lib/src/di/webview_module.dart` — rewritten as the library root: the 135
  existing imports + two `part` directives (was 689 LOC with both classes inline).
- `lib/src/di/webview_module/webview_module.dart` (new) — `part of
  '../webview_module.dart';` + the verbatim `WebViewModule` declaration (~530 LOC).
- `lib/src/di/webview_module/pipeline_use_case.dart` (new) — `part of
  '../webview_module.dart';` + the verbatim `_PipelineUseCase` declaration (~24 LOC).
- `mutation-scope.xml` — NOT modified: the manifest header states a file enters
  `<files>` only when its sweep is clean at 100%, and it tracks only
  `lib/src/domain/` and `lib/src/data/datasources/` (grep: 0 `lib/src/di/` entries,
  and `webview_module` absent from `mutation-sweep-backlog.txt`). Adding the new
  parts would widen the mutation gate without the mandated clean sweep, which the
  manifest and the work order forbid. The tracked layers are untouched, so the
  gated inventory stays 100% covered; `lib/src/di/**` was never tracked, so
  coverage is unchanged (0 → 0 for this area).
- `mutation-weights.txt` — not present in the repo (not committed); nothing to update.

## Proposed Approach

**Preferred**: 3-file split, behavior byte-identical.

1. Create `lib/src/di/webview_module/webview_module.dart` containing
   `part of '../webview_module.dart';` followed by the exact `WebViewModule`
   declaration (doc comment + class body) copied from the current root.
2. Create `lib/src/di/webview_module/pipeline_use_case.dart` containing
   `part of '../webview_module.dart';` followed by the exact `_PipelineUseCase`
   declaration.
3. Rewrite `lib/src/di/webview_module.dart` to keep the 135 imports verbatim and
   append `part 'webview_module/webview_module.dart';` and
   `part 'webview_module/pipeline_use_case.dart';`, removing both inline
   declarations. The root keeps the single library identity; every public import
   path and symbol is unchanged.

**Alternatives** (rejected): splitting `WebViewModule` across multiple parts by
extracting methods — impossible (a class cannot span parts) and would be a logic
refactor, which the issue forbids. Putting `_PipelineUseCase` back in the root —
keeps a 24-LOC helper out of the sibling directory the issue names, contrary to
the issue's grouping of both verified symbols.

**Paths likely to change**: the three files above only.

**Verification to run** (the issue's exact commands):
`wc -l` on the root + parts (all ≤ 600; hard cap; the 530-LOC `WebViewModule`
part is one cohesive class under the 600 hard cap — splitting it further would
refactor the class, which the issue forbids); `flutter format --output=none
--set-exit-if-changed .`; `flutter analyze --fatal-infos`; `dart run api_summary
--check`; `flutter test --concurrency=2`.

## Risks & Considerations

- A part file cannot contain imports; all imports must stay in the root. Moved
  verbatim, so no import drift — but a missed import breaks the build (caught by
  `flutter analyze`).
- The root becomes declaration-free (imports + parts only); confirmed valid Dart
  and preserved API via `api_summary --check` + `public_api_test`.
- LOC target: the `WebViewModule` part is ~530 LOC — above the soft 200–500
  target but under the 600 hard cap and the acceptance criterion's ≤ 600. Going
  under 500 would require splitting the class (forbidden). Documented, not hidden.
- Coverage: pure move within one library; line coverage of the moved declarations
  is unchanged. If the repo's coverage gate runs locally, re-run it to confirm no
  drop.

## Open Questions

- none
