import 'package:zuraffa_webview/src/data/platforms/web/web_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import '../../../helpers/fake_web_content_host.dart';
import '../../../helpers/platform_port_contract.dart';

final class WebAdapterHarness implements PortHarness {
  WebAdapterHarness() {
    host = FakeWebContentHost();
    adapter = WebWebViewAdapter(host);
  }

  late final FakeWebContentHost host;
  late final WebWebViewAdapter adapter;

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
