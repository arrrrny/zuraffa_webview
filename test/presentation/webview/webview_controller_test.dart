import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('WebViewController (FR-001..FR-009)', () {
    test(
      'create forwards the configuration once and carries the handle',
      () async {
        final port = RecordingWebViewPort();

        final created = await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
          initialUrl: 'https://a.test/',
          settingsJson: '{"javaScriptEnabled":true}',
        );

        final controller = created.valueOrNull!;
        expect(controller.handle.id, 'w1');
        expect(port.createCalls, 1);
        expect(port.createIntent?.initialUrl, 'https://a.test/');
        expect(port.createIntent?.profileId, 'default');
      },
    );

    test('create preserves a supplied profile id', () async {
      final port = RecordingWebViewPort();

      await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
        profileId: 'work',
      );

      expect(port.createIntent?.profileId, 'work');
    });

    test(
      'create propagates a typed failure and returns no controller',
      () async {
        final port = RecordingWebViewPort(
          createResult: Result.err(
            AppFailure.conflict(
              message: 'cap',
              code: 'webview.capacityExceeded',
            ),
          ),
        );

        final created = await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
        );

        expect(created.isErr, isTrue);
        expect(created.errorOrNull?.code, 'webview.capacityExceeded');
      },
    );

    test('navigation methods reach the port once each', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      await controller.loadRequest(uri: 'https://b.test/');
      await controller.reload();
      await controller.stopLoading();
      await controller.goBack();
      await controller.goForward();
      final read = await controller.readNavigationState();

      expect(port.loadCalls, 1);
      expect(port.loadIntent?.uri, 'https://b.test/');
      expect(port.reloadCalls, 1);
      expect(port.stopCalls, 1);
      expect(port.goBackCalls, 1);
      expect(port.goForwardCalls, 1);
      expect(port.readCalls, 1);
      expect(read.isOk, isTrue);
    });

    test(
      'dispose forwards once, is idempotent, and later calls are typed',
      () async {
        final port = RecordingWebViewPort();
        final controller = (await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
        )).valueOrNull!;

        final first = await controller.dispose();
        final second = await controller.dispose();
        final read = await controller.readNavigationState();

        expect(first.isOk, isTrue);
        expect(second.isOk, isTrue);
        expect(port.disposeCalls, 1);
        expect(port.readCalls, 0);
        expect(read.isErr, isTrue);
        expect(read.errorOrNull?.code, 'webview.disposed');
      },
    );
  });
}
