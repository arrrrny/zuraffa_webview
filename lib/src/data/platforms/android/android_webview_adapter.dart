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
        'setInterceptionRules',
        'startCapture',
        'stopCapture',
        'readCapturedExchanges',
        'registerBridgeHandler',
        'unregisterBridgeHandler',
        'sendBridgeMessage',
        'openBrowser',
        'closeBrowser',
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: true,
      supportsCapture: true,
      supportsInterception: true,
      supportsFileAccess: true,
      notes:
          'The Android host does not serve history or page-info operations. '
          'Capture requires the page bridge (bridgeEnabled).',
    );

/// Builds the Android adapter over its method channel.
WebViewPlatformPort createAndroidWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(androidWebViewChannelName),
        capabilities: androidWebViewCapabilities(),
      ),
    );
