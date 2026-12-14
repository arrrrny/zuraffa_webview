# Feature Specification: macOS Embedding and Input UX

**Feature Branch**: `012-macos-embedding-input-ux`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring embedding and input UX to parity with zikzak_inappwebview on macOS: platform view embedding, keep-alive web views, pull-to-refresh, file drop, and input/context-menu UX."

**Tracking Issue**: [#23](https://github.com/arrrrny/zuraffa_webview/issues/23)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Embed a web view in app layout (Priority: P1)

A developer embeds a web view as a widget inside a column, stack or scrollable layout, with a documented sizing behavior, and it receives input and renders correctly.

**Independent Test**: Embed a view in a constrained layout, load a page, tap and type into it, and assert events and rendered size.

**Acceptance Scenarios**:

1. **Given** a constrained box, **Then** the view fills it and reports its size.
2. **Given** keyboard focus, **When** the user types, **Then** the page input receives the text.
3. **Given** a scrollable parent, **Then** scrolling arbitrates between parent and page per documented behavior.
4. **Given** a resized window, **Then** the view resizes and the page receives a resize event.

---

### User Story 2 - Keep-alive web views (Priority: P2)

A developer keeps a web view alive while its widget is removed from the tree, then re-attaches it with its page state intact.

**Independent Test**: Load a page with a form value, detach the widget, re-attach, and assert the value and scroll position survive.

**Acceptance Scenarios**:

1. **Given** a detached keep-alive view, **Then** its page keeps running.
2. **Given** re-attachment, **Then** state and scroll position are preserved.
3. **Given** explicit disposal, **Then** resources are released.

---

### User Story 3 - Pull-to-refresh and file drop (Priority: P2)

A developer enables pull-to-refresh on the platform view (where supported) and accepts files dropped onto the view.

**Independent Test**: Enable refresh, drag down at the top, assert a refresh callback and a reload; drop a file and assert its path and content reach the app.

**Acceptance Scenarios**:

1. **Given** pull-to-refresh enabled at scroll top, **When** dragged, **Then** refresh fires and the page reloads.
2. **Given** a disabled setting, **Then** dragging does nothing.
3. **Given** a file dropped, **Then** the app receives its path and type.

---

### User Story 4 - Input and context-menu UX (Priority: P3)

Keyboard shortcuts, text selection, copy/paste and the context menu behave as in a browser, and the app can customize menu entries.

**Independent Test**: Select text, copy, paste into an input, and open the context menu; assert each action and the custom entry.

**Acceptance Scenarios**:

1. **Given** selected text, **When** copied and pasted, **Then** the input receives it.
2. **Given** a right-click, **Then** the context menu shows the documented entries.
3. **Given** a custom entry, **When** chosen, **Then** its callback fires.

---

### Edge Cases

- Embedding a view with zero size: no crash, documented behavior.
- Keep-alive views exceeding a configured limit: oldest released with a report.
- File drop of an unsupported type: typed rejection.
- IME composition during typing: text is committed once.
- Two keep-alive views with the same key: validation error.

## Requirements *(mandatory)*

- **FR-001**: The system MUST embed a web view as a widget with documented sizing behavior.
- **FR-002**: The system MUST route keyboard, pointer and IME input to the page.
- **FR-003**: The system MUST report view size and page resize events.
- **FR-004**: The system MUST support detaching and re-attaching a view while preserving page state.
- **FR-005**: The system MUST release keep-alive resources on explicit disposal and enforce a documented limit.
- **FR-006**: The system MUST support pull-to-refresh where the platform allows it, gated by a setting.
- **FR-007**: The system MUST accept file drops and deliver path and type.
- **FR-008**: The system MUST support text selection, copy/paste and the standard context menu.
- **FR-009**: The system MUST allow app-defined context-menu entries with callbacks.
- **FR-010**: The system MUST surface platform failures as typed failures.

### Key Entities

- **EmbeddedView**: Widget size, focus, input state.
- **KeepAliveView**: Key, retained port, limit.
- **PullToRefresh**: Enabled flag, refresh event.
- **DroppedFile**: Path, MIME type.
- **ContextMenuEntry**: Label, action.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Typed text reaches the page exactly once in 100% of IME tests.
- **SC-002**: Keep-alive state survives detach/re-attach in tests.
- **SC-003**: The keep-alive limit is never exceeded.
- **SC-004**: Pull-to-refresh fires only when enabled and at scroll top.
- **SC-005**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The example app is the reference host for these UX behaviors.
- File drop support depends on the platform view; unsupported platforms refuse typed.
- Context-menu customization is additive to the standard entries.
- Pull-to-refresh follows the platform's native gesture where available.
