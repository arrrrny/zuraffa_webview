import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';

import '../../../helpers/channel_port_harness.dart';
import '../../../helpers/platform_parity_matrix.dart';

void main() {
  runPlatformParityMatrix(
    'Android adapter',
    () => ChannelPortHarness(
      channelName: androidWebViewChannelName,
      create: createAndroidWebViewAdapter,
    ),
  );
}
