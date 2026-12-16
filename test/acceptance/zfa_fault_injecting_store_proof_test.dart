import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';

void main() {
  group(
    'FaultInjectingStoreAdapter over WebViewHandle persistence (ZFC-012)',
    () {
      late ZfaStore store;
      late FaultInjectingStoreAdapter<WebViewHandle> adapter;

      setUp(() {
        store = ZfaStore(
          registry: ZfaTypeRegistry(<ZorphyEntityDescriptor>[
            WebViewHandle.descriptor,
          ]),
        );
        adapter = FaultInjectingStoreAdapter<WebViewHandle>(
          InMemoryZfaStore<WebViewHandle>(
            store: store,
            descriptor: WebViewHandle.descriptor,
          ),
        );
      });

      test(
        'an armed fault surfaces typed, is consumed once, writes nothing',
        () async {
          final failure = AppFailure.storage(
            message: 'the profile database is full',
          );
          adapter.inject(ZfaStoreOp.upsert, failure);
          final handle = WebViewHandle.fromTrusted(id: 'w1');

          final faulted = await adapter.upsert(handle);

          expect(faulted.isErr, isTrue);
          expect(faulted.errorOrNull, same(failure));
          expect(adapter.queuedFaults(ZfaStoreOp.upsert), 0);
          expect(
            store.read(WebViewHandle.descriptor, 'w1'),
            isNull,
            reason: 'the faulted call never reached the delegate',
          );

          final retried = await adapter.upsert(handle);

          expect(retried.isOk, isTrue);
          expect(store.read(WebViewHandle.descriptor, 'w1'), isNotNull);
        },
      );

      test(
        'faults are FIFO per operation and never leak across operations',
        () async {
          final first = AppFailure.storage(message: 'first upsert fault');
          final second = AppFailure.storage(message: 'second upsert fault');
          final readFault = AppFailure.storage(message: 'read fault');
          adapter
            ..inject(ZfaStoreOp.upsert, first)
            ..inject(ZfaStoreOp.upsert, second)
            ..inject(ZfaStoreOp.read, readFault);

          final handle = WebViewHandle.fromTrusted(id: 'w1');
          final firstResult = await adapter.upsert(handle);
          final secondResult = await adapter.upsert(handle);

          expect(firstResult.errorOrNull, same(first));
          expect(secondResult.errorOrNull, same(second));
          expect(adapter.queuedFaults(ZfaStoreOp.upsert), 0);
          expect(store.read(WebViewHandle.descriptor, 'w1'), isNull);

          expect((await adapter.upsert(handle)).isOk, isTrue);
          expect((await adapter.read('w1')).errorOrNull, same(readFault));
          expect((await adapter.read('w1')).valueOrNull?.id, 'w1');
        },
      );

      test('a fault is consumed only by its own operation', () async {
        final upsertFault = AppFailure.storage(message: 'upsert fault');
        adapter
          ..inject(ZfaStoreOp.upsert, upsertFault)
          ..inject(ZfaStoreOp.readAll, AppFailure.storage(message: 'readAll'));

        final readAll = await adapter.readAll();

        expect(readAll.isErr, isTrue);
        expect(adapter.queuedFaults(ZfaStoreOp.upsert), 1);

        final upsert = await adapter.upsert(
          WebViewHandle.fromTrusted(id: 'w2'),
        );

        expect(upsert.errorOrNull, same(upsertFault));
        expect(adapter.queuedFaults(ZfaStoreOp.upsert), 0);
      });
    },
  );
}
