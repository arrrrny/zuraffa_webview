import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../../datasources/injection_content_resolver.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the macOS host answers.
const String macosWebViewChannelName = 'dev.zuraffa.webview/macos';

/// What the macOS `WKWebView` adapter supports.
PlatformCapabilities macosWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'macos',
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
        'listStorageOrigins',
        'readOriginStorage',
        'deleteOriginStorage',
        'deleteAllStorage',
        'goToHistoryEntry',
        'readWebHistory',
        'reloadFromOrigin',
        'readPageInfo',
        'applySettings',
        'createWebMessageChannel',
        'postWebMessage',
        'closeWebMessageChannel',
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
      ],
      supportsEmbedded: true,
      supportsHeadless: true,
      supportsBrowser: true,
      supportsBridge: true,
      supportsCapture: true,
      supportsInterception: true,
      supportsFileAccess: true,
      notes: null,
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
