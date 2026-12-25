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
| `respondToNavigation` | yes | yes | no | no | no | no |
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
> The Android host serves navigation, page info, storage enumeration, the interactive delegates, web-auth, printing, find, web messages, proxy, credentials, the localhost server, tracing, web archives, media capture, passkeys, web notifications and the embedding input surface. Capture requires the page bridge (bridgeEnabled). Saved web archives are MHTML (multipart/related), not the webarchive plist (application/x-webarchive) the Apple hosts return. Service-worker registration is a platform rule: Android's public WebView API cannot enumerate or unregister them. Print-job listing and cancellation are a platform rule too: no public API exposes the OS print queue. The context-menu request delegate (respondToContextMenu) remains unserved; app-defined context-menu entries are served.

Not declared: `listServiceWorkers`, `unregisterServiceWorker`, `listPrintJobs`, `cancelPrintJob`, `respondToNavigation`, `respondToContextMenu`, `sweepOrphanedStores`.

### Web
> The Web adapter is an iframe: cross-origin pages are opaque under the browser Same-Origin Policy, so cross-origin operations are PERMANENTLY unservable and are not declared (they answer `webview.unsupported`): settings/scripts/interception, headless creation, capture/bridge, history, proxy, credentials, localhost server, service workers, tracing, web-auth, printing, injection, storage enumeration, web messages, pull-to-refresh, dropped files, context menu, view size, text insertion, every respond/permission/window/navigation/file-chooser/download/context-menu delegate, content blockers, notifications, printing/PDF/screenshot/archives, find, media capture and effective-settings reads in the cross-origin case. Same-origin in-page operations the DOM can perform remain declared. Planned parity: none scheduled for cross-origin iframe operations — permanent browser limitations, not planned work.

Not declared: `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`, `sweepOrphanedStores`.

### Windows
> Cookie reads and writes are not exposed by the webview_windows 0.4.0 wrapper (it exposes no CookieManager/CoreWebView2Controller cookie surface); only clearing is, and cookie read/write/delete are not declared (current wrapper limitation). Headless creation and bridge/capture are likewise not exposed by the wrapper and are not declared. History is recorded from the navigation stream, so repeated URLs resolve to the nearest entry. Page progress is derived (1 loaded, 0 loading). Storage is served through script evaluation. These are formally scoped as the exact OS/wrapper limitation documented here so this file is authoritative; they would become planned parity only if a wrapper version exposes the WebView2 APIs.

Not declared: `setInterceptionRules`, `userScripts`, `setCookie`, `readCookies`, `createHeadlessView`, `deleteCookie`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `reloadFromOrigin`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`, `sweepOrphanedStores`.

### Linux
> The WebKitGTK host runs headless; the embedded widget surface is not wired yet (planned parity milestone: embed the widget). Capture and interception are not implemented (planned parity milestone). supportZoom and mixedContentMode are not applied. The remaining not-declared operations are WebKitGTK/platform limitations or the planned milestones above; see the Not declared list.

Not declared: `setInterceptionRules`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `openBrowser`, `closeBrowser`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToNavigation`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`, `sweepOrphanedStores`.
<!-- parity:end -->
