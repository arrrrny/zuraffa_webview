# Research: macOS Settings Parity

**Date**: 2026-12-14
**Sources measured**: `zikzak_inappwebview_platform_interface` settings entity
(154 fields, itself a Zorphy entity), `zikzak_inappwebview_macos` host, and the
current `zuraffa_webview` settings entity (11 fields).

## Decisions

### D1. Model shape: one generated settings entity with the full field set

- **Decision**: Extend the existing Zorphy `WebViewSettings` entity to the full
  shared field set, grouped by concern with doc comments. Keep the current 11
  field names and semantics.
- **Rationale**: The reference's own settings type is a Zorphy entity with the
  same shape. It keeps field access typed, satisfies constitution I, and makes
  serialization automatic.
- **Alternatives considered**: A generic `Map<String, Object?>` with a schema
  (rejected: loses typing and invites silent drops); one entity per concern,
  composed (rejected: 154 cross-field interactions and a composed wire format
  add complexity without user value).

### D2. Defaults come from the reference, verified by a parity test

- **Decision**: Each field's default mirrors the reference's initializer. A
  checked-in defaults table (generated from the reference source once) is
  compared field-by-field in a test.
- **Rationale**: FR-002 requires documented defaults matching the reference;
  a table-driven comparison catches drift when either side changes.
- **Alternatives considered**: Hand-copying defaults into doc comments only
  (rejected: unverifiable); importing the reference package at test time
  (rejected: adds a dependency on the legacy package).

### D3. One classification table: runtime, creation-only, or unsupported

- **Decision**: A single table classifies every field for macOS as
  `runtime`, `creationOnly`, or `unsupported(reason)`. Applying a profile walks
  the table; the report is derived from it.
- **Rationale**: FR-004/FR-006/FR-012/FR-013 need one source of truth. A test
  asserts every field appears exactly once in the table.
- **Alternatives considered**: Per-apply `switch` statements in Dart and Swift
  with no shared table (rejected: drift between the two sides is invisible).

### D4. Mapping lives behind the port; Swift owns WKWebView specifics

- **Decision**: Dart sends the changed name→value map over the existing
  `applySettings` channel op. The Swift host owns a per-setting applier and
  returns `{applied, immutable, unsupported}`. The Dart adapter validates the
  report shape and builds the typed `SettingsReport`.
- **Rationale**: Constitution III keeps platform knowledge out of domain and
  application. The host is where `WKWebViewConfiguration` / `WKWebView` exist.
- **Alternatives considered**: A Dart-side mapping of WKWebView property names
  (rejected: platform implementation detail in the data adapter is acceptable,
  but the actual native calls must be Swift).

### D5. Runtime apply is a diff

- **Decision**: `ApplySettings` computes the diff between the view's current
  settings and the requested ones, sends only changed fields, merges the result,
  and reports creation-only and unsupported fields.
- **Rationale**: FR-005, FR-006, SC-005; avoids re-applying invariants and
  avoids cancelling a load.

### D6. Validation is per field, aggregated into one typed error

- **Decision**: A validator registry per field (range, enum membership, URL,
  non-negative) collects every violation and returns one typed
  `webview.invalidRequest` failure listing field names and expected ranges.
- **Rationale**: FR-008; one error is easier for callers than first-failure.

### D7. Completeness is proven by classification, not 154 native tests

- **Decision**: SC-002 is satisfied by a table-driven test that asserts each
  field is either mapped (with an applier) or explicitly unsupported with a
  reason, plus representative end-to-end tests per behavior group.
- **Rationale**: 154 native assertions would be slow and duplicate the table;
  the table is the actual contract and the representative tests prove it works.

## Open questions (resolved)

- *Does macOS support runtime changes?* Many `WKWebView` properties are
  mutable; configuration-object values are creation-only. The classification
  table records this per field, and the spec treats immutability as a
  documented platform fact (FR-006).
- *What about Android/iOS-only settings?* They are represented and classified
  `unsupported` on macOS, never dropped (FR-004).
