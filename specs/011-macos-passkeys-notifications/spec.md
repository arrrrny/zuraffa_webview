# Feature Specification: macOS Passkeys and Web Notifications

**Feature Branch**: `011-macos-passkeys-notifications`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring passkeys and web notifications to parity with zikzak_inappwebview on macOS: a passkey bridge for WebAuthn create/get ceremonies and web notification permission, display and click handling."

**Tracking Issue**: [#22](https://github.com/arrrrny/zuraffa_webview/issues/22)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Passkey creation and assertion (Priority: P1)

A page runs a WebAuthn ceremony; the app receives a typed request (create or get), performs the platform passkey flow, and returns the credential result or a typed cancellation.

**Why this priority**: Passkeys are the modern sign-in path; without them many sites cannot authenticate.

**Independent Test**: Serve a fixture page that calls navigator.credentials.create with a relying party, answer the request, and assert a credential is returned; repeat for get; cancel and assert a typed cancellation.

**Acceptance Scenarios**:

1. **Given** a create request, **When** the app completes the platform flow, **Then** the page receives a credential.
2. **Given** a get request with existing credentials, **Then** an assertion is returned.
3. **Given** a cancelled flow, **Then** the page receives a cancellation error and the app a typed result.
4. **Given** a malformed request, **Then** a typed validation error is returned without showing UI.

---

### User Story 2 - Web notifications (Priority: P2)

A page requests notification permission; the app grants or denies it; when granted, notifications are displayed and clicks are delivered back with their data.

**Independent Test**: Request permission, grant it, show a notification, click it, and assert the click event with its data.

**Acceptance Scenarios**:

1. **Given** a permission request, **When** granted, **Then** the page can show notifications.
2. **Given** a denied request, **Then** showing a notification fails in the page.
3. **Given** a shown notification, **When** clicked, **Then** the app receives the click with the notification payload.

---

### Edge Cases

- A passkey request while another is pending: queued or rejected per documented behavior.
- A passkey request after dispose: typed failure.
- Notification permission already decided: the stored decision is returned.
- Notification shown for a closed view: suppressed with a report.
- The user dismisses a notification without clicking: no click event.

## Requirements *(mandatory)*

- **FR-001**: The system MUST deliver passkey create and get requests as typed events.
- **FR-002**: The system MUST return a credential result or a typed cancellation to the page.
- **FR-003**: The system MUST validate a passkey request before any UI is shown.
- **FR-004**: The system MUST deliver notification permission requests with a grant/deny response.
- **FR-005**: The system MUST display notifications when granted.
- **FR-006**: The system MUST deliver notification clicks with their payload.
- **FR-007**: The system MUST refuse passkey and notification operations on a disposed view with `webview.disposed`.
- **FR-008**: The system MUST surface platform failures as typed failures.

### Key Entities

- **PasskeyRequest**: Kind (create/get), relying party, challenge, user, options.
- **PasskeyResult**: Credential data or cancellation.
- **NotificationPermission**: Granted, denied or default.
- **WebNotification**: Title, body, data, click state.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Create and get ceremonies both return results to the page in tests.
- **SC-002**: Cancellation is always typed and never hangs the page.
- **SC-003**: Notification permission decisions persist for the session.
- **SC-004**: A notification click is delivered with its payload exactly once.
- **SC-005**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The platform performs the passkey UI and biometric verification.
- Notifications require the app's platform-level authorization in addition to the page's.
- Android, iOS and Web passkey parity is out of scope; spec 013 covers cross-platform catch-up.
