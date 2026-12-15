---
feature: 001-webview-platform-core
loop: outside-in
profile: .specify/memory/tdd-profile.md
spec_criteria: 46
planned_at: 402d642
updated_at: 402d642
suite_baseline: green
---

# Test List: WebView Platform Core

Every line is one behavior, phrased as an observable result. Ids are stable forever: `A*` is the
outer loop (one per acceptance scenario in `spec.md`), `U*` the inner loop (one per component
rule). A `PENDING` row has no test yet by definition.

Hosting note: the outer loop runs through the composed public entry point. Criteria that need a
real engine are hosted by `example/integration_test/webview_core_test.dart` on a device or
Chrome; the rest run headless on the Dart VM over the fake platform port. The stack profile has
no headless acceptance runner beyond `flutter_test`, so each outer behavior states which host it
needs.

## Outer loop: acceptance behaviors

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| A1 | Mounting a configured WebView issues exactly one create with the fully resolved configuration and delivers a `created` event carrying a stable handle | US1-AC1 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart`, `test/presentation/webview/webview_widget_test.dart` |
| A2 | Loading a URL forwards the exact request to the port and emits `loadStarted` for the same URI | US1-AC2 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart` |
| A3 | During a load the developer observes ordered progress events ending in one `loadStopped` with final URL, title and 100% progress | US1-AC3 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart` |
| A4 | A failed load emits a typed `loadFailed` with a classified error and the view accepts the next load | US1-AC4 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart` |
| A5 | Back, forward, reload and stop each reach the port exactly once, and navigation state changes only from engine events | US1-AC5 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart` |
| A6 | Disposing a view releases its resources, delivers no further events, and a second dispose is a no-op | US1-AC6 | example | DONE | `test/data/platforms/web/web_adapter_contract_test.dart` |
| A7 | Disposing during an in-flight operation settles that operation with a typed disposed error instead of hanging | US1-AC7 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A8 | Applying a settings change produces an immutable new configuration and sends only the changed fields to the port | US1-AC8 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/domain/entities/web_view_configuration/web_view_configuration_invariants_test.dart` |
| A9 | Evaluating JavaScript returns string, number, boolean, list, map and null results with their types preserved | US2-AC1 | example | DONE | `test/data/datasources/javascript_result_mapper_test.dart`, `example/integration_test/webview_core_test.dart` |
| A10 | A page script exception surfaces as a typed JavaScript error with message and stack, and the app does not crash | US2-AC2 | example | DONE | `test/data/datasources/javascript_result_mapper_test.dart`, `example/integration_test/webview_core_test.dart` |
| A11 | A script result above the configured ceiling fails with a typed result-too-large error instead of truncating | US2-AC3 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A12 | A document-start user script runs before page scripts and a document-end script runs after the DOM is ready | US2-AC4 | example | DONE | `example/integration_test/webview_core_test.dart` |
| A13 | A user script added to one view is absent from every other view | US2-AC5 | example | DONE | `example/integration_test/webview_core_test.dart` |
| A14 | Evaluating or injecting on a disposed view fails with a typed disposed error | US2-AC6 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A15 | Reading cookies returns each cookie's name, value, domain, path, expiry, secure, httpOnly and sameSite | US3-AC1 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `example/integration_test/webview_core_test.dart` |
| A16 | Setting a cookie updates an existing `(name, domain, path)` entry in place while a different path creates a distinct entry | US3-AC2 | example | DONE | `example/integration_test/webview_core_test.dart` |
| A17 | Deleting a cookie by name (optionally domain/path) or clearing all removes exactly the intended entries | US3-AC3 | example | DONE | `example/integration_test/webview_core_test.dart` |
| A18 | Two views in one profile share cookies while views in different profiles do not | US3-AC4 | example | DONE | `example/integration_test/webview_core_test.dart` |
| A19 | Storage writes are visible only from the page's origin, and a write for another origin is refused with a typed error | US3-AC5 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A20 | Credential-like cookie and storage values never appear unredacted in any emitted event or log | US3-AC6 | example | DONE | `test/data/datasources/secret_redactor_test.dart` |
| A21 | A headless view created without a widget tree exposes the same controller contract as an embedded view | US4-AC1 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| A22 | The same engine responses produce identical results and events in headless and embedded views | US4-AC2 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart` |
| A23 | Exceeding the headless cap releases the oldest releasable instance, and with none releasable the create fails with a typed capacity error | US4-AC3 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| A24 | Disposing a headless view tears down the engine, cancels timers and subscriptions, and no callback fires afterwards | US4-AC4 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/presentation/webview/webview_controller_test.dart` |
| A25 | One hundred create/dispose cycles leave the live instance count at zero | US4-AC5 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| A26 | Opening the browser at a URL shows the live URL, title, progress and accurate back/forward state | US5-AC1 | example | DONE | `test/presentation/browser/in_app_browser_test.dart` |
| A27 | Toolbar back, forward, reload and close reach the controller exactly once, and close disposes the view once | US5-AC2 | example | DONE | `test/presentation/browser/in_app_browser_test.dart` |
| A28 | Supplied chrome options (title, toolbar visibility, colors, actions) are reflected in the rendered browser | US5-AC3 | example | DONE | `test/presentation/browser/in_app_browser_test.dart` |
| A29 | Navigating a disallowed URL scheme is refused with a typed error and the current page is unchanged | US5-AC4 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A30 | A page call to a registered bridge handler runs it and resolves the page promise with the typed reply | US6-AC1 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/bridge_protocol_test.dart` |
| A31 | A page call to an unknown handler receives a typed error reply naming the handler and runs nothing | US6-AC2 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/bridge_protocol_test.dart` |
| A32 | A bridge call from a non-allowlisted origin is refused and no handler runs | US6-AC3 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A33 | Non-JSON or oversized bridge payloads are refused with a typed error in both directions | US6-AC4 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| A34 | An app-to-page message is delivered to the page listener exactly once | US6-AC5 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/bridge_protocol_test.dart` |
| A35 | With the bridge disabled nothing is exposed to the page | US6-AC6 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A36 | A captured entry carries URL, method, status, content type, size, timing and correlation id, with a body only when textual and within the cap | US7-AC1 | example | DONE | `test/data/datasources/capture_recorder_test.dart`, `capture_buffer_test.dart` |
| A37 | Sensitive headers, query parameters and cookies are redacted in every captured record | US7-AC2 | example | DONE | `test/data/datasources/secret_redactor_test.dart`, `capture_recorder_test.dart` |
| A38 | With interception disabled, captured traffic is never modified | US7-AC3 | example | DONE | `test/data/datasources/interception_evaluator_test.dart` |
| A39 | With ordered rules, the first matching allow, block or redirect wins and an unmatched request is allowed | US7-AC4 | example | DONE | `test/data/datasources/interception_evaluator_test.dart` |
| A40 | Thousands of captured requests keep the buffer bounded, evicting oldest first | US7-AC5 | example | DONE | `test/data/datasources/capture_buffer_test.dart` |
| A41 | Reading the buffer returns newest-first entries with stable ids and bodies retrievable by id | US7-AC6 | example | DONE | `test/data/datasources/capture_buffer_test.dart` |
| A42 | The domain and application layers pass the dependency check with zero platform, Flutter or channel imports | US8-AC1 | example | DONE | `test/architecture/dependency_rule_test.dart` |
| A43 | Each of the six adapters passes the identical shared contract suite | US8-AC2 | contract | PENDING | |
| A44 | An operation a platform does not support fails with a typed unsupported error instead of silently doing nothing | US8-AC3 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| A45 | A channel timeout or native failure surfaces as a typed domain error with a stable code and the original cause preserved | US8-AC4 | example | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| A46 | The Web adapter passes the same contract suite when run in a browser | US8-AC5 | contract | DONE | `test/web/dom_web_content_host_browser.dart` |

## Inner loop: unit behaviors

Grouped by the component from `plan.md` that owns each behavior.

### `lib/src/domain/entities/webview_handle/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U1 | A handle with a non-empty id compares equal to another handle with the same id and survives a wire round-trip | FR-001 | example | DONE | `test/domain/entities/web_view_handle/web_view_handle_invariants_test.dart` |

### `lib/src/domain/entities/web_resource_error/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U3 | Every error leaf is constructible and the union switches exhaustively with no default arm | FR-006 | example | DONE | `test/domain/entities/web_resource_error/web_resource_error_exhaustive_test.dart` |
| U4 | Each leaf carries its required detail (HTTP status for an HTTP error, capability for unsupported, platform code when known) | FR-048 | example | DONE | `test/domain/entities/web_resource_error/web_resource_error_exhaustive_test.dart` |

### `lib/src/domain/entities/navigation_state/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U7 | `copyWith` changes only the named fields and equality is structural | FR-005 | example | DONE | `test/domain/entities/navigation_state/navigation_state_invariants_test.dart` |

### `lib/src/domain/entities/webview_event/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U8 | The ordering helper reports `created` as first and `disposed` as last, and rejects any event after `disposed` | FR-006, FR-008 | example | DONE | `test/data/datasources/webview_event_stream_test.dart` |
| U9 | Every event leaf is constructible and carries its payload | FR-006 | example | DONE | `test/domain/entities/web_view_event/web_view_event_exhaustive_test.dart` |

### `lib/src/domain/entities/webview_settings/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U10 | The documented defaults are exactly: JavaScript on, DOM storage on, bridge off, capture off, debugging off, mixed content never-allow (homed on the create use case: Zorphy entities carry no defaults) | FR-011 | example | DONE | `test/data/datasources/web_view_settings_policy_test.dart` |
| U11 | Enabling the bridge with zero allowed origins is invalid, and with one origin is valid (homed on the create use case) | FR-037 | example | DONE | `test/data/datasources/web_view_settings_policy_test.dart` |
| U12 | Equality is structural and `copyWith` produces an independent value | FR-010 | example | DONE | `test/domain/entities/web_view_settings/web_view_settings_invariants_test.dart` |

### `lib/src/domain/entities/webview_request/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U13 | A remote request requires an absolute http(s) URI | FR-002 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U14 | An HTML-string request requires html and rejects a URI | FR-002 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U15 | A POST requires a body; a GET never carries one | FR-002 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U16 | The headers map cannot be mutated through the entity | FR-002 | example | DONE | `test/domain/entities/web_view_request/web_view_request_invariants_test.dart` |

### `lib/src/domain/entities/webview_configuration/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U17 | A configuration composes settings and an optional request, and an invalid request makes the configuration invalid | FR-001 | example | DONE | `test/data/datasources/web_view_configuration_policy_test.dart` |
| U18 | `profileId` defaults to `default` and is preserved when supplied | FR-021 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |

### `lib/src/domain/entities/platform_capabilities/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U19 | A listed operation reports supported and an unlisted one reports unsupported | FR-046 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U20 | An empty supported list supports nothing | FR-046 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |

### `lib/src/domain/entities/javascript_result/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U21 | String, number, boolean, list, map and null each map to exactly one leaf and round-trip unchanged | FR-013 | example | DONE | `test/data/datasources/javascript_result_mapper_test.dart`, `test/domain/entities/java_script_result/java_script_result_exhaustive_test.dart` |
| U22 | The exception leaf carries a message and an optional stack | FR-014 | example | DONE | `test/data/datasources/javascript_result_mapper_test.dart` |

### `lib/src/domain/entities/user_script/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U23 | An empty source is rejected and a registry rejects a duplicate id | FR-015, FR-016 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U24 | The injection-time union switches exhaustively | FR-015 | example | DONE | `test/domain/entities/script_injection_time/script_injection_time_exhaustive_test.dart` |

### `lib/src/domain/entities/cookie/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U25 | Cookie identity is `(name, domain, path)`: same name on different paths are distinct; same triple upserts | FR-019, FR-020 | example | DONE | `test/data/datasources/cookie_jar_test.dart` |
| U26 | A cookie expiring in the past or exactly now is excluded from reads, while one expiring one second later is included | FR-018 | example | DONE | `test/data/datasources/cookie_jar_test.dart` |
| U27 | Every attribute survives a read/write round-trip and a session cookie with null expiry is included | FR-020 | example | DONE | `test/domain/entities/cookie/cookie_invariants_test.dart` |

### `lib/src/domain/entities/bridge_message/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U28 | A payload that is not valid JSON is rejected | FR-038 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U29 | Replies correlate by `replyTo` and the direction union switches exhaustively | FR-035, FR-036 | example | DONE | `test/domain/entities/bridge_message/bridge_message_invariants_test.dart`, `test/data/datasources/bridge_protocol_test.dart` |

### `lib/src/domain/entities/captured_exchange/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U30 | A body is present only for a textual content type within the cap; a binary response keeps its size with no body | FR-039 | example | DONE | `test/data/datasources/capture_buffer_test.dart`, `capture_recorder_test.dart` |
| U31 | Ids are unique and duration is never negative | FR-039 | example | DONE | `test/data/datasources/capture_buffer_test.dart`, `capture_recorder_test.dart` |

### `lib/src/domain/entities/interception_rule/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U32 | Rules order by position and the action union switches exhaustively | FR-042 | example | DONE | `test/data/datasources/interception_evaluator_test.dart`, `test/domain/entities/interception_action/interception_action_exhaustive_test.dart` |

### `lib/src/domain/entities/browser_chrome_options/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U33 | Defaults are documented and equality is structural | FR-031 | example | DONE | `test/domain/entities/browser_chrome_options/browser_chrome_options_invariants_test.dart`, `test/presentation/browser/in_app_browser_test.dart` |

### `lib/src/domain/entities/` (generated unions)

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U34 | `WebViewLoadType`, `WebViewHttpMethod`, `MixedContentMode`, `SameSitePolicy`, `ScriptInjectionTime`, `BridgeDirection` and `InterceptionAction` each switch exhaustively over every leaf | FR-049 | example | DONE | `test/domain/entities/{web_view_load_type,web_view_http_method,mixed_content_mode,same_site_policy,script_injection_time,interception_action}/*_exhaustive_test.dart`, `test/domain/entities/bridge_message/bridge_message_invariants_test.dart` |

### `lib/src/data/datasources/webview_platform_port.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U35 | Every capability operation dispatches exactly one command through `invoke` | FR-044 | contract | DONE | `test/data/platforms/channel/method_channel_web_content_host_test.dart` |
| U36 | An operation outside the capability descriptor fails with `webview.unsupported` | FR-046 | contract | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U37 | The event stream is scoped to one handle and preserves emission order | FR-006 | contract | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U38 | Invoking on a disposed handle fails with `webview.disposed` | FR-009 | contract | DONE | `test/data/platforms/web/web_adapter_contract_test.dart` |

### `lib/src/data/datasources/webview_channel_envelope.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U39 | A v1 request encodes id, operation and payload | FR-048 | example | DONE | `test/data/datasources/web_view_channel_envelope_test.dart` |
| U40 | An ok reply decodes to the typed value | FR-048 | example | DONE | `test/data/datasources/web_view_channel_envelope_test.dart` |
| U41 | An error reply decodes to the documented `AppFailure` variant and code | FR-048 | example | DONE | `test/data/datasources/web_view_channel_envelope_test.dart` |
| U42 | Envelope version 2 is rejected as unsupported while version 1 is accepted | FR-048 | example | DONE | `test/data/datasources/web_view_channel_envelope_test.dart` |
| U43 | Malformed JSON and a missing id are rejected without settling anything | FR-048 | example | DONE | `test/data/datasources/web_view_channel_envelope_test.dart` |
| U44 | A reply for an unknown id is dropped and never settles a waiting call | FR-048 | example | DONE | `test/data/datasources/web_view_channel_envelope_test.dart` |

### `lib/src/data/datasources/webview_failure_mapper.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U45 | Every native error code row maps to its documented variant and public code | FR-048 | example | DONE | `test/data/datasources/webview_failure_mapper_test.dart` |
| U46 | An unknown native code maps to `UnknownPlatformError` with the platform code preserved for diagnostics | FR-048 | example | DONE | `test/data/datasources/webview_failure_mapper_test.dart` |
| U47 | A deadline maps to `AppFailure.timeout` with code `webview.timeout` | FR-048 | example | DONE | `test/data/datasources/webview_failure_mapper_test.dart` |
| U48 | A cancelled context maps to the context's cancelled failure, never to a timeout | FR-048 | example | DONE | `test/data/datasources/webview_failure_mapper_test.dart` |

### `lib/src/data/datasources/secret_redactor.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U49 | Sensitive header names are redacted case-insensitively | FR-040 | example | DONE | `test/data/datasources/secret_redactor_test.dart` |
| U50 | Token-shaped values are redacted even under an innocuous key | FR-040 | example | DONE | `test/data/datasources/secret_redactor_test.dart` |
| U51 | Non-sensitive values are preserved unchanged | FR-040 | example | DONE | `test/data/datasources/secret_redactor_test.dart` |
| U52 | Sensitive query parameters are redacted by name | FR-040 | example | DONE | `test/data/datasources/secret_redactor_test.dart` |
| U53 | A redacted result contains a marker, never the original value | FR-040 | example | DONE | `test/data/datasources/secret_redactor_test.dart` |

### `lib/src/data/datasources/webview_command_queue.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U54 | Commands execute in call order | FR-044 | example | DONE | `test/data/datasources/webview_command_queue_test.dart` |
| U55 | Concurrent calls resolve to their own callers with no cross-wiring | FR-044 | example | DONE | `test/data/datasources/webview_command_queue_test.dart` |
| U56 | A newer navigation supersedes an in-flight load, which settles as cancelled | FR-044 | example | DONE | `test/data/datasources/webview_command_queue_test.dart` |
| U57 | One failed command does not poison later commands | FR-044 | example | DONE | `test/data/datasources/webview_command_queue_test.dart` |
| U58 | After close, later commands are rejected with a typed disposed failure | FR-009 | example | DONE | `test/data/datasources/webview_command_queue_test.dart` |

### `lib/src/data/datasources/webview_lifecycle_owner.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U59 | Disposal settles every pending operation with `webview.disposed` | FR-007 | example | DONE | `test/data/datasources/webview_lifecycle_owner_test.dart` |
| U60 | A second dispose is a no-op | FR-007 | example | DONE | `test/data/datasources/webview_lifecycle_owner_test.dart` |
| U61 | Events arriving after disposal are dropped | FR-008 | example | DONE | `test/data/datasources/webview_event_stream_test.dart` |
| U62 | Every timer and subscription is cancelled on disposal | FR-028 | example | DONE | `test/data/datasources/webview_lifecycle_owner_test.dart`, `webview_event_stream_test.dart` |

### `lib/src/data/repositories/data_webview_repository.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U63 | Every repository operation delegates to the port exactly once and returns its typed result | FR-044 | example | DONE | `test/presentation/webview/webview_controller_test.dart` (the controller is the app-facing delegation; this architecture has no repository layer) |
| U64 | Port failures pass through with their variant and code unchanged | FR-048 | example | DONE | `test/domain/usecases/load_request_usecase_test.dart` |

### `lib/src/data/datasources/headless_instance_registry.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U65 | Exactly cap instances are accepted and cap+1 is refused or releases | FR-027 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| U66 | Over cap, the least-recently-used instance is released first | FR-027 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| U67 | With no releasable instance, creation fails with `webview.capacityExceeded` | FR-027 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| U68 | A disposed instance leaves the registry immediately | FR-028 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |

### `lib/src/data/datasources/capture_buffer.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U69 | Exactly N entries are kept and the N+1th evicts the oldest | FR-041 | example | DONE | `test/data/datasources/capture_buffer_test.dart` |
| U70 | Reads return newest-first | FR-041 | example | DONE | `test/data/datasources/capture_buffer_test.dart` |
| U71 | Bodies are stored only for textual content within the cap | FR-039 | example | DONE | `test/data/datasources/capture_buffer_test.dart` |
| U72 | A body is retrievable by id and an unknown id fails typed | FR-041 | example | DONE | `test/data/datasources/capture_buffer_test.dart` |

### `lib/src/data/datasources/interception_evaluator.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U73 | The first matching rule wins | FR-042 | example | DONE | `test/data/datasources/interception_evaluator_test.dart` |
| U74 | An unmatched request is allowed | FR-042 | example | DONE | `test/data/datasources/interception_evaluator_test.dart` |
| U75 | Block and redirect actions produce their documented outcomes | FR-042 | example | DONE | `test/data/datasources/interception_evaluator_test.dart` |
| U76 | With interception disabled no rule is evaluated and no request is modified | FR-043 | example | DONE | `test/data/datasources/interception_evaluator_test.dart` |

### `lib/src/data/datasources/bridge_protocol.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U77 | Handler names of 64 valid characters are accepted and 65 are rejected; a leading digit or symbol is rejected | FR-034 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U78 | An exactly matching origin is accepted while a scheme or port mismatch is denied | FR-037 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U79 | A payload exactly at the cap is accepted and one byte over is refused | FR-038 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U80 | A second settlement of the same request id is ignored | FR-035 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U81 | A reply arriving after the timeout is dropped | FR-035 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U82 | Unregistering a handler settles its outstanding requests with `webview.bridgeHandlerGone` | FR-034 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |
| U83 | Disposing settles outstanding requests with `webview.disposed` | FR-009 | example | DONE | `test/data/datasources/bridge_protocol_test.dart` |

### `lib/src/data/platforms/android/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U84 | The Android adapter passes the shared port contract over a transport double | US8-AC2 | contract | DONE | `test/data/platforms/android/android_adapter_contract_test.dart` |
| U85 | Android native error codes map to their documented failures | FR-048 | example | DONE | `test/data/platforms/native_error_mapping_test.dart` |

### `lib/src/data/platforms/ios/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U86 | The iOS adapter passes the shared port contract | US8-AC2 | contract | DONE | `test/data/platforms/ios/ios_adapter_contract_test.dart` |
| U87 | iOS native error codes map to their documented failures | FR-048 | example | DONE | `test/data/platforms/native_error_mapping_test.dart` |

### `lib/src/data/platforms/macos/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U88 | The macOS adapter passes the shared port contract | US8-AC2 | contract | DONE | `test/data/platforms/macos/macos_adapter_contract_test.dart` |
| U89 | macOS native error codes map to their documented failures | FR-048 | example | DONE | `test/data/platforms/native_error_mapping_test.dart` |

### `lib/src/data/platforms/web/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U90 | The Web adapter passes the shared port contract over a fake DOM host | US8-AC2 | contract | DONE | `test/data/platforms/web/web_adapter_contract_test.dart` |
| U91 | On a cross-origin iframe, cookie writes, storage and script evaluation fail with a typed permission failure | FR-046 | example | DONE | `test/web/dom_web_content_host_browser.dart` |
| U92 | On a same-origin iframe, script evaluation and storage succeed | FR-046 | example | DONE | `test/web/dom_web_content_host_browser.dart` |

### `lib/src/data/platforms/windows/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U93 | The Windows adapter passes the shared port contract | US8-AC2 | contract | PENDING | |
| U94 | Windows native error codes map to their documented failures | FR-048 | example | PENDING | |

### `lib/src/data/platforms/linux/`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U95 | The Linux adapter passes the shared port contract | US8-AC2 | contract | PENDING | |
| U96 | Linux native error codes map to their documented failures | FR-048 | example | DONE | `test/data/platforms/native_error_mapping_test.dart` |

### `lib/src/application/usecases/` (generated)

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U2 | Create refuses a handle whose id is empty (kept stable; homed here because Zorphy emits no field constraints) | FR-001 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U5 | Progress exactly 0.0 and exactly 1.0 are accepted (kept stable; homed here because Zorphy emits no field constraints) | FR-005 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U6 | Progress -0.01 and 1.01 are rejected (kept stable; homed here) | FR-005 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U97 | Create resolves a handle and emits `created`; an invalid configuration fails with a validation failure | FR-001 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart`, `test/domain/usecases/create_web_view_usecase_test.dart` |
| U98 | Load forwards the request and emits `loadStarted`; an invalid request fails typed | FR-002 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart`, `test/domain/usecases/load_request_usecase_test.dart` |
| U99 | Reload and stop each send exactly one command, in call order | FR-003 | example | DONE | `test/acceptance/embedded_webview_acceptance_test.dart` |
| U100 | Back and forward dispatch only when possible, and navigation state changes only from events | FR-004 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U101 | Read-navigation-state returns the latest known state | FR-005 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U102 | Dispose is idempotent and settles pending work | FR-007 | example | DONE | `test/domain/usecases/dispose_webview_usecase_test.dart`, `test/data/datasources/webview_lifecycle_owner_test.dart` |
| U103 | Apply-settings sends only the diff and reports which fields require a reload | FR-012 | example | PENDING | |
| U104 | Evaluate-JS preserves every JSON shape; exception, too-large and disposed are typed | FR-013, FR-014, FR-017 | example | DONE | `test/domain/usecases/evaluate_javascript_usecase_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart` |
| U105 | Add/list/remove user script is per view | FR-015, FR-016 | example | DONE | `test/presentation/webview/webview_controller_test.dart`, `example/integration_test/webview_core_test.dart` |
| U106 | Cookie read/set/delete/clear return typed results | FR-018, FR-019 | example | DONE | `test/presentation/webview/webview_controller_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart`, `example/integration_test/webview_core_test.dart` |
| U107 | Storage read/write/clear are origin-guarded and typed | FR-022, FR-023 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart` |
| U108 | Headless create uses the same use-case contract as embedded create | FR-026 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U109 | Browser open/close disposes once and enforces the scheme allowlist | FR-029, FR-032, FR-033 | example | DONE | `test/presentation/webview/webview_controller_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart` |
| U110 | Bridge register/unregister/send enforce origin and settle outstanding calls | FR-034, FR-035, FR-036 | example | DONE | `test/data/datasources/bridge_protocol_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart`, `test/presentation/webview/webview_controller_test.dart` |
| U111 | Capture start/stop/read return typed results | FR-039 | example | DONE | `test/presentation/webview/webview_controller_test.dart`, `test/data/platforms/web/web_webview_adapter_test.dart` |
| U112 | Set-interception-rules validates and applies ordered rules | FR-042 | example | DONE | `test/data/platforms/web/web_webview_adapter_test.dart`, `test/data/datasources/interception_evaluator_test.dart` |
| U113 | Every use case returns a typed cancelled failure when its context is cancelled | FR-048 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |

### `lib/src/presentation/webview/webview_controller.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U114 | The controller exposes handle, events, navigation state and capabilities | FR-005 | example | DONE | `test/presentation/webview/webview_controller_events_test.dart`, `webview_controller_test.dart` |
| U115 | Disposal happens exactly once and later calls fail typed | FR-009 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |
| U116 | Disposal cancels every stream subscription | FR-008 | example | DONE | `test/presentation/webview/webview_controller_test.dart` |

### `lib/src/presentation/webview/webview_widget.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U117 | Mounting issues exactly one create with the resolved configuration | FR-001 | example | DONE | `test/presentation/webview/webview_widget_test.dart` |
| U118 | Unmounting never disposes a caller-owned controller | FR-007 | example | DONE | `test/presentation/webview/webview_widget_test.dart` |
| U119 | Unmounting disposes a self-created controller | FR-007 | example | DONE | `test/presentation/webview/webview_widget_test.dart` |
| U120 | A configuration change re-applies the diff instead of recreating the view (or recreates, per the documented rule) | FR-012 | example | DONE | `test/presentation/webview/webview_widget_test.dart` |

### `lib/src/presentation/webview/headless_webview.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U121 | A cap below 1 is rejected | FR-027 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| U122 | Changing the cap after any instance is live is rejected | FR-027 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |
| U123 | Changing the cap before any instance is live is accepted | FR-027 | example | DONE | `test/data/datasources/headless_instance_registry_test.dart` |

### `lib/src/presentation/browser/in_app_browser.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U124 | The toolbar reflects URL, title, progress and back/forward enablement from events | FR-030 | example | DONE | `test/presentation/browser/in_app_browser_test.dart` |
| U125 | Closing disposes the underlying view exactly once | FR-032 | example | DONE | `test/presentation/browser/in_app_browser_test.dart` |
| U126 | Chrome options are rendered as configured | FR-031 | example | DONE | `test/presentation/browser/in_app_browser_test.dart` |

### `lib/src/di/webview_module.dart`

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U127 | The module registers the repository, every use case and the six adapters | FR-045 | example | DONE | `test/di/webview_module_test.dart` |
| U128 | Exactly one port is registered per platform, and resolving the port on an unsupported host fails typed | FR-045 | example | DONE | `test/data/platforms/platform_adapter_selector_test.dart` |

### `tool/` and quality gates

| id | behavior | traces | kind | state | test |
| --- | --- | --- | --- | --- | --- |
| U129 | The provenance check finds zero hand-written domain/application types and zero generated-file drift | FR-049, FR-050 | example | DONE | `test/provenance_test.dart` |
| U130 | The analyzer reports zero warnings and zero errors across the package | FR-053 | example | DONE | `test/architecture/analyzer_gate_test.dart` |
| U131 | The full suite runs with no native code, no device and no network access | FR-054 | example | PENDING | |
| U132 | Every public operation and every error code is documented | FR-055 | example | DONE | `test/architecture/error_codes_test.dart` |
| U133 | Line coverage of `lib/` is 100% as reported by the coverage tool | FR-051 | example | PENDING | |

## Invariants and edge cases still to place

- A navigation requested while a load is in flight always terminates the superseded load as `cancelled`.
- Two concurrent evaluations always resolve to the correct caller.
- An expired cookie is never returned, even when the platform store still holds it.
- A late native reply can never settle an id twice.
- App background/foreground transitions do not corrupt navigation state.
- A very large DOM read is capped like any other script result.

## Out of scope

- Custom tabs (`ChromeSafariBrowser`), service workers, proxy, tracing, printing, find-in-page, passkeys, OpenHarmony, MCP agent tools, VCR cassettes and WebView pooling: successor features with their own specs.
- Backward compatibility with `zikzak_inappwebview`: explicitly not required (DM-006).
- Real-device coverage for every platform: the host is macOS, so only macOS/iOS device runs and the Web browser run are verifiable here; the other adapters are held to the Dart contract.

## Verification commands

Copied verbatim from `.specify/memory/tdd-profile.md` at planning time:

- Single test: `flutter test --plain-name "{name}" --concurrency=2`
- Single file: `flutter test {file} --concurrency=2`
- Full suite: `flutter test --concurrency=2`
- Coverage: `flutter test --coverage --concurrency=2`
- Acceptance: `cd example && flutter test integration_test/{file} -d <device>`
- Mutation: not available (no tool in the lockfile) — use deliberate mutants
- Property based: not available (no library in the lockfile) — sample at boundaries
