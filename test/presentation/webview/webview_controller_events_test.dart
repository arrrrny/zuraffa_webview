import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('WebViewController observability (U114)', () {
    late RecordingWebViewPort port;
    late WebViewController controller;

    setUp(() async {
      port = RecordingWebViewPort();
      controller = (await WebViewController.create(port: port)).valueOrNull!;
    });

    test('navigation state starts idle and follows engine events', () async {
      expect(controller.navigationState.value.url, isNull);
      expect(controller.navigationState.value.progress, 0);

      port.emit(
        NavigationStateChanged.fromTrusted(
          webViewId: 'w1',
          state: NavigationState.fromTrusted(
            url: Uri.parse('https://a.test/'),
            title: 'A',
            isLoading: 0.5 < 1,
            progress: 0.5,
            canGoBack: true,
            canGoForward: false,
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final state = controller.navigationState.value;
      expect(state.url, Uri.parse('https://a.test/'));
      expect(state.title, 'A');
      expect(state.progress, 0.5);
      expect(state.canGoBack, isTrue);
      expect(state.canGoForward, isFalse);
    });

    test('load started and stopped drive the loading flag', () async {
      port.emit(
        LoadStarted.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(controller.navigationState.value.isLoading, isTrue);
      expect(
        controller.navigationState.value.url,
        Uri.parse('https://a.test/'),
      );

      port.emit(
        LoadStopped.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
          title: 'A',
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(controller.navigationState.value.isLoading, isFalse);
      expect(controller.navigationState.value.progress, 1);
      expect(controller.navigationState.value.title, 'A');
    });

    test('events after dispose are not applied', () async {
      await controller.dispose();

      port.emit(
        LoadStarted.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://late.test/'),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(controller.navigationState.value.isLoading, isFalse);
      expect(controller.navigationState.value.url, isNull);
    });

    test('events exposes one cached stream', () {
      expect(controller.events, same(controller.events));
    });

    test('progress, failure and disposed events update the state', () async {
      port.emit(ProgressChanged.fromTrusted(webViewId: 'w1', progress: 0.25));
      await Future<void>.delayed(Duration.zero);
      expect(controller.navigationState.value.progress, 0.25);
      expect(controller.navigationState.value.isLoading, isTrue);

      port.emit(
        LoadFailed.fromTrusted(
          webViewId: 'w1',
          code: 'x',
          message: 'm',
          statusCode: null,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(controller.navigationState.value.isLoading, isFalse);

      port.emit(Disposed.fromTrusted(webViewId: 'w1'));
      await Future<void>.delayed(Duration.zero);
      expect(controller.navigationState.value.isLoading, isFalse);
    });

    test('every navigation method is refused after dispose', () async {
      await controller.dispose();

      final results = await Future.wait([
        controller.loadRequest(uri: 'https://a.test/'),
        controller.reload(),
        controller.stopLoading(),
        controller.goBack(),
        controller.goForward(),
      ]);

      for (final result in results) {
        expect(result.isErr, isTrue);
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
      expect(
        port.loadCalls +
            port.reloadCalls +
            port.stopCalls +
            port.goBackCalls +
            port.goForwardCalls,
        0,
      );
    });

    test('capabilities and isDisposed reflect the controller', () async {
      expect(controller.capabilities.platform, 'fake');
      expect(controller.isDisposed, isFalse);

      await controller.dispose();

      expect(controller.isDisposed, isTrue);
    });

    test('loadStopped keeps the current url when the event has none', () async {
      port.emit(
        LoadStarted.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      port.emit(
        LoadStopped.fromTrusted(webViewId: 'w1', url: null, title: 'T'),
      );
      await Future<void>.delayed(Duration.zero);

      expect(
        controller.navigationState.value.url,
        Uri.parse('https://a.test/'),
      );
    });

    test('non-navigation events are ignored', () async {
      port.emit(Created.fromTrusted(webViewId: 'w1'));
      port.emit(CaptureRecorded.fromTrusted(webViewId: 'w1', exchangeId: 'e1'));
      await Future<void>.delayed(Duration.zero);

      expect(controller.navigationState.value.url, isNull);
    });
    test(
      'title, URL and history events update the state [A11] [A12] [A13]',
      () async {
        port.emit(PageTitleChanged.fromTrusted(webViewId: 'w1', title: 'New'));
        await Future<void>.delayed(Duration.zero);
        expect(controller.navigationState.value.title, 'New');

        port.emit(
          PageUrlChanged.fromTrusted(
            webViewId: 'w1',
            url: Uri.parse('https://b.test/'),
          ),
        );
        await Future<void>.delayed(Duration.zero);
        expect(
          controller.navigationState.value.url,
          Uri.parse('https://b.test/'),
        );

        port.emit(
          HistoryChanged.fromTrusted(
            webViewId: 'w1',
            canGoBack: true,
            canGoForward: true,
          ),
        );
        await Future<void>.delayed(Duration.zero);
        expect(controller.navigationState.value.canGoBack, isTrue);
        expect(controller.navigationState.value.canGoForward, isTrue);
      },
    );

    test('page-state events after dispose are not applied [A14]', () async {
      await controller.dispose();

      port.emit(PageTitleChanged.fromTrusted(webViewId: 'w1', title: 'Late'));
      await Future<void>.delayed(Duration.zero);

      expect(controller.navigationState.value.title, isNot('Late'));
    });
  });
}
