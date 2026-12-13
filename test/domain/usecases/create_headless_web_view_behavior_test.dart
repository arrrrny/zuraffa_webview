import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/usecases/create_headless_web_view.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('CreateHeadlessWebViewUseCase (FR-025)', () {
    test('forwards the intent and returns the handle', () async {
      final port = RecordingWebViewPort();
      port.createHeadlessResult = Result.ok(
        WebViewHandle.fromTrusted(id: 'h1'),
      );
      final useCase = CreateHeadlessWebViewUseCase(testTaskRunner(), port);
      final result = await useCase.call(
        headlessIntent(),
        ZfaContext.root(traceId: 'h1'),
      );

      expect(result.valueOrNull?.id, 'h1');
      expect(port.createHeadlessCalls, 1);
      expect(port.createHeadlessIntent?.initialUrl, 'https://a.test/');
    });

    test('propagates a typed failure', () async {
      final failure = AppFailure.conflict(
        message: 'cap',
        code: 'webview.capacityExceeded',
      );
      final port = RecordingWebViewPort()
        ..createHeadlessResult = Result.err(failure);
      final useCase = CreateHeadlessWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        headlessIntent(),
        ZfaContext.root(traceId: 'h2'),
      );

      expect(result.errorOrNull?.code, 'webview.capacityExceeded');
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = CreateHeadlessWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        headlessIntent(),
        ZfaContext.root(traceId: 'h3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.createHeadlessCalls, 0);
    });
  });
}
