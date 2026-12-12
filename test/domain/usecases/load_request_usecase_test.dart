import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/load_request.dart';

import '../../helpers/recording_webview_port.dart';

LoadRequestIntent intent() => LoadRequestIntent(
  webViewId: 'w1',
  loadType: 'remote',
  uri: 'https://example.com/',
  method: 'get',
  headersJson: '{}',
  body: null,
  html: null,
  baseUri: null,
);

void main() {
  group('LoadRequestUseCase (FR-002)', () {
    test(
      'forwards the command payload and returns the dispatch state',
      () async {
        final port = RecordingWebViewPort(
          loadResult: Result.ok(sampleNavigationState(isLoading: true)),
        );
        final useCase = LoadRequestUseCase(testTaskRunner(), port);
        final context = ZfaContext.root(traceId: 'l1');

        final result = await useCase.call(intent(), context);

        expect(result.isOk, isTrue);
        expect(
          result.valueOrNull,
          equals(sampleNavigationState(isLoading: true)),
        );
        expect(port.loadCalls, 1);
        expect(port.loadIntent?.webViewId, 'w1');
        expect(port.loadIntent?.uri, 'https://example.com/');
        expect(port.requestIds.single, isNotEmpty);
        expect(port.lastContext?.traceId, context.traceId);
      },
    );

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.network(message: 'offline');
      final port = RecordingWebViewPort(loadResult: Result.err(failure));
      final useCase = LoadRequestUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'l2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = LoadRequestUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'l3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.loadCalls, 0);
    });
  });
}
