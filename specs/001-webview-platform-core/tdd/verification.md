---
feature: 001-webview-platform-core
verdict: FAIL
standard: tdd-test-quality-rubric.md
verified_at: 973f0df
behaviors: 179
proven: 33
likely: 15
test_after: 100
no_test: 31
high_smells: 126
criteria_total: 0
criteria_covered: 0
mutation_score: unmeasured
mutants_survived: 0
suite: not run (auditor does not run the suite)
---

# TDD Verification: 001-webview-platform-core

**Verdict: FAIL.** A5 is DONE with no red-phase entry.

## Test-first evidence

| Behavior | Class | Evidence |
| -------- | ----- | -------- |
| A1 | NO_TEST | Mounting a configured WebView issues exactly one create with the fully resolved configuration and delivers a `created` event carrying a stable handle |
| A2 | PROVEN | Loading a URL forwards the exact request to the port and emits `loadStarted` for the same URI |
| A3 | NO_TEST | During a load the developer observes ordered progress events ending in one `loadStopped` with final URL, title and 100% progress |
| A4 | NO_TEST | A failed load emits a typed `loadFailed` with a classified error and the view accepts the next load |
| A5 | TEST_AFTER | Back, forward, reload and stop each reach the port exactly once, and navigation state changes only from engine events |
| A6 | TEST_AFTER | Disposing a view releases its resources, delivers no further events, and a second dispose is a no-op |
| A7 | PROVEN | Disposing during an in-flight operation settles that operation with a typed disposed error instead of hanging |
| A8 | NO_TEST | Applying a settings change produces an immutable new configuration and sends only the changed fields to the port |
| A9 | LIKELY | Evaluating JavaScript returns string, number, boolean, list, map and null results with their types preserved |
| A10 | NO_TEST | A page script exception surfaces as a typed JavaScript error with message and stack, and the app does not crash |
| A11 | PROVEN | A script result above the configured ceiling fails with a typed result-too-large error instead of truncating |
| A12 | PROVEN | A document-start user script runs before page scripts and a document-end script runs after the DOM is ready |
| A13 | TEST_AFTER | A user script added to one view is absent from every other view |
| A14 | TEST_AFTER | Evaluating or injecting on a disposed view fails with a typed disposed error |
| A15 | LIKELY | Reading cookies returns each cookie's name, value, domain, path, expiry, secure, httpOnly and sameSite |
| A16 | TEST_AFTER | Setting a cookie updates an existing `(name, domain, path)` entry in place while a different path creates a distinct entry |
| A17 | TEST_AFTER | Deleting a cookie by name (optionally domain/path) or clearing all removes exactly the intended entries |
| A18 | NO_TEST | Two views in one profile share cookies while views in different profiles do not |
| A19 | NO_TEST | Storage writes are visible only from the page's origin, and a write for another origin is refused with a typed error |
| A20 | TEST_AFTER | Credential-like cookie and storage values never appear unredacted in any emitted event or log |
| A21 | PROVEN | A headless view created without a widget tree exposes the same controller contract as an embedded view |
| A22 | NO_TEST | The same engine responses produce identical results and events in headless and embedded views |
| A23 | TEST_AFTER | Exceeding the headless cap releases the oldest releasable instance, and with none releasable the create fails with a typed capacity error |
| A24 | LIKELY | Disposing a headless view tears down the engine, cancels timers and subscriptions, and no callback fires afterwards |
| A25 | PROVEN | One hundred create/dispose cycles leave the live instance count at zero |
| A26 | TEST_AFTER | Opening the browser at a URL shows the live URL, title, progress and accurate back/forward state |
| A27 | TEST_AFTER | Toolbar back, forward, reload and close reach the controller exactly once, and close disposes the view once |
| A28 | PROVEN | Supplied chrome options (title, toolbar visibility, colors, actions) are reflected in the rendered browser |
| A29 | PROVEN | Navigating a disallowed URL scheme is refused with a typed error and the current page is unchanged |
| A30 | LIKELY | A page call to a registered bridge handler runs it and resolves the page promise with the typed reply |
| A31 | LIKELY | A page call to an unknown handler receives a typed error reply naming the handler and runs nothing |
| A32 | PROVEN | A bridge call from a non-allowlisted origin is refused and no handler runs |
| A33 | TEST_AFTER | Non-JSON or oversized bridge payloads are refused with a typed error in both directions |
| A34 | LIKELY | An app-to-page message is delivered to the page listener exactly once |
| A35 | TEST_AFTER | With the bridge disabled nothing is exposed to the page |
| A36 | TEST_AFTER | A captured entry carries URL, method, status, content type, size, timing and correlation id, with a body only when textual and within the cap |
| A37 | TEST_AFTER | Sensitive headers, query parameters and cookies are redacted in every captured record |
| A38 | TEST_AFTER | With interception disabled, captured traffic is never modified |
| A39 | TEST_AFTER | With ordered rules, the first matching allow, block or redirect wins and an unmatched request is allowed |
| A40 | TEST_AFTER | Thousands of captured requests keep the buffer bounded, evicting oldest first |
| A41 | TEST_AFTER | Reading the buffer returns newest-first entries with stable ids and bodies retrievable by id |
| A42 | TEST_AFTER | The domain and application layers pass the dependency check with zero platform, Flutter or channel imports |
| A43 | NO_TEST | Each of the six adapters passes the identical shared contract suite |
| A44 | TEST_AFTER | An operation a platform does not support fails with a typed unsupported error instead of silently doing nothing |
| A45 | TEST_AFTER | A channel timeout or native failure surfaces as a typed domain error with a stable code and the original cause preserved |
| A46 | NO_TEST | The Web adapter passes the same contract suite when run in a browser |
| U1 | PROVEN | A handle with a non-empty id compares equal to another handle with the same id and survives a wire round-trip |
| U3 | PROVEN | Every error leaf is constructible and the union switches exhaustively with no default arm |
| U4 | PROVEN | Each leaf carries its required detail (HTTP status for an HTTP error, capability for unsupported, platform code when known) |
| U7 | PROVEN | copyWith` changes only the named fields and equality is structural |
| U8 | PROVEN | The ordering helper reports `created` as first and `disposed` as last, and rejects any event after `disposed |
| U9 | PROVEN | Every event leaf is constructible and carries its payload |
| U10 | PROVEN | The documented defaults are exactly: JavaScript on, DOM storage on, bridge off, capture off, debugging off, mixed content never-allow (homed on the create use case: Zorphy entities carry no defaults) |
| U11 | TEST_AFTER | Enabling the bridge with zero allowed origins is invalid, and with one origin is valid (homed on the create use case) |
| U12 | PROVEN | Equality is structural and `copyWith` produces an independent value |
| U13 | PROVEN | A remote request requires an absolute http(s) URI |
| U14 | LIKELY | An HTML-string request requires html and rejects a URI |
| U15 | TEST_AFTER | A POST requires a body; a GET never carries one |
| U16 | NO_TEST | The headers map cannot be mutated through the entity |
| U17 | NO_TEST | A configuration composes settings and an optional request, and an invalid request makes the configuration invalid |
| U18 | PROVEN | profileId` defaults to `default` and is preserved when supplied |
| U19 | TEST_AFTER | A listed operation reports supported and an unlisted one reports unsupported |
| U20 | TEST_AFTER | An empty supported list supports nothing |
| U21 | TEST_AFTER | String, number, boolean, list, map and null each map to exactly one leaf and round-trip unchanged |
| U22 | TEST_AFTER | The exception leaf carries a message and an optional stack |
| U23 | PROVEN | An empty source is rejected and a registry rejects a duplicate id |
| U24 | TEST_AFTER | The injection-time union switches exhaustively |
| U25 | TEST_AFTER | Cookie identity is `(name, domain, path)`: same name on different paths are distinct; same triple upserts |
| U26 | TEST_AFTER | A cookie expiring in the past or exactly now is excluded from reads, while one expiring one second later is included |
| U27 | TEST_AFTER | Every attribute survives a read/write round-trip and a session cookie with null expiry is included |
| U28 | TEST_AFTER | A payload that is not valid JSON is rejected |
| U29 | TEST_AFTER | Replies correlate by `replyTo` and the direction union switches exhaustively |
| U30 | TEST_AFTER | A body is present only for a textual content type within the cap; a binary response keeps its size with no body |
| U31 | LIKELY | Ids are unique and duration is never negative |
| U32 | TEST_AFTER | Rules order by position and the action union switches exhaustively |
| U33 | LIKELY | Defaults are documented and equality is structural |
| U34 | LIKELY | WebViewLoadType`, `WebViewHttpMethod`, `MixedContentMode`, `SameSitePolicy`, `ScriptInjectionTime`, `BridgeDirection` and `InterceptionAction` each switch exhaustively over every leaf |
| U35 | TEST_AFTER | Every capability operation dispatches exactly one command through `invoke |
| U36 | TEST_AFTER | An operation outside the capability descriptor fails with `webview.unsupported |
| U37 | TEST_AFTER | The event stream is scoped to one handle and preserves emission order |
| U38 | TEST_AFTER | Invoking on a disposed handle fails with `webview.disposed |
| U39 | PROVEN | A v1 request encodes id, operation and payload |
| U40 | TEST_AFTER | An ok reply decodes to the typed value |
| U41 | TEST_AFTER | An error reply decodes to the documented `AppFailure` variant and code |
| U42 | TEST_AFTER | Envelope version 2 is rejected as unsupported while version 1 is accepted |
| U43 | TEST_AFTER | Malformed JSON and a missing id are rejected without settling anything |
| U44 | TEST_AFTER | A reply for an unknown id is dropped and never settles a waiting call |
| U45 | TEST_AFTER | Every native error code row maps to its documented variant and public code |
| U46 | TEST_AFTER | An unknown native code maps to `UnknownPlatformError` with the platform code preserved for diagnostics |
| U47 | TEST_AFTER | A deadline maps to `AppFailure.timeout` with code `webview.timeout |
| U48 | TEST_AFTER | A cancelled context maps to the context's cancelled failure, never to a timeout |
| U49 | TEST_AFTER | Sensitive header names are redacted case-insensitively |
| U50 | TEST_AFTER | Token-shaped values are redacted even under an innocuous key |
| U51 | TEST_AFTER | Non-sensitive values are preserved unchanged |
| U52 | TEST_AFTER | Sensitive query parameters are redacted by name |
| U53 | TEST_AFTER | A redacted result contains a marker, never the original value |
| U54 | PROVEN | Commands execute in call order |
| U55 | TEST_AFTER | Concurrent calls resolve to their own callers with no cross-wiring |
| U56 | TEST_AFTER | A newer navigation supersedes an in-flight load, which settles as cancelled |
| U57 | TEST_AFTER | One failed command does not poison later commands |
| U58 | TEST_AFTER | After close, later commands are rejected with a typed disposed failure |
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
| U84 | LIKELY | The Android adapter passes the shared port contract over a transport double |
| U85 | PROVEN | Android native error codes map to their documented failures |
| U86 | TEST_AFTER | The iOS adapter passes the shared port contract |
| U87 | TEST_AFTER | iOS native error codes map to their documented failures |
| U88 | TEST_AFTER | The macOS adapter passes the shared port contract |
| U89 | TEST_AFTER | macOS native error codes map to their documented failures |
| U90 | TEST_AFTER | The Web adapter passes the shared port contract over a fake DOM host |
| U91 | NO_TEST | On a cross-origin iframe, cookie writes, storage and script evaluation fail with a typed permission failure |
| U92 | NO_TEST | On a same-origin iframe, script evaluation and storage succeed |
| U93 | NO_TEST | The Windows adapter passes the shared port contract |
| U94 | NO_TEST | Windows native error codes map to their documented failures |
| U95 | NO_TEST | The Linux adapter passes the shared port contract |
| U96 | NO_TEST | Linux native error codes map to their documented failures |
| U2 | PROVEN | Create refuses a handle whose id is empty (kept stable; homed here because Zorphy emits no field constraints) |
| U5 | TEST_AFTER | Progress exactly 0.0 and exactly 1.0 are accepted (kept stable; homed here because Zorphy emits no field constraints) |
| U6 | TEST_AFTER | Progress -0.01 and 1.01 are rejected (kept stable; homed here) |
| U97 | NO_TEST | Create resolves a handle and emits `created`; an invalid configuration fails with a validation failure |
| U98 | TEST_AFTER | Load forwards the request and emits `loadStarted`; an invalid request fails typed |
| U99 | PROVEN | Reload and stop each send exactly one command, in call order |
| U100 | NO_TEST | Back and forward dispatch only when possible, and navigation state changes only from events |
| U101 | PROVEN | Read-navigation-state returns the latest known state |
| U102 | TEST_AFTER | Dispose is idempotent and settles pending work |
| U103 | NO_TEST | Apply-settings sends only the diff and reports which fields require a reload |
| U104 | LIKELY | Evaluate-JS preserves every JSON shape; exception, too-large and disposed are typed |
| U105 | TEST_AFTER | Add/list/remove user script is per view |
| U106 | LIKELY | Cookie read/set/delete/clear return typed results |
| U107 | NO_TEST | Storage read/write/clear are origin-guarded and typed |
| U108 | PROVEN | Headless create uses the same use-case contract as embedded create |
| U109 | LIKELY | Browser open/close disposes once and enforces the scheme allowlist |
| U110 | TEST_AFTER | Bridge register/unregister/send enforce origin and settle outstanding calls |
| U111 | LIKELY | Capture start/stop/read return typed results |
| U112 | NO_TEST | Set-interception-rules validates and applies ordered rules |
| U113 | NO_TEST | Every use case returns a typed cancelled failure when its context is cancelled |
| U114 | TEST_AFTER | The controller exposes handle, events, navigation state and capabilities |
| U115 | TEST_AFTER | Disposal happens exactly once and later calls fail typed |
| U116 | PROVEN | Disposal cancels every stream subscription |
| U117 | TEST_AFTER | Mounting issues exactly one create with the resolved configuration |
| U118 | TEST_AFTER | Unmounting never disposes a caller-owned controller |
| U119 | TEST_AFTER | Unmounting disposes a self-created controller |
| U120 | PROVEN | A configuration change re-applies the diff instead of recreating the view (or recreates, per the documented rule) |
| U121 | TEST_AFTER | A cap below 1 is rejected |
| U122 | TEST_AFTER | Changing the cap after any instance is live is rejected |
| U123 | TEST_AFTER | Changing the cap before any instance is live is accepted |
| U124 | TEST_AFTER | The toolbar reflects URL, title, progress and back/forward enablement from events |
| U125 | TEST_AFTER | Closing disposes the underlying view exactly once |
| U126 | TEST_AFTER | Chrome options are rendered as configured |
| U127 | NO_TEST | The module registers the repository, every use case and the six adapters |
| U128 | PROVEN | Exactly one port is registered per platform, and resolving the port on an unsupported host fails typed |
| U129 | PROVEN | The provenance check finds zero hand-written domain/application types and zero generated-file drift |
| U130 | NO_TEST | The analyzer reports zero warnings and zero errors across the package |
| U131 | NO_TEST | The full suite runs with no native code, no device and no network access |
| U132 | NO_TEST | Every public operation and every error code is documented |
| U133 | NO_TEST | Line coverage of `lib/` is 100% as reported by the coverage tool |

## Findings

| # | Severity | Finding | Evidence |
| - | -------- | ------- | -------- |
| 1 | HIGH | A5 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 2 | HIGH | A6 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 3 | HIGH | A9 traces to a missing test | test/data/datasources/javascript_result_mapper_test.dart`, `example/integration_test/webview_core_test.dart |
| 4 | HIGH | A13 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 5 | HIGH | A14 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 6 | HIGH | A15 traces to a missing test | test/data/platforms/web/web_webview_adapter_test.dart`, `example/integration_test/webview_core_test.dart |
| 7 | HIGH | A16 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 8 | HIGH | A17 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 9 | HIGH | A20 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 10 | HIGH | A23 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 11 | HIGH | A24 traces to a missing test | test/data/platforms/web/web_webview_adapter_test.dart`, `test/presentation/webview/webview_controller_test.dart |
| 12 | HIGH | A26 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 13 | HIGH | A27 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 14 | HIGH | A30 traces to a missing test | test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/bridge_protocol_test.dart |
| 15 | HIGH | A31 traces to a missing test | test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/bridge_protocol_test.dart |
| 16 | HIGH | A33 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 17 | HIGH | A34 traces to a missing test | test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/bridge_protocol_test.dart |
| 18 | HIGH | A35 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 19 | HIGH | A36 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 20 | HIGH | A36 traces to a missing test | test/data/datasources/capture_recorder_test.dart`, `capture_buffer_test.dart |
| 21 | HIGH | A37 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 22 | HIGH | A37 traces to a missing test | test/data/datasources/secret_redactor_test.dart`, `capture_recorder_test.dart |
| 23 | HIGH | A38 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 24 | HIGH | A39 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 25 | HIGH | A40 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 26 | HIGH | A41 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 27 | HIGH | A42 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 28 | HIGH | A44 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 29 | HIGH | A45 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 30 | HIGH | U11 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 31 | HIGH | U14 traces to a missing test | test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/platforms/channel/method_channel_web_content_host_test.dart |
| 32 | HIGH | U15 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 33 | HIGH | U19 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 34 | HIGH | U20 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 35 | HIGH | U21 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 36 | HIGH | U21 traces to a missing test | test/data/datasources/javascript_result_mapper_test.dart`, `test/domain/entities/java_script_result/java_script_result_exhaustive_test.dart |
| 37 | HIGH | U22 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 38 | HIGH | U24 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 39 | HIGH | U25 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 40 | HIGH | U26 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 41 | HIGH | U27 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 42 | HIGH | U28 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 43 | HIGH | U29 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 44 | HIGH | U29 traces to a missing test | test/domain/entities/bridge_message/bridge_message_invariants_test.dart`, `test/data/datasources/bridge_protocol_test.dart |
| 45 | HIGH | U30 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 46 | HIGH | U30 traces to a missing test | test/data/datasources/capture_buffer_test.dart`, `capture_recorder_test.dart |
| 47 | HIGH | U31 traces to a missing test | test/data/datasources/capture_buffer_test.dart`, `capture_recorder_test.dart |
| 48 | HIGH | U32 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 49 | HIGH | U32 traces to a missing test | test/data/datasources/interception_evaluator_test.dart`, `test/domain/entities/interception_action/interception_action_exhaustive_test.dart |
| 50 | HIGH | U33 traces to a missing test | test/domain/entities/browser_chrome_options/browser_chrome_options_invariants_test.dart`, `test/presentation/browser/in_app_browser_test.dart |
| 51 | HIGH | U34 traces to a missing test | test/domain/entities/{web_view_load_type,web_view_http_method,mixed_content_mode,same_site_policy,script_injection_time,interception_action}/*_exhaustive_test.dart`, `test/domain/entities/bridge_message/bridge_message_invariants_test.dart |
| 52 | HIGH | U35 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 53 | HIGH | U36 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 54 | HIGH | U37 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 55 | HIGH | U38 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 56 | HIGH | U40 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 57 | HIGH | U41 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 58 | HIGH | U42 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 59 | HIGH | U43 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 60 | HIGH | U44 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 61 | HIGH | U45 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 62 | HIGH | U46 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 63 | HIGH | U47 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 64 | HIGH | U48 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 65 | HIGH | U49 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 66 | HIGH | U50 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 67 | HIGH | U51 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 68 | HIGH | U52 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 69 | HIGH | U53 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 70 | HIGH | U55 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 71 | HIGH | U56 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 72 | HIGH | U57 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 73 | HIGH | U58 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 74 | HIGH | U60 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 75 | HIGH | U62 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 76 | HIGH | U62 traces to a missing test | test/data/datasources/webview_lifecycle_owner_test.dart`, `webview_event_stream_test.dart |
| 77 | HIGH | U65 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 78 | HIGH | U66 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 79 | HIGH | U67 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 80 | HIGH | U68 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 81 | HIGH | U69 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 82 | HIGH | U70 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 83 | HIGH | U71 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 84 | HIGH | U72 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 85 | HIGH | U73 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 86 | HIGH | U74 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 87 | HIGH | U75 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 88 | HIGH | U76 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 89 | HIGH | U77 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 90 | HIGH | U78 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 91 | HIGH | U79 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 92 | HIGH | U80 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 93 | HIGH | U81 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 94 | HIGH | U82 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 95 | HIGH | U83 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 96 | HIGH | U86 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 97 | HIGH | U87 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 98 | HIGH | U88 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 99 | HIGH | U89 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 100 | HIGH | U90 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 101 | HIGH | U5 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 102 | HIGH | U6 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 103 | HIGH | U98 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 104 | HIGH | U98 traces to a missing test | test/acceptance/embedded_webview_acceptance_test.dart`, `test/domain/usecases/load_request_usecase_test.dart |
| 105 | HIGH | U102 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 106 | HIGH | U102 traces to a missing test | test/domain/usecases/dispose_webview_usecase_test.dart`, `test/data/datasources/webview_lifecycle_owner_test.dart |
| 107 | HIGH | U104 traces to a missing test | test/domain/usecases/evaluate_javascript_usecase_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart |
| 108 | HIGH | U105 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 109 | HIGH | U105 traces to a missing test | test/presentation/webview/webview_controller_test.dart`, `example/integration_test/webview_core_test.dart |
| 110 | HIGH | U106 traces to a missing test | test/presentation/webview/webview_controller_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart`, `example/integration_test/webview_core_test.dart |
| 111 | HIGH | U109 traces to a missing test | test/presentation/webview/webview_controller_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart |
| 112 | HIGH | U110 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 113 | HIGH | U110 traces to a missing test | test/data/datasources/bridge_protocol_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart`, `test/presentation/webview/webview_controller_test.dart |
| 114 | HIGH | U111 traces to a missing test | test/presentation/webview/webview_controller_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart |
| 115 | HIGH | U114 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 116 | HIGH | U114 traces to a missing test | test/presentation/webview/webview_controller_events_test.dart`, `webview_controller_test.dart |
| 117 | HIGH | U115 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 118 | HIGH | U117 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 119 | HIGH | U118 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 120 | HIGH | U119 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 121 | HIGH | U121 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 122 | HIGH | U122 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 123 | HIGH | U123 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 124 | HIGH | U124 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 125 | HIGH | U125 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 126 | HIGH | U126 is DONE with no red-phase entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 127 | MED | A1 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 128 | MED | A3 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 129 | MED | A4 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 130 | MED | A5 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 131 | MED | A6 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 132 | MED | A8 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 133 | MED | A10 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 134 | MED | A17 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 135 | MED | A18 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 136 | MED | A19 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 137 | MED | A20 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 138 | MED | A22 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 139 | MED | A23 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 140 | MED | A26 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 141 | MED | A27 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 142 | MED | A33 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 143 | MED | A35 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 144 | MED | A36 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 145 | MED | A37 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 146 | MED | A38 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 147 | MED | A39 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 148 | MED | A40 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 149 | MED | A41 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 150 | MED | A42 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 151 | MED | A43 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 152 | MED | A44 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 153 | MED | A45 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 154 | MED | A46 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 155 | MED | U11 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 156 | MED | U15 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 157 | MED | U16 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 158 | MED | U17 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 159 | MED | U19 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 160 | MED | U20 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 161 | MED | U21 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 162 | MED | U22 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 163 | MED | U24 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 164 | MED | U25 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 165 | MED | U26 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 166 | MED | U27 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 167 | MED | U28 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 168 | MED | U29 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 169 | MED | U30 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 170 | MED | U32 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 171 | MED | U35 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 172 | MED | U36 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 173 | MED | U37 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 174 | MED | U38 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 175 | MED | U40 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 176 | MED | U41 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 177 | MED | U42 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 178 | MED | U43 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 179 | MED | U44 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 180 | MED | U45 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 181 | MED | U46 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 182 | MED | U47 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 183 | MED | U48 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 184 | MED | U49 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 185 | MED | U50 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 186 | MED | U51 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 187 | MED | U52 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 188 | MED | U53 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 189 | MED | U55 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 190 | MED | U56 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 191 | MED | U57 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 192 | MED | U58 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 193 | MED | U60 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 194 | MED | U62 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 195 | MED | U63 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 196 | MED | U64 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 197 | MED | U65 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 198 | MED | U66 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 199 | MED | U67 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 200 | MED | U68 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 201 | MED | U69 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 202 | MED | U70 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 203 | MED | U71 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 204 | MED | U72 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 205 | MED | U73 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 206 | MED | U74 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 207 | MED | U75 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 208 | MED | U76 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 209 | MED | U77 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 210 | MED | U78 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 211 | MED | U79 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 212 | MED | U80 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 213 | MED | U81 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 214 | MED | U82 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 215 | MED | U83 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 216 | MED | U86 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 217 | MED | U87 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 218 | MED | U88 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 219 | MED | U89 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 220 | MED | U90 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 221 | MED | U91 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 222 | MED | U92 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 223 | MED | U94 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 224 | MED | U95 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 225 | MED | U96 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 226 | MED | U5 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 227 | MED | U6 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 228 | MED | U98 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 229 | MED | U100 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 230 | MED | U102 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 231 | MED | U103 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 232 | MED | U105 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 233 | MED | U110 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 234 | MED | U112 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 235 | MED | U114 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 236 | MED | U115 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 237 | MED | U118 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 238 | MED | U119 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 239 | MED | U121 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 240 | MED | U122 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 241 | MED | U123 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 242 | MED | U124 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 243 | MED | U125 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 244 | MED | U126 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 245 | MED | U130 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 246 | MED | U131 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |
| 247 | MED | U132 has no cycle-log entry | /Users/arrrrny/Developer/zuraffa_webview/specs/001-webview-platform-core/tdd/cycle-log.md |

## Mutation results

Scope: 166 source file(s).
Measured: false.

No mutants recorded.

## Traceability

Criteria total: 0. Covered: 0.

## What was not audited

Mutation was scoped to the feature's files, not the whole repository.
Performance and load behavior: not assessed.
The suite was not executed; the audit reads evidence, it does not grade a pass.
