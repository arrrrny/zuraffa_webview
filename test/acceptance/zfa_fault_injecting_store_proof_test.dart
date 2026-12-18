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
        final readAllFault = AppFailure.storage(message: 'readAll fault');
        adapter
          ..inject(ZfaStoreOp.upsert, upsertFault)
          ..inject(ZfaStoreOp.readAll, readAllFault);

        final readAll = await adapter.readAll();

        expect(readAll.errorOrNull, same(readAllFault));
        expect(adapter.queuedFaults(ZfaStoreOp.readAll), 0);
        expect(adapter.queuedFaults(ZfaStoreOp.upsert), 1);

        final upsert = await adapter.upsert(
          WebViewHandle.fromTrusted(id: 'w2'),
        );

        expect(upsert.errorOrNull, same(upsertFault));
        expect(adapter.queuedFaults(ZfaStoreOp.upsert), 0);
      });

      test('every ZfaStoreOp armed path surfaces its fault once', () async {
        final invocations =
            <ZfaStoreOp, Future<Result<Object?, AppFailure>> Function()>{
              ZfaStoreOp.read: () => adapter.read('w1'),
              ZfaStoreOp.readAll: () => adapter.readAll(),
              ZfaStoreOp.decode: () =>
                  adapter.decode(<String, Object?>{'id': 'w1'}),
              ZfaStoreOp.upsert: () =>
                  adapter.upsert(WebViewHandle.fromTrusted(id: 'w1')),
              ZfaStoreOp.patch: () => adapter.patch('w1', WebViewHandlePatch()),
              ZfaStoreOp.delete: () => adapter.delete('w1'),
              ZfaStoreOp.compareAndSet: () => adapter.compareAndSet(
                'w1',
                (_) => true,
                (_) => WebViewHandle.fromTrusted(id: 'w1'),
              ),
            };
        expect(
          invocations.keys,
          unorderedEquals(ZfaStoreOp.values),
          reason: 'a new ZfaStoreOp must gain a row here',
        );

        for (final MapEntry(key: op, value: invoke) in invocations.entries) {
          final failure = AppFailure.storage(message: 'armed $op');
          adapter.inject(op, failure);

          final result = await invoke();

          expect(
            result.errorOrNull,
            same(failure),
            reason: '$op surfaces the injected instance',
          );
          expect(
            adapter.queuedFaults(op),
            0,
            reason: '$op consumes exactly one fault',
          );
        }
      });

      test(
        'load() consumes the readAll queue exactly like readAll()',
        () async {
          final failure = AppFailure.storage(message: 'readAll fault via load');
          adapter.inject(ZfaStoreOp.readAll, failure);

          final loaded = await adapter.load();

          expect(loaded.errorOrNull, same(failure));
          expect(adapter.queuedFaults(ZfaStoreOp.readAll), 0);
          expect((await adapter.load()).isOk, isTrue);
        },
      );
    },
  );
}
