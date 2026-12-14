# Feature Specification: Cross-Platform Parity Contract

**Feature Branch**: `013-cross-platform-parity-contract`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Unify Android, iOS and Web behind the same contract as macOS, so every operation has one documented behavior per platform: implemented, or refused typed as unsupported."

**Tracking Issue**: [#24](https://github.com/arrrrny/zuraffa_webview/issues/24)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - One contract, honest capabilities (Priority: P1)

A developer writes code once against the typed surface. On each platform, an operation either works or is refused with `webview.unsupported`; it never silently no-ops.

**Why this priority**: The value of a cross-platform package is predictable behavior on every platform.

**Independent Test**: Run the shared port contract against every platform harness and assert each operation is either green or typed-unsupported.

**Acceptance Scenarios**:

1. **Given** an operation a platform declares, **When** invoked, **Then** it succeeds or fails with a typed domain error.
2. **Given** an operation a platform does not declare, **When** invoked, **Then** `webview.unsupported` is returned and no platform call is made.
3. **Given** the capability descriptor, **Then** it lists exactly the operations the adapter implements.
4. **Given** a new operation added to the port, **Then** every adapter either implements it or refuses it typed.

---

### User Story 2 - Shared behavior suite (Priority: P1)

Every platform adapter passes the same behavior suite for the operations it declares: create, navigate, read state, events, cookies, storage, JS, dispose.

**Independent Test**: Run the shared suite per platform and compare the pass/unsupported matrix against the capability descriptor.

**Acceptance Scenarios**:

1. **Given** an adapter, **Then** its descriptor and its suite results agree exactly.
2. **Given** an operation that passes on macOS, **Then** it either passes or is typed-unsupported elsewhere.
3. **Given** a platform failure, **Then** it is a typed `AppFailure`.

---

### User Story 3 - Platform-specific documentation (Priority: P2)

Each platform's supported operations, defaults and known differences are documented in one place, generated from the capability descriptors where possible.

**Independent Test**: Compare the documentation table with the descriptors and assert equality.

**Acceptance Scenarios**:

1. **Given** the docs, **Then** each platform's supported operations match its descriptor.
2. **Given** a behavior difference, **Then** it is documented with its reason.

---

### Edge Cases

- A platform that only supports a subset of events: the event stream emits only supported leaves and documents the rest.
- Web platform lacking native embedding: typed unsupported, not a crash.
- Descriptor drift: a test fails when the descriptor and implementation disagree.
- A platform-specific operation invoked on another platform: typed unsupported.

## Requirements *(mandatory)*

- **FR-001**: The system MUST define one port contract shared by all platforms.
- **FR-002**: Each adapter MUST declare its supported operations in a capability descriptor.
- **FR-003**: An undeclared operation MUST return `webview.unsupported` without a platform call.
- **FR-004**: Every adapter MUST pass the shared behavior suite for declared operations.
- **FR-005**: Descriptor contents MUST be tested against the implementation.
- **FR-006**: Platform-specific behavior differences MUST be documented.
- **FR-007**: A newly added port operation MUST force every adapter to implement or refuse it.
- **FR-008**: All platform failures MUST be typed `AppFailure` values.
- **FR-009**: The Web platform MUST implement or refuse each operation explicitly.
- **FR-010**: iOS and Android adapters MUST be validated on their own runners, not only on macOS.

### Key Entities

- **PlatformCapabilities**: Declared operations and platform traits.
- **PortContract**: The shared operation list and semantics.
- **PlatformMatrix**: Descriptor per platform, compared to suite results.
- **PlatformDifference**: Documented deviation with reason.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Descriptor and suite results agree for 100% of operations on every platform.
- **SC-002**: Zero silent no-ops: every unsupported call is typed.
- **SC-003**: The shared suite runs on macOS, iOS, Android and Web.
- **SC-004**: Documentation matches descriptors with zero differences.
- **SC-005**: Hand-written Dart line coverage remains 100% on the host platform.

## Assumptions

- macOS remains the reference implementation of behavior.
- Android, iOS and Web adapters may legitimately lack operations; refusing typed is acceptable parity.
- OHOS is out of scope.
- Physical-device validation is a release concern; simulator/emulator evidence is sufficient for this spec.
