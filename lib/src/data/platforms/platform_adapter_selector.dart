import 'package:flutter/foundation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/ports/webview_platform_port.dart';
import 'android/android_webview_adapter.dart';
import 'ios/ios_webview_adapter.dart';
import 'linux/linux_webview_adapter.dart';
import 'macos/macos_webview_adapter.dart';
import 'windows/windows_webview_adapter.dart';

/// The adapter installed for the running platform, or null when none is yet.
///
/// This is the one place that branches on the platform, so consumers (and the
/// example) never re-implement it. Web returns null until the browser lane can
/// compile (arrrrny/zuraffa#2434).
WebViewPlatformPort? createWebViewAdapterForPlatform() {
  if (kIsWeb) return null;
  return switch (defaultTargetPlatform) {
    TargetPlatform.android => createAndroidWebViewAdapter(),
    TargetPlatform.iOS => createIosWebViewAdapter(),
    TargetPlatform.macOS => createMacosWebViewAdapter(),
    TargetPlatform.windows => createWindowsWebViewAdapter(),
    TargetPlatform.linux => createLinuxWebViewAdapter(),
    TargetPlatform.fuchsia => null,
  };
}

/// Resolves the adapter for the running platform.
///
/// Exactly one adapter is returned for an installed platform; a host without
/// one (Web for now, or an unknown platform) fails typed instead of returning
/// null (FR-045).
Result<WebViewPlatformPort, AppFailure> resolveWebViewAdapterForPlatform() {
  final adapter = createWebViewAdapterForPlatform();
  if (adapter != null) return Result.ok(adapter);
  return Result.err(
    AppFailure.unexpected(
      message: 'No WebView adapter is installed for this platform',
      code: 'webview.unsupported',
    ),
  );
}
