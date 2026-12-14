# Feature Specification: Windows and Linux Hosts

**Feature Branch**: `014-windows-linux-hosts`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Complete the Windows (WebView2) and Linux (WebKitGTK/WPE) native hosts to parity with their zikzak_inappwebview counterparts, deferred behind macOS."

**Tracking Issue**: [#25](https://github.com/arrrrny/zuraffa_webview/issues/25)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Windows host on WebView2 (Priority: P1 for this spec, P4 overall)

A developer runs the same typed surface on Windows with a native WebView2 host: create, navigate, read state, events, JS, cookies and storage.

**Independent Test**: On a Windows runner, run the shared port contract and assert declared operations pass.

**Acceptance Scenarios**:

1. **Given** Windows, **When** a view is created, **Then** it embeds and navigates.
2. **Given** the capability descriptor, **Then** it matches the implemented operations.
3. **Given** an undeclared operation, **Then** `webview.unsupported` is returned.

---

### User Story 2 - Linux native host (Priority: P1 for this spec, P4 overall)

A developer runs the same typed surface on Linux with a native WebKitGTK/WPE host instead of the current channel adapter placeholder.

**Independent Test**: On a Linux runner, run the shared port contract and assert declared operations pass.

**Acceptance Scenarios**:

1. **Given** Linux, **When** a view is created, **Then** it embeds and navigates.
2. **Given** an event from the native host, **Then** it arrives as the typed event.
3. **Given** a missing native library, **Then** a typed unsupported failure is returned with a clear message.

---

### User Story 3 - CI coverage on both platforms (Priority: P2)

Both hosts are built and tested in CI on their own runners, with the shared suite and the platform descriptor check.

**Independent Test**: CI runs the Windows and Linux jobs and the contract passes.

**Acceptance Scenarios**:

1. **Given** a pull request, **Then** the Windows and Linux jobs run the shared contract.
2. **Given** a descriptor drift, **Then** the job fails.

---

### Edge Cases

- Headless CI without a display on Linux: runs under a virtual display or documented skip with a reason.
- WebView2 runtime missing on Windows: typed unsupported with installation guidance.
- WebKitGTK version mismatch: typed failure naming the required version.
- Neither platform can be verified on a macOS development machine: evidence must come from their runners.

## Requirements *(mandatory)*

- **FR-001**: The Windows host MUST implement the shared port contract via WebView2.
- **FR-002**: The Linux host MUST implement the shared port contract via a native web engine.
- **FR-003**: Both hosts MUST declare capabilities matching their implementations.
- **FR-004**: Both hosts MUST return typed failures for missing runtimes or libraries.
- **FR-005**: CI MUST run the shared contract on Windows and Linux runners.
- **FR-006**: Neither host may be reported complete from macOS-only evidence.
- **FR-007**: Windows/Linux work MUST NOT regress the macOS suite.

### Key Entities

- **WindowsHostAdapter**: WebView2-backed port adapter.
- **LinuxHostAdapter**: WebKitGTK/WPE-backed port adapter.
- **RuntimeRequirement**: Detected runtime/library version and installation guidance.
- **PlatformMatrix**: Descriptor per platform, compared to suite results.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: The shared contract passes on Windows and Linux runners.
- **SC-002**: Descriptor and implementation agree on both platforms.
- **SC-003**: Missing runtime produces a typed, actionable failure.
- **SC-004**: The macOS suite stays green.

## Assumptions

- This spec is deferred (P4) and may be split into separate Windows and Linux specs when work starts.
- CI runners for Windows and Linux are available.
- Native host code is written per platform and cannot be validated on macOS.
- The Linux channel adapter is a placeholder to be replaced, not extended.
