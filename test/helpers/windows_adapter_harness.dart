import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/webview_windows_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

import 'fake_webview_content_host.dart';
import 'platform_port_contract.dart';

/// The shared port contract over the Windows descriptor.
///
/// The real WebView2 engine needs a Windows desktop session, so the VM
/// contract drives the Windows adapter over a deterministic content host that
/// declares the Windows capabilities: the adapter policy (typed refusals,
/// lifecycle, event forwarding) is what the contract pins.
final class WindowsPortHarness implements PortHarness {
  WindowsPortHarness() {
    host = FakeWebViewContentHost()
      ..capabilities = windowsWebViewCapabilities();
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
