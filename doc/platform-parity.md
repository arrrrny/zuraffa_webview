# Platform parity

`zuraffa_webview` has one port contract, `WebViewPlatformPort`, and every
platform adapter either implements an operation or refuses it with the typed
`webview.unsupported` failure before any platform call. The contract suite in
`test/data/platforms/**` asserts descriptor/behavior agreement per adapter, and
`test/architecture/port_parity_test.dart` forces a new port operation into the
matrix.

Parity is measured against the descriptor maximum, not a flat percentage: an
operation an OS cannot serve through a public API is declared absent, with the
reason in that platform's notes, and answers `webview.unsupported`. The port
grows over time, so the matrix below is the authoritative operation count.

This file is generated from the platform descriptors by
`test/architecture/platform_parity_doc_test.dart`; edit the descriptors, not
the section below.

Darwin-only verification rows that cannot run in this pipeline (the parity
tour's capture exchange and headless order fetch) and their documented
blocker live in [darwin-verification.md](./darwin-verification.md).

<!-- parity:begin -->
## Capability matrix

Every `WebViewPlatformPort` operation against every platform descriptor. `yes` means the adapter declares the operation; `no` means it refuses it with `webview.unsupported` before any platform call.

| Operation | macOS | iOS | Android | Web | Windows | Linux |
| --- | --- | --- | --- | --- | --- | --- |
| `readNavigationState` | yes | yes | yes | yes | yes | yes |
| `loadRequest` | yes | yes | yes | yes | yes | yes |
| `reload` | yes | yes | yes | yes | yes | yes |
| `stopLoading` | yes | yes | yes | yes | yes | yes |
| `goBack` | yes | yes | yes | yes | yes | yes |
| `goForward` | yes | yes | yes | yes | yes | yes |
| `disposeView` | yes | yes | yes | yes | yes | yes |
| `createView` | yes | yes | yes | yes | yes | yes |
| `evaluateJavaScript` | yes | yes | yes | yes | yes | yes |
| `setInterceptionRules` | yes | yes | yes | no | no | no |
| `applySettings` | yes | yes | yes | no | yes | yes |
| `addUserScript` | yes | yes | yes | no | yes | yes |
| `removeUserScript` | yes | yes | yes | no | yes | yes |
| `userScripts` | yes | yes | yes | no | no | no |
| `setCookie` | yes | yes | yes | yes | no | yes |
| `readCookies` | yes | yes | yes | yes | no | yes |
| `writeStorage` | yes | yes | yes | yes | yes | yes |
| `readStorage` | yes | yes | yes | yes | yes | yes |
| `clearStorage` | yes | yes | yes | yes | yes | yes |
| `createHeadlessView` | yes | yes | yes | no | no | no |
| `clearCookies` | yes | yes | yes | yes | yes | yes |
| `deleteCookie` | yes | yes | yes | yes | no | yes |
| `startCapture` | yes | yes | yes | no | no | no |
| `stopCapture` | yes | yes | yes | no | no | no |
| `readCapturedExchanges` | yes | yes | yes | no | no | no |
| `registerBridgeHandler` | yes | yes | yes | no | no | no |
| `unregisterBridgeHandler` | yes | yes | yes | no | no | no |
| `sendBridgeMessage` | yes | yes | yes | yes | yes | yes |
| `openBrowser` | yes | yes | yes | yes | yes | no |
| `closeBrowser` | yes | yes | yes | yes | yes | no |
| `goToHistoryEntry` | yes | yes | yes | no | yes | yes |
| `readWebHistory` | yes | yes | yes | no | yes | yes |
| `reloadFromOrigin` | yes | yes | yes | no | no | yes |
| `readPageInfo` | yes | yes | yes | no | yes | yes |
| `setProxy` | yes | yes | yes | no | no | no |
| `readProxy` | yes | yes | yes | no | no | no |
| `clearProxy` | yes | yes | yes | no | no | no |
| `storeCredentials` | yes | yes | yes | no | no | no |
| `readCredentials` | yes | yes | yes | no | no | no |
| `deleteCredentials` | yes | yes | yes | no | no | no |
| `startLocalhostServer` | yes | yes | yes | no | no | no |
| `stopLocalhostServer` | yes | yes | yes | no | no | no |
| `listServiceWorkers` | yes | yes | no | no | no | no |
| `unregisterServiceWorker` | yes | yes | no | no | no | no |
| `configureTracing` | yes | yes | yes | no | no | no |
| `startTracing` | yes | yes | yes | no | no | no |
| `stopTracing` | yes | yes | yes | no | no | no |
| `startWebAuthSession` | yes | yes | yes | no | no | no |
| `listPrintJobs` | yes | no | no | no | no | no |
| `cancelPrintJob` | yes | no | no | no | no | no |
| `injectStyle` | yes | yes | yes | no | no | no |
| `injectJavaScript` | yes | yes | yes | no | no | no |
| `addUserScriptGroup` | yes | yes | yes | no | no | no |
| `removeUserScriptGroup` | yes | yes | yes | no | no | no |
| `listStorageOrigins` | yes | yes | yes | no | no | no |
| `readOriginStorage` | yes | yes | yes | no | no | no |
| `deleteOriginStorage` | yes | yes | yes | no | no | no |
| `deleteAllStorage` | yes | yes | yes | no | no | no |
| `createWebMessageChannel` | yes | yes | yes | no | no | no |
| `postWebMessage` | yes | yes | yes | no | no | no |
| `closeWebMessageChannel` | yes | yes | yes | no | no | no |
| `setPullToRefresh` | yes | yes | yes | no | no | no |
| `takeDroppedFiles` | yes | yes | yes | no | no | no |
| `setContextMenuEntries` | yes | yes | yes | no | no | no |
| `reportViewSize` | yes | yes | yes | no | no | no |
| `insertText` | yes | yes | yes | no | no | no |
| `respondToPasskey` | yes | yes | yes | no | no | no |
| `respondToAuthChallenge` | yes | yes | yes | no | no | no |
| `respondToNotificationPermission` | yes | yes | yes | no | no | no |
| `respondToJavaScriptDialog` | yes | yes | yes | no | no | no |
| `respondToPermission` | yes | yes | yes | no | no | no |
| `respondToWindow` | yes | yes | yes | no | no | no |
| `respondToNavigation` | yes | yes | yes | no | no | no |
| `respondToFileChooser` | yes | yes | yes | no | no | no |
| `respondToDownload` | yes | yes | yes | no | no | no |
| `respondToContextMenu` | yes | no | no | no | no | no |
| `addContentBlockerRules` | yes | yes | yes | no | no | no |
| `removeContentBlockerRules` | yes | yes | yes | no | no | no |
| `showNotification` | yes | yes | yes | no | no | no |
| `printPage` | yes | yes | yes | no | no | no |
| `createPdf` | yes | yes | yes | no | no | no |
| `captureScreenshot` | yes | yes | yes | no | no | no |
| `saveWebArchive` | yes | yes | yes | no | no | no |
| `openWebArchive` | yes | yes | yes | no | no | no |
| `findInPage` | yes | yes | yes | no | no | no |
| `findNext` | yes | yes | yes | no | no | no |
| `findPrevious` | yes | yes | yes | no | no | no |
| `clearFind` | yes | yes | yes | no | no | no |
| `stopMediaCapture` | yes | yes | yes | no | no | no |
| `readEffectiveSettings` | yes | yes | yes | no | no | no |
| `sweepOrphanedStores` | yes | yes | no | no | no | no |

## Platform differences

A missing operation is a typed refusal (`webview.unsupported`), never a silent no-op. The reason for each platform's omissions lives in its descriptor `notes` and is repeated here.

### macOS
Declares every port operation.

### iOS
> The iOS host serves navigation, page info, storage enumeration, the interactive delegates, web-auth, printing, find, web messages, proxy (the system WebKit proxy, iOS 17+), credentials, the localhost server, service workers, tracing, web archives, media capture, passkeys, web notifications and the embedding input surface. Service-worker unregistration removes every worker registered for the scope's origin: WebKit files registrations per origin, not per scope. Print-job listing and cancellation are a platform rule: iOS exposes no API to enumerate or cancel the OS print queue. The context-menu request delegate (respondToContextMenu) remains unserved; app-defined context-menu entries are served.

Not declared: `listPrintJobs`, `cancelPrintJob`, `respondToContextMenu`.

### Android
> The Android host serves navigation, page info, storage enumeration, the interactive delegates, web-auth, printing, find, web messages, proxy, credentials, the localhost server, tracing, web archives, media capture, passkeys, web notifications and the embedding input surface, including respondToNavigation navigation-policy decisions, SSL/client-certificate/Safe-Browsing challenges and popup retention. Capture requires the page bridge (bridgeEnabled). Saved web archives are MHTML (multipart/related), not the webarchive plist (application/x-webarchive) the Apple hosts return. Service-worker registration is a platform rule: Android's public WebView API cannot enumerate or unregister them. Print-job listing and cancellation are a platform rule too: no public API exposes the OS print queue. The context-menu request delegate (respondToContextMenu) remains unserved; app-defined context-menu entries are served.

Not declared: `listServiceWorkers`, `unregisterServiceWorker`, `listPrintJobs`, `cancelPrintJob`, `respondToContextMenu`, `sweepOrphanedStores`.

### Web
> Planned parity (the DOM can serve these; the gap is adapter wiring): `injectStyle`, `injectJavaScript` (document-end injection via evaluateJavaScript/style elements; document-start needs a content-script layer the iframe adapter does not have), `showNotification` (the Notification API once permission is granted), `printPage` (window.print for the top-level document; per-frame and per-job settings are not exposed by the DOM), `takeDroppedFiles` (drag-drop events the adapter could ingest). Permanent platform limits (no public browser API): `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `addUserScriptGroup`, `removeUserScriptGroup`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `setPullToRefresh`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `readEffectiveSettings`, `sweepOrphanedStores` — no DOM API for network interception, WebView settings, user scripts, headless views, network capture, bridge-handler registration, history enumeration/navigation, cache-bypassing reload, an atomic page snapshot with secure-content state, proxy, credential stores, localhost servers, service-worker enumeration, tracing, web-auth sessions, print queues, script groups, origin-scoped storage, web-message channels, pull-to-refresh, app context-menu entries, view-size reporting, focused-element text insertion with IME commit, native delegates, content blockers, PDF, screenshots, web archives, find-in-page, media capture, effective-settings snapshots, or orphaned-store sweeps. The Web adapter is an iframe: cross-origin pages are opaque.

Not declared: `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`, `sweepOrphanedStores`.

### Windows
> Planned parity (WebView2 can serve these; the webview_windows wrapper does not expose them, or the host must implement them): `setCookie`, `readCookies`, `deleteCookie` (the wrapper exposes no cookie-manager read/write, only clearing — cookie reads and writes are not exposed by the WebView2 wrapper; only clearing is; WebView2 itself has the cookie manager), `setInterceptionRules` (WebView2 WebResourceRequested; the wrapper does not expose interception), `startCapture`, `stopCapture`, `readCapturedExchanges` (WebView2 network-response handling; the wrapper does not expose capture), `registerBridgeHandler`, `unregisterBridgeHandler` (WebView2 WebMessageReceived; the wrapper exposes sendBridgeMessage but not handler registration), `userScripts`, `addUserScriptGroup`, `removeUserScriptGroup` (WebView2 AddScriptToExecuteOnDocumentCreated; the wrapper exposes add/removeUserScript but not groups), `injectStyle`, `injectJavaScript` (WebView2 injection-time scripts; the wrapper does not expose the injection-time API), `reloadFromOrigin` (the wrapper exposes no cache-bypassing reload; WebView2 supports it), `setProxy`, `readProxy`, `clearProxy` (WebView2 settings proxy; the wrapper does not expose it), `startLocalhostServer`, `stopLocalhostServer` (an embedded host server; host work), `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel` (WebView2 web messages; the wrapper exposes no channel objects), `readEffectiveSettings` (a WebView2 settings snapshot; the wrapper does not expose it), `showNotification` (a host notifier; host work), `printPage`, `createPdf`, `captureScreenshot`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `insertText` (WebView2 printing/PDF/screenshot/find/text-insertion; the wrapper does not expose them), `configureTracing`, `startTracing`, `stopTracing` (WebView2 tracing via its devtools interface; the wrapper does not expose it), `startWebAuthSession` (the host runs the WebAuthn flow and answers the callback scheme; host work), `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu` (WebView2 emits these events and can be answered; the wrapper does not expose the responder surface), `takeDroppedFiles` (WebView2 drag-drop; the wrapper does not expose ingestion), `setContextMenuEntries` (WebView2 context-menu definition; the wrapper does not expose it), `reportViewSize` (embedded-view size reporting; wrapper/host wiring). History is recorded from the navigation stream, so repeated URLs resolve to the nearest entry; page progress is derived (1 loaded, 0 loading); storage is served through script evaluation. Permanent platform limits (no public WebView2 API): `createHeadlessView` (no headless host in the wrapper/platform), `listServiceWorkers`, `unregisterServiceWorker` (no public service-worker enumeration), `storeCredentials`, `readCredentials`, `deleteCredentials` (no credential-store API), `listPrintJobs`, `cancelPrintJob` (no print-queue API), `addContentBlockerRules`, `removeContentBlockerRules` (no content-blocker API), `stopMediaCapture` (no media-capture pipeline in the wrapper), `setPullToRefresh` (no native refresh gesture on desktop), `saveWebArchive`, `openWebArchive` (no web-archive API), `sweepOrphanedStores` (no OS profile-store sweep API), `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage` (no per-origin storage enumeration).

Not declared: `setInterceptionRules`, `userScripts`, `setCookie`, `readCookies`, `createHeadlessView`, `deleteCookie`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `reloadFromOrigin`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`, `sweepOrphanedStores`.

### Linux
> Planned parity (WebKitGTK exposes the API/signal/mechanism; the host does not wire it): `registerBridgeHandler`, `unregisterBridgeHandler` (script message handlers), `injectStyle`, `injectJavaScript` (execute_script/DOM injection), `addUserScriptGroup`, `removeUserScriptGroup` (script-manager groups over the registered scripts), `startLocalhostServer`, `stopLocalhostServer` (an embedded host server; host work), `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel` (script message handlers modeled as channels; host work), `takeDroppedFiles` (drag-drop signals), `setContextMenuEntries` (context-menu signals), `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu` (WebKitGTK emits these signals; the host does not wire the responders), `openBrowser`, `closeBrowser` (launch a browser; host work), `readEffectiveSettings` (WebKitGTK settings getters; host wiring). Permanent platform limits (no public WebKitGTK API): `setInterceptionRules` (no public network-interception API), `userScripts` (no API to enumerate injected scripts), `createHeadlessView` (the Linux host is already headless; there is no separate headless mode), `startCapture`, `stopCapture`, `readCapturedExchanges` (no network-capture API), `setProxy`, `readProxy`, `clearProxy` (no per-host proxy API; the host honors the system proxy), `storeCredentials`, `readCredentials`, `deleteCredentials` (no credential-store API), `listServiceWorkers`, `unregisterServiceWorker` (no public service-worker enumeration), `configureTracing`, `startTracing`, `stopTracing` (no public tracing API), `startWebAuthSession` (no host web-auth session; WebAuthn is page-driven), `listPrintJobs`, `cancelPrintJob` (no print-queue API), `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage` (no per-origin storage enumeration), `setPullToRefresh` (no native refresh gesture), `reportViewSize` (no embedded widget surface; supportsEmbedded is false), `insertText` (no API inserts text into the focused element with IME-commit semantics), `respondToPasskey` (no host passkey-ceremony signal; WebAuthn is page-driven), `respondToAuthChallenge` (no safe-browsing challenge signal), `showNotification` (no host notification API in the embedded engine), `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive` (no public print/PDF/screenshot/web-archive API), `findInPage`, `findNext`, `findPrevious`, `clearFind` (no JS API to drive find-in-page), `stopMediaCapture` (no media-capture pipeline), `addContentBlockerRules`, `removeContentBlockerRules` (no content-blocker API), `sweepOrphanedStores` (no OS profile-store sweep API). The WebKitGTK host runs headless; the embedded widget surface is not wired yet. supportZoom and mixedContentMode are not applied.

Not declared: `setInterceptionRules`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `openBrowser`, `closeBrowser`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`, `sweepOrphanedStores`.
<!-- parity:end -->
