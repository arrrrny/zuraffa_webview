import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';

import '../../../helpers/channel_port_harness.dart';
import '../../../helpers/platform_parity_matrix.dart';

void main() {
  runPlatformParityMatrix(
    'iOS adapter',
    () => ChannelPortHarness(
      channelName: iosWebViewChannelName,
      create: createIosWebViewAdapter,
    ),
  );
}
