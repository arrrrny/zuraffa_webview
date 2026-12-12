---
feature: 001-webview-platform-core
verdict: FAIL
standard: tdd-test-quality-rubric.md
verified_at: 18b42f7
behaviors: 179
proven: 7
likely: 0
test_after: 54
no_test: 118
high_smells: 59
criteria_total: 0
criteria_covered: 0
mutation_score: unmeasured
mutants_survived: 0
suite: not run (auditor does not run the suite)
---

# TDD Verification: 001-webview-platform-core

**Verdict: FAIL.** A26 is DONE with no red-phase entry.

## Test-first evidence

| Behavior | Class | Evidence |
| -------- | ----- | -------- |
| A1 | NO_TEST | Mounting a configured WebView issues exactly one create with the fully resolved configuration and delivers a `created` event carrying a stable handle |
| A2 | NO_TEST | Loading a URL forwards the exact request to the port and emits `loadStarted` for the same URI |
| A3 | NO_TEST | During a load the developer observes ordered progress events ending in one `loadStopped` with final URL, title and 100% progress |
| A4 | NO_TEST | A failed load emits a typed `loadFailed` with a classified error and the view accepts the next load |
| A5 | NO_TEST | Back, forward, reload and stop each reach the port exactly once, and navigation state changes only from engine events |
| A6 | NO_TEST | Disposing a view releases its resources, delivers no further events, and a second dispose is a no-op |
| A7 | NO_TEST | Disposing during an in-flight operation settles that operation with a typed disposed error instead of hanging |
| A8 | NO_TEST | Applying a settings change produces an immutable new configuration and sends only the changed fields to the port |
| A9 | NO_TEST | Evaluating JavaScript returns string, number, boolean, list, map and null results with their types preserved |
| A10 | NO_TEST | A page script exception surfaces as a typed JavaScript error with message and stack, and the app does not crash |
| A11 | NO_TEST | A script result above the configured ceiling fails with a typed result-too-large error instead of truncating |
| A12 | NO_TEST | A document-start user script runs before page scripts and a document-end script runs after the DOM is ready |
| A13 | NO_TEST | A user script added to one view is absent from every other view |
| A14 | NO_TEST | Evaluating or injecting on a disposed view fails with a typed disposed error |
| A15 | NO_TEST | Reading cookies returns each cookie's name, value, domain, path, expiry, secure, httpOnly and sameSite |
| A16 | NO_TEST | Setting a cookie updates an existing `(name, domain, path)` entry in place while a different path creates a distinct entry |
| A17 | NO_TEST | Deleting a cookie by name (optionally domain/path) or clearing all removes exactly the intended entries |
| A18 | NO_TEST | Two views in one profile share cookies while views in different profiles do not |
| A19 | NO_TEST | Storage writes are visible only from the page's origin, and a write for another origin is refused with a typed error |
| A20 | NO_TEST | Credential-like cookie and storage values never appear unredacted in any emitted event or log |
| A21 | NO_TEST | A headless view created without a widget tree exposes the same controller contract as an embedded view |
| A22 | NO_TEST | The same engine responses produce identical results and events in headless and embedded views |
| A23 | NO_TEST | Exceeding the headless cap releases the oldest releasable instance, and with none releasable the create fails with a typed capacity error |
| A24 | NO_TEST | Disposing a headless view tears down the engine, cancels timers and subscriptions, and no callback fires afterwards |
| A25 | NO_TEST | One hundred create/dispose cycles leave the live instance count at zero |
| A26 | TEST_AFTER | Opening the browser at a URL shows the live URL, title, progress and accurate back/forward state |
| A27 | NO_TEST | Toolbar back, forward, reload and close reach the controller exactly once, and close disposes the view once |
| A28 | NO_TEST | Supplied chrome options (title, toolbar visibility, colors, actions) are reflected in the rendered browser |
| A29 | NO_TEST | Navigating a disallowed URL scheme is refused with a typed error and the current page is unchanged |
| A30 | NO_TEST | A page call to a registered bridge handler runs it and resolves the page promise with the typed reply |
| A31 | NO_TEST | A page call to an unknown handler receives a typed error reply naming the handler and runs nothing |
| A32 | NO_TEST | A bridge call from a non-allowlisted origin is refused and no handler runs |
| A33 | NO_TEST | Non-JSON or oversized bridge payloads are refused with a typed error in both directions |
| A34 | NO_TEST | An app-to-page message is delivered to the page listener exactly once |
| A35 | NO_TEST | With the bridge disabled nothing is exposed to the page |
| A36 | NO_TEST | A captured entry carries URL, method, status, content type, size, timing and correlation id, with a body only when textual and within the cap |
| A37 | NO_TEST | Sensitive headers, query parameters and cookies are redacted in every captured record |
| A38 | NO_TEST | With interception disabled, captured traffic is never modified |
| A39 | NO_TEST | With ordered rules, the first matching allow, block or redirect wins and an unmatched request is allowed |
| A40 | NO_TEST | Thousands of captured requests keep the buffer bounded, evicting oldest first |
| A41 | NO_TEST | Reading the buffer returns newest-first entries with stable ids and bodies retrievable by id |
| A42 | NO_TEST | The domain and application layers pass the dependency check with zero platform, Flutter or channel imports |
| A43 | NO_TEST | Each of the six adapters passes the identical shared contract suite |
| A44 | NO_TEST | An operation a platform does not support fails with a typed unsupported error instead of silently doing nothing |
| A45 | NO_TEST | A channel timeout or native failure surfaces as a typed domain error with a stable code and the original cause preserved |
| A46 | NO_TEST | The Web adapter passes the same contract suite when run in a browser |
| U1 | PROVEN | A handle with a non-empty id compares equal to another handle with the same id and survives a wire round-trip |
| U3 | PROVEN | Every error leaf is constructible and the union switches exhaustively with no default arm |
| U4 | NO_TEST | Each leaf carries its required detail (HTTP status for an HTTP error, capability for unsupported, platform code when known) |
| U7 | PROVEN | copyWith` changes only the named fields and equality is structural |
| U8 | NO_TEST | The ordering helper reports `created` as first and `disposed` as last, and rejects any event after `disposed |
| U9 | PROVEN | Every event leaf is constructible and carries its payload |
| U10 | NO_TEST | The documented defaults are exactly: JavaScript on, DOM storage on, bridge off, capture off, debugging off, mixed content never-allow (homed on the create use case: Zorphy entities carry no defaults) |
| U11 | NO_TEST | Enabling the bridge with zero allowed origins is invalid, and with one origin is valid (homed on the create use case) |
| U12 | PROVEN | Equality is structural and `copyWith` produces an independent value |
| U13 | NO_TEST | A remote request requires an absolute http(s) URI |
| U14 | NO_TEST | An HTML-string request requires html and rejects a URI |
| U15 | NO_TEST | A POST requires a body; a GET never carries one |
| U16 | NO_TEST | The headers map cannot be mutated through the entity |
| U17 | NO_TEST | A configuration composes settings and an optional request, and an invalid request makes the configuration invalid |
| U18 | NO_TEST | profileId` defaults to `default` and is preserved when supplied |
| U19 | TEST_AFTER | A listed operation reports supported and an unlisted one reports unsupported |
| U20 | TEST_AFTER | An empty supported list supports nothing |
| U21 | NO_TEST | String, number, boolean, list, map and null each map to exactly one leaf and round-trip unchanged |
| U22 | TEST_AFTER | The exception leaf carries a message and an optional stack |
| U23 | NO_TEST | An empty source is rejected and a registry rejects a duplicate id |
| U24 | NO_TEST | The injection-time union switches exhaustively |
| U25 | TEST_AFTER | Cookie identity is `(name, domain, path)`: same name on different paths are distinct; same triple upserts |
| U26 | TEST_AFTER | A cookie expiring in the past or exactly now is excluded from reads, while one expiring one second later is included |
| U27 | TEST_AFTER | Every attribute survives a read/write round-trip and a session cookie with null expiry is included |
| U28 | NO_TEST | A payload that is not valid JSON is rejected |
| U29 | NO_TEST | Replies correlate by `replyTo` and the direction union switches exhaustively |
| U30 | TEST_AFTER | A body is present only for a textual content type within the cap; a binary response keeps its size with no body |
| U31 | NO_TEST | Ids are unique and duration is never negative |
| U32 | NO_TEST | Rules order by position and the action union switches exhaustively |
| U33 | NO_TEST | Defaults are documented and equality is structural |
| U34 | NO_TEST | WebViewLoadType`, `WebViewHttpMethod`, `MixedContentMode`, `SameSitePolicy`, `ScriptInjectionTime`, `BridgeDirection` and `InterceptionAction` each switch exhaustively over every leaf |
| U35 | NO_TEST | Every capability operation dispatches exactly one command through `invoke |
| U36 | TEST_AFTER | An operation outside the capability descriptor fails with `webview.unsupported |
| U37 | NO_TEST | The event stream is scoped to one handle and preserves emission order |
| U38 | TEST_AFTER | Invoking on a disposed handle fails with `webview.disposed |
| U39 | NO_TEST | A v1 request encodes id, operation and payload |
| U40 | NO_TEST | An ok reply decodes to the typed value |
| U41 | NO_TEST | An error reply decodes to the documented `AppFailure` variant and code |
| U42 | NO_TEST | Envelope version 2 is rejected as unsupported while version 1 is accepted |
| U43 | NO_TEST | Malformed JSON and a missing id are rejected without settling anything |
| U44 | NO_TEST | A reply for an unknown id is dropped and never settles a waiting call |
| U45 | TEST_AFTER | Every native error code row maps to its documented variant and public code |
| U46 | TEST_AFTER | An unknown native code maps to `UnknownPlatformError` with the platform code preserved for diagnostics |
| U47 | TEST_AFTER | A deadline maps to `AppFailure.timeout` with code `webview.timeout |
| U48 | TEST_AFTER | A cancelled context maps to the context's cancelled failure, never to a timeout |
| U49 | TEST_AFTER | Sensitive header names are redacted case-insensitively |
| U50 | TEST_AFTER | Token-shaped values are redacted even under an innocuous key |
| U51 | TEST_AFTER | Non-sensitive values are preserved unchanged |
| U52 | TEST_AFTER | Sensitive query parameters are redacted by name |
| U53 | TEST_AFTER | A redacted result contains a marker, never the original value |
| U54 | NO_TEST | Commands execute in call order |
| U55 | NO_TEST | Concurrent calls resolve to their own callers with no cross-wiring |
| U56 | NO_TEST | A newer navigation supersedes an in-flight load, which settles as cancelled |
| U57 | NO_TEST | One failed command does not poison later commands |
| U58 | NO_TEST | After close, later commands are rejected with a typed disposed failure |
| U59 | PROVEN | Disposal settles every pending operation with `webview.disposed |
| U60 | TEST_AFTER | A second dispose is a no-op |
| U61 | PROVEN | Events arriving after disposal are dropped |
| U62 | TEST_AFTER | Every timer and subscription is cancelled on disposal |
| U63 | NO_TEST | Every repository operation delegates to the port exactly once and returns its typed result |
| U64 | NO_TEST | Port failures pass through with their variant and code unchanged |
| U65 | TEST_AFTER | Exactly cap instances are accepted and cap+1 is refused or releases |
| U66 | TEST_AFTER | Over cap, the least-recently-used instance is released first |
| U67 | TEST_AFTER | With no releasable instance, creation fails with `webview.capacityExceeded |
| U68 | TEST_AFTER | A disposed instance leaves the registry immediately |
| U69 | TEST_AFTER | Exactly N entries are kept and the N+1th evicts the oldest |
| U70 | TEST_AFTER | Reads return newest-first |
| U71 | TEST_AFTER | Bodies are stored only for textual content within the cap |
| U72 | TEST_AFTER | A body is retrievable by id and an unknown id fails typed |
| U73 | TEST_AFTER | The first matching rule wins |
| U74 | TEST_AFTER | An unmatched request is allowed |
| U75 | TEST_AFTER | Block and redirect actions produce their documented outcomes |
| U76 | TEST_AFTER | With interception disabled no rule is evaluated and no request is modified |
| U77 | TEST_AFTER | Handler names of 64 valid characters are accepted and 65 are rejected; a leading digit or symbol is rejected |
| U78 | TEST_AFTER | An exactly matching origin is accepted while a scheme or port mismatch is denied |
| U79 | TEST_AFTER | A payload exactly at the cap is accepted and one byte over is refused |
| U80 | TEST_AFTER | A second settlement of the same request id is ignored |
| U81 | TEST_AFTER | A reply arriving after the timeout is dropped |
| U82 | TEST_AFTER | Unregistering a handler settles its outstanding requests with `webview.bridgeHandlerGone |
| U83 | TEST_AFTER | Disposing settles outstanding requests with `webview.disposed |
| U84 | NO_TEST | The Android adapter passes the shared port contract over a transport double |
| U85 | NO_TEST | Android native error codes map to their documented failures |
| U86 | NO_TEST | The iOS adapter passes the shared port contract |
| U87 | NO_TEST | iOS native error codes map to their documented failures |
| U88 | NO_TEST | The macOS adapter passes the shared port contract |
| U89 | NO_TEST | macOS native error codes map to their documented failures |
| U90 | TEST_AFTER | The Web adapter passes the shared port contract over a fake DOM host |
| U91 | NO_TEST | On a cross-origin iframe, cookie writes, storage and script evaluation fail with a typed permission failure |
| U92 | NO_TEST | On a same-origin iframe, script evaluation and storage succeed |
| U93 | NO_TEST | The Windows adapter passes the shared port contract |
| U94 | NO_TEST | Windows native error codes map to their documented failures |
| U95 | NO_TEST | The Linux adapter passes the shared port contract |
| U96 | NO_TEST | Linux native error codes map to their documented failures |
| U2 | NO_TEST | Create refuses a handle whose id is empty (kept stable; homed here because Zorphy emits no field constraints) |
| U5 | NO_TEST | Progress exactly 0.0 and exactly 1.0 are accepted (kept stable; homed here because Zorphy emits no field constraints) |
| U6 | NO_TEST | Progress -0.01 and 1.01 are rejected (kept stable; homed here) |
| U97 | NO_TEST | Create resolves a handle and emits `created`; an invalid configuration fails with a validation failure |
| U98 | NO_TEST | Load forwards the request and emits `loadStarted`; an invalid request fails typed |
| U99 | NO_TEST | Reload and stop each send exactly one command, in call order |
| U100 | NO_TEST | Back and forward dispatch only when possible, and navigation state changes only from events |
| U101 | NO_TEST | Read-navigation-state returns the latest known state |
| U102 | TEST_AFTER | Dispose is idempotent and settles pending work |
| U103 | NO_TEST | Apply-settings sends only the diff and reports which fields require a reload |
| U104 | TEST_AFTER | Evaluate-JS preserves every JSON shape; exception, too-large and disposed are typed |
| U105 | NO_TEST | Add/list/remove user script is per view |
| U106 | NO_TEST | Cookie read/set/delete/clear return typed results |
| U107 | NO_TEST | Storage read/write/clear are origin-guarded and typed |
| U108 | NO_TEST | Headless create uses the same use-case contract as embedded create |
| U109 | NO_TEST | Browser open/close disposes once and enforces the scheme allowlist |
| U110 | NO_TEST | Bridge register/unregister/send enforce origin and settle outstanding calls |
| U111 | NO_TEST | Capture start/stop/read return typed results |
| U112 | NO_TEST | Set-interception-rules validates and applies ordered rules |
| U113 | NO_TEST | Every use case returns a typed cancelled failure when its context is cancelled |
| U114 | TEST_AFTER | The controller exposes handle, events, navigation state and capabilities |
| U115 | TEST_AFTER | Disposal happens exactly once and later calls fail typed |
| U116 | NO_TEST | Disposal cancels every stream subscription |
| U117 | TEST_AFTER | Mounting issues exactly one create with the resolved configuration |
| U118 | TEST_AFTER | Unmounting never disposes a caller-owned controller |
| U119 | TEST_AFTER | Unmounting disposes a self-created controller |
| U120 | NO_TEST | A configuration change re-applies the diff instead of recreating the view (or recreates, per the documented rule) |
| U121 | TEST_AFTER | A cap below 1 is rejected |
| U122 | TEST_AFTER | Changing the cap after any instance is live is rejected |
| U123 | TEST_AFTER | Changing the cap before any instance is live is accepted |
| U124 | TEST_AFTER | The toolbar reflects URL, title, progress and back/forward enablement from events |
| U125 | TEST_AFTER | Closing disposes the underlying view exactly once |
| U126 | TEST_AFTER | Chrome options are rendered as configured |
| U127 | NO_TEST | The module registers the repository, every use case and the six adapters |
| U128 | NO_TEST | Exactly one port is registered per platform, and resolving the port on an unsupported host fails typed |
| U129 | NO_TEST | The provenance check finds zero hand-written domain/application types and zero generated-file drift |
| U130 | NO_TEST | The analyzer reports zero warnings and zero errors across the package |
| U131 | NO_TEST | The full suite runs with no native code, no device and no network access |
| U132 | NO_TEST | Every public operation and every error code is documented |
| U133 | NO_TEST | Line coverage of `lib/` is 100% as reported by the coverage tool |

## Findings

| # | Severity | Finding | Evidence |
| - | -------- | ------- | -------- |
| 1 | HIGH | A26 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 2 | HIGH | U19 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 3 | HIGH | U20 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 4 | HIGH | U22 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 5 | HIGH | U25 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 6 | HIGH | U26 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 7 | HIGH | U27 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 8 | HIGH | U30 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 9 | HIGH | U30 traces to a missing test | test/data/datasources/capture_buffer_test.dart`, `capture_recorder_test.dart |
| 10 | HIGH | U36 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 11 | HIGH | U38 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 12 | HIGH | U45 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 13 | HIGH | U46 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 14 | HIGH | U47 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 15 | HIGH | U48 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 16 | HIGH | U49 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 17 | HIGH | U50 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 18 | HIGH | U51 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 19 | HIGH | U52 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 20 | HIGH | U53 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 21 | HIGH | U60 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 22 | HIGH | U62 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 23 | HIGH | U62 traces to a missing test | test/data/datasources/webview_lifecycle_owner_test.dart`, `webview_event_stream_test.dart |
| 24 | HIGH | U65 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 25 | HIGH | U66 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 26 | HIGH | U67 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 27 | HIGH | U68 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 28 | HIGH | U69 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 29 | HIGH | U70 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 30 | HIGH | U71 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 31 | HIGH | U72 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 32 | HIGH | U73 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 33 | HIGH | U74 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 34 | HIGH | U75 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 35 | HIGH | U76 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 36 | HIGH | U77 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 37 | HIGH | U78 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 38 | HIGH | U79 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 39 | HIGH | U80 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 40 | HIGH | U81 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 41 | HIGH | U82 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 42 | HIGH | U83 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 43 | HIGH | U90 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 44 | HIGH | U102 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 45 | HIGH | U102 traces to a missing test | test/domain/usecases/dispose_webview_usecase_test.dart`, `test/data/datasources/webview_lifecycle_owner_test.dart |
| 46 | HIGH | U104 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 47 | HIGH | U104 traces to a missing test | test/domain/usecases/evaluate_javascript_usecase_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart |
| 48 | HIGH | U114 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 49 | HIGH | U114 traces to a missing test | test/presentation/webview/webview_controller_events_test.dart`, `webview_controller_test.dart |
| 50 | HIGH | U115 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 51 | HIGH | U117 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 52 | HIGH | U118 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 53 | HIGH | U119 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 54 | HIGH | U121 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 55 | HIGH | U122 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 56 | HIGH | U123 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 57 | HIGH | U124 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 58 | HIGH | U125 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 59 | HIGH | U126 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 60 | MED | A1 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 61 | MED | A2 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 62 | MED | A3 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 63 | MED | A4 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 64 | MED | A5 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 65 | MED | A6 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 66 | MED | A7 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 67 | MED | A8 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 68 | MED | A9 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 69 | MED | A10 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 70 | MED | A11 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 71 | MED | A12 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 72 | MED | A13 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 73 | MED | A14 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 74 | MED | A15 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 75 | MED | A16 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 76 | MED | A17 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 77 | MED | A18 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 78 | MED | A19 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 79 | MED | A20 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 80 | MED | A21 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 81 | MED | A22 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 82 | MED | A23 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 83 | MED | A24 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 84 | MED | A25 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 85 | MED | A26 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 86 | MED | A27 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 87 | MED | A28 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 88 | MED | A29 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 89 | MED | A30 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 90 | MED | A31 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 91 | MED | A32 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 92 | MED | A33 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 93 | MED | A34 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 94 | MED | A35 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 95 | MED | A36 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 96 | MED | A37 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 97 | MED | A38 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 98 | MED | A39 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 99 | MED | A40 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 100 | MED | A41 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 101 | MED | A42 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 102 | MED | A43 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 103 | MED | A44 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 104 | MED | A45 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 105 | MED | A46 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 106 | MED | U4 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 107 | MED | U8 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 108 | MED | U10 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 109 | MED | U11 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 110 | MED | U13 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 111 | MED | U14 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 112 | MED | U15 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 113 | MED | U16 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 114 | MED | U17 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 115 | MED | U18 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 116 | MED | U19 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 117 | MED | U20 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 118 | MED | U21 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 119 | MED | U22 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 120 | MED | U23 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 121 | MED | U24 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 122 | MED | U25 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 123 | MED | U26 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 124 | MED | U27 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 125 | MED | U28 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 126 | MED | U29 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 127 | MED | U30 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 128 | MED | U31 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 129 | MED | U32 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 130 | MED | U33 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 131 | MED | U34 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 132 | LOW | U34 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 133 | MED | U35 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 134 | MED | U36 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 135 | MED | U37 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 136 | MED | U38 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 137 | MED | U39 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 138 | MED | U40 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 139 | MED | U41 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 140 | MED | U42 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 141 | MED | U43 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 142 | MED | U44 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 143 | MED | U45 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 144 | MED | U46 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 145 | MED | U47 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 146 | MED | U48 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 147 | MED | U49 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 148 | MED | U50 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 149 | MED | U51 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 150 | MED | U52 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 151 | MED | U53 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 152 | MED | U54 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 153 | MED | U55 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 154 | MED | U56 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 155 | MED | U57 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 156 | MED | U58 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 157 | MED | U60 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 158 | MED | U62 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 159 | MED | U63 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 160 | MED | U64 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 161 | MED | U65 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 162 | MED | U66 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 163 | MED | U67 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 164 | MED | U68 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 165 | MED | U69 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 166 | MED | U70 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 167 | MED | U71 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 168 | MED | U72 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 169 | MED | U73 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 170 | MED | U74 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 171 | MED | U75 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 172 | MED | U76 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 173 | MED | U77 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 174 | MED | U78 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 175 | MED | U79 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 176 | MED | U80 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 177 | MED | U81 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 178 | MED | U82 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 179 | MED | U83 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 180 | MED | U84 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 181 | MED | U85 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 182 | LOW | U85 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 183 | MED | U86 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 184 | MED | U87 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 185 | LOW | U87 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 186 | MED | U88 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 187 | MED | U89 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 188 | LOW | U89 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 189 | MED | U90 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 190 | MED | U91 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 191 | LOW | U91 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 192 | MED | U92 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 193 | LOW | U92 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 194 | MED | U93 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 195 | MED | U94 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 196 | LOW | U94 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 197 | MED | U95 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 198 | MED | U96 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 199 | LOW | U96 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 200 | MED | U2 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 201 | MED | U5 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 202 | MED | U6 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 203 | MED | U97 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 204 | MED | U98 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 205 | MED | U99 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 206 | MED | U100 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 207 | MED | U102 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 208 | MED | U103 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 209 | MED | U104 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 210 | MED | U105 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 211 | MED | U106 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 212 | MED | U107 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 213 | MED | U108 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 214 | MED | U109 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 215 | MED | U110 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 216 | MED | U111 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 217 | MED | U112 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 218 | MED | U113 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 219 | LOW | U113 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 220 | MED | U114 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 221 | MED | U115 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 222 | MED | U116 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 223 | MED | U117 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 224 | MED | U118 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 225 | MED | U119 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 226 | MED | U120 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 227 | MED | U121 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 228 | MED | U122 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 229 | MED | U123 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 230 | MED | U124 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 231 | MED | U125 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 232 | MED | U126 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 233 | MED | U127 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 234 | MED | U128 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 235 | MED | U129 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 236 | MED | U130 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 237 | LOW | U130 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 238 | MED | U131 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 239 | LOW | U131 has no tasks.md task | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tasks.md |
| 240 | MED | U132 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 241 | MED | U133 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |

## Mutation results

Scope: 154 source file(s).
Measured: false.

No mutants recorded.

## Traceability

Criteria total: 0. Covered: 0.

## What was not audited

Mutation was scoped to the feature's files, not the whole repository.
Performance and load behavior: not assessed.
The suite was not executed; the audit reads evidence, it does not grade a pass.
