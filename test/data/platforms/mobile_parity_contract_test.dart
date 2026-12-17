import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';

import '../../helpers/channel_port_harness.dart';
import '../../helpers/mobile_parity_contract.dart';

/// The same web-auth, printing, PDF, find and web-message contract over every
/// native host that serves them (issue #83).
void main() {
  runMobileParityContract(
    'iOS adapter',
    () => ChannelPortHarness(
      channelName: iosWebViewChannelName,
      create: createIosWebViewAdapter,
    ),
  );

  runMobileParityContract(
    'Android adapter',
    () => ChannelPortHarness(
      channelName: androidWebViewChannelName,
      create: createAndroidWebViewAdapter,
    ),
  );

  runMobileParityContract(
    'macOS adapter',
    () => ChannelPortHarness(
      channelName: macosWebViewChannelName,
      create: createMacosWebViewAdapter,
    ),
  );
}
