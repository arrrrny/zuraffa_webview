import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history/web_history.dart';
import 'package:zuraffa_webview/src/domain/intents/read_web_history_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_web_history.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ReadWebHistoryUseCase (FR-003)', () {
    test('returns the port history unchanged', () async {
      final history = WebHistory.fromTrusted(
        currentIndex: -1,
        entries: const [],
      );
      final port = RecordingWebViewPort(
        readWebHistoryResult: Result.ok(history),
      );
      final useCase = ReadWebHistoryUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadWebHistoryIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'h1'),
      );

      expect(result.valueOrNull, equals(history));
      expect(port.readWebHistoryCalls, 1);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.unexpected(message: 'host failed');
      final port = RecordingWebViewPort(
        readWebHistoryResult: Result.err(failure),
      );
      final useCase = ReadWebHistoryUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadWebHistoryIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'h2'),
      );

      expect(result.errorOrNull, same(failure));
    });
  });
}
