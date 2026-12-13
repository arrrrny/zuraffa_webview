import '../../../domain/ports/webview_platform_port.dart';
import '../host_webview_adapter.dart';
import 'webview_cef_content_host.dart';

export 'webview_cef_content_host.dart' show linuxWebViewCapabilities;

/// Builds the Linux adapter over the CEF-backed host.
///
/// The host wraps the `webview_cef` plugin, so the Linux implementation is Dart
/// plus that package's own native code - this repository's `linux/` scaffold is
/// not involved.
WebViewPlatformPort createLinuxWebViewAdapter({WebviewCefContentHost? host}) =>
    HostWebViewAdapter(host ?? WebviewCefContentHost());
