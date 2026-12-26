part of 'webview_windows_content_host.dart';

/// What the WebView2 host serves.
///
/// Every declared operation is implemented by the host; an operation the
/// wrapper cannot serve is absent and the adapter answers
/// `webview.unsupported`.
PlatformCapabilities
windowsWebViewCapabilities() => PlatformCapabilities.fromTrusted(
  platform: 'windows',
  supportedOperations: const [
    'createView',
    'disposeView',
    'readNavigationState',
    'loadRequest',
    'reload',
    'stopLoading',
    'goBack',
    'goForward',
    'evaluateJavaScript',
    'writeStorage',
    'readStorage',
    'clearStorage',
    'clearCookies',
    'openBrowser',
    'closeBrowser',
    'applySettings',
    'addUserScript',
    'removeUserScript',
    'sendBridgeMessage',
    'goToHistoryEntry',
    'readWebHistory',
    'readPageInfo',
  ],
  supportsEmbedded: true,
  supportsHeadless: false,
  supportsBrowser: true,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes:
      'Planned parity (WebView2 can serve these; the webview_windows wrapper '
      'does not expose them, or the host must implement them): `setCookie`, '
      '`readCookies`, `deleteCookie` (the wrapper exposes no cookie-manager '
      'read/write, only clearing — cookie reads and writes are not exposed by '
      'the WebView2 wrapper; only clearing is; WebView2 itself has the cookie '
      'manager), `setInterceptionRules` (WebView2 WebResourceRequested; the '
      'wrapper does not expose interception), `startCapture`, `stopCapture`, '
      '`readCapturedExchanges` (WebView2 network-response handling; the '
      'wrapper does not expose capture), `registerBridgeHandler`, '
      '`unregisterBridgeHandler` (WebView2 WebMessageReceived; the wrapper '
      'exposes sendBridgeMessage but not handler registration), `userScripts`, '
      '`addUserScriptGroup`, `removeUserScriptGroup` (WebView2 '
      'AddScriptToExecuteOnDocumentCreated; the wrapper exposes '
      'add/removeUserScript but not groups), `injectStyle`, `injectJavaScript` '
      '(WebView2 injection-time scripts; the wrapper does not expose the '
      'injection-time API), `reloadFromOrigin` (the wrapper exposes no '
      'cache-bypassing reload; WebView2 supports it), `setProxy`, `readProxy`, '
      '`clearProxy` (WebView2 settings proxy; the wrapper does not expose it), '
      '`startLocalhostServer`, `stopLocalhostServer` (an embedded host server; '
      'host work), `createWebMessageChannel`, `postWebMessage`, '
      '`closeWebMessageChannel` (WebView2 web messages; the wrapper exposes no '
      'channel objects), `readEffectiveSettings` (a WebView2 settings snapshot; '
      'the wrapper does not expose it), `showNotification` (a host notifier; '
      'host work), `printPage`, `createPdf`, `captureScreenshot`, `findInPage`, '
      '`findNext`, `findPrevious`, `clearFind`, `insertText` (WebView2 '
      'printing/PDF/screenshot/find/text-insertion; the wrapper does not expose '
      'them), `configureTracing`, `startTracing`, `stopTracing` (WebView2 '
      'tracing via its devtools interface; the wrapper does not expose it), '
      '`startWebAuthSession` (the host runs the WebAuthn flow and answers the '
      'callback scheme; host work), `respondToPasskey`, '
      '`respondToAuthChallenge`, `respondToNotificationPermission`, '
      '`respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, '
      '`respondToNavigation`, `respondToFileChooser`, `respondToDownload`, '
      '`respondToContextMenu` (WebView2 emits these events and can be answered; '
      'the wrapper does not expose the responder surface), `takeDroppedFiles` '
      '(WebView2 drag-drop; the wrapper does not expose ingestion), '
      '`setContextMenuEntries` (WebView2 context-menu definition; the wrapper '
      'does not expose it), `reportViewSize` (embedded-view size reporting; '
      'wrapper/host wiring). History is recorded from the navigation stream, '
      'so repeated URLs resolve to the nearest entry; page progress is derived '
      '(1 loaded, 0 loading); storage is served through script evaluation. '
      'Permanent platform limits (no public WebView2 API): `createHeadlessView` '
      '(no headless host in the wrapper/platform), `listServiceWorkers`, '
      '`unregisterServiceWorker` (no public service-worker enumeration), '
      '`storeCredentials`, `readCredentials`, `deleteCredentials` (no '
      'credential-store API), `listPrintJobs`, `cancelPrintJob` (no print-queue '
      'API), `addContentBlockerRules`, `removeContentBlockerRules` (no '
      'content-blocker API), `stopMediaCapture` (no media-capture pipeline in '
      'the wrapper), `setPullToRefresh` (no native refresh gesture on desktop), '
      '`saveWebArchive`, `openWebArchive` (no web-archive API), '
      '`sweepOrphanedStores` (no OS profile-store sweep API), '
      '`listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, '
      '`deleteAllStorage` (no per-origin storage enumeration).',
);
