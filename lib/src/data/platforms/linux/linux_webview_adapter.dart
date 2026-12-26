import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the Linux host answers.
const String linuxWebViewChannelName = 'dev.zuraffa.webview/linux';

/// What the Linux `WebKitGTK` host serves.
///
/// Every declared operation is answered by
/// `linux/webview_host.cc`; the native host returns a typed
/// `webview.unsupported` failure when WebKitGTK cannot be initialized.
PlatformCapabilities
linuxWebViewCapabilities() => PlatformCapabilities.fromTrusted(
  platform: 'linux',
  supportedOperations: const [
    'createView',
    'disposeView',
    'loadRequest',
    'loadHtml',
    'reload',
    'stopLoading',
    'goBack',
    'goForward',
    'evaluateJavaScript',
    'readNavigationState',
    'setCookie',
    'readCookies',
    'deleteCookie',
    'clearCookies',
    'writeStorage',
    'readStorage',
    'clearStorage',
    'goToHistoryEntry',
    'readWebHistory',
    'reloadFromOrigin',
    'readPageInfo',
    'addUserScript',
    'removeUserScript',
    'applySettings',
    'sendBridgeMessage',
  ],
  supportsEmbedded: false,
  supportsHeadless: true,
  supportsBrowser: true,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes:
      'Planned parity (WebKitGTK exposes the API/signal/mechanism; the host '
      'does not wire it): `registerBridgeHandler`, '
      '`unregisterBridgeHandler` (script message handlers), `injectStyle`, '
      '`injectJavaScript` (execute_script/DOM injection), '
      '`addUserScriptGroup`, `removeUserScriptGroup` (script-manager groups '
      'over the registered scripts), `startLocalhostServer`, '
      '`stopLocalhostServer` (an embedded host server; host work), '
      '`createWebMessageChannel`, `postWebMessage`, `closeWebMessageChannel` '
      '(script message handlers modeled as channels; host work), '
      '`takeDroppedFiles` (drag-drop signals), `setContextMenuEntries` '
      '(context-menu signals), `respondToNotificationPermission`, '
      '`respondToJavaScriptDialog`, `respondToPermission`, `respondToWindow`, '
      '`respondToNavigation`, `respondToFileChooser`, `respondToDownload`, '
      '`respondToContextMenu` (WebKitGTK emits these signals; the host does '
      'not wire the responders), `openBrowser`, `closeBrowser` (launch a '
      'browser; host work), `readEffectiveSettings` (WebKitGTK settings '
      'getters; host wiring). Permanent platform limits (no public WebKitGTK '
      'API): `setInterceptionRules` (no public network-interception API), '
      '`userScripts` (no API to enumerate injected scripts), '
      '`createHeadlessView` (the Linux host is already headless; there is no '
      'separate headless mode), `startCapture`, `stopCapture`, '
      '`readCapturedExchanges` (no network-capture API), `setProxy`, '
      '`readProxy`, `clearProxy` (no per-host proxy API; the host honors the '
      'system proxy), `storeCredentials`, `readCredentials`, '
      '`deleteCredentials` (no credential-store API), `listServiceWorkers`, '
      '`unregisterServiceWorker` (no public service-worker enumeration), '
      '`configureTracing`, `startTracing`, `stopTracing` (no public tracing '
      'API), `startWebAuthSession` (no host web-auth session; WebAuthn is '
      'page-driven), `listPrintJobs`, `cancelPrintJob` (no print-queue API), '
      '`listStorageOrigins`, `readOriginStorage`, `deleteOriginStorage`, '
      '`deleteAllStorage` (no per-origin storage enumeration), '
      '`setPullToRefresh` (no native refresh gesture), `reportViewSize` (no '
      'embedded widget surface; supportsEmbedded is false), `insertText` (no '
      'API inserts text into the focused element with IME-commit semantics), '
      '`respondToPasskey` (no host passkey-ceremony signal; WebAuthn is '
      'page-driven), `respondToAuthChallenge` (no safe-browsing challenge '
      'signal), `showNotification` (no host notification API in the embedded '
      'engine), `printPage`, `createPdf`, `captureScreenshot`, '
      '`saveWebArchive`, `openWebArchive` (no public print/PDF/screenshot/'
      'web-archive API), `findInPage`, `findNext`, `findPrevious`, '
      '`clearFind` (no JS API to drive find-in-page), `stopMediaCapture` (no '
      'media-capture pipeline), `addContentBlockerRules`, '
      '`removeContentBlockerRules` (no content-blocker API), '
      '`sweepOrphanedStores` (no OS profile-store sweep API). The WebKitGTK '
      'host runs headless; the embedded widget surface is not wired yet. '
      'supportZoom and mixedContentMode are not applied.',
);

/// Builds the Linux adapter over its method channel.
WebViewPlatformPort createLinuxWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(linuxWebViewChannelName),
        capabilities: linuxWebViewCapabilities(),
        decodesTaggedJson: true,
      ),
    );
