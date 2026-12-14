import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import 'fake_webview_content_host.dart';
import 'platform_port_contract.dart';

/// The shared port contract over the fake DOM host.
final class WebAdapterHarness implements PortHarness {
  WebAdapterHarness({PlatformCapabilities? capabilities}) {
    host = FakeWebViewContentHost(capabilities: capabilities);
    adapter = HostWebViewAdapter(host);
  }

  late final FakeWebViewContentHost host;
  late final HostWebViewAdapter adapter;

  @override
  WebViewPlatformPort get port => adapter;

  @override
  int? get platformCalls => host.platformCalls;

  @override
  void emit(WebViewEvent event) => host.emit(event);

  @override
  Future<void> close() => host.close();
}
