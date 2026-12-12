import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/reload.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ReloadUseCase (FR-003)', () {
    test(
      'forwards exactly one reload and returns the dispatch state',
      () async {
        final port = RecordingWebViewPort(
          reloadResult: Result.ok(sampleNavigationState(isLoading: true)),
        );
        final useCase = ReloadUseCase(testTaskRunner(), port);
        final context = ZfaContext.root(traceId: 'r1');

        final result = await useCase.call(
          ReloadIntent(webViewId: 'w1'),
          context,
        );

        expect(result.isOk, isTrue);
        expect(
          result.valueOrNull,
          equals(sampleNavigationState(isLoading: true)),
        );
        expect(port.reloadCalls, 1);
        expect(port.reloadIntent?.webViewId, 'w1');
        expect(port.requestIds.single, isNotEmpty);
        expect(port.lastContext?.traceId, context.traceId);
      },
    );

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.conflict(message: 'busy');
      final port = RecordingWebViewPort(reloadResult: Result.err(failure));
      final useCase = ReloadUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReloadIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'r2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = ReloadUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReloadIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'r3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.reloadCalls, 0);
    });
  });
}
