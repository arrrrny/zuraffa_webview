import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/clear_storage.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ClearStorageUseCase (FR-022)', () {
    test('forwards the area and returns the empty snapshot', () async {
      final port = RecordingWebViewPort();
      final useCase = ClearStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ClearStorageIntent(webViewId: 'w1', area: 'local'),
        ZfaContext.root(traceId: 'cl1'),
      );

      expect(result.valueOrNull?.entries, isEmpty);
      expect(port.clearStorageCalls, 1);
      expect(port.clearStorageIntent?.area, 'local');
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.storage(message: 'locked');
      final port = RecordingWebViewPort()
        ..clearStorageResult = Result.err(failure);
      final useCase = ClearStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ClearStorageIntent(webViewId: 'w1', area: 'local'),
        ZfaContext.root(traceId: 'cl2'),
      );

      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = ClearStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ClearStorageIntent(webViewId: 'w1', area: 'local'),
        ZfaContext.root(traceId: 'cl3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.clearStorageCalls, 0);
    });
  });
}
