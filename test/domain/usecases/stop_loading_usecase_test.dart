import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/stop_loading.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('StopLoadingUseCase (FR-003)', () {
    test('forwards exactly one stop and returns the dispatch state', () async {
      final port = RecordingWebViewPort(
        stopResult: Result.ok(sampleNavigationState(isLoading: false)),
      );
      final useCase = StopLoadingUseCase(testTaskRunner(), port);
      final context = ZfaContext.root(traceId: 's1');

      final result = await useCase.call(
        StopLoadingIntent(webViewId: 'w1'),
        context,
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, equals(sampleNavigationState()));
      expect(port.stopCalls, 1);
      expect(port.stopIntent?.webViewId, 'w1');
      expect(port.requestIds.single, isNotEmpty);
      expect(port.lastContext?.traceId, context.traceId);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.cancelled(message: 'stopped');
      final port = RecordingWebViewPort(stopResult: Result.err(failure));
      final useCase = StopLoadingUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        StopLoadingIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 's2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = StopLoadingUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        StopLoadingIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 's3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.stopCalls, 0);
    });
  });
}
