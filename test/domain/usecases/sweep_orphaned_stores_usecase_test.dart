import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/swept_stores_result/swept_stores_result.dart';
import 'package:zuraffa_webview/src/domain/intents/sweep_orphaned_stores_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/sweep_orphaned_stores.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('SweepOrphanedStoresUseCase', () {
    test('forwards the active profile ids and returns the report', () async {
      final port = RecordingWebViewPort()
        ..sweepOrphanedStoresResult = Result.ok(
          SweptStoresResult.fromTrusted(
            sweptCount: 2,
            removedIdentifiers: const ['store-a', 'store-b'],
          ),
        );
      final useCase = SweepOrphanedStoresUseCase(port);

      final result = await useCase.call(
        SweepOrphanedStoresIntent(activeProfileIds: const ['default', 'work']),
        ZfaContext.root(traceId: 'sweep-1'),
      );

      expect(result.valueOrNull?.sweptCount, 2);
      expect(result.valueOrNull?.removedIdentifiers, ['store-a', 'store-b']);
      expect(port.sweepOrphanedStoresIntent?.activeProfileIds, [
        'default',
        'work',
      ]);
    });

    test('returns a typed failure when the port fails', () async {
      final failure = AppFailure.unexpected(
        message: 'no Darwin host',
        code: 'webview.unsupported',
      );
      final port = RecordingWebViewPort()
        ..sweepOrphanedStoresResult = Result.err(failure);
      final useCase = SweepOrphanedStoresUseCase(port);

      final result = await useCase.call(
        SweepOrphanedStoresIntent(activeProfileIds: const []),
        ZfaContext.root(traceId: 'sweep-2'),
      );

      expect(result.errorOrNull, same(failure));
    });
  });
}
