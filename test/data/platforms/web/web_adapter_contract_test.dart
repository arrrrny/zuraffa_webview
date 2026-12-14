import 'package:zuraffa_webview/src/data/platforms/web/web_webview_capabilities.dart';

import '../../../helpers/platform_port_contract.dart';
import '../../../helpers/web_adapter_harness.dart';

void main() {
  runPlatformPortContract(
    'Web adapter',
    () => WebAdapterHarness(capabilities: webWebViewCapabilities()),
  );
}
