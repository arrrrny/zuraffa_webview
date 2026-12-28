# Chore Assessment: Resolve api_summary non-public types in public signatures

- **Slug**: api-non-public-types
- **Created**: 2026-12-28
- **Source**: https://github.com/arrrrny/zuraffa_webview/issues/287 (host: github.com — allowlisted; read via `gh issue view`)
- **Verdict**: in scope
- **Size**: medium

## Report (verbatim or summarized)

Issue #287 (`chore`), authored by `arrrrny`, is the decision item scoped by
#280 item 3: `dart run api_summary --check` is red on `master` because public
API signatures expose non-public types. The measured output at `0511f15`
listed 16 types, split into:

1. **9 public-named but unexported types** — `ApplySettingsIntent`,
   `CredentialChallengeRegistry`, `HeadlessViewPoolPort`, `PrintJobRegistry`,
   `ProfileStoreKeyResolver`, `SweepOrphanedStoresIntent`, `SweptStoresResult`,
   `WebViewContentHost`, `WebviewWindowsContentHost` — intended public API not
   re-exported by the package barrel.
2. **Library-private `_` implementation details** — `_ContentPort`,
   `_InteractionPort`, `_ServicesPort` (the `WebViewPlatformPort` facet
   interfaces), plus the `_WebViewController*` mixins.

Options recorded in the issue: **A** barrel completion (+ scoped
opt-out/waiver for `_` implementation details), **B** scoped opt-out only, or
**C** accept-red with rationale.

Owner measurement comment (2026-12-26T17:56:42Z): with
`zuraffa_ci:api_summary --check` (`1.5.9`, carrying the vendored
`dart-lang/tools#3009` fix) the 4 `_WebViewController*` false positives
disappear, leaving **12** findings — the 9 unexported public types and the 3
library-private `implements` interfaces (`_ContentPort`, `_InteractionPort`,
`_ServicesPort`), noting these 3 "can be made public or handled cleanly
without `--allow-non-public-types`".

## Summary

Pick **Option A** and implement it without any `--allow-non-public-types`
opt-out for the 12 real findings: export the 9 public-named types from the
package barrel, and make the 3 `WebViewPlatformPort` facet interfaces public
(they are the public port's own `implements` facets, declared in the exported
`webview_platform_port.dart` library). The remaining library-private
implementation details (`_WebViewController*` mixins, `_HostWebViewAdapterBase`)
are only used in `extends`/`with` clauses and cannot be exported in Dart; the
fixed `api_summary` vendored in `zuraffa_ci` ≥ 1.5.9 already exempts them
(`dart-lang/tools#3009`), and they are explicitly waived on the stale
standalone `api_summary` 1.3.1 with that rationale recorded here. This is
public-API gate maintenance, not a feature or a bug fix.

## Decision record (Option A — barrel completion + public port facets)

- **9 unexported public-named types → export from `lib/zuraffa_webview.dart`.**
  They already appear in exported signatures (e.g. `HostWebViewAdapter` takes
  `WebViewContentHost`, `CredentialChallengeRegistry`; `WebViewPlatformPort`
  exposes `HeadlessViewPoolPort`, `PrintJobRegistry`, `ProfileStoreKeyResolver`;
  `WebViewPlatformSurface` uses `WebviewWindowsContentHost`). Callers importing
  only the barrel cannot name them today; exporting completes the public API.
- **`PendingCredential` → export too (one-step cascade).** Exporting
  `CredentialChallengeRegistry` exposes its public `List<PendingCredential>`
  methods (`pendingOf`, `drainAuth`), so the Zorphy entity
  `lib/src/domain/entities/pending_credential/pending_credential.dart` becomes
  the one additional unexported public type (confirmed by the fixed checker,
  which reported only `PendingCredential` after the first 12 were handled).
  It is exported from the barrel like every other domain entity.
- **3 library-private `implements` interfaces → make public.** Rename
  `_InteractionPort` → `InteractionPort`, `_ContentPort` → `ContentPort`,
  `_ServicesPort` → `ServicesPort` in `lib/src/domain/ports/webview_platform_port/`.
  They are the declared facets of the exported `WebViewPlatformPort` interface
  and are part of its contract, not adapter internals.
- **Library-private implementation details → waiver, not export.** The
  `_WebViewControllerBridge/Browsing/Delegates/Storage` mixins,
  `_HostWebViewAdapterBase` and `_WindowsUnsupportedOperations` are `_`-private
  types used only in `extends`/`with` clauses; Dart makes them unexportable by
  design. Waived with rationale (they are implementation details, never public
  API). The fixed checker (`zuraffa_ci:api_summary` ≥ 1.5.9) already treats
  them as unexposed (`dart-lang/tools#3009`), so no opt-out flag is needed with
  the fixed tool.

  **Recorded waiver (stale standalone `api_summary` 1.3.1 only)** — after the
  exports above, `dart run api_summary --check` (1.3.1, the pub.dev standalone,
  which predates `dart-lang/tools#3009`) still lists exactly these 6
  library-private `extends`/`with`-only types:
  `_HostWebViewAdapterBase`, `_WebViewControllerBridge`,
  `_WebViewControllerBrowsing`, `_WebViewControllerDelegates`,
  `_WebViewControllerStorage`, `_WindowsUnsupportedOperations`. They are
  implementation details (not part of the public API), cannot be exported in
  Dart, and are not "wholesale export of internals" candidates; the global
  `--allow-non-public-types` flag stays unchanged in `scripts.yaml` until #285's
  tool switch (`zuraffa_ci:api_summary`). Evidence for the fixed checker:
  in a throwaway pass, `dart run zuraffa_ci:api_summary --write` followed by
  `dart run zuraffa_ci:api_summary --check` (no `--allow-non-public-types`)
  exits 0 — zero non-public findings.
- **Global `--allow-non-public-types` is not used as the fix.** The repo's
  `scripts.yaml` gate still passes it while `zuraffa_ci:api_summary`'s
  tool-switch + mixin-flattening golden refresh is owned by #285 (PR #290,
  kept separate per the issue's acceptance criterion 3); once #285 lands the
  flag can be dropped because the remaining findings are zero.

## Constitution Check

- **I. Generated Domain Model** — no entity or value object changes; the two
  Zorphy-generated types (`ApplySettingsIntent`, `SweptStoresResult`) are only
  re-exported.
- **II. Use-Case Centric Delivery** — no hand-written use cases or
  architecture layers; `SweepOrphanedStoresIntent` is only re-exported.
- **III. Clean Architecture and SOLID Boundaries** — changes are limited to
  the package barrel and `lib/src/domain/ports/` (domain-owned port types);
  dependency direction is unchanged and the dependency-rule test stays valid.
- **IV. Test-First** — a new barrel-nameability test in
  `test/architecture/public_api_test.dart` is written first and run red
  (the types are not exportable from the barrel), then green after the exports
  and renames.
- **Quality Gates** — `api.txt` golden is refreshed with the repo's gate tool
  (`dart run api_summary --write`, the same tool `scripts.yaml` gates with);
  no generated files are edited; the public types already carry doc comments
  (constitution: public API documentation is part of the change).

## Affected Paths

- `lib/zuraffa_webview.dart` — add the 10 barrel exports (9 named in #287 +
  `PendingCredential`).
- `lib/src/domain/ports/webview_platform_port.dart:129` — `implements`
  clause uses the public facet names.
- `lib/src/domain/ports/webview_platform_port/content.dart:4` — rename
  `_ContentPort` → `ContentPort`.
- `lib/src/domain/ports/webview_platform_port/interaction.dart:4` — rename
  `_InteractionPort` → `InteractionPort`.
- `lib/src/domain/ports/webview_platform_port/services.dart:4` — rename
  `_ServicesPort` → `ServicesPort`.
- `test/architecture/public_api_test.dart` — add the barrel-nameability test.
- `api.txt` — regenerate the golden for the widened public surface.
- `.specify/chores/api-non-public-types/assessment.md` — this decision record.

## Proposed Approach

**Preferred**: Option A as recorded above. Export the 10 types (the 9 named in
the issue plus the `PendingCredential` cascade), rename the 3 facet interfaces,
refresh `api.txt` with `dart run api_summary --write`, and prove the fixed
checker reports zero non-public findings in a throwaway pass
(`dart run zuraffa_ci:api_summary --write` then `--check`, no opt-out) without
committing the #285 mixin-flattening golden.

**Alternatives**:
- Option B (scoped opt-out only) — leaves the 9 public-named types unusable
  from the barrel; rejected because the operator measurement shows the 3
  `implements` interfaces can be resolved cleanly without any opt-out.
- Option C (accept-red with rationale) — leaves the gate red for all 12;
  rejected because 12/12 are fixable in the narrow scope the issue names.

**Verification to run**:
- Red: `flutter test --concurrency=2 test/architecture/public_api_test.dart`
  (nameability test fails before the exports/renames).
- Green: same command after the change.
- `dart run api_summary --check --allow-non-public-types` — exit 0 (repo gate
  + refreshed golden).
- `dart run api_summary --check` — records the remaining 5 library-private
  `extends`/`with` false positives on the stale standalone 1.3.1.
- Throwaway copy: `dart run zuraffa_ci:api_summary --write && dart run
  zuraffa_ci:api_summary --check` (no opt-out) — exit 0, zero non-public
  findings with the fixed tool.
- `dart format` on the touched paths; `dart analyze` on the touched paths;
  dependency-rule and port-parity architecture tests as the touched slice.

## Risks & Considerations

- The public API surface grows: 9 exports plus the 3 facet interfaces and their
  members appear in `api.txt`. This is the intended barrel completion; the
  golden diff is reviewed as part of the PR.
- No runtime behavior changes; no native/Win/Linux host code is touched, so the
  Windows-only CI build remains unverified on this macOS host (reported
  `inconclusive: platform`, and this chore touches no Windows-specific code).
- #285's mixin-flattening golden refresh and `zuraffa_ci:api_summary` gate
  switch stay out of this PR; `api.txt` is regenerated with the same tool the
  committed gate uses today.

## Open Questions

None.
