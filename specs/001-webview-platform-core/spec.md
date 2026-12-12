# Feature Specification: WebView Platform Core

**Feature Branch**: `001-webview-platform-core`

**Created**: 2026-12-12

**Status**: Draft

**Input**: User description: "Build zuraffa_webview: an enterprise-grade Flutter WebView plugin. Greenfield rewrite with no backward compatibility with zikzak_inappwebview. It embeds web content in a Flutter app and exposes a typed, usecase-driven controller: load/navigate/reload/stop, history back/forward, JavaScript evaluation with typed results, cookie read/write/delete, per-view settings, lifecycle events and deterministic disposal. It supports an embedded (visible) webview, a headless webview for automation and scraping, and an in-app browser window. All platform engines (Android, iOS, macOS, Web, Windows, Linux) sit behind one platform port so domain and usecases are platform-agnostic and fully testable without native code. Mandated delivery stack: every entity and value object generated with Zorphy 3.x; every behavior delivered as a usecase generated with Zuraffa 8 (zuraffa_flutter, zuraffa_codegen, zuraffa_ui); Clean Architecture + SOLID; TDD with 100% line coverage. Any toolchain misfire must be reported immediately as a GitHub issue with evidence before a workaround is applied."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Embedded WebView with a Typed Controller (Priority: P1)

An app developer drops a WebView into a widget tree, points it at a page, and drives
it through one typed controller: load, reload, stop, history navigation, current URL
and title, loading progress, and deterministic disposal. The developer never touches
a platform channel or a native type.

**Why this priority**: Everything else composes over this. Without a reliable,
typed, platform-agnostic embedded view there is no product.

**Independent Test**: Render the widget against a recording fake engine, drive every
controller operation, and assert the exact commands the engine received plus the
typed event sequence the developer observed. No native code, no device, no network.

**Acceptance Scenarios**:

1. **Given** a WebView widget configured with an initial request, **When** it mounts, **Then** the platform port receives exactly one create command carrying the fully resolved configuration, and the developer receives a `created` event with a stable view handle.
2. **Given** a mounted view, **When** the developer loads a URL, **Then** the port receives the request (URI, method, headers, optional body) and a `loadStarted` event carrying the same URI is emitted.
3. **Given** a page loading, **When** the engine reports progress and completion, **Then** the developer observes ordered `progressChanged` events and a terminal `loadStopped` event with the final URL, title, and 100% progress.
4. **Given** a load that fails, **When** the engine reports the failure, **Then** a typed `loadFailed` event carries a classified error (network, timeout, HTTP status, cancelled, TLS, unknown) plus a safe human-readable description, and the view remains usable for the next load.
5. **Given** a mounted view with history, **When** the developer calls back, forward, reload, or stop, **Then** exactly one corresponding command reaches the port and `canGoBack` / `canGoForward` update from engine events, never from optimistic local guesses.
6. **Given** a mounted view, **When** the developer disposes it, **Then** all engine resources are released, no further events are delivered, and a second dispose is a harmless no-op.
7. **Given** an in-flight operation, **When** the view is disposed, **Then** the pending operation completes with a typed `disposed` error instead of hanging or throwing an untyped exception.
8. **Given** a settings change, **When** the developer applies it, **Then** the configuration is immutable (a new value is produced) and only the changed settings are sent to the port.

---

### User Story 2 - JavaScript Evaluation and Script Injection (Priority: P1)

The developer runs JavaScript in the page and receives a typed result, and injects
user scripts that run at document start or document end on every matching page.

**Why this priority**: A WebView without programmable page interaction is a browser
tab, not an SDK.

**Independent Test**: Against a fake engine, return every JSON-serializable value
shape from an evaluation and assert the typed round-trip; make the engine throw and
assert a typed JavaScript error; add, list and remove user scripts and assert the
engine's registration log.

**Acceptance Scenarios**:

1. **Given** a loaded page, **When** the developer evaluates a script returning a string, number, boolean, list, map, or null, **Then** the developer receives the same value with its type preserved.
2. **Given** a script that throws in the page, **When** the developer evaluates it, **Then** the developer receives a typed JavaScript error carrying the message and, when available, the stack, and the app does not crash.
3. **Given** a script returning a value above the configured size ceiling, **When** it is evaluated, **Then** the call fails with a typed `resultTooLarge` error rather than truncating silently.
4. **Given** the developer adds a user script for document start, **When** a page loads, **Then** the engine runs it before page scripts; a document-end script runs after the DOM is ready.
5. **Given** several views, **When** a script is added to one, **Then** the other views are unaffected (per-view isolation).
6. **Given** a disposed view, **When** the developer evaluates or injects, **Then** the call fails with a typed `disposed` error.

---

### User Story 3 - Cookies and Web Storage (Priority: P2)

The developer reads, writes, and deletes cookies for a URL, and reads and writes
local and session storage for an origin, with sensitive values kept out of logs and
events.

**Why this priority**: Session management is the difference between a demo and a
production integration (login flows, scraping, logout).

**Independent Test**: Against an in-memory cookie store and storage port, exercise
upsert/delete/clear, attribute preservation, origin isolation, and a seeded-secret
audit that scans every emitted event and log line.

**Acceptance Scenarios**:

1. **Given** cookies exist for a URL, **When** the developer reads them, **Then** each cookie carries name, value, domain, path, expiry, secure, httpOnly, and sameSite.
2. **Given** a cookie, **When** the developer sets it, **Then** an existing cookie with the same name, domain and path is updated in place and a different path creates a distinct entry.
3. **Given** a cookie, **When** the developer deletes it by name (optionally scoped by domain and path) or clears all, **Then** the store reflects exactly that removal and nothing else.
4. **Given** two views in the same browser profile, **When** one sets a cookie, **Then** the other observes it; views in different profiles do not share it.
5. **Given** a page origin, **When** the developer writes local or session storage, **Then** the write is visible only from that origin, and a write for a different origin is refused with a typed error.
6. **Given** a cookie value or storage value that looks like a credential, **When** the plugin emits events or logs, **Then** the value is redacted.

---

### User Story 4 - Headless WebView Automation (Priority: P2)

An automation or scraping developer creates a WebView with no UI, loads pages,
evaluates JavaScript, reads content and cookies, and disposes it deterministically,
optionally running several instances concurrently under a configured cap.

**Why this priority**: This is the primary reason the zuraffa ecosystem needs a
WebView at all (agent browsing, scraping, pre-rendering).

**Independent Test**: Create headless views without a widget tree, run a
load → evaluate → read → dispose script against a fake engine, assert the same
controller contract as the embedded view, and assert that the instance count
returns to zero after disposal.

**Acceptance Scenarios**:

1. **Given** no widget tree, **When** the developer creates a headless view, **Then** it exposes the same controller contract as an embedded view.
2. **Given** a headless view, **When** the developer awaits a load and evaluates a script, **Then** the result and events match the embedded behavior for the same engine responses (one behavior matrix, two hosts).
3. **Given** a configured instance cap, **When** the developer creates more live views than the cap, **Then** the oldest releasable instance is released, and if none can be released the create fails with a typed `capacityExceeded` error.
4. **Given** a headless view, **When** the developer disposes it, **Then** the engine is torn down, timers and subscriptions are cancelled, and no callback fires afterwards.
5. **Given** one hundred create/dispose cycles, **When** they complete, **Then** the live instance count is zero and no resources remain registered.

---

### User Story 5 - In-App Browser Window (Priority: P3)

The developer opens a full browser experience inside the app: a URL bar reflecting
the current page, back/forward/reload/close controls, a progress indicator, and
configurable chrome, backed by the same controller.

**Why this priority**: It turns the SDK into a complete product surface for links,
OAuth, and agent browsing, but it depends on the embedded core.

**Independent Test**: Drive the browser through a fake host, assert toolbar state
reflects controller events, and assert close disposes the underlying view exactly
once.

**Acceptance Scenarios**:

1. **Given** a browser configured with an initial URL, **When** it opens, **Then** the page loads and the toolbar shows the live URL, title, progress, and accurate back/forward enablement.
2. **Given** an open browser, **When** the user taps back, forward, reload, or close, **Then** the underlying controller receives exactly that command and close disposes the view.
3. **Given** a browser, **When** the developer supplies custom chrome options (title, toolbar visibility, colors, share/copy actions), **Then** the rendered chrome matches them.
4. **Given** a link to a disallowed URL scheme, **When** it is navigated, **Then** it is refused with a typed error and the current page is unchanged.

---

### User Story 6 - JavaScript Bridge (Priority: P3)

The page and the app exchange typed messages: the page calls registered handlers and
awaits replies, and the app pushes messages to the page.

**Why this priority**: Two-way communication unlocks hybrid apps, but it is an
additive layer over a working view.

**Independent Test**: With the bridge enabled and a fake page transport, call a
registered handler from the page side and assert the typed reply; send an app-side
message and assert the page receives it; assert unknown handlers and disallowed
origins are refused.

**Acceptance Scenarios**:

1. **Given** a registered handler, **When** page JavaScript calls it with a JSON payload, **Then** the handler runs and its reply resolves the page-side promise.
2. **Given** no registered handler, **When** the page calls an unknown name, **Then** the page receives a typed error reply naming the unknown handler.
3. **Given** an origin not on the allowlist, **When** the page attempts a bridge call, **Then** the call is refused and no handler runs.
4. **Given** a payload that is not JSON-serializable or exceeds the size cap, **When** it is sent, **Then** it is refused with a typed error on both directions.
5. **Given** the app sends a message, **When** the page listens, **Then** the page receives exactly the sent payload exactly once.
6. **Given** the bridge is not enabled, **When** the page attempts a call, **Then** nothing is exposed to the page.

---

### User Story 7 - Network Capture and Interception (Priority: P4)

The developer opts in to observing the traffic a view makes, and can allow, block,
or redirect requests by ordered rule.

**Why this priority**: Observability and control are enterprise requirements, but
they are only meaningful once browsing works.

**Independent Test**: Against a fake network port, record requests and responses,
assert the captured fields and the redaction of seeded secrets, then apply ordered
rules and assert allow/block/redirect decisions including the default-allow case.

**Acceptance Scenarios**:

1. **Given** capture is enabled, **When** a page issues requests, **Then** each captured entry carries URL, method, status, content type, size, timing, and a correlation id, and the body only when it is textual and within the byte cap.
2. **Given** capture is enabled, **When** a header, query parameter, or cookie is sensitive, **Then** its value is redacted in the captured record.
3. **Given** interception is disabled, **When** requests flow, **Then** traffic is never modified.
4. **Given** ordered interception rules, **When** a request matches allow, block, or redirect, **Then** the first matching rule wins and an unmatched request is allowed.
5. **Given** a long-lived view, **When** thousands of requests are captured, **Then** the buffer stays bounded and the oldest entries are evicted first.
6. **Given** capture is enabled, **When** the developer reads the buffer, **Then** entries are returned newest-first with stable ids and bodies retrievable by id.

---

### User Story 8 - One Platform Port, Six Adapters (Priority: P2)

A platform maintainer implements one port for Android, iOS, macOS, Web, Windows, or
Linux. The domain and use cases never import a platform implementation, and the same
contract suite runs against every adapter.

**Why this priority**: It is the architectural promise of the product and the reason
the core can be tested with no native code.

**Independent Test**: A parameterized contract suite runs against a fake adapter and
against each platform adapter's Dart-side double; an import-boundary check proves no
domain or application file references a platform package.

**Acceptance Scenarios**:

1. **Given** the domain and application layers, **When** the dependency check runs, **Then** zero files import a platform implementation, Flutter UI, or a native channel.
2. **Given** each of the six adapters, **When** the shared contract suite runs, **Then** every adapter passes identical behavior assertions.
3. **Given** a platform that cannot support an operation, **When** it is invoked, **Then** the capability descriptor declares it and the call fails with a typed `unsupported` error rather than silently doing nothing.
4. **Given** a platform channel that times out or reports a native failure, **When** the operation is invoked, **Then** the failure surfaces as a typed domain error with a stable code and the original cause preserved for diagnostics.
5. **Given** the web adapter, **When** the suite runs in a browser, **Then** it passes the same contract as the native adapters.

---

### Edge Cases

- Navigation requested while another load is in flight: the newest request wins and the superseded load terminates as `cancelled`.
- Rapid reload/stop sequences: commands are delivered in call order and events are never attributed to the wrong load.
- Back when history is empty: no command is sent and state is unchanged.
- Evaluate during navigation: the call is queued or fails typed, never silently dropped.
- Cookie for a malformed URL, an expired cookie, or duplicate names on different paths.
- Storage cleared while the page is still using it.
- JavaScript result that is circular, non-serializable, or above the size ceiling.
- Headless cap reached with every instance unreleasable.
- Dispose while a load, evaluate, or bridge call is in flight.
- Platform channel timeout, native crash report, or app background/foreground transitions.
- Two concurrent evaluations: results resolve to the correct caller, never cross-wired.
- On Web, content inside a cross-origin iframe: origin-sensitive operations are refused rather than misapplied.
- Bridge payload containing a non-JSON Dart object or a deeply nested structure.

## Requirements *(mandatory)*

### Functional Requirements

**Controller and lifecycle**

- **FR-001**: System MUST create an embedded view from a typed configuration and return a stable view handle.
- **FR-002**: System MUST navigate to a remote URL or local content with a typed request (URI, method, headers, optional body).
- **FR-003**: System MUST reload and stop the current load.
- **FR-004**: System MUST navigate history back and forward and report `canGoBack` / `canGoForward` from engine events.
- **FR-005**: System MUST expose the current URL, title, loading state, and progress.
- **FR-006**: System MUST emit an ordered, typed event stream covering created, load started, progress, load stopped, load failed, and disposed.
- **FR-007**: System MUST dispose deterministically and idempotently; in-flight operations MUST complete with a typed disposed error.
- **FR-008**: System MUST NOT deliver events after disposal.
- **FR-009**: Every operation on a disposed controller MUST fail with a typed error, never an untyped exception.

**Settings**

- **FR-010**: System MUST represent settings as an immutable typed value object covering at least JavaScript, DOM storage, user agent, media playback, mixed content, zoom, background color, and debugging.
- **FR-011**: Every setting MUST have an explicit documented default.
- **FR-012**: System MUST apply a settings change as a minimal diff, and MUST state when a change requires a reload.

**JavaScript**

- **FR-013**: System MUST evaluate JavaScript and return a typed result preserving string, number, boolean, list, map, and null.
- **FR-014**: System MUST surface page exceptions as a typed JavaScript error with message and stack when available.
- **FR-015**: System MUST support user scripts at document start and document end, with add, remove, and list.
- **FR-016**: User scripts MUST be scoped to their view.
- **FR-017**: System MUST enforce a configurable result-size ceiling and fail typed when exceeded.

**Cookies and storage**

- **FR-018**: System MUST read cookies for a URL with all standard attributes.
- **FR-019**: System MUST set, delete, and clear cookies.
- **FR-020**: System MUST preserve cookie attributes through a read/write round-trip.
- **FR-021**: Cookies MUST be shared within a browser profile and isolated between profiles.
- **FR-022**: System MUST read, write, and clear local and session storage per origin.
- **FR-023**: Storage operations MUST be refused for an origin other than the page's.
- **FR-024**: System MUST redact cookie and storage values from events and logs.

**Headless**

- **FR-025**: System MUST create a headless view without a widget tree.
- **FR-026**: Headless and embedded views MUST satisfy one shared behavior matrix.
- **FR-027**: System MUST enforce a configurable live-instance cap with a release policy and a typed capacity error.
- **FR-028**: Headless disposal MUST cancel every timer, subscription, and engine resource.

**Browser window**

- **FR-029**: System MUST open an in-app browser at a URL.
- **FR-030**: The browser MUST display live URL, title, progress, and accurate navigation controls.
- **FR-031**: The browser MUST accept configurable chrome options.
- **FR-032**: Closing the browser MUST dispose the underlying view exactly once.
- **FR-033**: The browser MUST enforce a URL-scheme allowlist.

**Bridge**

- **FR-034**: System MUST allow registration and unregistration of named handlers.
- **FR-035**: Page-to-app calls MUST carry a JSON payload and resolve with a typed reply.
- **FR-036**: App-to-page messages MUST be delivered exactly once.
- **FR-037**: The bridge MUST be disabled by default and gated by an origin allowlist.
- **FR-038**: Bridge payloads MUST be JSON-serializable and size-capped, with typed refusals.

**Network capture**

- **FR-039**: System MUST capture request and response metadata only when opted in.
- **FR-040**: System MUST redact sensitive headers, query parameters, and cookies.
- **FR-041**: The capture buffer MUST be bounded with oldest-first eviction.
- **FR-042**: System MUST evaluate ordered interception rules (allow, block, redirect) with first-match-wins and default allow.
- **FR-043**: Capture MUST NOT alter traffic while interception is disabled.

**Platform architecture**

- **FR-044**: The domain and application layers MUST depend only on the platform port, never on a platform implementation, Flutter widget, or native channel.
- **FR-045**: System MUST provide adapters for Android, iOS, macOS, Web, Windows, and Linux.
- **FR-046**: Each adapter MUST declare a capability descriptor; unsupported operations MUST fail with a typed `unsupported` error.
- **FR-047**: One contract suite MUST run against every adapter.
- **FR-048**: Channel timeouts and native failures MUST map to typed domain errors preserving the original cause for diagnostics.

**Delivery and quality**

- **FR-049**: Every entity and value object MUST be generated with Zorphy 3.x; no hand-written domain entity or value object is permitted.
- **FR-050**: Every behavior MUST be delivered as a use case generated with Zuraffa 8 (`zuraffa_flutter`, `zuraffa_codegen`, `zuraffa_ui`).
- **FR-051**: Line coverage of the plugin's Dart code MUST be 100%, driven by TDD.
- **FR-052**: Automated checks MUST enforce the Clean Architecture dependency rule and forbid hand-written generated-type files.
- **FR-053**: The analyzer MUST report zero warnings and zero errors.
- **FR-054**: The full unit and contract suite MUST run with no native code and no device.
- **FR-055**: The public API MUST be documented, including every typed error code.

### Key Entities *(include if feature involves data)*

- **WebViewConfiguration**: The complete typed input to create a view (settings, initial request, profile, context, optional browser chrome).
- **WebViewSettings**: Immutable value object of per-view behavioral switches with explicit defaults.
- **WebViewRequest**: URI, method, headers, optional body, and load type (remote, local asset, local file, HTML string).
- **WebViewHandle**: Stable identity of a view, valid until disposal.
- **WebViewEvent**: Typed union of lifecycle events (created, loadStarted, progressChanged, loadStopped, loadFailed, disposed).
- **WebResourceError**: Classified failure (network, timeout, HTTP status, cancelled, TLS, unsupported, disposed) with a safe description and an optional diagnostic cause.
- **NavigationState**: Current URL, title, loading flag, progress, canGoBack, canGoForward.
- **Cookie**: Name, value, domain, path, expiry, secure, httpOnly, sameSite.
- **JavaScriptResult**: Typed success value or typed failure (exception, result too large, disposed).
- **UserScript**: Source, injection time, optional URL allowlist/blocklist.
- **BridgeMessage**: Handler or channel name, JSON payload, origin, correlation id, reply or error.
- **CapturedExchange**: Correlation id, request metadata, response metadata, optional bounded body, redaction markers.
- **InterceptionRule**: Ordered matcher plus action (allow, block, redirect target).
- **PlatformCapabilities**: What an adapter supports and what must fail typed.
- **BrowserChromeOptions**: Title, toolbar visibility, colors, available actions.

## Delivery Mandates (user-imposed, non-negotiable)

These were explicitly imposed by the requester and override the usual
"specification stays technology-agnostic" guidance for this project:

- **DM-001**: Entities and value objects come only from the Zorphy 3.x generator.
- **DM-002**: Behaviors are use-case based, generated with Zuraffa 8.0.0.dev.N plus `zuraffa_flutter`, `zuraffa_codegen`, and `zuraffa_ui`.
- **DM-003**: Architecture is Clean Architecture with SOLID boundaries.
- **DM-004**: TDD is mandatory and line coverage is 100%.
- **DM-005**: Any toolchain misfire stops the work, is reported as a GitHub issue with command, expected vs actual, and root cause, and only then is a documented workaround applied.
- **DM-006**: The rewrite starts fresh: no API, file, or behavior compatibility with `zikzak_inappwebview` is required.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Line coverage of the plugin's Dart code is 100%, enforced by the standard coverage gate.
- **SC-002**: Every one of the six adapters passes 100% of the shared contract suite.
- **SC-003**: The full unit and contract suite runs with zero native code, zero devices, and zero network access.
- **SC-004**: One thousand create/dispose cycles leave zero live engine instances and zero registered resources.
- **SC-005**: A seeded-secret audit finds zero raw secret values in any emitted event, log, or captured exchange.
- **SC-006**: Every JSON value shape round-trips through JavaScript evaluation with its type intact (100% of the documented shapes).
- **SC-007**: Every injected platform failure maps to a typed domain error; zero raw platform exceptions escape the port (100% of the failure taxonomy).
- **SC-008**: The dependency check reports zero boundary violations and zero hand-written generated-type files.
- **SC-009**: The analyzer reports zero warnings and zero errors on every package.
- **SC-010**: A developer can go from an empty widget tree to a loaded page, an evaluated script, a read cookie, and a disposed view using only documented typed APIs, demonstrated by the quickstart.

## Assumptions

- The product is the Flutter plugin package `zuraffa_webview`, published publicly under `arrrrny/zuraffa_webview`, licensed Apache-2.0, versioned from `0.1.0`.
- The host machine is macOS; native build verification is done where the host supports it (macOS and iOS builds), while Android, Windows, and Linux adapters are verified by Dart-side contract tests and compile checks where the host allows.
- A browser "profile" is the unit of cookie and storage isolation; the default profile is used when none is specified.
- Web content is untrusted: defaults are conservative, the bridge is off by default, and capture is opt-in.
- Platforms without a native engine for a capability fall back to a Flutter-rendered web surface (for example an embedded web view on Web) or fail typed; the capability descriptor is the source of truth.
- Legacy surfaces (custom tabs, service workers, proxy, tracing, printing, find-in-page, passkeys, OpenHarmony, MCP agent tools, VCR cassettes, WebView pool) are successors that will be specified as their own features, not part of this one.
- No migration path from `zikzak_inappwebview` is needed; consumers adopt the new API wholesale.
- Free execution budget and a large context window are available, so thoroughness is preferred over shortcuts; this does not change the quality gates.
