import '../../../domain/ports/webview_platform_port.dart';
import '../host_webview_adapter.dart';
import 'webview_windows_content_host.dart';

export 'webview_windows_content_host.dart' show windowsWebViewCapabilities;

/// Builds the Windows adapter over the WebView2-backed host.
///
/// The host wraps the `webview_windows` plugin, so the Windows implementation
/// is Dart plus that package's own native code - this repository's
/// `windows/` scaffold is not involved.
WebViewPlatformPort createWindowsWebViewAdapter({
  WebviewWindowsContentHost? host,
}) => HostWebViewAdapter(host ?? WebviewWindowsContentHost());
