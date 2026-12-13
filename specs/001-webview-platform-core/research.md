# Research: WebView Platform Core

**Feature**: 001-webview-platform-core | **Date**: 2026-12-12

Every decision below was made against the installed Zuraffa 8 prerelease
(`zuraffa_core` 8.0.0-dev.27), Zorphy 3.6.0 and the Flutter 3.50 toolchain, not from
older documentation.

## R1 — Package topology: one Flutter plugin package

**Decision**: A single Flutter plugin package at the repository root, with native hosts under
`android/ ios/ macos/ windows/ linux/` and the Web adapter in Dart.

**Rationale**: The product promise is "one platform port, six adapters, one contract suite".
One pub root keeps that contract in one test run and one coverage report. The predecessor's
federated layout existed to mirror an upstream project's release train; this rewrite has no
such constraint.

**Alternatives considered**: A federated monorepo (platform-interface + six platform packages +
umbrella). Rejected for now: seven pub roots, seven test runs, split coverage, and a
platform-interface seam that duplicates the port we already own. It remains a valid later split
if one platform needs an independent release cadence.

## R2 — Zuraffa 8 generation contract

**Decision**: Use only the v8 generator surface, in this order per capability:

1. `zfa entity create` for every entity, value object, event union and intent
   (`@ZorphyEntity`, `@ZorphyValue`, `@ZorphyUnion`, `@ZorphyIntent` archetypes).
2. `zfa make repository:<Entity>` for each repository interface.
3. `zfa make usecase:<Name>` for each behavior, over its intent.
4. `zfa make di` for registration.
5. `zfa build` to regenerate the colocated `.zorphy.dart` parts.

**Rationale**: `zuraffa_core`'s kernel defines `ZfaUseCase<I extends ZorphyIntentBase, O>` with
`call(intent, ctx) → Result<O, AppFailure>` and `execute(intent, ctx)` as the only body a
generated use case implements. Repositories are generated as interfaces returning
`Result<T, AppFailure>` with a trailing `ZfaContext`. Following the generator's own shapes is
what keeps the code regenerable.

**Alternatives considered**: Hand-writing Clean Architecture layers (forbidden by the
constitution and the user's mandate); using the v7 one-shot `zfa generate` (removed in v8).

## R3 — The single platform port

**Decision**: `WebViewPlatformPort` is an abstract interface in the data layer, owned by the
domain-facing repository. Each adapter implements it over an injected transport:

```text
WebViewRepository (generated interface)
        ▲
DataWebViewRepository (generated implementation)
        ▲
WebViewPlatformPort (abstract, one contract)
        ▲
Android | iOS | macOS | Web | Windows | Linux adapters
        ▲
Transport (method channel / iframe / WebView2 …)
```

Adapters hold no policy: they translate typed commands to the platform transport and transport
responses back to typed values. Every adapter declares a `PlatformCapabilities` entity.

**Rationale**: The constitution requires the domain and application layers to be ignorant of
platforms. The contract suite can then run against a fake port and every adapter's Dart double.

**Alternatives on the port shape**: one giant port (chosen) versus per-capability ports
(navigation, cookies, storage, capture). One port keeps the adapter matrix a single contract;
per-capability ports would be cleaner if adapters diverged sharply, which they do not at the
Dart boundary. The port is segmented by mixin-like capability groups internally if it grows.

## R4 — Testing and 100% line coverage

**Decision**: Three test tiers, all on the Dart VM except the acceptance tier:

1. **Entity tests** (generated seed test + hand-written invariants): Zorphy round-trips,
   validation, union exhaustiveness.
2. **Use-case tests**: each generated use case over a hand-written fake repository, asserting
   the typed `Result` for success and for every failure variant.
3. **Adapter contract tests**: one parameterized suite run against the fake port and each
   platform adapter's transport double; plus widget tests for presentation.
4. **Acceptance** (`example/integration_test`): real native webview on a device/simulator.

Coverage is enforced with `flutter test --coverage` and an lcov threshold check of 100% on
`lib/`. Every branch is exercised through fakes; nothing in `lib/` is excluded. The thin native
hosts are outside Dart coverage by definition and are covered by the acceptance tier instead.

**Rationale**: The verified TDD profile records `flutter_test`, `--plain-name`, `--coverage`
and no mutation tool. Platform edges are kept thin precisely so the testable core carries the
behavior.

**Alternatives considered**: `--platform chrome` for web adapter tests (requires Chrome and a
browser test harness; used only for the Web acceptance test); `coverage:ignore` comments
(rejected: they violate the 100% rule).

## R5 — Event and result modeling

**Decision**: Lifecycle events are a Zorphy union (`WebViewEvent`) with one leaf per event kind,
delivered as a Dart `Stream<WebViewEvent>`. JavaScript results are a Zorphy union
(`JavaScriptResult`) with success and typed failure leaves. Every consumer switches
exhaustively with no default arm.

**Rationale**: Zorphy unions give sealed exhaustiveness in Dart 3 without hand-writing the
variant classes, and they are the mandated generation path. A stream keeps ordering explicit.

**Alternatives considered**: `ChangeNotifier`-style callbacks (unordered, hard to test); raw
`Map` events (untyped, rejected by the failure-taxonomy principle).

## R6 — Native host strategy per platform

**Decision**: Each adapter's transport is native for its platform, using the platform's own
WebView engine:

| Platform | Engine | Host language |
| --- | --- | --- |
| Android | `android.webkit.WebView` | Java |
| iOS | `WKWebView` | Swift (SPM) |
| macOS | `WKWebView` | Swift (SPM) |
| Web | `HTMLIFrameElement` | Dart (`package:web`) |
| Windows | WebView2 | C++ |
| Linux | WPE WebKit | C++ |

**Rationale**: These are the engines the predecessor project proved on each platform; the
rewrite changes the Dart architecture, not the browser engines. Native hosts stay thin (a
command dispatcher plus event forwarder) so the Dart port carries the behavior and the tests.

**Alternatives considered**: A JavaScript-only cross-platform shim (impossible offline on
mobile/desktop); a plugin dependency per platform (defeats the one-port design).

## R7 — JavaScript bridge security

**Decision**: The bridge is disabled unless enabled in settings. It exposes exactly one global
(`window.zuraffaWebview`), registers only explicitly allowed handler names, validates the
calling origin against an allowlist, caps payload size, and accepts only JSON values. Replies
are correlated by id and settled exactly once; unknown handlers receive a typed error reply.

**Rationale**: A page is untrusted input. A bridge that is on by default or that exposes
arbitrary Dart objects is a remote-code-execution surface.

**Alternatives**: Evaluating ad-hoc JavaScript from the app side (already available, and not a
bridge); the predecessor's always-present `callHandler` global (rejected: opt-in is safer).

## R8 — Failure taxonomy

**Decision**: Reuse `AppFailure` from `zuraffa_core` as the only failure type. Domain-specific
conditions are expressed with its existing variants plus a stable `code` string
(`webview.disposed`, `webview.unsupported`, `webview.capacityExceeded`,
`webview.resultTooLarge`, `webview.bridgeOriginDenied`, …). A single `WebViewFailureMapper`
converts every transport error, platform error code and timeout into an `AppFailure`, keeping
the original cause in a structured log only.

**Rationale**: The constitution forbids raw exceptions crossing the port, and `AppFailure` is
already the sealed union the runtime understands. Extending it is impossible (it is sealed in
another package), so codes carry the domain detail.

**Alternatives**: A parallel `WebViewFailure` union (rejected: two failure vocabularies in one
API); throwing typed exceptions (rejected by the kernel contract).

## R9 — Capture buffer and redaction

**Decision**: The capture buffer is a ring of at most N entries (default 200, configurable),
evicting oldest first. Bodies are stored only for textual content types under a byte cap. A
single `SecretRedactor` runs over headers, query parameters, cookies and storage values before
anything is stored or emitted; it recognizes the documented sensitive names (authorization,
cookie, set-cookie, proxy-authorization, x-api-key, …) plus token-shaped values.

**Rationale**: Enterprise observability must not become a credential leak, and an unbounded
capture list is a memory leak with extra steps.

**Alternatives**: Storing raw exchanges and redacting on read (rejected: the secret still lands
on disk/logs); no capture at all (rejected: it is a required capability).

## R10 — Command ordering and lifecycle

**Decision**: Each view owns a serial command queue: operations are dispatched in call order and
correlated by id; the newest navigation supersedes an older in-flight load, which terminates as
`cancelled`. Disposal closes the queue, completes pending operations with a typed `disposed`
failure, cancels subscriptions and timers, and is idempotent. No event is emitted after
disposal.

**Rationale**: WebView engines are asynchronous and can reorder responses; without a serial
queue, a back-navigation can land on the wrong page, and without disposal discipline the
instance count leaks.

**Alternatives**: Fire-and-forget calls (the predecessor's source of race bugs); a global lock
across views (kills concurrency).

## R11 — Settings as an immutable value object

**Decision**: `WebViewSettings` is a Zorphy value object. Applying a change computes a typed
diff, sends only changed fields, and returns a `SettingsApplyReport` stating which fields
require a reload. Defaults are explicit constants, documented, and conservative (bridge off,
capture off, debugging off).

**Rationale**: Immutability makes settings comparable and testable; a diff avoids full reloads;
an explicit report prevents silent no-ops.

**Alternatives**: Mutable settings bag (rejected: untestable equality); one full-config apply
(rejected: needless reloads).

## R12 — Web adapter constraints

**Decision**: On Web the engine is an iframe. Same-origin pages support DOM access; cross-origin
pages are opaque, so origin-sensitive operations (cookie writes, storage, script evaluation)
fail with a typed `unsupported`/`permission` failure instead of pretending. The bridge is
injected only when same-origin. Platform capabilities declare this difference.

**Rationale**: The browser sandbox is a real platform difference, and the capability descriptor
exists so callers can branch instead of discovering it at runtime.

**Alternatives**: Hidden failures or no Web support (rejected: Web is in the platform matrix).

## R13 — Dependency strategy

**Decision**: Hosted constraints only in the plugin's `pubspec.yaml`; no `dependency_overrides`
in the committed package. Development against local checkouts is done with a temporary override
that is never committed.

**Rationale**: A published plugin with path overrides is unpublishable, and consumers must get
real versions. The fleet's dependency-bump rule also requires declared constraints to match
what actually resolves.

**Alternatives**: Permanent path overrides (rejected: breaks publishing and CI).

## R14 — Toolchain workarounds

**Decision**: Invoke `zfa` through the pub-managed wrapper (`PATH="$HOME/.pub-cache/bin:$PATH"`),
and scaffolded the plugin with `flutter create` plus the v8 architecture contract. Both are
recorded with issue links in `TOOLCHAIN.md` (`arrrrny/zuraffa#2428`,
`arrrrny/zuraffa_codegen#491`).

**Rationale**: The stale compiled binary shadows the current CLI, and the v8 package scaffold
is unreachable. The workaround keeps generation with `zfa` for everything the CLI still does.

## R15 — Use-case generation contract (validated against 8.0.0-dev.26)

**Decision**: Every behavior is an intent entity plus a generated `ZfaUseCase`. The intent is
declared in exactly one library; the use case names that intent as `intentType`, lists its
dependencies (each must resolve to exactly one library), and declares phases with
`name/inputType/outputType/serviceField/executeMethod`.

**Evidence**: `zfa make usecase:CreateWorkout --spec '{"identityFields":["id"],"phases":[{"name":"run","inputType":"CreateWorkoutIntent","outputType":"Workout","serviceField":"_service","executeMethod":"save"}]}'`
-> `CreateWorkoutIntent is declared by no library; CreateWorkoutRepository is declared by no library`.

**Second constraint**: an intent field's type must have a canonical command wire form. Zorphy
accepts primitives, `DateTime`, enums, allowlisted collections and `ZorphyPatch<T>` of a
standalone entity; a sibling `@ZorphyValue` is refused even in the same library:

`ZORPHY_E004: $LoadRequestIntent — intent field "request" has type "WebViewRequest" with no canonical command wire envelope.`

**Consequence**: intents carry primitive or JSON payloads and the use case boundary
reconstructs typed entities. Intent generation is therefore paired with the use case it drives,
not with the entity it describes.

## R16 — Entity generation facts on 8.0.0-dev.26

- `zfa entity create` is absent; `zfa make entity:<Name> --spec '{"fields":{...},"archetype":"..."}'`
  is the working route (zuraffa_codegen#491).
- The output path is the snake_case form of the class name: `WebViewHandle` ->
  `lib/src/domain/entities/web_view_handle/web_view_handle.dart`.
- There is no overwrite flag: regenerating with a changed spec requires deleting the generated
  source first.
- `build_runner` 2.17 warns that `--delete-conflicting-outputs` was removed and ignores it.
- Archetype lints are enforced at build time: lifecycle booleans on union branches are refused,
  and intent fields are restricted to the canonical command allowlist.
- The entity emitter imports only `zorphy_annotation`, so a field typed with a sibling entity
  never resolves and the build still exits 0 (zuraffa_codegen#498).
