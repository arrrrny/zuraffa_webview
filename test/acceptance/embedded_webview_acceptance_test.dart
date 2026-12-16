import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../helpers/fake_webview_content_host.dart';

void main() {
  group('Embedded WebView acceptance (US1)', () {
    late FakeWebViewContentHost host;
    late WebViewController controller;

    setUp(() async {
      host = FakeWebViewContentHost();
      controller = (await WebViewController.create(
        port: HostWebViewAdapter(host),
      )).valueOrNull!;
    });

    tearDown(() async {
      await controller.dispose();
      await host.close();
    });

    test('A1 a created event is delivered after create', () async {
      final received = <WebViewEvent>[];
      controller.events.listen(received.add);
      await Future<void>.delayed(Duration.zero);

      expect(received, hasLength(1));
      expect(received.single, isA<Created>());
      expect((received.single as Created).webViewId, 'w1');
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

    test('A3 progress events end in a terminal loadStopped at 100%', () async {
      final progresses = <double>[];
      final recorder = ZfaEffect(controller, () {
        progresses.add(controller.navigationState.value.progress);
      });
      addTearDown(recorder.dispose);
      host.emit(
        LoadStarted.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/x'),
        ),
      );
      host.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.4));
      host.emit(
        LoadStopped.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/x'),
          title: 'X',
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final last = controller.navigationState.value;
      expect(last.progress, 1);
      expect(last.isLoading, isFalse);
      expect(last.url, Uri.parse('https://a.test/x'));
      expect(last.title, 'X');
      // The effect's first run records the initial progress before any event;
      // skip it so the assertion stays the event-driven sequence.
      expect(progresses.skip(1), containsAllInOrder([0.4, 1.0]));
    });

    test(
      'A4 a failed load is typed and the view accepts the next load',
      () async {
        host.emit(
          LoadFailed.fromTrusted(
            webViewId: 'w1',
            code: 'net::err_internet_disconnected',
            message: 'offline',
            statusCode: 500,
          ),
        );
        await Future<void>.delayed(Duration.zero);

        expect(controller.navigationState.value.isLoading, isFalse);
        final next = await controller.loadRequest(uri: 'https://a.test/next');
        expect(next.isOk, isTrue, reason: '${next.errorOrNull}');
        expect(host.calls, contains('navigate(w1,https://a.test/next)'));
      },
    );

    test(
      'A5 back, forward, reload and stop reach the port once each',
      () async {
        host.emit(
          NavigationStateChanged.fromTrusted(
            webViewId: 'w1',
            state: NavigationState.fromTrusted(
              url: Uri.parse('https://a.test/'),
              title: null,
              isLoading: 1 < 1,
              progress: 1,
              canGoBack: true,
              canGoForward: true,
            ),
          ),
        );
        await Future<void>.delayed(Duration.zero);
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

    test('A22 embedded and headless controllers answer identically', () async {
      final embeddedHost = FakeWebViewContentHost(viewId: 'w1');
      final headlessHost = FakeWebViewContentHost(viewId: 'w2');
      final embedded = (await WebViewController.create(
        port: HostWebViewAdapter(embeddedHost),
      )).valueOrNull!;
      final headless = (await WebViewController.createHeadless(
        port: HostWebViewAdapter(headlessHost),
        maxLiveInstances: 2,
      )).valueOrNull!;

      final embeddedState = await embedded.readNavigationState();
      final headlessState = await headless.readNavigationState();
      expect(headlessState.valueOrNull, equals(embeddedState.valueOrNull));

      final embeddedLoad = await embedded.loadRequest(uri: 'https://a.test/x');
      final headlessLoad = await headless.loadRequest(uri: 'https://a.test/x');
      expect(headlessLoad.valueOrNull, equals(embeddedLoad.valueOrNull));
      expect(headlessHost.calls, contains('navigate(w2,https://a.test/x)'));

      await embedded.dispose();
      await headless.dispose();
      await embeddedHost.close();
      await headlessHost.close();
    });
  });
}
