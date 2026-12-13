import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';

import '../../../helpers/channel_port_harness.dart';
import '../../../helpers/platform_port_contract.dart';

void main() {
  runPlatformPortContract(
    'Android adapter',
    () => ChannelPortHarness(
      channelName: androidWebViewChannelName,
      create: createAndroidWebViewAdapter,
    ),
  );
}
