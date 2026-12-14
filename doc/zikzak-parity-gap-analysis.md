# Gap Analysis: `zikzak_inappwebview` vs `zuraffa_webview`

**Created**: 2026-12-14
**Reference**: `arrrrny/zikzak_inappwebview` monorepo at `~/Developer/zikzak_inappwebview`
(umbrella `6.7.1`, macOS package `6.7.1`).
**Subject**: `zuraffa_webview` `8.0.0-dev.38` on `master` + spec 002.
**Related**: [`zikzak-parity-roadmap.md`](./zikzak-parity-roadmap.md)

---

## 1. Method

Every number below was measured from source on 2026-12-14, not estimated:

- Reference surfaces were counted in the umbrella package and
  `zikzak_inappwebview_platform_interface` (the shared API all platform
  packages implement), plus `zikzak_inappwebview_macos` for the native host.
- Subject surfaces were counted in `lib/` of this repository.
- "Parity" is judged at the **capability** level, not the API level. The
  constitution forbids API compatibility with the reference; the goal is the
  same user-facing capability set on the typed Zuraffa surface.

What is counted: settings fields, controller methods, widget callbacks,
public exports, native lines. What is not counted: private helpers, generated
code volume, per-platform overrides of the same shared API.

---

## 2. Executive summary

`zuraffa_webview` is a **v8 re-architecture with a deliberately smaller
surface**, not a port. On macOS it currently covers the core embedding,
navigation, page-state, JavaScript, cookies/storage, interception and capture
paths. The largest gaps are settings depth, the UI-delegate surface, the
authentication/security stack, media/print services, and the platform-service
layer (proxy, credentials database, localhost server, service worker,
tracing, web-auth session, print jobs, passkeys).

The reference is a **121,809-line Dart monorepo across 11 packages** backed by
a **10,274-line Swift macOS host**. The subject is **43,403 Dart lines** in one
package backed by an **843-line Swift host**. Roughly 3x less Dart and 12x
less native macOS code than the reference.

**Verdict**: not at feature parity on macOS. Spec 002 closed navigation and
page-state. The remaining work is 13 specs (003-014), of which 003-005 are the
macOS critical path.

---

## 3. Measured surface metrics

| Measure | `zikzak_inappwebview` | `zuraffa_webview` | Gap |
| --- | --- | --- | --- |
| Packages / platform hosts | 11 packages; Android, iOS, macOS, Web, Windows, Linux, OHOS | 1 package; Android, iOS, macOS, Web, Windows (WebView2), Linux (channel adapter) | OHOS absent; Linux native host pending |
| Dart lines (non-test) | 121,809 | 43,403 | ~78k |
| macOS Swift lines | 10,274 (80 files) | 843 (1 plugin file) | ~9.4k |
| Public exported files | platform interface + umbrella + sessions | 100 | n/a |
| WebView settings fields | 154 | 11 | 143 |
| Browser settings fields | 33 | 3 chrome fields | 30 |
| Controller methods | 109 | ~30 controller surface; 35 port operations | ~79 |
| Widget callbacks (`on*`) | 56 | 12 typed event leaves | 44 callbacks → typed events |
| Major public types | 325 distinct classes in the platform interface (settings, challenges, requests, responses, managers, ASN.1) | 28 entity groups | large |
| Platform services | 13 managers/controllers | 0 dedicated managers (cookies/storage via port ops) | 13 |
| Test lines | large per-platform suites | 11,380 | n/a |

> Controller-method and callback counts are the reference's shared platform
> interface, so they apply to macOS too; per-platform packages override some.

---

## 4. Capability matrix

Legend: **Y** complete, **P** partial, **N** absent.

| Area | Reference macOS | Subject now | Spec |
| --- | --- | --- | --- |
| Embedded view + platform view | Y | P | 012 |
| Headless view + live cap | Y | P | 009 |
| In-app browser window/chrome | Y | P | 009 |
| Navigation: URL/file/data/POST/goTo/history | Y | Y (spec 002) | 002 |
| Page state: title/url/progress/canGoBack/canGoForward | Y | Y (spec 002) | 002 |
| Settings applied to WKWebView | 154 fields | P (11) | 003 |
| JavaScript evaluation + async calls | Y | P | 004 |
| User scripts + CSS/JS injection | Y | P | 004 |
| JS handlers + web message channel/listener | Y | P | 004 |
| Cookies (manager, profiles, incognito) | Y | P | 005 |
| Web storage (local/session) | Y | Y (Dart) | 005 |
| UI delegate: dialogs, console, context menu, file chooser, permissions, fullscreen, download | Y | N | 006 |
| Auth: HTTP auth, client cert, server trust, SSL, safe browsing | Y | N | 007 |
| Media capture, print, PDF, screenshot, archive, find-in-page | Y | P (screenshot/capture only) | 008 |
| Proxy, credential DB, localhost server, service worker, tracing, web-auth session, print-job manager | Y | N | 010 |
| Passkeys, web notifications | Y | N | 011 |
| Keep-alive, pull-to-refresh, file drop, embedding input | Y | N | 012 |
| Content blockers | Y | P (interception rules) | 006 |
| Cross-platform contract (Android/iOS/Web) | Y | P | 013 |
| Windows / Linux hosts | Y | P | 014 (deferred) |

---

## 5. Detailed gap findings

### 5.1 Settings (spec 003) - largest single gap

- Reference: 154 fields on `InAppWebViewSettings` covering JavaScript, media,
  scrolling/bounce, user agent, content blockers, file access, iframe
  permissions, network capture, force-dark, authentication, and per-platform
  flags; 33 fields on `InAppBrowserSettings`.
- Subject: 11 fields (`javaScriptEnabled`, `domStorageEnabled`, `userAgent`,
  `mediaPlaybackRequiresUserGesture`, `mixedContentMode`, `supportZoom`,
  `backgroundColor`, `debuggingEnabled`, `bridgeEnabled`,
  `bridgeAllowedOrigins`, `captureEnabled`).
- Gap: 143 fields, their defaults, their diff/apply semantics, and mapping to
  `WKWebViewConfiguration` / `WKWebView`.
- Why it matters: settings gate most other features (media, auth, downloads,
  JS dialogs). This is why 003 comes before the delegate/auth specs.

### 5.2 JavaScript and messaging (spec 004)

- Reference: `evaluateJavascript`, `callAsyncJavaScript`,
  `addJavaScriptHandler` / `removeJavaScriptHandler`, script groups with
  `addUserScript`/`removeUserScript`/`removeAllUserScripts`, CSS injection,
  `WebMessageChannel` / `WebMessageListener`, plus content-world support.
- Subject: `evaluateJavaScript`, `addUserScript`/`removeUserScript`/
  `userScripts`, `registerBridgeHandler`/`unregisterBridgeHandler`,
  `sendBridgeMessage`, `BridgeMessageReceived`.
- Gap: async JS with arguments and structured results, script groups,
  injection from asset/URL, CSS injection, web message channel/listener,
  content worlds.

### 5.3 Cookies, storage and profiles (spec 005)

- Reference: `CookieManager` with `setCookie`, `getCookies`, `deleteCookie`,
  `deleteCookies`, `deleteAllCookies`, expiring cookies, HTTP-only handling
  and per-profile / incognito data stores; `WebStorageManager` with
  `getOrigins`, `fetchData`, `deleteData`, `deleteAllData`;
  `WebViewEnvironment`-style profile stores on macOS.
- Subject: `setCookie`, `readCookies`, `clearCookies`, `deleteCookie`,
  `readStorage`, `writeStorage`, `clearStorage`.
- Gap: cookie expiry/HTTP-only semantics, cookie manager queries by origin,
  per-profile persistent stores, incognito isolation, web-storage origin
  enumeration.

### 5.4 UI delegate and events (spec 006)

- Reference: 56 `on*` callbacks including `onJsAlert`, `onJsConfirm`,
  `onJsPrompt`, `onConsoleMessage`, `onDownloadStartRequest`,
  `onPermissionRequest`, `onCreateWindow`, `onCloseWindow`,
  `onEnterFullscreen`/`onExitFullscreen`, `onGeolocationPermissionsShowPrompt`,
  `onReceivedError`, `onReceivedHttpError`, `onFormResubmission`,
  `onContextMenu` equivalents, `onReceivedIcon`, `onPrintRequest`,
  `onProcessTerminated`.
- Subject: 12 typed event leaves (`Created`, `LoadStarted`,
  `ProgressChanged`, `LoadStopped`, `LoadFailed`, `NavigationStateChanged`,
  `BridgeMessageReceived`, `CaptureRecorded`, `Disposed`,
  `PageTitleChanged`, `PageUrlChanged`, `HistoryChanged`).
- Gap: JS dialog handling, console messages, context menus, file chooser,
  permission requests, new-window requests, fullscreen, downloads, HTTP error
  events, icon/favicon, process termination, geolocation prompts.

### 5.5 Authentication and security (spec 007)

- Reference: HTTP auth challenges with credentials database, client
  certificate challenges and responses, server-trust challenges, SSL error
  handling, safe-browsing hits, X.509 certificate types and ASN.1 utilities.
- Subject: none.
- Gap: entire area.

### 5.6 Media, print and capture (spec 008)

- Reference: media capture (camera/mic state), print controller and
  `PrintJobManager`, PDF creation, screenshot, web archive, find-in-page
  interaction.
- Subject: `startCapture`/`stopCapture`/`readCapturedExchanges` (network
  capture) only.
- Gap: print, PDF, full-page screenshot, web archive, find-in-page, media
  capture permissions.

### 5.7 Browser and headless (spec 009)

- Reference: `InAppBrowser` with full settings, `ChromeSafariBrowser`,
  headless manager with configurable live-view cap.
- Subject: `openBrowser`/`closeBrowser` with 3 chrome fields,
  `createHeadlessWebView` with a Dart registry and cap.
- Gap: browser settings, menus/action buttons, secondary toolbar, headless
  native manager parity.

### 5.8 Platform services (spec 010)

- Reference managers: `CookieManager`, `WebStorageManager`,
  `ProxyController`, `HttpAuthCredentialsDatabase`,
  `InAppLocalhostServer`, `ServiceWorkerController`, `TracingController`,
  `WebAuthenticationSession`, `PrintJobManager`, `ProcessGlobalConfig`,
  `WebViewEnvironment`, `FindInteractionController`, `ContentBlocker`.
- Subject: none beyond port-level cookie/storage ops.
- Gap: entire area.

### 5.9 Passkeys and notifications (spec 011)

- Reference: passkey bridge and web notification handling on macOS.
- Subject: none. Entire area absent.

### 5.10 Embedding UX (spec 012)

- Reference: platform view, keep-alive webviews, pull-to-refresh, file drop,
  input/context-menu UX, insets.
- Subject: platform view basics per platform; no keep-alive, pull-to-refresh,
  file drop.
- Gap: the UX layer.

### 5.11 Cross-platform contract (spec 013)

- Reference: Android, iOS, Web, Windows, Linux, OHOS implementations behind
  one interface.
- Subject: Android, iOS, macOS, Web, Windows (WebView2), Linux channel adapter;
  capability descriptors per platform; Windows/Linux excluded from the
  coverage gate because they cannot run on macOS.
- Gap: iOS/Android/Web catch-up to the macOS feature set; OHOS absent.

### 5.12 Windows / Linux hosts (spec 014, deferred)

- Reference: native WK/Chromium/WebKitGTK hosts per platform.
- Subject: Windows via `webview_windows` (WebView2), Linux channel adapter
  with native host pending.
- Gap: native Linux host; Windows parity beyond WebView2 basics.

---

## 6. Architectural differences (not gaps)

These are intentional and should not be "closed":

| Dimension | Reference | Subject |
| --- | --- | --- |
| Architecture | Platform-interface plugin with direct controller API | Clean Architecture: Zorphy entities, generated Zuraffa use cases, ports/adapters |
| API style | Imperative controller (`controller.loadUrl(...)`) | Typed intents + use cases (`LoadRequestIntent`) |
| Events | 56 callback props | Typed sealed union (`WebViewEvent`) |
| Platform branching | Method-channel plugin per platform | Capability descriptor + typed `webview.unsupported` refusal |
| Compatibility | n/a | Explicitly no API compatibility with the reference |

The subject's event model is a strength: 12 typed leaves replace 56 loosely
typed callbacks, at the cost of breadth that specs 006 and 007 must restore as
typed events.

---

## 7. Quality posture

| Check | Reference | Subject |
| --- | --- | --- |
| Unit/integration tests | per-platform suites | 491 passed / 26 skipped; 11,380 test lines |
| Line coverage | not gated in this fleet | 100% of hand-written Dart (1833/1833), gated by `tool/check_coverage.sh` |
| Generated code provenance | n/a | gated by `tool/check_provenance.sh` |
| Analyzer | per package | `flutter analyze` clean |
| TDD evidence | n/a | per-spec `tdd/test-list.md` + `tdd/cycle-log.md` |
| Docs | website + README | `doc/` architecture, API, roadmap, this analysis |

The subject's quality gates are stricter; the reference's breadth is larger.
Neither difference substitutes for the missing capabilities.

---

## 8. Risks to closing the gap

1. **Settings-first dependency**: 003 blocks meaningful work in 005-008
   because media, auth and download behavior are settings-gated.
2. **Native surface growth**: going from 843 to ~10k Swift lines re-introduces
   the complexity the rewrite escaped; keep the port boundary typed and test
   the Dart side at 100% coverage.
3. **Delegate breadth explosion**: 56 callbacks → typed events can produce a
   large union; model them by family (dialogs, navigation errors, permissions,
   media) rather than one leaf per callback.
4. **Platform parity drift**: Android/iOS/Web will lag macOS; the capability
   descriptor must keep refusing unbuilt operations honestly rather than
   silently no-op.
5. **Windows/Linux validation**: cannot be verified on this machine; do not
   claim them complete from macOS-only evidence.

---

## 9. Recommended sequence

| Spec | Slug | Closes | Definition of done |
| --- | --- | --- | --- |
| 003 | `macos-settings-parity` | 5.1 | Full settings model with defaults/diffing applied to `WKWebViewConfiguration`/`WKWebView`; every field round-trips; macOS host applies it |
| 004 | `macos-javascript-messaging-parity` | 5.2 | Async JS, script groups, CSS/JS injection, JS handlers, web message channel/listener |
| 005 | `macos-cookie-storage-profile-parity` | 5.3 | Cookie manager semantics, profiles/incognito, web-storage manager |
| 006 | `macos-ui-delegate-events` | 5.4 | Typed dialog/console/context-menu/file-chooser/permission/fullscreen/download/error events |
| 007 | `macos-authentication-security` | 5.5 | HTTP auth, client cert, server trust, SSL, safe browsing |
| 008 | `macos-media-print-capture` | 5.6 | Media capture, print, PDF, screenshot, archive, find-in-page |
| 009 | `macos-browser-headless-parity` | 5.7 | Browser settings/menus and native headless manager |
| 010 | `macos-platform-services` | 5.8 | Proxy, credential DB, localhost server, service worker, tracing, web-auth session, print jobs |
| 011 | `macos-passkeys-notifications` | 5.9 | Passkey bridge and web notifications |
| 012 | `macos-embedding-input-ux` | 5.10 | Keep-alive, pull-to-refresh, file drop, input/context-menu UX |
| 013 | `cross-platform-parity-contract` | 5.11 | Android, iOS, Web behind the same contract |
| 014 | `windows-linux-hosts` | 5.12 | Windows WebView2 and Linux WPE hosts (deferred) |

Every spec follows the same delivery rules as spec 002: branch + spec →
`/skill:spec-whole` (plan → tasks → TDD plan → red-green → implement →
verify) → green suite + coverage + analyzer + provenance + macOS example
build → one PR linked to the spec directory.

---

## 10. Bottom line

- The subject is a **working, well-gated core** with macOS navigation and
  page-state parity delivered in spec 002.
- It is **not feature-complete** against the reference on macOS: the largest
  measured deficits are settings (143 fields), the UI-delegate surface (44
  callbacks), the auth/security stack, media/print services and the
  platform-service layer.
- Closing the gap is a **13-spec program**, not a single change. Spec 003
  (settings) is the next critical-path item.
