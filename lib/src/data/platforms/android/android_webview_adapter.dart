import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the iOS host answers.
const String androidWebViewChannelName = 'dev.zuraffa.webview/android';

/// What the iOS `WKWebView` adapter supports.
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
        'sendBridgeMessage',
        'openBrowser',
        'closeBrowser',
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: true,
      supportsFileAccess: true,
      notes:
          'The Android host does not serve capture, bridge registration, '
          'history, or page-info operations.',
    );

/// Builds the iOS adapter over its method channel.
WebViewPlatformPort createAndroidWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(androidWebViewChannelName),
        capabilities: androidWebViewCapabilities(),
      ),
    );
