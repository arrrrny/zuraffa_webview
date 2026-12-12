import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/storage_snapshot/storage_snapshot.dart';
import 'package:zuraffa_webview/src/domain/intents/read_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_storage.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ReadStorageUseCase (FR-022)', () {
    test('forwards the area and returns the snapshot', () async {
      final port = RecordingWebViewPort();
      port.readStorageResult = Result.ok(
        StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
      );
      final useCase = ReadStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadStorageIntent(webViewId: 'w1', area: 'local'),
        ZfaContext.root(traceId: 'rs1'),
      );

      expect(result.valueOrNull?.entries, {'k': 'v'});
      expect(port.readStorageCalls, 1);
      expect(port.readStorageIntent?.area, 'local');
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.storage(message: 'gone');
      final port = RecordingWebViewPort()
        ..readStorageResult = Result.err(failure);
      final useCase = ReadStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadStorageIntent(webViewId: 'w1', area: 'local'),
        ZfaContext.root(traceId: 'rs2'),
      );

      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = ReadStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadStorageIntent(webViewId: 'w1', area: 'local'),
        ZfaContext.root(traceId: 'rs3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.readStorageCalls, 0);
    });
  });
}
