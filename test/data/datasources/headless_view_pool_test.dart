import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/runtime.dart';
import 'package:zuraffa_webview/src/data/datasources/headless_view_pool.dart';

Future<void> settle() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}

void main() {
  group('HeadlessViewPool (FR-006, FR-007)', () {
    test('accepts exactly the cap, then queues the excess', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 2);

      pool.acquire('a');
      pool.acquire('b');
      pool.acquire('c');
      await settle();

      expect(pool.liveCount, 2);
      expect(pool.queuedCount, 1);
      expect(pool.liveIds, ['a', 'b']);
      expect(pool.queuedIds, ['c']);
      expect(pool.stateOf('a'), HeadlessViewState.live);
      expect(pool.stateOf('c'), HeadlessViewState.queued);
      expect(pool.stateOf('missing'), isNull);
      pool.acquire('a');
      pool.acquire('c');
      await settle();
      expect(pool.liveCount, 2);
      expect(pool.queuedCount, 1);
    });

    test('the live cap is never exceeded', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 2);

      for (var i = 0; i < 10; i++) {
        pool.acquire('w$i');
        await settle();
        expect(pool.liveCount, lessThanOrEqualTo(2));
      }

      expect(pool.queuedCount, 8);
    });

    test('releasing a live view resumes the oldest queued view', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);
      pool.acquire('a');
      pool.acquire('b');
      pool.acquire('c');
      await settle();
      final resumed = <String>[];
      final subscription = pool.resumed.listen(resumed.add);

      pool.release('a');
      await settle();

      expect(pool.stateOf('b'), HeadlessViewState.live);
      expect(pool.stateOf('c'), HeadlessViewState.queued);
      expect(pool.queuedIds, ['c']);
      expect(pool.queuedCount, 1);
      expect(resumed, ['b']);
      await subscription.cancel();
    });

    test('a cap below one names the field and the reason', () {
      try {
        HeadlessViewPool(maxLiveInstances: 0);
        fail('expected an ArgumentError');
      } on ArgumentError catch (error) {
        expect(error.name, 'maxLiveInstances');
        expect(error.message, 'must be at least 1');
      }
    });

    test('releasing a queued view never promotes it', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);
      pool.acquire('a');
      pool.acquire('b');
      await settle();

      pool.release('b');
      pool.release('a');
      await settle();

      expect(pool.liveCount, 0);
      expect(pool.queuedCount, 0);
    });

    test('a context that is already done is never registered', () {
      final pool = HeadlessViewPool(maxLiveInstances: 1);
      final abandoned = <String>[];
      final token = CancellationToken()..cancel('too late');

      pool.acquire(
        'a',
        context: ZfaContext.root(cancellation: token),
        onAbandoned: abandoned.add,
      );

      expect(abandoned, ['a']);
      expect(pool.stateOf('a'), isNull);
    });

    test('a context that ends while queued abandons the wait', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);
      pool.acquire('a');
      await settle();
      final abandoned = <String>[];
      final token = CancellationToken();
      pool.acquire(
        'b',
        context: ZfaContext.root(cancellation: token),
        onAbandoned: abandoned.add,
      );

      token.cancel('gone');
      pool.release('a');
      await settle();

      expect(abandoned, ['b']);
      expect(pool.stateOf('b'), isNull);
      pool.acquire('c');
      await settle();
      expect(pool.stateOf('c'), HeadlessViewState.live);
    });

    test('a live context is admitted normally', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);

      pool.acquire('a', context: ZfaContext.root());
      await settle();

      expect(pool.stateOf('a'), HeadlessViewState.live);
    });

    test('the cap changes only on an empty pool', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);

      pool.maxLiveInstances = 1;
      expect(pool.maxLiveInstances, 1);
      pool.maxLiveInstances = 3;
      expect(pool.maxLiveInstances, 3);
      expect(pool.pool.stats.maxAllocated, 3);

      pool.acquire('a');
      await settle();
      expect(() => pool.maxLiveInstances = 2, throwsStateError);
      pool.release('a');
      await settle();
      pool.maxLiveInstances = 2;
      expect(pool.maxLiveInstances, 2);

      expect(() => HeadlessViewPool(maxLiveInstances: 0), throwsArgumentError);
    });

    test(
      'an admitted view abandoned before its callback runs frees its slot',
      () async {
        final pool = HeadlessViewPool(maxLiveInstances: 1);
        final abandoned = <String>[];
        final token = CancellationToken();
        pool.acquire(
          'a',
          context: ZfaContext.root(cancellation: token),
          onAbandoned: abandoned.add,
        );
        // Admitted synchronously, cancelled before the pool callback runs.
        token.cancel('gone');
        await settle();

        expect(abandoned, ['a']);
        expect(pool.stateOf('a'), isNull);
        expect(pool.liveCount, 0);
        pool.acquire('b');
        await settle();
        expect(pool.stateOf('b'), HeadlessViewState.live);
      },
    );

    test('an injected pool supplies the cap and outlives dispose', () async {
      final underlying = ZfaPool(1);
      final pool = HeadlessViewPool(maxLiveInstances: 5, pool: underlying);

      expect(pool.maxLiveInstances, 1);
      expect(pool.pool, same(underlying));
      pool.acquire('a');
      pool.acquire('b');
      await settle();
      expect(pool.stateOf('a'), HeadlessViewState.live);
      expect(pool.stateOf('b'), HeadlessViewState.queued);
      expect(underlying.stats.allocated, 1);
      expect(underlying.stats.queued, 1);

      await pool.dispose();
      expect(underlying.isClosed, isFalse);
      await underlying.close();
      expect(underlying.isClosed, isTrue);
    });

    test('a saturated adopted pool queues instead of reporting live', () async {
      final underlying = ZfaPool(1);
      final pool = HeadlessViewPool(pool: underlying);
      final external = Completer<void>();
      final externalHold = underlying.withResource(() => external.future);

      pool.acquire('a');

      expect(pool.stateOf('a'), HeadlessViewState.queued);
      expect(pool.liveCount, 0);

      external.complete();
      await externalHold;
      await settle();

      expect(pool.stateOf('a'), HeadlessViewState.live);
      await pool.dispose();
      await underlying.close();
    });

    test('an immediate release and reacquire of one id is kept', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);
      pool.acquire('a');
      await settle();

      pool.release('a');
      pool.acquire('a');
      await settle();

      expect(pool.stateOf('a'), HeadlessViewState.live);
      expect(pool.liveCount, 1);
    });

    test(
      'release then reacquire with a free slot goes straight live',
      () async {
        final pool = HeadlessViewPool(maxLiveInstances: 2);
        pool.acquire('a');
        await settle();

        pool.release('a');
        pool.acquire('a');
        await settle();

        expect(pool.stateOf('a'), HeadlessViewState.live);
        expect(pool.liveIds, ['a']);
      },
    );

    test(
      'releasing a queued view frees its wait and never resumes it',
      () async {
        final pool = HeadlessViewPool(maxLiveInstances: 1);
        pool.acquire('a');
        pool.acquire('b');
        await settle();
        final resumed = <String>[];
        final subscription = pool.resumed.listen(resumed.add);

        pool.release('b');
        expect(pool.queuedCount, 0);
        pool.acquire('c');
        pool.release('a');
        await settle();

        expect(resumed, ['c']);
        expect(pool.stateOf('b'), isNull);
        expect(pool.stateOf('c'), HeadlessViewState.live);
        await subscription.cancel();
      },
    );

    test('an abandoned stale wait never retires the reacquired id', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 2);
      final token = CancellationToken();
      pool.acquire('a', context: ZfaContext.root(cancellation: token));
      pool.release('a');
      pool.acquire('a');
      token.cancel('the first wait is gone');
      await settle();

      expect(pool.stateOf('a'), HeadlessViewState.live);
      expect(pool.liveCount, 1);
    });

    test(
      'changing the cap on an adopted pool leaves it to its owner',
      () async {
        final underlying = ZfaPool(1);
        final pool = HeadlessViewPool(pool: underlying);

        pool.maxLiveInstances = 2;

        expect(pool.maxLiveInstances, 2);
        expect(pool.pool, isNot(same(underlying)));
        expect(underlying.isClosed, isFalse);
        await pool.dispose();
        await underlying.close();
      },
    );

    test('dispose clears the accounting fields', () async {
      final pool = HeadlessViewPool(maxLiveInstances: 1);
      pool.acquire('a');
      pool.acquire('b');
      await settle();
      pool.release('b');
      expect(pool.queuedCount, 0);

      await pool.dispose();

      expect(pool.liveCount, 0);
      expect(pool.queuedCount, 0);
    });

    test(
      'dispose drains the pool, closes the stream and is idempotent',
      () async {
        final pool = HeadlessViewPool(maxLiveInstances: 1);
        pool.acquire('a');
        pool.acquire('b');
        await settle();

        final resumed = <String>[];
        final subscription = pool.resumed.listen(resumed.add);
        await pool.dispose();

        expect(pool.isDisposed, isTrue);
        expect(resumed, isEmpty);
        expect(await pool.resumed.toList(), isEmpty);
        await subscription.cancel();
        await pool.dispose();
        expect(() => pool.acquire('c'), throwsStateError);
        expect(() => pool.maxLiveInstances = 2, throwsStateError);
        pool.release('a');
      },
    );
  });
}
