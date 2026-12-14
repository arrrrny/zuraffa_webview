import '../../../helpers/platform_port_contract.dart';
import '../../../helpers/windows_adapter_harness.dart';

void main() {
  runPlatformPortContract('Windows adapter', WindowsPortHarness.new);
}
