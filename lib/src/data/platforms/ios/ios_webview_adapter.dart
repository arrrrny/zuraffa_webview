import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the iOS host answers.
const String iosWebViewChannelName = 'dev.zuraffa.webview/ios';

/// What the iOS `WKWebView` adapter supports.
///
/// The proxy is the process-wide WebKit CONNECT endpoint: proxy credentials,
/// bypass lists, TLS proxy legs and per-profile routes cannot be honored and
/// are refused with `webview.unsupported` (issue 181).
PlatformCapabilities iosWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'ios',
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
        'listStorageOrigins',
        'readOriginStorage',
        'deleteOriginStorage',
        'deleteAllStorage',
        'setInterceptionRules',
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
        'setPullToRefresh',
        'takeDroppedFiles',
        'reportViewSize',
        'insertText',
        'respondToPasskey',
        'respondToAuthChallenge',
        'respondToNotificationPermission',
        'respondToJavaScriptDialog',
        'respondToPermission',
        'respondToWindow',
        'respondToNavigation',
        'respondToFileChooser',
        'respondToDownload',
        'addContentBlockerRules',
        'removeContentBlockerRules',
        'showNotification',
        'captureScreenshot',
        'startWebAuthSession',
        'printPage',
        'createPdf',
        'saveWebArchive',
        'openWebArchive',
        'findInPage',
        'findNext',
        'findPrevious',
        'clearFind',
        'stopMediaCapture',
        'createWebMessageChannel',
        'postWebMessage',
        'closeWebMessageChannel',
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
      notes:
          'The iOS host serves navigation, page info, storage enumeration, '
          'the interactive delegates, web-auth, printing, find, web messages, '
          'proxy (the system WebKit proxy, iOS 17+), credentials, the '
          'localhost server, service workers, tracing, web archives, media '
          'capture, passkeys, web notifications and the embedding input '
          'surface. Service-worker unregistration removes every worker '
          'registered for the scope\'s origin: WebKit files registrations '
          'per origin, not per scope. Print-job listing and cancellation are '
          'a platform rule: '
          'iOS exposes no API to enumerate or cancel the OS print queue. '
          'The context-menu request delegate (respondToContextMenu) remains '
          'unserved; app-defined context-menu entries are served.',
    );

/// Builds the iOS adapter over its method channel.
WebViewPlatformPort createIosWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(iosWebViewChannelName),
        capabilities: iosWebViewCapabilities(),
      ),
    );
