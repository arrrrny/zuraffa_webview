# Feature Specification: macOS JavaScript and Messaging Parity

**Feature Branch**: `004-macos-javascript-messaging-parity`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring JavaScript and messaging to parity with zikzak_inappwebview on macOS: async JavaScript with arguments, script groups, CSS and JavaScript injection from strings, assets and URLs, JavaScript handlers, and the web message channel/listener."

**Tracking Issue**: [#15](https://github.com/arrrrny/zuraffa_webview/issues/15)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Evaluate asynchronous JavaScript with arguments (Priority: P1)

A developer calls an async JavaScript function with typed arguments and receives a structured result, including when the function returns a promise.

**Why this priority**: Async evaluation is the base primitive every bridge and handler builds on.

**Independent Test**: Evaluate `async (a, b) => { await delay; return a + b }` with two arguments and assert the structured result; evaluate a throwing function and assert a typed JS error.

**Acceptance Scenarios**:

1. **Given** a loaded page, **When** an async function is evaluated with two arguments, **Then** the awaited result is returned.
2. **Given** a function that throws, **When** evaluated, **Then** a typed failure carries the JS error message and stack.
3. **Given** a result that is an object or array, **When** evaluated, **Then** the structure survives the round-trip.
4. **Given** a disposed view, **When** evaluated, **Then** `webview.disposed` is returned.

---

### User Story 2 - Register JavaScript handlers (Priority: P1)

A developer registers a named handler; page JavaScript calls it with a payload; the app receives the payload and can reply; unregistering stops delivery.

**Why this priority**: Handlers are the native-to-page bridge most apps need.

**Independent Test**: Register a handler, call it from page JS, assert the received payload and a reply; unregister and assert no further delivery.

**Acceptance Scenarios**:

1. **Given** a registered handler, **When** page JS calls it with an object payload, **Then** the app receives the decoded payload.
2. **Given** a registered handler, **When** the app replies, **Then** the page promise resolves with the reply.
3. **Given** an unregistered handler, **When** page JS calls it, **Then** no delivery occurs and the page call rejects.
4. **Given** duplicate registration of the same name, **Then** the documented replacement or rejection behavior applies consistently.

---

### User Story 3 - Script groups and CSS injection (Priority: P2)

A developer adds scripts and stylesheets in groups, injects them at a chosen time (document start or end), removes a group, and injects CSS from a string, an asset or a URL.

**Independent Test**: Add a group with a script and a CSS rule, load a page, assert both applied; remove the group, reload, assert neither applied.

**Acceptance Scenarios**:

1. **Given** a script group injected at document start, **When** a page loads, **Then** the script runs before page scripts.
2. **Given** a CSS injection from a string, **When** applied, **Then** the computed style reflects the rule.
3. **Given** an injection from an asset path, **When** applied, **Then** the asset content is injected.
4. **Given** an injection from a URL, **When** applied, **Then** the fetched content is injected and a fetch failure is a typed error.
5. **Given** a removed group, **When** the page reloads, **Then** its script and CSS are absent.

---

### User Story 4 - Web message channel and listener (Priority: P2)

A developer creates a message channel per frame, posts messages to the page, and receives messages from the page through a listener.

**Independent Test**: Create a channel, post a message, assert page receipt; have the page post back, assert listener receipt; close and assert no further messages.

**Acceptance Scenarios**:

1. **Given** a channel, **When** the app posts a message, **Then** the page receives it.
2. **Given** a listener, **When** the page posts a message, **Then** the app receives it with its source origin.
3. **Given** a closed channel, **When** either side posts, **Then** no delivery occurs.
4. **Given** a message listener on a disposed view, **Then** delivery stops and the stream closes.

---

### Edge Cases

- Evaluation before the page has loaded: typed failure or queued per documented behavior, never a silent null.
- A handler payload that is not JSON-serializable: typed error, no crash.
- A script injected into a frame that no longer exists: ignored with a report.
- Multiple frames: the listener reports the source frame.
- Injection content with a syntax error: page continues to work; the error is reported.
- Very large payloads: documented size limit with a typed error.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST evaluate asynchronous JavaScript with typed arguments and return a structured result.
- **FR-002**: The system MUST return a typed failure carrying the JS error message and stack when evaluation throws.
- **FR-003**: The system MUST support object, array, number, string, boolean and null results.
- **FR-004**: The system MUST allow registering and unregistering named JavaScript handlers.
- **FR-005**: The system MUST decode handler payloads and allow a reply to the page.
- **FR-006**: The system MUST define and test duplicate-registration behavior.
- **FR-007**: The system MUST support user script groups with id, injection time (document start/end) and per-frame injection.
- **FR-008**: The system MUST support injecting CSS from a string, an asset and a URL.
- **FR-009**: The system MUST support injecting JavaScript from a string, an asset and a URL.
- **FR-010**: The system MUST report fetch or parse failures of injected content as typed errors.
- **FR-011**: The system MUST support adding and removing a whole script group.
- **FR-012**: The system MUST expose a web message channel with post and close.
- **FR-013**: The system MUST expose a web message listener delivering message, source origin and source frame.
- **FR-014**: The system MUST stop all messaging delivery on dispose.
- **FR-015**: The system MUST refuse every operation on a disposed view with `webview.disposed`.
- **FR-016**: The system MUST keep injected content and handler traffic off the UI thread's blocking path.

### Key Entities

- **JavaScriptResult**: Structured value or typed error from evaluation.
- **UserScript**: Source, id, injection time, frame scope.
- **UserScriptGroup**: A named set of scripts and styles removable as a unit.
- **JavaScriptHandler**: Name, payload decoder, reply callback.
- **WebMessageChannel**: Pair of endpoints per frame.
- **WebMessage**: Data, source origin, source frame.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the listed evaluation result types round-trip correctly.
- **SC-002**: Every handler delivery is matched by a test of its reply path.
- **SC-003**: Injection from all three sources (string, asset, URL) is proven by a test each.
- **SC-004**: Zero messages are delivered after dispose or channel close in tests.
- **SC-005**: A JS error is always surfaced as a typed failure with message and stack, never a crash.
- **SC-006**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The reference's content-world concept maps to the platform's default world unless a later spec requires worlds.
- Handler payloads are JSON-serializable; binary payloads are out of scope.
- Script groups are identified by a developer-supplied id.
- This spec does not implement JS dialogs (alert/confirm/prompt) or console messages; spec 006 owns those.
- Android, iOS and Web implementations of messaging are out of scope; spec 013 covers cross-platform catch-up.
