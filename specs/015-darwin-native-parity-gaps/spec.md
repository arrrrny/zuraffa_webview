# Feature Specification: Darwin native parity gaps

**Feature Branch**: `feat/issue-189`

**Created**: 2026-12-20

**Status**: Draft

**Input**: User description: "Darwin native drop, load-frame, PDF bounds and element
fullscreen gaps block browser parity."

**Tracking Issue**: [#189](https://github.com/arrrrny/zuraffa_webview/issues/189)

## User Scenarios & Testing *(mandatory)*

### User Story 1 - A file drop reaches the page (Priority: P1)

A user drops files onto the web view. The page's own drag handlers receive the
drop at the pointer position with every file, its MIME type and its bytes; a
page whose drop target is a file input receives the files through the input's
`change` event instead. The app can still drain the same drop from
`takeDroppedFiles`.

**Why this priority**: A buffered drop is invisible to the page, so every
Gmail-class upload flow is broken even though the app sees a file.

**Independent Test**: Drop a file on a fixture page that records the `drop`
event's coordinates, file names and types; assert one event with the pointer's
coordinates and the file's name and MIME type.

**Acceptance Scenarios**:

1. **Given** a page with a drop listener, **When** a file is dropped at a
   point, **Then** the listener sees one `drop` with the file and that point.
2. **Given** a page with a file input, **When** a file is dropped, **Then** the
   input carries the file and its `change` event fired.
3. **Given** several files, **When** they are dropped together, **Then** the
   page receives all of them in one `DataTransfer`.

---

### User Story 2 - A load failure says which frame failed (Priority: P1)

A consumer displaying load errors distinguishes a failure of the main document
from a failure of a subresource or iframe, so a subresource failure never
replaces the page with an error screen.

**Why this priority**: The event currently carries no frame identity, so the
old consumer rule cannot be preserved.

**Independent Test**: Decode a `loadFailed` payload carrying `isMainFrame` and
assert the field; decode one without it and assert it is unknown.

**Acceptance Scenarios**:

1. **Given** a main-frame failure, **When** the event arrives, **Then**
   `isMainFrame` is true.
2. **Given** a subresource failure, **When** the event arrives, **Then**
   `isMainFrame` is false.
3. **Given** a host that cannot tell, **Then** the field is absent (unknown),
   never a guessed value.

---

### User Story 3 - PDF export covers the document with native error detail (Priority: P2)

A developer creates a PDF of a long page without supplying a rect and receives
every page of the document. When the export fails, the failure keeps the
native error description and its domain and code.

**Independent Test**: Export a fixture taller than the viewport and assert the
PDF contains the content below the fold.

**Acceptance Scenarios**:

1. **Given** a document taller than the viewport, **When** no rect is
   supplied, **Then** the whole document is exported.
2. **Given** a caller-supplied rect, **Then** exactly that region is exported.
3. **Given** a native failure, **Then** the reported message carries the
   native description, domain and code under `webview.pdfExportFailed`.

---

### User Story 4 - Element fullscreen is honored on Darwin (Priority: P2)

A page calling `requestFullscreen()` on an element enters fullscreen on macOS
and iOS when the app enabled `isElementFullscreenEnabled`, and the existing
`fullscreenChanged` event reports it.

**Independent Test**: The settings catalog maps the key to the Darwin hosts and
no longer refuses it.

**Acceptance Scenarios**:

1. **Given** `isElementFullscreenEnabled: true`, **When** the view is created,
   **Then** `WKPreferences.isElementFullscreenEnabled` is true.
2. **Given** a platform without the WebKit preference, **Then** the setting is
   reported unsupported, never silently accepted.

---

### Edge Cases

- A drop above the delivery ceiling: the page gets the files that fit, the app
  still gets every path from `takeDroppedFiles`.
- A drop of a directory or an unreadable file: skipped for the page, still
  buffered for the app when it is a file URL.
- A page with no body yet: the events target `document.body` when the point
  resolves nothing.
- A PDF of an empty document: a valid empty PDF, not a crash.
- A rect of zero size: treated as no rect (the full document wins).

## Requirements *(mandatory)*

- **FR-001**: macOS and iOS MUST forward a file drop to the page as one
  `DataTransfer` carrying every file that fits the delivery ceiling, with name,
  MIME type and bytes.
- **FR-002**: The forwarded drag events MUST carry the drop point in viewport
  coordinates.
- **FR-003**: When the drop point resolves a file input, or the page has one,
  the files MUST be assigned to it and its `input` and `change` events fired.
- **FR-004**: `takeDroppedFiles` MUST keep returning the dropped paths.
- **FR-005**: `LoadFailed` MUST carry an optional `isMainFrame` and both Darwin
  hosts MUST fill it from the failing URL against the main-frame target.
- **FR-006**: PDF export MUST use the caller's rect when supplied and the full
  document otherwise.
- **FR-007**: A PDF failure MUST keep the native description, domain and code
  and map to the typed `webview.pdfExportFailed`.
- **FR-008**: `isElementFullscreenEnabled` MUST be applied through
  `WKPreferences.isElementFullscreenEnabled` (macOS 12.3+, iOS 15.4+) and MUST
  leave the Darwin-refused set.
- **FR-009**: Every new behavior MUST be bounded: the drop delivery is capped,
  and the PDF rect is bounded by the document size.
- **FR-010**: A behavior that cannot run on a platform MUST fail typed, never
  no-op.

### Key Entities

- **DroppedFile**: Path and MIME type, drained by the app.
- **LoadFailed**: Web view id, code, message, status code, main-frame flag.
- **PdfDocument**: Bytes and page count.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A dropped file reaches a page listener with its name, type and
  the pointer coordinates.
- **SC-002**: A subresource failure is distinguishable from a main-document
  failure in every decoded event.
- **SC-003**: A PDF of a multi-page fixture contains every page in order.
- **SC-004**: `isElementFullscreenEnabled` appears in the applied Darwin
  settings and in no refusal set.
- **SC-005**: Both Darwin hosts compile with the changes, and hand-written Dart
  line coverage remains 100%.

## Assumptions

- The delivery ceiling for a drop is 64 MiB of file bytes, matching the
  bounded-payload principle; larger files remain available through
  `takeDroppedFiles`.
- Device smoke tests and a published release are owned by the release lane and
  cannot be produced by an implementation task on this host.
