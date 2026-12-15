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
      expect(resumed, ['b']);
      await subscription.cancel();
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

      expect(
        () => HeadlessViewPool(maxLiveInstances: 0),
        throwsArgumentError,
      );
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
