# Feature Specification: macOS Media, Print and Capture

**Feature Branch**: `008-macos-media-print-capture`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Bring media, print and capture to parity with zikzak_inappwebview on macOS: media capture state, printing with a print-job manager, PDF creation, screenshots, web archive and find-in-page."

**Tracking Issue**: [#19](https://github.com/arrrrny/zuraffa_webview/issues/19)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Print a page (Priority: P1)

A developer prints the current page or a specific frame, choosing a job name and settings, and observes the job through a print-job manager (queued, printing, completed, failed).

**Why this priority**: Printing is a core browser capability and the only output path for many documents.

**Independent Test**: Print a page with a fixed content fixture, assert a job is created with the expected name, and assert the manager reports completion.

**Acceptance Scenarios**:

1. **Given** a loaded page, **When** printed, **Then** a job is created and reaches a terminal state.
2. **Given** a job name, **Then** the job carries that name.
3. **Given** a printer failure, **Then** the job reports failed with a typed cause.
4. **Given** a disposed view, **When** printing, **Then** `webview.disposed`.

---

### User Story 2 - Produce PDF and images (Priority: P1)

A developer creates a PDF of a page or frame with page size, margins and background options, and captures a screenshot of the visible viewport or a region.

**Independent Test**: Create a PDF from a fixture page and assert it is a valid multi-page PDF with the expected size; capture a screenshot and assert dimensions and non-empty pixels.

**Acceptance Scenarios**:

1. **Given** a long page, **When** a PDF is created, **Then** every page is included in order.
2. **Given** custom page size and margins, **Then** the PDF reflects them.
3. **Given** a viewport, **When** a screenshot is captured, **Then** the image matches the viewport dimensions.
4. **Given** a capture during a load, **Then** the documented behavior (wait or capture current) applies consistently.

---

### User Story 3 - Web archive and find-in-page (Priority: P2)

A developer saves the page as a web archive for offline storage, and searches the page text, navigating matches and reading match counts.

**Independent Test**: Archive a page with resources, reopen the archive and assert it renders offline; search a known string, assert the match count and move to the next match.

**Acceptance Scenarios**:

1. **Given** a loaded page, **When** archived, **Then** the archive contains the document and its resources.
2. **Given** an archive, **When** opened, **Then** the page renders without network.
3. **Given** a search string, **When** searched, **Then** the match count is correct.
4. **Given** multiple matches, **When** moving next/previous, **Then** the active match index follows.

---

### User Story 4 - Media capture state (Priority: P2)

The app observes camera and microphone capture state changes and can stop an active capture.

**Independent Test**: Start a media stream from page JS with permission granted, assert the capture-state events, stop it, and assert the final event.

**Acceptance Scenarios**:

1. **Given** a page starting camera capture, **Then** a camera-capturing event arrives.
2. **Given** an active capture, **When** the app stops it, **Then** the page stream ends and a stopped event arrives.
3. **Given** permission denied, **Then** the capture never starts and the page sees an error.

---

### Edge Cases

- Printing a page with no content: a valid empty job, not a crash.
- PDF creation on a very long page: documented page limit.
- Screenshot of a zero-size view: typed validation error.
- Archive of a page with cross-origin resources: what is saved is documented.
- Find-in-page with an empty query: clears matches.
- Capture while the view is disposing: typed disposed failure.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST print the current page or a named frame with job name and settings.
- **FR-002**: The system MUST expose print-job state (queued, printing, completed, failed) with a typed cause on failure.
- **FR-003**: The system MUST create PDFs with configurable page size, margins and background.
- **FR-004**: The system MUST capture screenshots of the visible viewport.
- **FR-005**: The system MUST save a web archive and open one offline.
- **FR-006**: The system MUST find text in the page, report match counts and move between matches.
- **FR-007**: The system MUST deliver camera and microphone capture-state events.
- **FR-008**: The system MUST allow stopping an active media capture.
- **FR-009**: The system MUST validate dimensions and page settings before calling the platform.
- **FR-010**: The system MUST refuse all operations on a disposed view with `webview.disposed`.
- **FR-011**: The system MUST surface platform failures as typed failures with the original cause.

### Key Entities

- **PrintJob**: Name, settings, state, cause.
- **PdfOptions**: Page size, margins, background.
- **Screenshot**: Image bytes, dimensions.
- **WebArchive**: Document and resources.
- **FindSession**: Query, match count, active index.
- **MediaCaptureState**: Camera/microphone capturing or stopped.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A PDF of a multi-page fixture contains every page in order.
- **SC-002**: Print jobs always reach a terminal state in tests.
- **SC-003**: Screenshot dimensions match the viewport in 100% of tests.
- **SC-004**: An archived page renders with the network disabled.
- **SC-005**: Find-in-page match counts match the fixture's occurrences.
- **SC-006**: Hand-written Dart line coverage remains 100%.

## Assumptions

- Printing uses the platform's print services; the plugin does not implement a renderer.
- PDF and screenshot output is returned to the app as bytes.
- Web archive format is the platform's native format.
- Media capture permissions are handled by spec 006's permission events.
- Android, iOS and Web media parity is out of scope; spec 013 covers cross-platform catch-up.
