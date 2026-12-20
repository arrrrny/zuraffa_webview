import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';

import '../../helpers/channel_port_harness.dart';
import '../../helpers/mobile_platform_services_contract.dart';

/// The same Spec 008/010 platform-service contract over every native host
/// that serves them (issue #85).
void main() {
  runPlatformServicesContract(
    'iOS adapter',
    () => ChannelPortHarness(
      channelName: iosWebViewChannelName,
      create: createIosWebViewAdapter,
    ),
    // iOS exposes no API to enumerate or cancel the OS print queue, and the
    // WebKit proxy carries only a plaintext CONNECT endpoint.
    platformRules: const {'listPrintJobs', 'cancelPrintJob'},
    unsupportedProxyFeatures: const {'credentials', 'bypassList', 'tls'},
  );

  runPlatformServicesContract(
    'Android adapter',
    () => ChannelPortHarness(
      channelName: androidWebViewChannelName,
      create: createAndroidWebViewAdapter,
    ),
    // Android's public WebView API cannot enumerate or unregister service
    // workers, and no public API exposes the OS print queue.
    platformRules: const {
      'listServiceWorkers',
      'unregisterServiceWorker',
      'listPrintJobs',
      'cancelPrintJob',
    },
  );

  runPlatformServicesContract(
    'macOS adapter',
    () => ChannelPortHarness(
      channelName: macosWebViewChannelName,
      create: createMacosWebViewAdapter,
    ),
    unsupportedProxyFeatures: const {'credentials', 'bypassList', 'tls'},
  );
}
