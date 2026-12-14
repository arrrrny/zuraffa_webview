# Feature Specification: macOS UI Delegate Events

**Feature Branch**: `006-macos-ui-delegate-events`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring the UI delegate surface to parity with zikzak_inappwebview on macOS: JavaScript alert/confirm/prompt, console messages, context menus, file chooser, permission requests, fullscreen, downloads, process termination and content blockers as typed events with app-controlled responses."

**Tracking Issue**: [#17](https://github.com/arrrrny/zuraffa_webview/issues/17)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Handle JavaScript dialogs (Priority: P1)

When a page calls alert, confirm or prompt, the app receives a typed event and decides the outcome: dismiss, accept, or provide prompt text. The page sees the app's answer.

**Why this priority**: Without dialog handling, pages that call confirm or prompt can hang.

**Independent Test**: Trigger each dialog from page JS, assert the event, respond, and assert the page-visible result.

**Acceptance Scenarios**:

1. **Given** a page calling alert, **When** the dialog event arrives, **Then** the app can dismiss or accept it and the page continues.
2. **Given** a page calling confirm, **When** the app accepts, **Then** the page receives true; when it dismisses, false.
3. **Given** a page calling prompt with a default text, **When** the app replies with text, **Then** the page receives it; when dismissed, null.
4. **Given** no app handler, **Then** the documented default (dismiss) applies and the page never hangs.

---

### User Story 2 - Observe errors, console and process events (Priority: P1)

The app receives console messages with level and source, HTTP and network errors with the failing URL and code, and process-termination events for crashed web content.

**Independent Test**: Emit console output at each level; load a 404 and an unreachable host; kill the web content process; assert each event's payload.

**Acceptance Scenarios**:

1. **Given** page console output, **When** logged, **Then** the event carries level, message and source.
2. **Given** a 404 response, **When** loaded, **Then** an HTTP-error event carries status and URL.
3. **Given** an unreachable host, **When** loaded, **Then** a network-error event carries the cause.
4. **Given** a web content process crash, **Then** a termination event arrives and the view reports a typed state.

---

### User Story 3 - Permissions, windows, fullscreen and files (Priority: P2)

The app decides camera/microphone/geolocation permission requests, new-window requests, fullscreen entry/exit, and file chooser requests, each as a typed event with a response.

**Independent Test**: Request each capability from page JS, assert the event, grant or deny, and assert the outcome.

**Acceptance Scenarios**:

1. **Given** a page requesting geolocation, **When** the app grants, **Then** the page receives coordinates; when denied, an error.
2. **Given** a page opening a new window, **When** the app allows, **Then** a new view or the documented fallback opens.
3. **Given** a file input, **When** clicked, **Then** the app receives a chooser request and can return selected paths or cancel.
4. **Given** a video element entering fullscreen, **Then** entry and exit events arrive in order.

---

### User Story 4 - Downloads, context menus and content blockers (Priority: P2)

Download requests arrive with URL, MIME type and suggested filename and can be allowed or cancelled; long-press/right-click produces a context-menu request the app can answer; content blocker rules can be added and removed.

**Independent Test**: Trigger a download, allow it, verify the destination; open a context menu and assert the request; install a blocker rule and assert the blocked resource.

**Acceptance Scenarios**:

1. **Given** a download link, **When** clicked, **Then** the event carries the request details and the app can allow or cancel.
2. **Given** a right-click, **Then** a context-menu event carries the link/image/selection targets.
3. **Given** an installed content blocker rule, **When** a matching resource loads, **Then** it is blocked.
4. **Given** a removed rule, **When** the page reloads, **Then** the resource loads.

---

### Edge Cases

- A dialog arriving after dispose: documented default answer, no crash.
- Multiple dialogs queued: delivered in order, one response each.
- A permission request answered twice: the second response is ignored with a report.
- Download of a very large file: progress events and a documented size policy.
- A context-menu request on a page with no target: empty targets, still an event.
- Console message containing non-UTF8 or very long text: truncated per documented policy.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST deliver JS alert/confirm/prompt as typed events and accept an app response.
- **FR-002**: The system MUST apply a documented default response when no handler is registered.
- **FR-003**: The system MUST deliver console messages with level, text and source.
- **FR-004**: The system MUST deliver HTTP-error and network-error events with status, URL and cause.
- **FR-005**: The system MUST deliver web-content process termination and unresponsiveness events.
- **FR-006**: The system MUST deliver permission requests for camera, microphone, geolocation and notifications with a grant/deny response.
- **FR-007**: The system MUST deliver new-window requests and let the app allow or block them.
- **FR-008**: The system MUST deliver file-chooser requests and accept selected paths or cancellation.
- **FR-009**: The system MUST deliver fullscreen entry and exit events.
- **FR-010**: The system MUST deliver download requests with details and an allow/cancel response, plus progress.
- **FR-011**: The system MUST deliver context-menu requests with the available targets.
- **FR-012**: The system MUST support adding and removing content blocker rules.
- **FR-013**: The system MUST serialize responses to concurrent events so each page request gets exactly one answer.
- **FR-014**: The system MUST stop event delivery on dispose and answer pending requests with documented defaults.
- **FR-015**: The system MUST refuse event-response operations on a disposed view with `webview.disposed`.

### Key Entities

- **JavaScriptDialog**: Type, message, default text, response.
- **ConsoleMessage**: Level, text, source.
- **WebResourceError**: URL, code, description, is-for-main-frame.
- **PermissionRequest**: Resource, origin, response.
- **DownloadRequest**: URL, MIME type, filename, disposition, response, progress.
- **ContextMenuRequest**: Link, image, selection, editable targets.
- **ContentBlockerRule**: Trigger and action.
- **WindowRequest**: Target URL, window features, action.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Every listed event has a test that asserts its payload and response path.
- **SC-002**: No page dialog hangs: a default answer arrives within the documented timeout in 100% of tests.
- **SC-003**: Every concurrent dialog receives exactly one response.
- **SC-004**: Zero events are delivered after dispose.
- **SC-005**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The app is responsible for showing UI; the plugin only delivers events and responses.
- Permission prompts use the platform's own UI when the app does not answer.
- Downloads are written to a destination the app chooses.
- Content blockers are rule-based (trigger + action), matching the reference's model.
- Passkeys and web notifications are out of scope; spec 011 owns them.
- Android, iOS and Web delegate parity is out of scope; spec 013 covers cross-platform catch-up.
