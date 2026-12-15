# Platform parity

`zuraffa_webview` has one port contract, `WebViewPlatformPort`, and every
platform adapter either implements an operation or refuses it with the typed
`webview.unsupported` failure before any platform call. The contract suite in
`test/data/platforms/**` asserts descriptor/behavior agreement per adapter, and
`test/architecture/port_parity_test.dart` forces a new port operation into the
matrix.

This file is generated from the platform descriptors by
`test/architecture/platform_parity_doc_test.dart`; edit the descriptors, not
the section below.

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
| `goToHistoryEntry` | yes | no | no | no | yes | yes |
| `readWebHistory` | yes | no | no | no | yes | yes |
| `reloadFromOrigin` | yes | no | no | no | no | yes |
| `readPageInfo` | yes | no | no | no | yes | yes |
| `setProxy` | yes | no | no | no | no | no |
| `readProxy` | yes | no | no | no | no | no |
| `clearProxy` | yes | no | no | no | no | no |
| `storeCredentials` | yes | no | no | no | no | no |
| `readCredentials` | yes | no | no | no | no | no |
| `deleteCredentials` | yes | no | no | no | no | no |
| `startLocalhostServer` | yes | no | no | no | no | no |
| `stopLocalhostServer` | yes | no | no | no | no | no |
| `listServiceWorkers` | yes | no | no | no | no | no |
| `unregisterServiceWorker` | yes | no | no | no | no | no |
| `configureTracing` | yes | no | no | no | no | no |
| `startTracing` | yes | no | no | no | no | no |
| `stopTracing` | yes | no | no | no | no | no |
| `startWebAuthSession` | yes | no | no | no | no | no |
| `listPrintJobs` | yes | no | no | no | no | no |
| `cancelPrintJob` | yes | no | no | no | no | no |
| `injectStyle` | yes | yes | yes | no | no | no |
| `injectJavaScript` | yes | yes | yes | no | no | no |
| `addUserScriptGroup` | yes | yes | yes | no | no | no |
| `removeUserScriptGroup` | yes | yes | yes | no | no | no |
| `listStorageOrigins` | yes | no | no | no | no | no |
| `readOriginStorage` | yes | no | no | no | no | no |
| `deleteOriginStorage` | yes | no | no | no | no | no |
| `deleteAllStorage` | yes | no | no | no | no | no |
| `createWebMessageChannel` | yes | no | no | no | no | no |
| `postWebMessage` | yes | no | no | no | no | no |
| `closeWebMessageChannel` | yes | no | no | no | no | no |
| `setPullToRefresh` | yes | no | no | no | no | no |
| `takeDroppedFiles` | yes | no | no | no | no | no |
| `setContextMenuEntries` | no | no | no | no | no | no |
| `reportViewSize` | yes | no | no | no | no | no |
| `insertText` | yes | no | no | no | no | no |
| `respondToPasskey` | yes | no | no | no | no | no |
| `respondToAuthChallenge` | yes | no | no | no | no | no |
| `respondToNotificationPermission` | yes | no | no | no | no | no |
| `respondToJavaScriptDialog` | yes | no | no | no | no | no |
| `respondToPermission` | yes | no | no | no | no | no |
| `respondToWindow` | yes | no | no | no | no | no |
| `respondToFileChooser` | yes | no | no | no | no | no |
| `respondToDownload` | yes | no | no | no | no | no |
| `respondToContextMenu` | yes | no | no | no | no | no |
| `addContentBlockerRules` | yes | no | no | no | no | no |
| `removeContentBlockerRules` | yes | no | no | no | no | no |
| `showNotification` | yes | no | no | no | no | no |
| `printPage` | yes | no | no | no | no | no |
| `createPdf` | yes | no | no | no | no | no |
| `captureScreenshot` | yes | no | no | no | no | no |
| `saveWebArchive` | yes | no | no | no | no | no |
| `openWebArchive` | yes | no | no | no | no | no |
| `findInPage` | yes | no | no | no | no | no |
| `findNext` | yes | no | no | no | no | no |
| `findPrevious` | yes | no | no | no | no | no |
| `clearFind` | yes | no | no | no | no | no |
| `stopMediaCapture` | yes | no | no | no | no | no |
| `readEffectiveSettings` | no | no | no | no | no | no |

## Platform differences

A missing operation is a typed refusal (`webview.unsupported`), never a silent no-op. The reason for each platform's omissions lives in its descriptor `notes` and is repeated here.

### macOS
> Context menu entries are not served by the macOS host; every other port operation is.

Not declared: `setContextMenuEntries`, `readEffectiveSettings`.

### iOS
> The iOS host does not serve history or page-info operations.

Not declared: `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`.

### Android
> The Android host does not serve history or page-info operations. Capture requires the page bridge (bridgeEnabled).

Not declared: `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`.

### Web
> The Web adapter is an iframe: cross-origin pages are opaque.

Not declared: `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`.

### Windows
> Cookie reads and writes are not exposed by the WebView2 wrapper; only clearing is. History is recorded from the navigation stream, so repeated URLs resolve to the nearest entry. Page progress is derived (1 loaded, 0 loading). Storage is served through script evaluation.

Not declared: `setInterceptionRules`, `userScripts`, `setCookie`, `readCookies`, `createHeadlessView`, `deleteCookie`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `reloadFromOrigin`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`.

### Linux
> The WebKitGTK host runs headless; the embedded widget surface is not wired yet. Capture and interception are not implemented. supportZoom and mixedContentMode are not applied.

Not declared: `setInterceptionRules`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `openBrowser`, `closeBrowser`, `setProxy`, `readProxy`, `clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, `startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, `unregisterServiceWorker`, `configureTracing`, `startTracing`, `stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, `injectStyle`, `injectJavaScript`, `addUserScriptGroup`, `removeUserScriptGroup`, `listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, `createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel`, `setPullToRefresh`, `takeDroppedFiles`, `setContextMenuEntries`, `reportViewSize`, `insertText`, `respondToPasskey`, `respondToAuthChallenge`, `respondToNotificationPermission`, `respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, `respondToFileChooser`, `respondToDownload`, `respondToContextMenu`, `addContentBlockerRules`, `removeContentBlockerRules`, `showNotification`, `printPage`, `createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, `findInPage`, `findNext`, `findPrevious`, `clearFind`, `stopMediaCapture`, `readEffectiveSettings`.
<!-- parity:end -->
