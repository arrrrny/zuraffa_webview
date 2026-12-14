# Research: macOS Navigation and History Parity

## R1 - Where new page values live

**Decision**: Add `PageInfo` and `WebHistory` as new Zorphy value objects; leave
`NavigationState` unchanged.

**Rationale**: `NavigationState` is constructed in many existing tests and is
part of the already-verified 100%-covered core. Adding fields would force a
mechanical rewrite of the whole suite for no behavioral gain. New values get
their own reads and events, which keeps the change additive.

**Alternatives considered**: Extend `NavigationState` (rejected: wide ripple,
weakens the existing matrix evidence); return raw maps (rejected: violates the
typed-domain principle).

## R2 - History index validation

**Decision**: Validate `index` against the current `WebHistory` in the
controller/use case before dispatching to the port; an out-of-range index fails
with `webview.invalidRequest`.

**Rationale**: The spec requires a refusal before the platform call (SC-006).
Validating on the Dart side keeps every adapter honest and testable without a
device.

**Alternatives considered**: Let the host decide (rejected: inconsistent
across adapters and untestable on the VM).

## R3 - Event union extension

**Decision**: Add `PageTitleChanged`, `PageUrlChanged` and `HistoryChanged` as
`@ZorphyUnion` variants of `WebViewEvent`.

**Rationale**: The existing event stream is the single ordered channel; a
separate stream would split ordering guarantees. Zorphy unions already model
the event set.

**Alternatives considered**: Reuse `NavigationStateChanged` for everything
(rejected: it cannot carry the original URL or an explicit title-only change
without inventing sentinel values).

## R4 - macOS sources for the new values

**Decision**: Read URL/title/progress/secure content from `WKWebView` in one
host call; read the back-forward list from `webView.backForwardList`; reload
from origin with `WKWebView.reloadFromOrigin()`; go to an entry with
`go(to:)`. Observe title/URL with KVO on `title` and `url`, and history with
the `webView(_:didCommit:)` navigation-delegate callback.

**Rationale**: These are the exact WebKit APIs the reference uses. KVO plus the
navigation delegate gives event-driven updates with no polling.

**Alternatives considered**: Poll on a timer (rejected: wasteful and racy);
`evaluateJavaScript` for `location.href` (rejected: misses redirects and is
unavailable before load).

## R5 - Unsupported adapters

**Decision**: Adapters that do not implement an operation declare it absent in
`PlatformCapabilities`; the host adapter returns
`AppFailure.unsupported(code: 'webview.unsupported')` naming the operation.

**Rationale**: The constitution forbids silent no-ops. A typed refusal is
observable and testable.

**Alternatives considered**: Implement in Dart over existing primitives
(rejected: history and secure-content state cannot be faithfully derived in
the page for every case).

## R6 - Native validation

**Decision**: Validate Swift by building the example app for macOS and by the
existing channel-envelope contract tests on the Dart side.

**Rationale**: The coverage gate applies to hand-written Dart; native code is
validated by compilation plus the shared contract suite against the macOS
adapter double.

**Alternatives considered**: XCTest for the Swift host (deferred: the project
has no Swift test target yet; a later spec can add one).
