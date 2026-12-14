# Feature Specification: macOS Browser and Headless Parity

**Feature Branch**: `009-macos-browser-headless-parity`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring the in-app browser and headless web view to parity with zikzak_inappwebview on macOS: the full browser settings and chrome, menu and action buttons, and a native headless manager with a configurable live-view cap."

**Tracking Issue**: [#20](https://github.com/arrrrny/zuraffa_webview/issues/20)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Open a configured in-app browser (Priority: P1)

A developer opens a URL in an in-app browser configured with a full settings profile: chrome colors, title, toolbar visibility, share/copy actions, dismiss button, and presentation style.

**Why this priority**: The browser is the user-visible shell for external content.

**Independent Test**: Open a browser with a custom title, hidden toolbar and a share action; assert the chrome reflects each option and the page loads.

**Acceptance Scenarios**:

1. **Given** browser settings with a custom title, **Then** the chrome shows it.
2. **Given** a hidden toolbar, **Then** no toolbar is rendered.
3. **Given** a share action, **When** tapped, **Then** the configured share callback runs.
4. **Given** a dismiss button, **When** tapped, **Then** the browser closes and reports it.
5. **Given** custom chrome colors, **Then** the rendered chrome uses them.

---

### User Story 2 - Browser menus and action buttons (Priority: P2)

The developer adds menu items and action buttons to the browser, each with a label, icon and callback, and observes taps.

**Independent Test**: Add two menu items and one action button, open the browser, tap each, and assert the callbacks fire once each.

**Acceptance Scenarios**:

1. **Given** a menu item, **When** opened and tapped, **Then** its callback fires.
2. **Given** an action button, **When** tapped, **Then** its callback fires.
3. **Given** a removed menu item, **Then** it is not shown.

---

### User Story 3 - Headless views with a live cap (Priority: P1)

A developer creates headless web views for background work (auth flows, scraping, preloading) and configures how many may be "live" at once; excess views are suspended, not destroyed, and resume when a slot frees.

**Independent Test**: Create more headless views than the cap, assert only the cap are live, dispose one and assert another resumes.

**Acceptance Scenarios**:

1. **Given** a cap of N, **When** N+1 views are created, **Then** at most N are live and the rest are queued.
2. **Given** a queued view, **When** a live view is disposed, **Then** a queued view resumes.
3. **Given** a headless view, **When** JavaScript is evaluated, **Then** results are returned as in an embedded view.
4. **Given** a headless view, **Then** it is never shown on screen.

---

### Edge Cases

- Browser opened for an invalid URL: typed validation error.
- Browser dismissed while loading: load cancelled, no orphan events.
- Headless view created after the environment shuts down: typed failure.
- Cap set to zero: documented behavior (all queued) or validation error.
- Multiple browsers: each is independent and closes independently.

## Requirements *(mandatory)*

- **FR-001**: The system MUST open an in-app browser with a full settings profile (title, toolbar visibility, colors, actions, presentation style).
- **FR-002**: The system MUST support share, copy, dismiss and custom action buttons with callbacks.
- **FR-003**: The system MUST support menu items with label, icon and callback.
- **FR-004**: The system MUST report browser open, close and page events.
- **FR-005**: The system MUST create headless web views usable for JavaScript, navigation and cookies.
- **FR-006**: The system MUST enforce a configurable live-view cap for headless views.
- **FR-007**: The system MUST queue rather than destroy views above the cap, and resume them when slots free.
- **FR-008**: The system MUST never render a headless view on screen.
- **FR-009**: The system MUST surface platform failures as typed failures.
- **FR-010**: The system MUST refuse operations on closed browsers and disposed headless views with typed failures.

### Key Entities

- **BrowserSettings**: Title, toolbar visibility, colors, actions, menu items, presentation style.
- **BrowserAction**: Label, icon, callback.
- **HeadlessView**: Handle, live or queued state, port.
- **HeadlessCap**: Maximum concurrent live views.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Every browser chrome option is proven by a test of its rendered effect.
- **SC-002**: The live cap is never exceeded in tests.
- **SC-003**: A queued view always resumes after a slot frees.
- **SC-004**: Zero headless views appear on screen.
- **SC-005**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The browser chrome is rendered by the plugin's presentation layer.
- Headless views share the same port capabilities as embedded views.
- The cap is configured per app, with a documented default.
- Android, iOS and Web browser parity is out of scope; spec 013 covers cross-platform catch-up.
