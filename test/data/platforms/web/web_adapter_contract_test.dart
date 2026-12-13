import '../../../helpers/platform_port_contract.dart';
import '../../../helpers/web_adapter_harness.dart';

void main() {
  runPlatformPortContract('Web adapter', WebAdapterHarness.new);
}
