import 'package:zuraffa_webview/src/data/platforms/web/web_webview_capabilities.dart';

import '../../../helpers/platform_parity_matrix.dart';
import '../../../helpers/web_adapter_harness.dart';

void main() {
  runPlatformParityMatrix(
    'Web adapter',
    () => WebAdapterHarness(capabilities: webWebViewCapabilities()),
  );
}
