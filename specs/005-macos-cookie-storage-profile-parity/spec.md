# Feature Specification: macOS Cookie, Storage and Profile Parity

**Feature Branch**: `005-macos-cookie-storage-profile-parity`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring cookies, web storage and profiles to parity with zikzak_inappwebview on macOS: the cookie manager with expiry and HTTP-only semantics, per-profile persistent stores, incognito isolation, and the web storage manager with origin enumeration."

**Tracking Issue**: [#16](https://github.com/arrrrny/zuraffa_webview/issues/16)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Manage cookies with full semantics (Priority: P1)

A developer sets, reads, deletes and clears cookies for a URL, including expiry dates, HTTP-only, secure, same-site and domain/path scoping, and sees the same values the page sees.

**Why this priority**: Cookie handling is required for login flows, and the current surface only covers the basics.

**Independent Test**: Set a cookie with an expiry, read it back with all attributes, delete it by name/domain/path, and assert the page no longer receives it.

**Acceptance Scenarios**:

1. **Given** a URL and a cookie with a future expiry, **When** set, **Then** reading cookies for that URL returns it with its attributes.
2. **Given** an expired cookie, **When** read, **Then** it is absent.
3. **Given** an HTTP-only cookie, **When** page JavaScript reads it, **Then** it is invisible to the page but visible to the app.
4. **Given** two cookies with the same name on different paths, **When** one is deleted, **Then** the other survives.
5. **Given** a request to clear all cookies, **Then** subsequent reads return none.

---

### User Story 2 - Isolate profiles and incognito sessions (Priority: P1)

A developer opens views under named profiles; each profile has its own persistent cookies and storage; an incognito profile persists nothing across restarts.

**Why this priority**: Profile isolation is the difference between a browser and a single shared session.

**Independent Test**: Write a cookie in profile A, open profile B and assert absence; restart the simulation and assert A persists while incognito does not.

**Acceptance Scenarios**:

1. **Given** two named profiles, **When** a cookie is set in one, **Then** the other does not see it.
2. **Given** a named profile, **When** the process restarts, **Then** its cookies and storage persist.
3. **Given** an incognito profile, **When** the process restarts, **Then** nothing persists.
4. **Given** concurrent views in the same profile, **Then** they share cookies and storage consistently.

---

### User Story 3 - Inspect and manage web storage (Priority: P2)

A developer lists origins that hold local or session storage, reads the data for an origin, deletes one origin's data, or deletes all of it.

**Independent Test**: Populate local and session storage on two origins, enumerate origins, fetch one origin's data, delete it, and assert it is gone while the other survives.

**Acceptance Scenarios**:

1. **Given** two origins with local storage, **When** origins are listed, **Then** both appear once.
2. **Given** an origin, **When** its data is fetched, **Then** every key/value pair is returned.
3. **Given** an origin, **When** its data is deleted, **Then** it no longer appears and the page sees empty storage.
4. **Given** a request to delete all data, **Then** the origin list is empty.

---

### Edge Cases

- Cookie operations for a malformed URL: typed validation failure.
- A cookie exceeding the platform's size limit: typed error, no partial write.
- Session storage is per-view; enumeration after the view closes reflects that.
- Concurrent writes to the same cookie from page and app: last write wins with a documented order.
- Profile name reuse with incompatible data: documented migration or clean start.
- Operations on a disposed view: `webview.disposed`.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST set cookies with name, value, domain, path, expiry, secure, HTTP-only and same-site attributes.
- **FR-002**: The system MUST read cookies for a URL, including all attributes.
- **FR-003**: The system MUST delete a cookie by name, domain and path, and clear all cookies.
- **FR-004**: The system MUST exclude expired cookies from reads and from page requests.
- **FR-005**: The system MUST honor HTTP-only and secure semantics.
- **FR-006**: The system MUST isolate cookies and storage per named profile.
- **FR-007**: The system MUST persist a named profile across process restarts.
- **FR-008**: The system MUST persist nothing for an incognito profile.
- **FR-009**: The system MUST list storage origins holding local or session data.
- **FR-010**: The system MUST fetch the key/value data of an origin.
- **FR-011**: The system MUST delete one origin's data and all origins' data.
- **FR-012**: The system MUST surface platform failures as typed failures with the original cause.
- **FR-013**: The system MUST refuse cookie and storage operations on a disposed view with `webview.disposed`.
- **FR-014**: The system MUST validate URLs and cookie attributes before calling the platform.
- **FR-015**: The system MUST keep the existing cookie and storage operations working with their current semantics.

### Key Entities

- **Cookie**: Name, value, domain, path, expiry, secure, HTTP-only, same-site.
- **Profile**: Name, persistence mode (named or incognito), associated cookie and storage stores.
- **StorageOrigin**: Origin string with its local and session data.
- **StorageData**: Key/value pairs for one origin.
- **CookieQuery**: URL plus optional filters.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Every cookie attribute survives a set/read round-trip in tests.
- **SC-002**: Profile isolation is proven for cookies and storage with zero cross-profile leakage.
- **SC-003**: Named profiles persist and incognito profiles do not, proven across a simulated restart.
- **SC-004**: Origin enumeration returns each origin exactly once.
- **SC-005**: Every platform failure is typed; zero unhandled exceptions escape the port.
- **SC-006**: Hand-written Dart line coverage remains 100%.

## Assumptions

- A profile is identified by name and configured when a view is created.
- The platform's persistent store is the source of truth; the app does not keep a parallel cookie jar.
- Session storage belongs to a view, local storage to a profile.
- Cookie-change notifications to the page are out of scope unless the platform requires them for correctness.
- Android, iOS and Web profile implementations are out of scope; spec 013 covers cross-platform catch-up.
