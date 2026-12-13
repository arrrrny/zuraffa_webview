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
        'loadRequest',
        'reload',
        'stopLoading',
        'goBack',
        'goForward',
        'readNavigationState',
        'disposeView',
        'loadHtml',
        'evaluateJavaScript',
        'setCookie',
        'readCookies',
        'deleteCookie',
        'clearCookies',
        'writeStorage',
        'readStorage',
        'clearStorage',
        'sendBridgeMessage',
        'applySettings',
        'addUserScript',
        'removeUserScript',
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: true,
      supportsFileAccess: true,
      notes: null,
    );

/// Builds the iOS adapter over its method channel.
WebViewPlatformPort createAndroidWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(androidWebViewChannelName),
        capabilities: androidWebViewCapabilities(),
      ),
    );
