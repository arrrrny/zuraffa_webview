import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the iOS host answers.
const String iosWebViewChannelName = 'dev.zuraffa.webview/ios';

/// What the iOS `WKWebView` adapter supports.
PlatformCapabilities iosWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'ios',
      supportedOperations: const [
        'createView',
        'loadRequest',
        'reload',
        'stopLoading',
        'goBack',
        'goForward',
        'readNavigationState',
        'disposeView',
        'evaluateJavaScript',
        'setCookie',
        'readCookies',
        'deleteCookie',
        'writeStorage',
        'readStorage',
        'clearStorage',
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: true,
      supportsCapture: false,
      supportsInterception: true,
      supportsFileAccess: true,
      notes: null,
    );

/// Builds the iOS adapter over its method channel.
WebViewPlatformPort createIosWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(iosWebViewChannelName),
        capabilities: iosWebViewCapabilities(),
      ),
    );
