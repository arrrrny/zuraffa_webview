/// Every capability-gated operation of `WebViewPlatformPort`, in the order the
/// port declares them.
///
/// `eventsOf` is a stream accessor, not an operation; `capabilities` and
/// `platform` are descriptor getters. All three are listed as non-operations by
/// the port parity test in `test/architecture/port_parity_test.dart`.
const List<String> portOperations = [
  'readNavigationState',
  'loadRequest',
  'reload',
  'stopLoading',
  'goBack',
  'goForward',
  'disposeView',
  'createView',
  'evaluateJavaScript',
  'setInterceptionRules',
  'applySettings',
  'addUserScript',
  'removeUserScript',
  'userScripts',
  'setCookie',
  'readCookies',
  'writeStorage',
  'readStorage',
  'clearStorage',
  'createHeadlessView',
  'clearCookies',
  'deleteCookie',
  'startCapture',
  'stopCapture',
  'readCapturedExchanges',
  'registerBridgeHandler',
  'unregisterBridgeHandler',
  'sendBridgeMessage',
  'openBrowser',
  'closeBrowser',
  'goToHistoryEntry',
  'readWebHistory',
  'reloadFromOrigin',
  'readPageInfo',
  'injectStyle',
  'injectJavaScript',
  'addUserScriptGroup',
  'removeUserScriptGroup',
  'listStorageOrigins',
  'readOriginStorage',
  'deleteOriginStorage',
  'deleteAllStorage',
  'createWebMessageChannel',
  'postWebMessage',
  'closeWebMessageChannel',
  'setPullToRefresh',
  'takeDroppedFiles',
  'setContextMenuEntries',
  'reportViewSize',
  'insertText',
  'respondToPasskey',
  'respondToAuthChallenge',
  'respondToNotificationPermission',
  'respondToJavaScriptDialog',
  'respondToPermission',
  'respondToWindow',
  'respondToFileChooser',
  'respondToDownload',
  'respondToContextMenu',
  'addContentBlockerRules',
  'removeContentBlockerRules',
  'printPage',
  'createPdf',
  'captureScreenshot',
  'saveWebArchive',
  'openWebArchive',
  'findInPage',
  'findNext',
  'findPrevious',
  'clearFind',
  'stopMediaCapture',
];

/// Port members that are not capability-gated operations.
const Set<String> nonOperationPortMembers = {
  'eventsOf',
  'webMessagesOf',
  'capabilities',
  'platform',
};

/// Host operations a descriptor may name although the port does not declare
/// them directly.
///
/// A descriptor describes its content host, and the port can route to a host
/// operation under another name: `loadRequest` dispatches an html load to
/// `loadHtml`, which the Linux native registry serves.
const Set<String> hostRoutedOperations = {'loadHtml'};
