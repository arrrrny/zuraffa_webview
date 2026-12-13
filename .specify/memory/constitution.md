# Zuraffa WebView Constitution

## Core Principles

### I. Generated Domain Model (Zorphy 3.x) — NON-NEGOTIABLE

Every entity and value object is produced by the Zorphy 3.x generator. Hand-written
domain entities, value objects, or their generated companions (`*.zorphy.dart`,
`*.g.dart`) are forbidden. A provenance check fails the build when it finds one.
If the generator cannot express a required shape, the generator is fixed or the gap
is reported upstream; it is never bypassed with hand-written code.

### II. Use-Case Centric Delivery (Zuraffa 8)

Every behavior is a use case generated with Zuraffa 8 (`zuraffa_flutter`,
`zuraffa_codegen`, `zuraffa_ui`). Controllers, providers, repositories, and data
sources are generated artifacts, not hand-authored architecture. Presentation code
composes widgets and skins; it does not re-implement application logic.

### III. Clean Architecture and SOLID Boundaries

Dependencies point inward: domain knows nothing; application depends on domain and
ports; data and platform adapters implement ports; presentation depends on
application. The domain and application layers never import Flutter widgets,
platform implementations, or native channels. An automated dependency check
enforces the rule on every run. One reason to change per unit; interfaces are owned
by the consumer, not the implementer.

### IV. Test-First, 100% Line Coverage — NON-NEGOTIABLE

No production line is written before a failing test proves it is needed. The
red-green-refactor cycle is recorded in `tdd/cycle-log.md` with evidence. Line
coverage of the plugin's HAND-WRITTEN Dart code is 100%; a drop fails the gate.
Generator output (`*.zorphy.dart`, `*.g.dart`, and the emitted use cases under
`domain/usecases/`) is excluded: it is owned and tested by the generators'
own suites upstream, and re-testing every generated branch here would duplicate
them without adding assurance. Tests are
deterministic: no real network, no wall clock without injection, no sleeps to paper
over races. A behavior is not done until its test fails without it and passes with it.

### V. Typed Failure Taxonomy

Raw platform exceptions never escape an adapter. Every failure maps to a typed domain
error with a stable code, a safe human-readable description, and the original cause
preserved for diagnostics only. Operations on disposed resources fail typed. An
unsupported platform capability fails typed, never silently no-ops.

### VI. Platform Isolation Through One Port

Each platform (Android, iOS, macOS, Web, Windows, Linux) implements exactly one
platform port and declares its capability descriptor. The same contract suite runs
against every adapter. The full unit and contract suite must run with zero native
code, zero devices, and zero network access.

### VII. Upstream-First Misfire Protocol

Any misfire in Zorphy, Zuraffa, `zuraffa_codegen`, `zuraffa_flutter`, `zuraffa_ui`,
or the surrounding toolchain stops the work. It is reported immediately as a detailed
GitHub issue against the responsible repository (command, expected versus actual
output, minimal reproduction, root cause) before any workaround. The workaround is
documented in code with a link to the issue, and the task continues assuming the
issue will be fixed. Misfires are never rationalized away.

### VIII. Observable, Bounded, Private by Default

Every subsystem is bounded: capture buffers evict oldest-first, script results and
bridge payloads are size-capped, headless instances obey a cap. Sensitive values
(cookies, storage, headers, query parameters) are redacted from events, logs, and
captured exchanges. Interception never alters traffic unless explicitly enabled.
Disposal releases every resource and no callback fires afterwards.

## Delivery Constraints

- Package name `zuraffa_webview`, public repository `arrrrny/zuraffa_webview`,
  Apache-2.0, versioned from `0.1.0`.
- Flutter/Dart floor follows the current stable toolchain used by the project.
- No backward compatibility with `zikzak_inappwebview` is required or attempted.
- Legacy surfaces (custom tabs, service workers, proxy, tracing, printing,
  find-in-page, passkeys, OpenHarmony, MCP tools, VCR, pooling) are successor
  features with their own specifications.

## Quality Gates

A change is mergeable only when all of the following pass: analyzer with zero
warnings and zero errors, the full test suite, the 100% coverage gate, the dependency
boundary check, the generated-code provenance check, and the secret-redaction audit.
Documentation for public API and every typed error code is part of the change.

## Governance

This constitution outranks convenience and schedule. Amendments require a pull
request that states the principle changed, the rationale, and the migration for
affected code; the version is bumped with every amendment. Reviews check the
constitution explicitly. When a practice conflicts with it, the practice changes,
not the constitution.

**Version**: 1.1.0 | **Ratified**: 2026-12-12 | **Last Amended**: 2026-12-12 (coverage scope: hand-written code only, generated output excluded with rationale)
