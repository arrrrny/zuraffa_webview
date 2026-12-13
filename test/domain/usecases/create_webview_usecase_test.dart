import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/create_web_view.dart';

import '../../helpers/recording_webview_port.dart';

CreateWebViewIntent intent({String? initialUrl}) => CreateWebViewIntent(
  profileId: 'default',
  initialUrl: initialUrl,
  settingsJson: '{"javaScriptEnabled":true,"bridgeEnabled":false}',
);

void main() {
  group('CreateWebViewUseCase (FR-001)', () {
    test(
      'forwards the resolved configuration once and returns the handle',
      () async {
        final handle = WebViewHandle.fromTrusted(id: 'w1');
        final port = RecordingWebViewPort(createResult: Result.ok(handle));
        final useCase = CreateWebViewUseCase(testTaskRunner(), port);
        final context = ZfaContext.root(traceId: 'c1');

        final result = await useCase.call(
          intent(initialUrl: 'https://a.test/'),
          context,
        );

        expect(result.isOk, isTrue);
        expect(result.valueOrNull, equals(handle));
        expect(port.createCalls, 1);
        expect(port.createIntent?.profileId, 'default');
        expect(port.createIntent?.initialUrl, 'https://a.test/');
        expect(port.createIntent?.settingsJson, contains('javaScriptEnabled'));
        expect(port.requestIds.single, isNotEmpty);
        expect(port.lastContext?.traceId, context.traceId);
      },
    );

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.conflict(
        message: 'capacity',
        code: 'webview.capacityExceeded',
      );
      final port = RecordingWebViewPort(createResult: Result.err(failure));
      final useCase = CreateWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'c2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull?.code, 'webview.capacityExceeded');
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = CreateWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'c3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.createCalls, 0);
    });
  });
}
