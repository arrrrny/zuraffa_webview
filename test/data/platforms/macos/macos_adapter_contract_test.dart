import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';

import '../../../helpers/channel_port_harness.dart';
import '../../../helpers/platform_port_contract.dart';

void main() {
  runPlatformPortContract(
    'macOS adapter',
    () => ChannelPortHarness(
      channelName: macosWebViewChannelName,
      create: createMacosWebViewAdapter,
    ),
  );
}
