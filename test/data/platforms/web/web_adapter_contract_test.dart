import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import '../../../helpers/fake_webview_content_host.dart';
import '../../../helpers/platform_port_contract.dart';

final class WebAdapterHarness implements PortHarness {
  WebAdapterHarness() {
    host = FakeWebViewContentHost();
    adapter = HostWebViewAdapter(host);
  }

  late final FakeWebViewContentHost host;
  late final HostWebViewAdapter adapter;

  @override
  WebViewPlatformPort get port => adapter;

  @override
  void emit(WebViewEvent event) => host.emit(event);

  @override
  Future<void> close() => host.close();
}

void main() {
  runPlatformPortContract('Web adapter', WebAdapterHarness.new);
}
