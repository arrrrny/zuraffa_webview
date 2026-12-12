import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/go_back.dart';
import 'package:zuraffa_webview/src/domain/usecases/go_forward.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('GoBackUseCase (FR-004)', () {
    test(
      'forwards exactly one back command and returns the dispatch state',
      () async {
        final port = RecordingWebViewPort(
          goBackResult: Result.ok(sampleNavigationState(isLoading: true)),
        );
        final useCase = GoBackUseCase(testTaskRunner(), port);

        final result = await useCase.call(
          GoBackIntent(webViewId: 'w1'),
          ZfaContext.root(traceId: 'b1'),
        );

        expect(result.isOk, isTrue);
        expect(
          result.valueOrNull,
          equals(sampleNavigationState(isLoading: true)),
        );
        expect(port.goBackCalls, 1);
        expect(port.goBackIntent?.webViewId, 'w1');
        expect(port.requestIds.single, isNotEmpty);
      },
    );

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.conflict(message: 'no history');
      final port = RecordingWebViewPort(goBackResult: Result.err(failure));
      final useCase = GoBackUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        GoBackIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'b2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = GoBackUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        GoBackIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'b3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.goBackCalls, 0);
    });
  });

  group('GoForwardUseCase (FR-004)', () {
    test(
      'forwards exactly one forward command and returns the dispatch state',
      () async {
        final port = RecordingWebViewPort(
          goForwardResult: Result.ok(sampleNavigationState()),
        );
        final useCase = GoForwardUseCase(testTaskRunner(), port);

        final result = await useCase.call(
          GoForwardIntent(webViewId: 'w1'),
          ZfaContext.root(traceId: 'f1'),
        );

        expect(result.isOk, isTrue);
        expect(port.goForwardCalls, 1);
        expect(port.goForwardIntent?.webViewId, 'w1');
        expect(port.requestIds.single, isNotEmpty);
      },
    );

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.conflict(message: 'no forward history');
      final port = RecordingWebViewPort(goForwardResult: Result.err(failure));
      final useCase = GoForwardUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        GoForwardIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'f2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });
  });
}
