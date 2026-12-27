# zuraffa_webview example

Demonstrates and verifies every public surface of the `zuraffa_webview` plugin.

This directory holds a runnable demo app plus a self-verifying, hermetic
test suite. The offline suite drives the plugin's real controllers, widgets,
domain entities, unions, wire codecs and generated use cases with injected fake
platform ports, so it runs with no device and no network. The
`integration_test/` files are real-engine acceptance runs that need a
WebView-capable host.

## Offline verification (no device, no network)

```bash
flutter test --concurrency=2 test/example_verification_test.dart
```

Each `REQ-01..REQ-20` prints a `[PASS]` line, the run ends with
`All tests passed!`, and `tearDownAll` prints `ALL CHECKS PASSED` when all 20
requirements pass. The suite is deterministic: it
injects a fake `WebViewPlatformPort`/`WebViewContentHost`
(`test/support/fake_port.dart`, `test/support/fake_host.dart`) and asserts
wire round-trips, migrations, union round-trips, use-case execution over the
fake port (including simulated port failures), widget rendering, event
reaction, keep-alive eviction, context menus, file drops, input relay,
pull-to-refresh, scroll policy and the browser/headless lifecycle offline.

Note: controller disposal and keep-alive registry operations are async, so the
suite awaits them on the real event loop (`tester.runAsync`) instead of the
Flutter test fake-async clock — this is a test-harness technique, not a package
gap.

## Real-engine acceptance (device / simulator / CI runner only)

These exercise a real host WebView and need a device, simulator or the
platform-specific runner:

```bash
flutter test integration_test/example_app_e2e_test.dart -d <device>
flutter test integration_test/webview_core_test.dart -d <device>
flutter test integration_test/webview_embed_test.dart -d <device>
flutter test integration_test/javascript_acceptance_test.dart -d <device>
flutter test integration_test/headless_order_fetch_darwin_test.dart -d macos
flutter test integration_test/headless_order_fetch_darwin_test.dart -d <ios-simulator-id>
```

## Running the demo app

```bash
flutter run -d <device>
```

The demo app (`lib/main.dart`) is the plugin's example UI; the exhaustive
behavior is asserted by `test/example_verification_test.dart`.

## Feature × Public Surface × Assertion

| Req | Feature | Public surface exercised | Assertions |
| --- | --- | --- | --- |
| REQ-01 | DI module registration | `zuraffa_webview` DI wiring | Module registers after explicit `module.register(bootstrap)`; every plugin asset resolves |
| REQ-02 | Platform adapter factories | `PlatformAdapter`/`WebViewPlatformPort` factories, channel constants | Factories + channel constants verified offline with fake `MethodChannel` handlers |
| REQ-03 | Data runtime: events, bridge, capture, redaction | event bus, bridge, capture, redaction | Events/bridge/capture/redaction round-trip; redaction marker preserved |
| REQ-04 | Data runtime: cookies, pool, interception, sessions, print jobs | `CookieJar`, pool, interception, sessions, `PrintJobManager`, failure mapper | Cookie lifecycle, registry, print jobs, `WebViewFailureMapper` subtype/metadata mapping |
| REQ-05 | Domain unions: auth, trust, bridge, interception, mixed-content | 5 domain unions, `WhenE`, `Morphing`, `BridgeMessage`, `InterceptionRule` | Unions round-trip via `WireCodecs`, `WhenE`, `Morphing` |
| REQ-06 | JS dialogs, results, script injection, web messaging | `JavaScriptDialog`/`Response`, 9 `JavaScriptResult` leaves, `ScriptInjectionTime`, `UserScript(Group)`, `WebMessage(Channel)` | All leaves round-trip via codecs/`WhenE`/`Morphing`; nested probe |
| REQ-07 | Navigation, settings, cookies, downloads, history | 59 entities, `Key`/`KeyField`, `migrateDownloadRequestWire`, `migrateCookieWire` | Wire round-trips; both v1→v2 migrations; `dart:io as io` prefix proof; typed `Key`/`KeyField` equality |
| REQ-08 | Notifications & passkeys | `NotificationPermission` leaves, `PasskeyRequest`/`PasskeyResult`, `WebNotification` | 3+3 leaves + codecs/`WhenE`/`Morphing`; passkey result fields |
| REQ-09 | `WebResourceError` taxonomy | 12 error leaves, `WebViewFailureMapper`, `classify` | Every subtype round-trips; mapper preserves subtype/metadata; empty/null detail; `UnknownPlatformError`; platform→app code mapping |
| REQ-10 | `WebViewEvent` sealed hierarchy (38 variants) | `WebViewEvent` + all 38 leaves + `WebViewEventWhenE` + every leaf `Morphing` | Exhaustive round-trips with zero discriminator loss; nested union fields; representative stream |
| REQ-11 | Core intents & use cases | 8 core intents + `*WireCodecs` + 8 UCs | Wire round-trips + UC execution over fake port with typed results and port-failure simulation |
| REQ-12 | History/settings/page-info intents & UCs | 5 intents + `*WireCodecs` + 5 UCs | Wire round-trips + UC execution; out-of-range history index rejected with `webview.invalidRequest` |
| REQ-13 | Headless, cookies, storage, capture, browser, JS eval | 13 intents + `*WireCodecs` + 13 UCs | Wire round-trips + UC execution; JS exception and oversized-result probes; port failure across all |
| REQ-14 | Media, PDF, print, find, screenshot, web archive | media/print unions, `PrintJob`/`migratePrintJobWire`, `PdfDocument(Margins/Options/PageSize)`, `Screenshot`, `WebArchive`, `FindSession`, 11 intents + UCs | Wire round-trips; migration; empty-byte probes; 11 UCs |
| REQ-15 | Credentials, localhost, proxy, service workers, tracing, web auth | `AuthCredentials`/`migrateAuthCredentialsWire`, `LocalhostServer`, `PrintJobInfo/List`, `ProxySettings`, `ServiceWorkerInfo/List`, `TraceEvent`, `TracingSettings`, `WebAuthSessionResult`, 16 intents + UCs | Migration; all 16 intent round-trips + UC execution with port failure |
| REQ-16 | Presentation: controller, core surface & embedded widgets | `WebViewController`, `wkWebViewPlatformViewType`, `platformWebViewSurface`, builders, `WebView`/`EmbeddedWebView`, `KeepAliveViewRegistry` | Offline pumps, reactive navigation events, config change re-create, failure state, drops, context menu, drag, keep-alive eviction/eviction-disposal |
| REQ-17 | Presentation: context menu & file drop | `WebViewContextMenuHandler`, `ControllerContextMenuHandler`, `contextMenuEntriesOf`, standard labels/actions, `WebViewContextMenuRegion`, `FileDropController`, `WebViewFileDropRegion` | All standard labels non-empty; actions dispatch; drops accept/reject incl. empty list |
| REQ-18 | Presentation: input relay, pull-to-refresh & scroll policy | `WebViewInputRelay`, `WebViewKeyStroke`, `resolveWebViewKeyStroke`, `PullToRefreshPhase/Controller`, `WebViewPullToRefresh`, `WebViewScrollPolicy(Behavior)` | Keystroke resolution; pull-to-refresh phase transitions; scroll-policy matrix; mid-refresh disposal |
| REQ-19 | Presentation: `InAppBrowser` & `HeadlessWebView` | `BrowserPresentationStyle/Action/MenuItem`, `BrowserEvent`(Opened/Closed/PageChanged), `InAppBrowser`, `HeadlessWebViewSettings`, `HeadlessWebView` | Open/close/event stream for all presentation styles; headless create/evaluate/dispose lifecycle |
| REQ-20 | Example hygiene | `example/README.md`, `example/pubspec.yaml` (version alignment), `example/pubspec.lock`, `example/lib/main.dart`, `integration_test/*.dart` | Test asserts README has no Flutter boilerplate and documents the offline command; `zuraffa_core`/`zuraffa` constraints match root and the lockfile resolves them; `dart format`/`flutter analyze --fatal-infos` clean |

## Known Gaps & Workarounds

- **`arrrrny/zuraffa_webview#287`** — `api_summary` reports non-public types in
  public signatures. The offline fakes implement the public port/host
  interfaces by importing the source library directly
  (`test/support/fake_port.dart`, `test/support/fake_host.dart`) until the
  barrel-completion/opt-out decision lands. Tracked in
  `.workarounds/zuraffa-webview-287/workaround.md` and logged in
  `EXAMPLE_PLAN.md` §6. The suite prints a
  `[WORKAROUND arrrrny/zuraffa_webview#287]` line before `ALL CHECKS PASSED`.
  Revert when #287 is resolved.

No other open gaps: all 20 requirements pass (19 offline behavior suites plus
the REQ-20 hygiene suite) and the assertions above are green under
`flutter test --concurrency=2`.