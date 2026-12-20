# Feature Specification: Darwin Per-Profile Proxy Routing

**Feature Branch**: `feat/issue-187`

**Created**: 2026-12-20

**Status**: Draft

**Input**: User description: "Darwin per-profile proxy routing for zuraffa_webview (GitHub issue #187): provide explicit per-profile/per-store proxy routing including profile identity through the intent and native boundary; unsupported distinct routes must fail typed and visibly instead of being reported as applied; the consumer must not send one profile's route to a process-wide setter while other profiles are live."

**Tracking Issue**: [#187](https://github.com/arrrrny/zuraffa_webview/issues/187)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Isolated routes per profile (Priority: P1)

An application runs several browser profiles at once (for example a work
profile and a personal profile). Each profile reaches the network through its
own proxy, and editing one profile's route leaves every other profile's route
untouched.

**Why this priority**: Today one route is process-wide, so setting a route for
one profile silently reroutes every other profile. That is the reported
failure.

**Independent Test**: Set a distinct route for two profiles, then read each
profile back; each read returns that profile's own route. Create a tab for the
non-active profile and observe that it is configured with its own profile's
route.

**Acceptance Scenarios**:

1. **Given** two profiles with live views, **When** one profile's route is set,
   **Then** the other profile's route is unchanged.
2. **Given** a background profile with a stored route, **When** a tab is
   created for it, **Then** the tab is configured with that profile's route,
   not the active profile's route.
3. **Given** a profile with no stored route, **When** its route is read,
   **Then** the answer is the empty configuration.

---

### User Story 2 - Typed refusal instead of a false success (Priority: P1)

When the engine cannot honor a requested route, the caller receives a typed
failure before any native state changes, and never a success answer for a
route that was not applied.

**Why this priority**: A route reported as applied but silently dropped is a
worse failure than an error: the caller cannot detect it.

**Independent Test**: Request a route shape the Darwin engine cannot carry
(credentials, bypass list, TLS endpoint) and assert a typed
`webview.unsupported` failure with no native mutation. Request a route on an
OS version without per-store proxy support and assert the same typed answer.

**Acceptance Scenarios**:

1. **Given** the Darwin hosts, **When** a route carries credentials, a bypass
   list or a TLS endpoint, **Then** the call fails typed and the native host is
   not called.
2. **Given** an OS without per-store proxy support, **When** a route is set,
   **Then** the host answers a typed unsupported failure before storing or
   applying it.

---

### User Story 3 - Profile-scoped read and clear (Priority: P2)

Reading and clearing a route address exactly one profile, so an application
can inspect or revoke one profile's route without disturbing the others.

**Why this priority**: It makes the isolation observable and lets a consumer
migrate its assertions from process-wide intents to profile-scoped calls.

**Independent Test**: Read and clear a named profile and observe that the
profile identity reaches the native boundary; another profile's stored route
survives.

**Acceptance Scenarios**:

1. **Given** a stored route for profile A and profile B, **When** A is
   cleared, **Then** B's route still reads back.
2. **Given** a named profile, **When** its route is read, **Then** the native
   request carries that profile's identity.

---

### Edge Cases

- No profile is named: the call addresses the process default profile, and it
  must not overwrite any named profile's route.
- A profile key starts with `incognito:`: it has its own ephemeral store, and
  its route lives and dies with that profile.
- A view was created with the `incognito` setting, which forces a separate
  non-persistent store: the route of its profile must still reach that view's
  actual store.
- An OS older than the per-store proxy API: setting a route fails typed; a
  missing host still clears the profile's stored route.
- A profile has no live views: its route is still stored for the next tab.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Proxy set, read and clear requests MUST carry the identity of the
  profile they address; a missing identity means the process default profile.
- **FR-002**: The proxy route MUST be stored per profile. Setting, clearing or
  reading one profile MUST NOT modify another profile's stored route.
- **FR-003**: Creating a view for a profile MUST configure that view with that
  profile's stored route, regardless of which profile was addressed last.
- **FR-004**: The native boundary MUST receive the profile identity for set,
  read and clear so a host can keep routes apart.
- **FR-005**: A route the engine cannot honor MUST fail with a typed
  `webview.unsupported` answer BEFORE any native mutation, and MUST NOT be
  reported as applied.
- **FR-006**: On Darwin, routes carrying credentials, a bypass list or a TLS
  endpoint MUST be refused typed, as MUST any route on an OS version without
  per-store proxy support.
- **FR-007**: A consumer MUST be able to observe profile-scoped calls instead
  of only process-wide intents when it migrates.

### Key Entities

- **Proxy route**: The network proxy configuration of one profile (endpoint,
  optional credentials, bypass list). It belongs to exactly one profile.
- **Profile**: A named or incognito identity that owns one persistent or
  ephemeral data store. Routes are keyed by it; the process default profile is
  the key used when no identity is supplied.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Two profiles hold different routes at the same time, and reading
  each back returns its own route (0 cross-overwrites in the isolation test).
- **SC-002**: A tab created for a background profile is configured with that
  profile's route in 100% of creation cases, not the active profile's.
- **SC-003**: 100% of unhonorable route requests return a typed
  `webview.unsupported` failure with 0 native mutations.
- **SC-004**: A published release contains the capability, and the consumer's
  migration test observes profile-scoped calls rather than only process-wide
  intents.

## Assumptions

- A profile's store key is stable for the process lifetime (named profiles keep
  their name; incognito profiles share one per-process key).
- Per-store proxy configuration is available on macOS 14+ and iOS 17+; older
  systems get the typed refusal instead of a silent no-op.
- Publishing a release and migrating the consumer repository
  (`arrrrny/zuraffa_browser`) are owned by the release and consumer lanes, so
  SC-004 may complete after this feature's code merges.
