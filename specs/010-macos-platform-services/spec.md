# Feature Specification: macOS Platform Services

**Feature Branch**: `010-macos-platform-services`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring the platform services to parity with zikzak_inappwebview on macOS: proxy controller, credentials database, localhost server, service worker controller, tracing controller, web authentication session and print-job manager."

**Tracking Issue**: [#21](https://github.com/arrrrny/zuraffa_webview/issues/21)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Configure a proxy (Priority: P1)

A developer sets a global proxy (host, port, optional credentials, bypass list) and clears it; web views honor it.

**Independent Test**: Start a local proxy that records requests, configure it, load a page, assert the request passed through the proxy; clear it and assert direct access.

**Acceptance Scenarios**:

1. **Given** a proxy configuration, **When** a view loads a URL, **Then** the request goes through the proxy.
2. **Given** proxy credentials, **Then** they are sent only to the proxy.
3. **Given** cleared settings, **Then** requests go direct.
4. **Given** an unreachable proxy, **Then** loads fail with a typed network error.

---

### User Story 2 - Credentials database (Priority: P2)

The app stores, reads, updates and deletes HTTP-auth credentials per host and realm; the auth flow can reuse them.

**Independent Test**: Store credentials, read them back, update, delete, and assert each state.

**Acceptance Scenarios**:

1. **Given** stored credentials, **When** read for the host/realm, **Then** they are returned.
2. **Given** an update, **Then** the new value replaces the old.
3. **Given** a delete, **Then** the entry is gone.

---

### User Story 3 - Localhost server (Priority: P2)

A developer starts a local HTTP server rooted at a directory, serves assets to web views, and stops it; the port is reported.

**Independent Test**: Start the server, fetch a file, assert its content, stop it and assert connection refused.

**Acceptance Scenarios**:

1. **Given** a started server, **When** a file is requested, **Then** it is served with a content type.
2. **Given** a missing file, **Then** 404 is returned.
3. **Given** a stop, **Then** the port is released.

---

### User Story 4 - Service workers, tracing, web-auth session, print jobs (Priority: P3)

The app lists and controls service workers, configures tracing categories with start/stop and event streams, opens a web authentication session with a callback scheme, and manages print jobs.

**Independent Test**: Register a service worker and assert it is listed; start tracing and assert events; start a web-auth session against a fixture and assert the callback; assert print-job listing.

**Acceptance Scenarios**:

1. **Given** a registered service worker, **When** listed, **Then** its scope and state appear.
2. **Given** tracing started, **When** a page loads, **Then** trace events arrive, and stop ends the stream.
3. **Given** a web-auth session, **When** the provider redirects to the callback scheme, **Then** the result is returned.
4. **Given** a print job, **When** the manager lists jobs, **Then** it appears with its state.

---

### Edge Cases

- Proxy configured with an invalid port: typed validation error.
- Localhost server port already in use: typed failure naming the port.
- Service-worker operations on a profile without one: empty list, not an error.
- Tracing started twice: documented idempotent or rejection behavior.
- Web-auth session cancelled by the user: typed cancellation result.
- Operations after app shutdown: typed failure, no crash.

## Requirements *(mandatory)*

- **FR-001**: The system MUST set, read and clear a global proxy with optional credentials and bypass list.
- **FR-002**: The system MUST apply the proxy to all web views in the process.
- **FR-003**: The system MUST provide a persistent credentials database with store, read, update and delete.
- **FR-004**: The system MUST start and stop a localhost HTTP server with a configurable root and port.
- **FR-005**: The system MUST list and control service workers.
- **FR-006**: The system MUST configure, start and stop tracing and expose trace events.
- **FR-007**: The system MUST open a web authentication session with a callback scheme and return its result.
- **FR-008**: The system MUST list and cancel print jobs.
- **FR-009**: The system MUST validate service configuration before calling the platform.
- **FR-010**: The system MUST surface platform failures as typed failures with the original cause.
- **FR-011**: The system MUST release resources (ports, sessions, traces) on stop and on app shutdown.

### Key Entities

- **ProxySettings**: Host, port, credentials, bypass list.
- **AuthCredentials**: Username, password, host, realm.
- **LocalhostServer**: Root, port, running state.
- **ServiceWorker**: Scope, state, origin.
- **TracingSettings**: Categories, destination.
- **WebAuthSession**: URL, callback scheme, result.
- **PrintJob**: Name, state.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Proxy routing is proven by a recording proxy in tests.
- **SC-002**: Credentials round-trip through the database with zero loss.
- **SC-003**: The localhost server serves files and releases its port on stop.
- **SC-004**: Tracing events flow while started and stop when stopped.
- **SC-005**: Every service failure is typed; zero unhandled exceptions.
- **SC-006**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The proxy applies process-wide, matching the platform's proxy API.
- The localhost server is for development fixtures, not production traffic.
- Web-auth sessions require a platform-provided presentation context.
- Print-job management shares state with spec 008's printing.
- Android, iOS and Web service parity is out of scope; spec 013 covers cross-platform catch-up.
