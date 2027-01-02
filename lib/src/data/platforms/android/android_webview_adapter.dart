import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the Android host answers.
const String androidWebViewChannelName = 'dev.zuraffa.webview/android';

/// What the Android `WebView` adapter supports.
PlatformCapabilities androidWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'android',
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
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: true,
      supportsCapture: true,
      supportsInterception: true,
      supportsFileAccess: true,
      notes:
          'The Android host serves navigation, page info, storage '
          'enumeration, the interactive delegates, web-auth, printing, find, '
          'web messages, proxy, credentials, the localhost server, tracing, '
          'web archives, media capture, passkeys, web notifications and the '
          'embedding input surface, including respondToNavigation navigation-policy '
          'decisions, SSL/client-certificate/Safe-Browsing challenges and popup retention. '
          'Capture requires the page bridge '
          '(bridgeEnabled). Saved web archives are MHTML (multipart/related), '
          'not the webarchive plist (application/x-webarchive) the Apple '
          'hosts return. Service-worker registration is a platform rule: '
          'Android\'s public WebView API cannot enumerate or unregister them. '
          'Print-job listing and cancellation are a platform rule too: no '
          'public API exposes the OS print queue. The context-menu request '
          'delegate (respondToContextMenu) remains unserved; app-defined '
          'context-menu entries are served.',
    );

/// Builds the Android adapter over its method channel.
WebViewPlatformPort createAndroidWebViewAdapter({
  MethodChannel? channel,
  Duration timeout = const Duration(seconds: 10),
}) => HostWebViewAdapter(
  MethodChannelWebViewContentHost(
    channel: channel ?? const MethodChannel(androidWebViewChannelName),
    capabilities: androidWebViewCapabilities(),
    timeout: timeout,
  ),
);
