import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../../datasources/injection_content_resolver.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the macOS host answers.
const String macosWebViewChannelName = 'dev.zuraffa.webview/macos';

/// What the macOS `WKWebView` adapter supports.
///
/// The proxy is the process-wide WebKit CONNECT endpoint: proxy credentials,
/// bypass lists, TLS proxy legs and per-profile routes cannot be honored and
/// are refused with `webview.unsupported` (issue 181).
PlatformCapabilities macosWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'macos',
      supportedOperations: const [
        'createView',
        'createHeadlessView',
        'disposeView',
        'readNavigationState',
        'loadRequest',
        'reload',
        'stopLoading',
        'goBack',
        'goForward',
        'listStorageOrigins',
        'readOriginStorage',
        'deleteOriginStorage',
        'deleteAllStorage',
        'goToHistoryEntry',
        'readWebHistory',
        'reloadFromOrigin',
        'readPageInfo',
        'evaluateJavaScript',
        'applySettings',
        'addUserScript',
        'removeUserScript',
        'injectStyle',
        'injectJavaScript',
        'addUserScriptGroup',
        'removeUserScriptGroup',
        'userScripts',
        'setCookie',
        'readCookies',
        'clearCookies',
        'deleteCookie',
        'writeStorage',
        'readStorage',
        'clearStorage',
        'setInterceptionRules',
        'startCapture',
        'stopCapture',
        'readCapturedExchanges',
        'registerBridgeHandler',
        'unregisterBridgeHandler',
        'sendBridgeMessage',
        'openBrowser',
        'closeBrowser',
        'createWebMessageChannel',
        'postWebMessage',
        'closeWebMessageChannel',
        'setProxy',
        'readProxy',
        'clearProxy',
        'storeCredentials',
        'readCredentials',
        'deleteCredentials',
        'startLocalhostServer',
        'stopLocalhostServer',
        'listServiceWorkers',
        'unregisterServiceWorker',
        'configureTracing',
        'startTracing',
        'stopTracing',
        'startWebAuthSession',
        'listPrintJobs',
        'cancelPrintJob',
        'respondToPasskey',
        'respondToAuthChallenge',
        'respondToNotificationPermission',
        'respondToJavaScriptDialog',
        'respondToPermission',
        'respondToWindow',
        'respondToNavigation',
        'respondToFileChooser',
        'respondToDownload',
        'respondToContextMenu',
        'addContentBlockerRules',
        'removeContentBlockerRules',
        'showNotification',
        'setPullToRefresh',
        'takeDroppedFiles',
        'reportViewSize',
        'insertText',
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
        'setContextMenuEntries',
        'readEffectiveSettings',
        'sweepOrphanedStores',
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: true,
      supportsCapture: true,
      supportsInterception: true,
      supportsFileAccess: true,
    );

/// Builds the macOS adapter over its method channel.
///
/// The channel is injectable so tests can answer it on the VM without any
/// native code; production uses [macosWebViewChannelName]. The injection
/// resolver is injectable too: URL-sourced injections need the host application
/// to supply the fetcher it trusts.
WebViewPlatformPort createMacosWebViewAdapter({
  MethodChannel? channel,
  InjectionContentResolver? injectionResolver,
}) => HostWebViewAdapter(
  MethodChannelWebViewContentHost(
    channel: channel ?? const MethodChannel(macosWebViewChannelName),
    capabilities: macosWebViewCapabilities(),
  ),
  injectionResolver: injectionResolver,
);
