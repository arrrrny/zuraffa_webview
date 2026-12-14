import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';

import '../../../helpers/channel_port_harness.dart';
import '../../../helpers/platform_parity_matrix.dart';

void main() {
  runPlatformParityMatrix(
    'Linux adapter',
    () => ChannelPortHarness(
      channelName: linuxWebViewChannelName,
      create: createLinuxWebViewAdapter,
    ),
  );
}
