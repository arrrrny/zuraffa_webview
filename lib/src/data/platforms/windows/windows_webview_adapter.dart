import 'package:flutter/services.dart';

import '../../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../../domain/ports/webview_platform_port.dart';
import '../channel/method_channel_webview_content_host.dart';
import '../host_webview_adapter.dart';

/// The method channel the iOS host answers.
const String windowsWebViewChannelName = 'dev.zuraffa.webview/windows';

/// What the Windows native host serves.
///
/// `windows/zuraffa_webview_plugin.cpp` is still the `flutter create` template:
/// it answers only the Pigeon `getPlatformVersion` demo, not this WebView
/// channel. The descriptor therefore declares no operation until the host
/// implements the invoke envelope.
PlatformCapabilities windowsWebViewCapabilities() =>
    PlatformCapabilities.fromTrusted(
      platform: 'windows',
      supportedOperations: const [],
      supportsEmbedded: false,
      supportsHeadless: false,
      supportsBrowser: false,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: false,
      supportsFileAccess: false,
      notes:
          'The Windows native host does not implement the WebView channel yet.',
    );

/// Builds the iOS adapter over its method channel.
WebViewPlatformPort createWindowsWebViewAdapter({MethodChannel? channel}) =>
    HostWebViewAdapter(
      MethodChannelWebViewContentHost(
        channel: channel ?? const MethodChannel(windowsWebViewChannelName),
        capabilities: windowsWebViewCapabilities(),
      ),
    );
