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
| `readNavigationState` | yes | yes | yes | yes | yes | no |
| `loadRequest` | yes | yes | yes | yes | yes | no |
| `reload` | yes | yes | yes | yes | yes | no |
| `stopLoading` | yes | yes | yes | yes | yes | no |
| `goBack` | yes | yes | yes | yes | yes | no |
| `goForward` | yes | yes | yes | yes | yes | no |
| `disposeView` | yes | yes | yes | yes | yes | no |
| `createView` | yes | yes | yes | yes | yes | no |
| `evaluateJavaScript` | yes | yes | yes | yes | yes | no |
| `setInterceptionRules` | yes | yes | yes | no | no | no |
| `applySettings` | yes | yes | yes | no | no | no |
| `addUserScript` | yes | yes | yes | no | no | no |
| `removeUserScript` | yes | yes | yes | no | no | no |
| `userScripts` | yes | yes | yes | no | no | no |
| `setCookie` | yes | yes | yes | yes | no | no |
| `readCookies` | yes | yes | yes | yes | no | no |
| `writeStorage` | yes | yes | yes | yes | yes | no |
| `readStorage` | yes | yes | yes | yes | yes | no |
| `clearStorage` | yes | yes | yes | yes | yes | no |
| `createHeadlessView` | yes | yes | yes | no | no | no |
| `clearCookies` | yes | yes | yes | yes | yes | no |
| `deleteCookie` | yes | yes | yes | yes | no | no |
| `startCapture` | yes | yes | no | no | no | no |
| `stopCapture` | yes | yes | no | no | no | no |
| `readCapturedExchanges` | yes | yes | no | no | no | no |
| `registerBridgeHandler` | yes | yes | no | no | no | no |
| `unregisterBridgeHandler` | yes | yes | no | no | no | no |
| `sendBridgeMessage` | yes | yes | yes | yes | no | no |
| `openBrowser` | yes | yes | yes | yes | yes | no |
| `closeBrowser` | yes | yes | yes | yes | yes | no |
| `goToHistoryEntry` | yes | no | no | no | no | no |
| `readWebHistory` | yes | no | no | no | no | no |
| `reloadFromOrigin` | yes | no | no | no | no | no |
| `readPageInfo` | yes | no | no | no | no | no |

## Platform differences

A missing operation is a typed refusal (`webview.unsupported`), never a silent no-op. The reason for each platform's omissions lives in its descriptor `notes` and is repeated here.

### macOS
Declares every port operation.

### iOS
> The iOS host does not serve history or page-info operations.

Not declared: `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`.

### Android
> The Android host does not serve capture, bridge registration, history, or page-info operations.

Not declared: `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`.

### Web
> The Web adapter is an iframe: cross-origin pages are opaque.

Not declared: `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `createHeadlessView`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`.

### Windows
> Cookie reads and writes are not exposed by the WebView2 wrapper; storage is served through script evaluation.

Not declared: `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `setCookie`, `readCookies`, `createHeadlessView`, `deleteCookie`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `sendBridgeMessage`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`.

### Linux
> The Linux native host does not implement the WebView channel yet.

Not declared: `readNavigationState`, `loadRequest`, `reload`, `stopLoading`, `goBack`, `goForward`, `disposeView`, `createView`, `evaluateJavaScript`, `setInterceptionRules`, `applySettings`, `addUserScript`, `removeUserScript`, `userScripts`, `setCookie`, `readCookies`, `writeStorage`, `readStorage`, `clearStorage`, `createHeadlessView`, `clearCookies`, `deleteCookie`, `startCapture`, `stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, `unregisterBridgeHandler`, `sendBridgeMessage`, `openBrowser`, `closeBrowser`, `goToHistoryEntry`, `readWebHistory`, `reloadFromOrigin`, `readPageInfo`.
<!-- parity:end -->
