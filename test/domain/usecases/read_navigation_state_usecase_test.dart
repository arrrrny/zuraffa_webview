import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_navigation_state.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ReadNavigationStateUseCase (FR-005)', () {
    test(
      'forwards the intent with a correlation id and returns the port state',
      () async {
        final port = RecordingWebViewPort(
          readResult: Result.ok(sampleNavigationState()),
        );
        final useCase = ReadNavigationStateUseCase(testTaskRunner(), port);
        final context = ZfaContext.root(traceId: 't1');

        final result = await useCase.call(
          ReadNavigationStateIntent(webViewId: 'w1'),
          context,
        );

        expect(result.isOk, isTrue);
        expect(result.valueOrNull, equals(sampleNavigationState()));
        expect(port.readCalls, 1);
        expect(port.readIntent?.webViewId, 'w1');
        expect(port.requestIds.single, isNotEmpty);
        expect(port.lastContext, same(context));
      },
    );

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.timeout(message: 'boom');
      final port = RecordingWebViewPort(readResult: Result.err(failure));
      final useCase = ReadNavigationStateUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadNavigationStateIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 't2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = ReadNavigationStateUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadNavigationStateIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 't3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.readCalls, 0);
    });
  });
}
