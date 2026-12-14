import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/go_to_history_entry.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('GoToHistoryEntryUseCase (FR-001)', () {
    test('dispatches exactly one command carrying the index', () async {
      final port = RecordingWebViewPort();
      final useCase = GoToHistoryEntryUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        GoToHistoryEntryIntent(webViewId: 'w1', index: 2, requestNonce: 'n1'),
        ZfaContext.root(traceId: 'g1'),
      );

      expect(result.isOk, isTrue);
      expect(port.goToHistoryEntryCalls, 1);
      expect(port.goToHistoryEntryIntent?.webViewId, 'w1');
      expect(port.goToHistoryEntryIntent?.index, 2);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.network(message: 'offline');
      final port = RecordingWebViewPort(
        goToHistoryEntryResult: Result.err(failure),
      );
      final useCase = GoToHistoryEntryUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        GoToHistoryEntryIntent(webViewId: 'w1', index: 0),
        ZfaContext.root(traceId: 'g2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('two calls with distinct nonces reach the port twice', () async {
      final port = RecordingWebViewPort();
      final useCase = GoToHistoryEntryUseCase(testTaskRunner(), port);

      await useCase.call(
        GoToHistoryEntryIntent(webViewId: 'w1', index: 0, requestNonce: 'a'),
        ZfaContext.root(traceId: 'g3'),
      );
      await useCase.call(
        GoToHistoryEntryIntent(webViewId: 'w1', index: 0, requestNonce: 'b'),
        ZfaContext.root(traceId: 'g4'),
      );

      expect(port.goToHistoryEntryCalls, 2);
    });
  });
}
