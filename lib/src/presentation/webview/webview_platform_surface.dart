import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:webview_cef/webview_cef.dart' as cef;
import 'package:webview_windows/webview_windows.dart' as windows;

import '../../data/platforms/linux/webview_cef_content_host.dart';
import '../../data/platforms/windows/webview_windows_content_host.dart';
import '../../domain/entities/web_view_handle/web_view_handle.dart';

/// The native platform-view id the Apple hosts register.
const String wkWebViewPlatformViewType = 'dev.zuraffa.webview/wkwebview';

/// The embedded surface for [handle].
///
/// Constructs real platform views, so it only runs on a device; VM tests inject
/// their own surface instead. The coverage gate excludes this file for that
/// reason.
Widget platformWebViewSurface(WebViewHandle handle) {
  if (kIsWeb) {
    return const Text('Embedded WebView is not available on Web yet');
  }
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return UiKitView(
        viewType: wkWebViewPlatformViewType,
        creationParams: {'webViewId': handle.id},
        creationParamsCodec: const StandardMessageCodec(),
      );
    case TargetPlatform.android:
      return AndroidView(
        viewType: wkWebViewPlatformViewType,
        creationParams: {'webViewId': handle.id},
        creationParamsCodec: const StandardMessageCodec(),
      );
    case TargetPlatform.macOS:
      return AppKitView(
        viewType: wkWebViewPlatformViewType,
        creationParams: {'webViewId': handle.id},
        creationParamsCodec: const StandardMessageCodec(),
      );
    case TargetPlatform.windows:
      final controller = WebviewWindowsContentHost.controllerFor(handle.id);
      if (controller == null) {
        return const Text('Embedded WebView is not ready on Windows');
      }
      return windows.Webview(controller);
    case TargetPlatform.linux:
      final controller = WebviewCefContentHost.controllerFor(handle.id);
      if (controller == null) {
        return const Text('Embedded WebView is not ready on Linux');
      }
      return cef.WebView(controller);
    default:
      return Text(
        'Embedded WebView is not available on ${defaultTargetPlatform.name} yet',
      );
  }
}
