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
PlatformCapabilities linuxWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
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
          'The WebKitGTK host runs headless; the embedded widget surface is '
          'not wired yet (planned parity milestone: embed the widget). '
          'Capture and interception are not implemented (planned parity '
          'milestone). supportZoom and mixedContentMode are not applied. The '
          'remaining not-declared operations are WebKitGTK/platform '
          'limitations or the planned milestones above; see the Not declared '
          'list.',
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
