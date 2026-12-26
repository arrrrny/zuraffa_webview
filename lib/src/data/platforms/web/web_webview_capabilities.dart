import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';

/// What the iframe-backed Web adapter serves.
///
/// This file stays free of `dart:js_interop` so the descriptor can be read and
/// tested on the VM as well as in the browser.
PlatformCapabilities
webWebViewCapabilities() => PlatformCapabilities.fromTrusted(
  platform: 'web',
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
    'setCookie',
    'readCookies',
    'clearCookies',
    'deleteCookie',
    'writeStorage',
    'readStorage',
    'clearStorage',
    'sendBridgeMessage',
    'openBrowser',
    'closeBrowser',
  ],
  supportsEmbedded: true,
  supportsHeadless: false,
  supportsBrowser: true,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes:
      'Planned parity (the DOM can serve these; the gap is adapter wiring): '
      '`injectStyle`, `injectJavaScript` (document-end injection via '
      'evaluateJavaScript/style elements; document-start needs a content-script '
      'layer the iframe adapter does not have), `showNotification` (the '
      'Notification API once permission is granted), `printPage` (window.print '
      'for the top-level document; per-frame and per-job settings are not '
      'exposed by the DOM), `takeDroppedFiles` (drag-drop events the adapter '
      'could ingest). Permanent platform limits (no public browser API): '
      '`setInterceptionRules`, `applySettings`, `addUserScript`, '
      '`removeUserScript`, `userScripts`, `addUserScriptGroup`, '
      '`removeUserScriptGroup`, `createHeadlessView`, `startCapture`, '
      '`stopCapture`, `readCapturedExchanges`, `registerBridgeHandler`, '
      '`unregisterBridgeHandler`, `createWebMessageChannel`, '
      '`postWebMessage`, `closeWebMessageChannel`, `goToHistoryEntry`, '
      '`readWebHistory`, '
      '`reloadFromOrigin`, `readPageInfo`, `setProxy`, `readProxy`, '
      '`clearProxy`, `storeCredentials`, `readCredentials`, `deleteCredentials`, '
      '`startLocalhostServer`, `stopLocalhostServer`, `listServiceWorkers`, '
      '`unregisterServiceWorker`, `configureTracing`, `startTracing`, '
      '`stopTracing`, `startWebAuthSession`, `listPrintJobs`, `cancelPrintJob`, '
      '`createPdf`, `captureScreenshot`, `saveWebArchive`, `openWebArchive`, '
      '`findInPage`, `findNext`, `findPrevious`, `clearFind`, '
      '`stopMediaCapture`, `setPullToRefresh`, `setContextMenuEntries`, '
      '`reportViewSize`, `insertText`, `respondToPasskey`, '
      '`respondToAuthChallenge`, `respondToNotificationPermission`, '
      '`respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, '
      '`respondToNavigation`, `respondToFileChooser`, `respondToDownload`, '
      '`respondToContextMenu`, `addContentBlockerRules`, '
      '`removeContentBlockerRules`, `listStorageOrigins`, '
      '`readOriginStorage`, `deleteOriginStorage`, `deleteAllStorage`, '
      '`readEffectiveSettings`, `sweepOrphanedStores` — no DOM API for network '
      'interception, WebView settings, user scripts, headless views, network '
      'capture, bridge-handler registration, history enumeration/navigation, '
      'cache-bypassing reload, an atomic page snapshot with secure-content '
      'state, proxy, credential stores, localhost servers, service-worker '
      'enumeration, tracing, web-auth sessions, print queues, script groups, '
      'origin-scoped storage, web-message channels, pull-to-refresh, app '
      'context-menu entries, view-size reporting, focused-element text '
      'insertion with IME commit, native delegates, content blockers, PDF, '
      'screenshots, web archives, find-in-page, media capture, '
      'effective-settings snapshots, or orphaned-store sweeps. The Web adapter '
      'is an iframe: cross-origin pages are opaque.',
);
