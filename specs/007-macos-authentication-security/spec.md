# Feature Specification: macOS Authentication and Security

**Feature Branch**: `007-macos-authentication-security`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring authentication and security to parity with zikzak_inappwebview on macOS: HTTP authentication with a credentials database, client certificates, server trust evaluation, SSL error handling and safe-browsing hits."

**Tracking Issue**: [#18](https://github.com/arrrrny/zuraffa_webview/issues/18)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Answer HTTP authentication challenges (Priority: P1)

When a server requests HTTP authentication, the app receives a typed challenge (host, realm, scheme, previous failure) and responds with credentials or cancels. Credentials can be stored, updated and deleted in a credentials database.

**Why this priority**: Authenticated resources are the norm; without this the app cannot show protected pages.

**Independent Test**: Serve a 401 challenge, assert the event, respond with credentials, assert the protected page loads; cancel and assert the documented failure.

**Acceptance Scenarios**:

1. **Given** a 401 Basic challenge, **When** the app responds with valid credentials, **Then** the page loads.
2. **Given** wrong credentials, **Then** a second challenge arrives carrying the previous failure flag.
3. **Given** a cancel response, **Then** the page shows the platform's cancellation state and a typed failure is reported.
4. **Given** stored credentials for a host, **When** challenged again, **Then** the app can reuse them from the database.

---

### User Story 2 - Client certificates and server trust (Priority: P2)

The app receives a client-certificate challenge and can provide a certificate and key or cancel; it receives server-trust challenges and can accept or reject the trust, including on first use.

**Independent Test**: Trigger a mutual-TLS challenge, provide a certificate, assert the connection succeeds; reject server trust and assert the connection fails.

**Acceptance Scenarios**:

1. **Given** a server requesting a client certificate, **When** the app provides one, **Then** the connection proceeds.
2. **Given** a server trust challenge, **When** the app accepts, **Then** the connection proceeds; when it rejects, the load fails with a typed error.
3. **Given** an invalid certificate, **Then** the challenge reports the certificate details and rejection is the default.

---

### User Story 3 - SSL errors and safe browsing (Priority: P2)

On an SSL error the app can proceed or cancel; safe-browsing hits are delivered with the threatened URL and can be allowed or blocked.

**Independent Test**: Connect to a host with a self-signed certificate, assert the SSL-error event, proceed and assert load; trigger a safe-browsing hit and assert the event and outcome.

**Acceptance Scenarios**:

1. **Given** an invalid certificate, **When** the app chooses to proceed, **Then** the page loads; when it cancels, a typed error is returned.
2. **Given** a safe-browsing hit, **When** the app blocks, **Then** navigation stops; when it allows, navigation proceeds.
3. **Given** no handler, **Then** the secure default (cancel/block) applies.

---

### Edge Cases

- A challenge for a URL that has since navigated away: response ignored with a report.
- The same challenge answered twice: second response ignored.
- Credentials containing non-ASCII characters: encoded per the scheme.
- A certificate that expires mid-session: the next handshake challenges again.
- HTTPS with a proxy that rewrites certificates: documented trust behavior.
- Operations after dispose: `webview.disposed`.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST deliver HTTP-auth challenges with host, realm, scheme and previous-failure flag.
- **FR-002**: The system MUST accept a credentials response or a cancel response.
- **FR-003**: The system MUST provide a credentials database with store, read, update and delete by host/realm.
- **FR-004**: The system MUST deliver client-certificate challenges and accept a certificate response or cancel.
- **FR-005**: The system MUST deliver server-trust challenges and accept an accept/reject response.
- **FR-006**: The system MUST deliver SSL-error events and accept proceed/cancel.
- **FR-007**: The system MUST deliver safe-browsing hits and accept allow/block.
- **FR-008**: The system MUST default to the secure choice (cancel/block) when no handler answers.
- **FR-009**: The system MUST report certificate details in trust and client-cert challenges.
- **FR-010**: The system MUST ignore responses to stale or already-answered challenges and report them.
- **FR-011**: The system MUST keep credentials out of logs and event payloads (redaction).
- **FR-012**: The system MUST refuse auth operations on a disposed view with `webview.disposed`.

### Key Entities

- **HttpAuthChallenge**: Host, realm, scheme, previous failure, response.
- **HttpAuthCredentials**: Username, password, host, realm.
- **ClientCertChallenge**: Certificate request details, response certificate and key.
- **ServerTrustChallenge**: Protected space, certificate chain, response.
- **SslError**: URL, certificate, response.
- **SafeBrowsingHit**: Threatened URL, threat type, response.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Protected pages load after a valid credentials response in 100% of tested cases.
- **SC-002**: Wrong credentials produce a second challenge with the previous-failure flag.
- **SC-003**: Credentials never appear in logs or event payloads (verified by tests).
- **SC-004**: Default responses are always secure (cancel/block).
- **SC-005**: Every challenge type has a test for accept and for cancel.
- **SC-006**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The credentials database persists per profile and is managed by the app through the plugin.
- Certificate and key material is supplied by the app; the plugin does not generate keys.
- HTTP/2 and HTTP/3 behave the same as HTTP/1.1 for challenges.
- Android, iOS and Web auth parity is out of scope; spec 013 covers cross-platform catch-up.
