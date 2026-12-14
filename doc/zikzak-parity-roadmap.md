# macOS Parity Roadmap with `zikzak_inappwebview`

**Created**: 2026-12-14
**Reference**: `arrrrny/zikzak_inappwebview` monorepo at
`~/Developer/zikzak_inappwebview` (umbrella `6.7.1`, macOS package `6.7.1`).
**Target**: `zuraffa_webview` `8.0.0-dev.38`.

## Goal

Make `zuraffa_webview` the v8 complete rewrite of `zikzak_inappwebview`:
the same user-facing capability set, re-architected on Zuraffa 8 / Zorphy 3
and delivered spec-by-spec. macOS must reach feature completeness first.
Windows and Linux hosts are explicitly deferred.

Compatibility is at the **capability** level, not the API level: the public
API stays the typed, use-case-driven zuraffa surface (constitution: no backward
compatibility with `zikzak_inappwebview` is required or attempted).

## Evidence base

| Measure | `zikzak_inappwebview` (macOS) | `zuraffa_webview` (now) |
| --- | --- | --- |
| macOS native host | ~10,274 Swift lines across ~80 files (`InAppWebView.swift` alone 4,029) | 738 Swift lines in one plugin file |
| Controller operations | ~112 public methods | ~40 (incl. static factories) |
| `InAppWebViewSettings` | 153 settings | 11 settings |
| `InAppBrowserSettings` | 26 settings | 3 chrome fields |
| Event callbacks | large `on*` delegation surface | 9 typed events |
| Headless | native manager + configurable live cap | Dart registry + cap |
| Platform services | cookie manager, web storage, print jobs, proxy, credential DB, localhost server, service worker, tracing, web-auth session | none |

## Capability matrix

Legend: **Y** complete, **P** partial, **N** absent.

| Area | Reference macOS | zuraffa now | Spec |
| --- | --- | --- | --- |
| Embedded view + platform view | Y | P | 012 |
| Headless view + live cap | Y | P | 009 |
| In-app browser window/chrome | Y | P | 009 |
| Navigation: URL/file/data/POST/goTo/history | Y | P | 002 |
| Page state: title/url/progress/canGoBack/canGoForward | Y | P | 002 |
| Settings (153) applied to WKWebView | Y | P (11) | 003 |
| JavaScript evaluation + async calls | Y | P | 004 |
| User scripts (groups, add/remove) + CSS/JS injection | Y | P | 004 |
| JS handlers + web message channel/listener | Y | P | 004 |
| Cookies (manager, profiles, incognito) | Y | P | 005 |
| Web storage (local/session) | Y | Y (Dart) | 005 |
| UI delegate: dialogs, console, context menu, file chooser, permissions, fullscreen, download | Y | N | 006 |
| Auth: HTTP auth, client cert, server trust, SSL, safe browsing | Y | N | 007 |
| Media capture, print, PDF, screenshot, archive, find-in-page | Y | N | 008 |
| Proxy, credential DB, localhost server, service worker, tracing, web-auth session, print-job manager | Y | N | 010 |
| Passkeys, web notifications | Y | N | 011 |
| Keep-alive, pull-to-refresh, file drop, embedding input | Y | N | 012 |
| Content blockers | Y | P (interception rules) | 006 |
| Cross-platform contract (Android/iOS/Web) | Y | P | 013 |
| Windows / Linux hosts | Y | P | 014 (deferred) |

## Spec set

Every spec is an independent branch and PR. Order is dependency order;
002–005 are the macOS critical path.

| # | Slug | Scope | Priority |
| --- | --- | --- | --- |
| 002 | `macos-navigation-history-parity` | loadData/loadFile/postUrl/goTo/reloadFromOrigin, back-forward list, title/url/progress/canGoBack/canGoForward, page-state events | P1 |
| 003 | `macos-settings-parity` | the full settings model, defaults and diffing, applied to `WKWebViewConfiguration`/`WKWebView` | P1 |
| 004 | `macos-javascript-messaging-parity` | `callAsyncJavaScript`, script groups, CSS/JS injection from asset/URL, JS handlers, web message channel/listener | P1 |
| 005 | `macos-cookie-storage-profile-parity` | cookie manager, per-profile persistent stores, incognito, web-storage manager | P1 |
| 006 | `macos-ui-delegate-events` | JS alert/confirm/prompt, console, context menu, file chooser, permission requests, fullscreen, downloads, process termination, content blockers | P2 |
| 007 | `macos-authentication-security` | HTTP auth, client cert, server trust, SSL errors, safe browsing | P2 |
| 008 | `macos-media-print-capture` | media capture, print, PDF, screenshot, web archive, find-in-page | P2 |
| 009 | `macos-browser-headless-parity` | browser chrome/settings and native headless manager parity | P2 |
| 010 | `macos-platform-services` | proxy, credential database, localhost server, service worker, tracing, web-auth session, print-job manager | P3 |
| 011 | `macos-passkeys-notifications` | passkey bridge and web notifications | P3 |
| 012 | `macos-embedding-input-ux` | platform view, keep-alive, pull-to-refresh, file drop, input/context-menu UX | P3 |
| 013 | `cross-platform-parity-contract` | Android, iOS and Web catch-up behind the same contract | P3 |
| 014 | `windows-linux-hosts` | Windows WebView2 and Linux WPE hosts | P4 (deferred) |

## Delivery rules per spec

1. `/skill:speckit-specify` creates the branch, `spec.md` and the quality checklist.
2. `/skill:spec-whole` drives plan → tasks → TDD plan → red-green loop →
   non-behavior implementation → TDD verification.
3. The constitution gates apply: generated Zorphy entities, generated Zuraffa
   use cases, 100% line coverage of hand-written Dart, dependency and
   provenance checks.
4. A spec is PR-ready only when the suite is green, coverage passes, and the
   macOS host compiles (`flutter build macos` on the example).
5. One PR per spec, linked to the spec directory.

## Assumptions

- macOS is the only host that must be feature complete in this phase.
- The reference is the in-repo `zikzak_inappwebview` 6.7.1 source, not pub.dev.
- Native Swift is validated by building the example app on macOS; the 100%
  coverage gate applies to hand-written Dart, as the constitution states.
- Any upstream Zuraffa/Zorphy misfire follows the upstream-first protocol.
