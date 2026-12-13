import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../helpers/fake_webview_content_host.dart';
import '../helpers/recording_webview_port.dart';

void main() {
  group('Embedded WebView acceptance (US1)', () {
    late FakeWebViewContentHost host;
    late WebViewController controller;

    setUp(() async {
      host = FakeWebViewContentHost();
      controller = (await WebViewController.create(
        port: HostWebViewAdapter(host),
        runner: testTaskRunner(),
      )).valueOrNull!;
    });

    tearDown(() async {
      await controller.dispose();
      await host.close();
    });

    test('A2 loading a URL forwards it and surfaces loadStarted', () async {
      final events = <WebViewEvent>[];
      controller.events.listen(events.add);

      final result = await controller.loadRequest(uri: 'https://a.test/x');

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      expect(host.calls, contains('navigate(w1,https://a.test/x)'));

      host.emit(
        LoadStarted.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/x'),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final started = events.whereType<LoadStarted>().single;
      expect(started.url, Uri.parse('https://a.test/x'));
    });

    test(
      'A5 back, forward, reload and stop reach the port once each',
      () async {
        await controller.goBack();
        await controller.goForward();
        await controller.reload();
        await controller.stopLoading();

        expect(
          host.calls.where((call) => call.startsWith('back(')),
          hasLength(1),
        );
        expect(
          host.calls.where((call) => call.startsWith('forward(')),
          hasLength(1),
        );
        expect(
          host.calls.where((call) => call.startsWith('reload(')),
          hasLength(1),
        );
        expect(
          host.calls.where((call) => call.startsWith('stop(')),
          hasLength(1),
        );
      },
    );
  });
}
