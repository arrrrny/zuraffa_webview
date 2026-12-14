# Feature Specification: macOS Settings Parity

**Feature Branch**: `003-macos-settings-parity`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring the settings surface to parity with zikzak_inappwebview on macOS: the full settings model with defaults and diffing, applied to the web view configuration at creation and updatable at runtime."

**Tracking Issue**: [#14](https://github.com/arrrrny/zuraffa_webview/issues/14)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Apply a complete settings profile at creation (Priority: P1)

An app developer configures a web view with a settings profile covering media, scrolling, user agent, file access, iframe permissions, content blockers and security flags. Every setting the platform supports takes effect when the view is created; every setting the platform does not support is reported explicitly instead of being silently ignored.

**Why this priority**: Settings gate most later features (media capture, authentication, downloads). Nothing else can reach parity without this.

**Independent Test**: Create a view with a profile that changes observable behavior (JavaScript off, media autoplay off, custom user agent) and assert each observable effect; assert unsupported settings are reported.

**Acceptance Scenarios**:

1. **Given** a settings profile with a custom user agent, **When** the view is created, **Then** the page observes that user agent.
2. **Given** a profile disabling JavaScript, **When** a page attempts to run a script, **Then** the script does not run.
3. **Given** a profile containing a setting the platform cannot honor, **When** the view is created, **Then** creation succeeds and the unsupported setting is reported with its name.
4. **Given** no profile, **When** the view is created, **Then** documented defaults apply and match the reference's defaults.

---

### User Story 2 - Update settings at runtime (Priority: P1)

A developer changes one or more settings on a live view without recreating it. Only the changed values are applied; values that cannot change after creation are reported as ignored.

**Why this priority**: Runtime updates are how apps toggle reader mode, debugging, media policies and capture without losing page state.

**Independent Test**: Change a runtime-mutable setting on a live view and assert the new behavior; change an immutable setting and assert a typed report.

**Acceptance Scenarios**:

1. **Given** a live view, **When** the user agent is changed, **Then** subsequent requests use the new agent.
2. **Given** a live view, **When** a creation-only setting is changed, **Then** the call succeeds and reports the setting as not applied.
3. **Given** a live view with a pending load, **When** settings change, **Then** the load is not cancelled.

---

### User Story 3 - Read back the effective settings (Priority: P2)

A developer reads the effective settings of a view to diagnose behavior, seeing both the requested values and which ones the platform actually applied.

**Why this priority**: Diagnosability turns silent platform differences into actionable information.

**Independent Test**: Create with a mixed profile, read back, and assert requested vs applied values.

**Acceptance Scenarios**:

1. **Given** a created view, **When** effective settings are read, **Then** every requested setting appears with its applied or unsupported status.
2. **Given** a runtime change, **When** settings are read again, **Then** the change is reflected.

---

### User Story 4 - Validation and platform defaults (Priority: P2)

Invalid values are rejected with a typed error before reaching the platform; omitted values fall back to documented per-platform defaults.

**Independent Test**: Submit out-of-range and malformed values and assert typed rejection with field names; omit a platform-specific value and assert its documented default.

**Acceptance Scenarios**:

1. **Given** a progress-style numeric setting outside its range, **When** submitted, **Then** a typed validation error names the field and range.
2. **Given** an unknown enum value, **When** submitted, **Then** a typed validation error names the field.
3. **Given** an omitted platform-specific setting, **When** the view is created, **Then** the documented default applies.

---

### Edge Cases

- A setting applied after the view is disposed: typed `webview.disposed` failure, no platform call.
- Two settings that conflict (for example mixed content allowed and a security policy that forbids it): the documented precedence applies and the conflict is reported.
- A platform-specific setting submitted on a platform that lacks it: reported as unsupported, never silently dropped.
- Settings changed during a load or during a JS dialog: no crash, documented behavior.
- Serialization of the full profile round-trips without loss.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST represent the full shared settings model of the reference (154 fields at the time of writing), grouped by concern: JavaScript, media, scrolling, user agent, file access, iframe permissions, content blockers, network capture, security/authentication, appearance and per-platform flags.
- **FR-002**: Every represented setting MUST have a documented default matching the reference's default for the same setting.
- **FR-003**: The system MUST apply every setting the macOS platform can honor to the web view configuration at creation.
- **FR-004**: The system MUST report every requested setting the platform cannot honor, by name, in the creation result.
- **FR-005**: The system MUST support runtime updates for every setting the platform can change after creation.
- **FR-006**: The system MUST report creation-only settings that are changed at runtime as not applied, without failing the call.
- **FR-007**: The system MUST expose the effective settings (requested, applied, unsupported) for a live view.
- **FR-008**: The system MUST validate values before calling the platform and return a typed error naming each invalid field.
- **FR-009**: The system MUST reject settings changes on a disposed view with `webview.disposed`.
- **FR-010**: The system MUST serialize and deserialize the full settings profile without loss.
- **FR-011**: The system MUST keep the existing 11 settings fields working with their current names and semantics.
- **FR-012**: The system MUST NOT silently drop any requested setting.
- **FR-013**: The system MUST document, per setting, whether it is creation-only or runtime-mutable on each platform.
- **FR-014**: The system MUST apply the documented precedence when two settings conflict and report the conflict.
- **FR-015**: The system MUST keep the settings model platform-neutral; platform mapping stays behind the platform port.

### Key Entities

- **WebViewSettings**: The full typed settings profile; field groups, defaults, validation rules, and per-platform mutability.
- **SettingsDiff**: The set of changed values between two profiles.
- **EffectiveSettings**: The requested values joined with applied/unsupported status.
- **SettingsReport**: Per-field outcome of an apply operation.
- **PlatformCapabilities**: Which settings and operations a platform declares.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the reference's shared settings fields are represented, each with a documented default.
- **SC-002**: Every represented setting has at least one test proving its applied or explicitly-unsupported outcome on macOS.
- **SC-003**: A profile round-trips through serialization with zero field loss.
- **SC-004**: Zero settings are silently ignored: every unsupported or immutable request appears in a report.
- **SC-005**: Runtime updates apply without cancelling an in-flight load in 100% of tested cases.
- **SC-006**: Hand-written Dart line coverage remains 100%.

## Assumptions

- The reference's settings model is the definition of the field set; platform-private settings that never affect macOS may be represented but marked unsupported.
- Some WKWebView settings are creation-only; the spec treats that as a documented platform fact, not a failure.
- Existing consumers of the current 11-field model keep working unchanged.
- This spec does not implement the features gated by settings (media capture, auth, downloads); it only makes the settings effective and reported.
- Android, iOS and Web settings mapping beyond the shared model is out of scope; spec 013 covers cross-platform catch-up.
