import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('WebViewController storage manager (FR-009..FR-011)', () {
    test(
      'listStorageOrigins reaches the port with the view and area',
      () async {
        final port = RecordingWebViewPort()
          ..listStorageOriginsResult = Result.ok(['https://a.test']);
        final controller = (await WebViewController.create(
          port: port,
          runner: testTaskRunner(),
        )).valueOrNull!;

        final result = await controller.listStorageOrigins(area: 'local');

        expect(result.valueOrNull, ['https://a.test']);
        expect(port.listStorageOriginsArgs, ('w1', 'local'));
      },
    );

    test('readOriginStorage reaches the port with origin and area', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.readOriginStorage(
        origin: 'https://a.test',
        area: 'session',
      );

      expect(result.isOk, isTrue);
      expect(port.readOriginStorageArgs, ('w1', 'https://a.test', 'session'));
    });

    test('deleteOriginStorage reaches the port once', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.deleteOriginStorage(
        origin: 'https://a.test',
      );

      expect(result.isOk, isTrue);
      expect(port.deleteOriginStorageArgs, ('w1', 'https://a.test', null));
    });

    test('deleteAllStorage reaches the port once', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      final result = await controller.deleteAllStorage();

      expect(result.isOk, isTrue);
      expect(port.deleteAllStorageCalls, 1);
    });

    test('a disposed controller refuses all four manager calls', () async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;
      await controller.dispose();

      expect(
        (await controller.listStorageOrigins()).errorOrNull?.code,
        'webview.disposed',
      );
      expect(
        (await controller.readOriginStorage(
          origin: 'https://a.test',
          area: 'local',
        )).errorOrNull?.code,
        'webview.disposed',
      );
      expect(
        (await controller.deleteOriginStorage(origin: 'https://a.test'))
            .errorOrNull
            ?.code,
        'webview.disposed',
      );
      expect(
        (await controller.deleteAllStorage()).errorOrNull?.code,
        'webview.disposed',
      );
      expect(port.listStorageOriginsCalls, 0);
      expect(port.deleteAllStorageCalls, 0);
    });
  });
}
