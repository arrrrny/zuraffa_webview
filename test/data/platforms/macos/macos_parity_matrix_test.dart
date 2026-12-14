import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';

import '../../../helpers/channel_port_harness.dart';
import '../../../helpers/platform_parity_matrix.dart';

void main() {
  runPlatformParityMatrix(
    'macOS adapter',
    () => ChannelPortHarness(
      channelName: macosWebViewChannelName,
      create: createMacosWebViewAdapter,
    ),
  );
}
