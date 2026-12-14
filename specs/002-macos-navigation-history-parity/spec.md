# Feature Specification: macOS Navigation and History Parity

**Feature Branch**: `002-macos-navigation-history-parity`

**Created**: 2026-12-14

**Status**: Draft

**Input**: User description: "Complete macOS navigation and history parity: load data, file and POST requests, go to a history entry, reload from origin, read the back-forward list, and expose title, URL, progress, canGoBack and canGoForward as typed page-state events."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - History Navigation and Introspection (Priority: P1)

An app developer drives a WebView the way the reference plugin allows: jump to
an arbitrary entry in the session history, read the full back-forward list with
the current index, and reload the page bypassing the cache.

**Why this priority**: Without `goTo`, history listing and `reloadFromOrigin`,
the plugin cannot reproduce reference navigation behavior, and every later
browser-chrome feature depends on it.

**Independent Test**: Against a recording fake port, call each operation and
assert exactly one typed command with the right index or view id; return a
history snapshot and assert it round-trips entry-for-entry; call `goTo` with an
out-of-range index and assert a typed refusal with no command sent.

**Acceptance Scenarios**:

1. **Given** a view with a history of five entries, **When** the developer goes to entry 2, **Then** exactly one `goTo` command carrying index 2 reaches the port and the reported navigation state reflects the new entry.
2. **Given** a view with history, **When** the developer reads the back-forward list, **Then** the result carries every entry in order with its index, URL and title, plus the current index.
3. **Given** a loaded page, **When** the developer reloads from origin, **Then** exactly one `reloadFromOrigin` command reaches the port, distinct from a plain reload.
4. **Given** a history with three entries, **When** the developer goes to index 7 or -3, **Then** the call fails with a typed `webview.invalidRequest` error and the port receives nothing.
5. **Given** a disposed view, **When** the developer goes to an entry, reads history, or reloads from origin, **Then** each call fails with a typed `webview.disposed` error.

---

### User Story 2 - Page Metadata (Priority: P1)

The developer reads the page's current metadata: the URL, the original URL that
started the redirect chain, the title, the load progress, and whether every
resource on the page was delivered over a secure connection.

**Why this priority**: These values drive browser chrome, security indicators,
and scraping decisions; the reference exposes each of them.

**Independent Test**: Against a fake port returning a populated metadata value,
assert every field round-trips; return an empty page and assert documented
defaults; make the port fail and assert the failure is typed and preserved.

**Acceptance Scenarios**:

1. **Given** a redirected page, **When** the developer reads page metadata, **Then** the current URL and the original URL are both reported and differ.
2. **Given** a page with mixed content, **When** the developer reads page metadata, **Then** the secure-content flag is false; on an all-HTTPS page it is true.
3. **Given** a page still loading, **When** the developer reads page metadata, **Then** progress is between 0 and 1 and the loading flag is true.
4. **Given** a view that has never loaded a page, **When** the developer reads page metadata, **Then** URL and title are empty, progress is 0, and the secure flag is false.
5. **Given** a disposed view, **When** the developer reads page metadata, **Then** the call fails with a typed `webview.disposed` error.

---

### User Story 3 - Live Page-State Events (Priority: P2)

While the page lives, the developer observes typed events whenever the title,
URL, history position, or secure-content state changes, in engine order and
without polling.

**Why this priority**: A browser UI that only updates on load completion feels
broken; the reference emits these updates continuously.

**Independent Test**: Push a scripted sequence of engine events into the fake
port and assert the developer observes the same values in the same order, with
no duplicates and nothing after disposal.

**Acceptance Scenarios**:

1. **Given** a loading page, **When** the engine reports a title change, **Then** the developer receives a typed title event carrying that title.
2. **Given** a page navigating, **When** the engine reports a URL change, **Then** the developer receives a typed URL event carrying the new URL.
3. **Given** a page with history changes, **When** the engine reports a visited-history update, **Then** the developer receives an event with the updated `canGoBack` / `canGoForward` values.
4. **Given** a view, **When** it is disposed, **Then** no page-state event is delivered afterwards.

---

### User Story 4 - macOS Host Parity and Capability Honesty (Priority: P2)

The macOS adapter implements every operation in this specification against
`WKWebView`, declares them in its capability descriptor, and every other
adapter either implements them or fails with a typed `unsupported` error.

**Why this priority**: Parity is only real when the macOS host does the work;
the architecture promise is that a missing capability fails loudly, never
silently no-ops.

**Independent Test**: Run the shared contract suite against the macOS adapter
double and against each other adapter; assert the declared capability list
matches the operations that succeed, and that undeclared operations fail typed.

**Acceptance Scenarios**:

1. **Given** the macOS adapter, **When** the shared contract suite runs, **Then** every operation in this specification passes.
2. **Given** an adapter that does not support `goTo`, **When** it is called, **Then** the call fails with a typed `unsupported` error naming the operation.
3. **Given** the macOS host, **When** it receives a history or metadata command, **Then** it answers from `WKWebView` / `WKBackForwardList` and never fabricates a value.
4. **Given** a native failure, **When** it crosses the channel, **Then** it surfaces as a typed domain error with the original cause preserved for diagnostics.

---

### Edge Cases

- A history index equal to the current index: the command is still sent once and the state is unchanged.
- A back-forward list with one entry: `canGoBack` and `canGoForward` are both false.
- A page whose title is empty or whitespace: the event carries the empty title; no fallback to the URL is invented.
- A URL change during a redirect chain: the original URL stays the first URL of the chain.
- A metadata read racing a navigation: the returned snapshot is internally consistent (all fields from one engine read).
- A native view that has crashed or been terminated: history and metadata reads fail typed instead of returning stale values.
- Non-macOS adapters: every operation is either implemented or refused with `unsupported`; none returns a silent success.

## Requirements *(mandatory)*

### Functional Requirements

**History navigation**

- **FR-001**: System MUST navigate to an arbitrary history entry by index.
- **FR-002**: System MUST refuse an out-of-range history index with a typed `webview.invalidRequest` error before reaching the platform.
- **FR-003**: System MUST read the full back-forward list with each entry's index, URL, title, and the current index.
- **FR-004**: System MUST reload the current page bypassing the cache as a distinct operation from a plain reload.
- **FR-005**: Back, forward, go-to and reload-from-origin MUST update the reported navigation state only from engine events, never from optimistic local guesses.

**Page metadata**

- **FR-006**: System MUST report the current URL, the original URL, the title, the progress, the loading flag, and whether the page is entirely secure.
- **FR-007**: A page with no loaded content MUST report empty URL and title, zero progress, and a false secure flag.
- **FR-008**: Page metadata MUST be read atomically from one engine snapshot.

**Events**

- **FR-009**: System MUST emit a typed event when the page title changes.
- **FR-010**: System MUST emit a typed event when the page URL changes.
- **FR-011**: System MUST emit a typed event when the visited history changes, carrying the updated back/forward availability.
- **FR-012**: Events MUST be delivered in engine order and MUST stop at disposal.

**Platform**

- **FR-013**: The macOS adapter MUST implement every operation in this specification against `WKWebView` and `WKBackForwardList`.
- **FR-014**: Every adapter MUST declare the operations it supports in its capability descriptor.
- **FR-015**: An operation a platform does not support MUST fail with a typed `unsupported` error naming the operation.
- **FR-016**: Native failures MUST map to typed domain errors preserving the original cause for diagnostics.
- **FR-017**: Every operation on a disposed view MUST fail with a typed `webview.disposed` error.

**Delivery and quality**

- **FR-018**: Every entity and value object in this feature MUST be generated with Zorphy 3.x.
- **FR-019**: Every behavior in this feature MUST be a use case generated with Zuraffa 8.
- **FR-020**: Line coverage of the hand-written Dart code in this feature MUST be 100%, driven by TDD.
- **FR-021**: The macOS example MUST build and the full unit suite MUST pass with no device.

### Key Entities *(include if feature involves data)*

- **WebHistoryEntry**: One entry of the session history: index, URL, title, and whether it is the current entry.
- **WebHistory**: The ordered entries plus the current index.
- **PageInfo**: One atomic page snapshot: current URL, original URL, title, progress, loading flag, secure-content flag.
- **PageTitleChanged / PageUrlChanged / HistoryChanged**: Typed events added to the existing event union.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Every navigation and history operation the reference macOS implementation exposes in this scope has a working counterpart, verified by the shared contract suite.
- **SC-002**: The macOS adapter declares and passes 100% of the operations in this specification; every other adapter either passes or fails typed with `unsupported`.
- **SC-003**: 100% line coverage of the hand-written Dart added by this feature, with the red-green evidence recorded.
- **SC-004**: The macOS example builds successfully and the full test suite stays green.
- **SC-005**: No page-state event is delivered after disposal, verified by an explicit test.
- **SC-006**: An out-of-range history index is refused before any platform call, verified by a recording port.

## Assumptions

- macOS is the only host that must implement this feature now; other adapters declare it unsupported until their own specs.
- The reference behavior is the in-repo `zikzak_inappwebview` 6.7.1 macOS source.
- `WKWebView` and `WKBackForwardList` provide every value; the host never invents one.
- The existing `NavigationState` value object stays unchanged; new values live in `PageInfo` and `WebHistory` to avoid a breaking ripple.
- The existing platform port and use-case architecture is extended, not replaced.
- Native Swift is validated by building the example app on macOS; the coverage gate applies to hand-written Dart.
