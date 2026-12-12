import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('WebViewController observability (U114)', () {
    late RecordingWebViewPort port;
    late WebViewController controller;

    setUp(() async {
      port = RecordingWebViewPort();
      controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
    });

    test('navigation state starts idle and follows engine events', () async {
      expect(controller.navigationState.value.url, isNull);
      expect(controller.navigationState.value.progress, 0);

      port.emit(
        NavigationStateChanged.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
          title: 'A',
          progress: 0.5,
          canGoBack: true,
          canGoForward: false,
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
      expect(controller.navigationState.value.url, Uri.parse('https://a.test/'));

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
  });
}
