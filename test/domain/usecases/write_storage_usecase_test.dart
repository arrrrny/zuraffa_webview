import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/storage_snapshot/storage_snapshot.dart';
import 'package:zuraffa_webview/src/domain/intents/write_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/write_storage.dart';

import '../../helpers/recording_webview_port.dart';

WriteStorageIntent intent() => WriteStorageIntent(
  webViewId: 'w1',
  area: 'local',
  entriesJson: '{"k":"v"}',
);

void main() {
  group('WriteStorageUseCase (FR-022)', () {
    test('forwards the entries and returns the snapshot', () async {
      final port = RecordingWebViewPort();
      port.writeStorageResult = Result.ok(
        StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
      );
      final useCase = WriteStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 's1'),
      );

      expect(result.valueOrNull?.entries, {'k': 'v'});
      expect(port.writeStorageCalls, 1);
      expect(port.writeStorageIntent?.area, 'local');
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.storage(message: 'full');
      final port = RecordingWebViewPort()
        ..writeStorageResult = Result.err(failure);
      final useCase = WriteStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 's2'),
      );

      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = WriteStorageUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 's3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.writeStorageCalls, 0);
    });
  });
}
