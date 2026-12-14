import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/headless_instance_registry.dart';
import 'package:zuraffa_webview/src/presentation/webview/headless_webview.dart';

void main() {
  group('HeadlessInstanceRegistry (FR-006, FR-007)', () {
    test('accepts exactly the cap, then queues the excess', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 2);

      expect(registry.acquire('a'), HeadlessViewState.live);
      expect(registry.acquire('b'), HeadlessViewState.live);
      expect(registry.acquire('c'), HeadlessViewState.queued);

      expect(registry.liveCount, 2);
      expect(registry.queuedCount, 1);
      expect(registry.liveIds, ['a', 'b']);
      expect(registry.queuedIds, ['c']);
      expect(registry.stateOf('c'), HeadlessViewState.queued);
      expect(registry.stateOf('missing'), isNull);
    });

    test('the live cap is never exceeded', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 2);

      for (var i = 0; i < 10; i++) {
        registry.acquire('w$i');
        expect(registry.liveCount, lessThanOrEqualTo(2));
      }

      expect(registry.queuedCount, 8);
    });

    test('releasing a live view resumes the oldest queued view', () async {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a')
        ..acquire('b')
        ..acquire('c');
      final resumed = <String>[];
      final subscription = registry.resumed.listen(resumed.add);

      final promoted = registry.release('a');
      await Future<void>.delayed(Duration.zero);

      expect(promoted, 'b');
      expect(registry.stateOf('b'), HeadlessViewState.live);
      expect(registry.stateOf('c'), HeadlessViewState.queued);
      expect(resumed, ['b']);
      await subscription.cancel();
    });

    test('releasing a queued view leaves the live set untouched', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a')
        ..acquire('b');

      expect(registry.release('b'), isNull);
      expect(registry.liveIds, ['a']);
      expect(registry.queuedIds, isEmpty);
    });

    test('releasing an unknown id is a no-op', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a');

      expect(registry.release('ghost'), isNull);
      expect(registry.liveIds, ['a']);
    });

    test('re-acquiring a live id keeps it live and most recently used', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 2)
        ..acquire('a')
        ..acquire('b');

      expect(registry.acquire('a'), HeadlessViewState.live);
      expect(registry.liveIds, ['b', 'a']);
    });

    test('re-acquiring a queued id makes it the most recently queued', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a')
        ..acquire('b')
        ..acquire('c');

      expect(registry.acquire('b'), HeadlessViewState.queued);
      expect(registry.queuedIds, ['c', 'b']);
      expect(registry.release('a'), 'c');
    });

    test('raising the cap promotes queued views', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a')
        ..acquire('b')
        ..acquire('c');

      registry.maxLiveInstances = 3;

      expect(registry.liveIds, ['a', 'b', 'c']);
      expect(registry.queuedCount, 0);
    });

    test('one hundred create/dispose cycles leave nothing live', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 3);

      for (var i = 0; i < 100; i++) {
        expect(registry.acquire('w$i'), HeadlessViewState.live, reason: '$i');
        registry.release('w$i');
        expect(registry.liveCount, 0, reason: 'cycle $i');
      }
    });

    test('dispose closes the resume stream', () async {
      final registry = HeadlessInstanceRegistry();

      await registry.dispose();

      await expectLater(registry.resumed, emitsDone);
    });

    test(
      'dispose is idempotent and a disposed registry refuses changes',
      () async {
        final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
          ..acquire('a')
          ..acquire('b');

        await registry.dispose();
        await registry.dispose();

        expect(registry.isDisposed, isTrue);
        expect(() => registry.release('a'), throwsStateError);
        expect(() => registry.maxLiveInstances = 2, throwsStateError);
        expect(() => registry.acquire('c'), throwsStateError);
        // Nothing was half-mutated by the refused calls.
        expect(registry.liveIds, ['a']);
        expect(registry.queuedIds, ['b']);
        await expectLater(registry.resumed, emitsDone);
      },
    );

    test('raising the cap reports every promoted view in order', () async {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a')
        ..acquire('b')
        ..acquire('c');
      final resumed = <String>[];
      final subscription = registry.resumed.listen(resumed.add);

      registry.maxLiveInstances = 3;
      await Future<void>.delayed(Duration.zero);

      expect(resumed, ['b', 'c']);
      await subscription.cancel();
    });

    test('rejects a cap below one on construction and setter', () {
      expect(
        () => HeadlessInstanceRegistry(maxLiveInstances: 0),
        throwsA(isA<ArgumentError>()),
      );

      final registry = HeadlessInstanceRegistry(maxLiveInstances: 2);
      expect(
        () => registry.maxLiveInstances = 0,
        throwsA(isA<ArgumentError>()),
      );
      expect(registry.maxLiveInstances, 2);
    });
  });

  group('HeadlessWebViewSettings (FR-027)', () {
    test('rejects a cap below one', () {
      final settings = HeadlessWebViewSettings(HeadlessInstanceRegistry());

      final result = settings.setMaxLiveInstances(0);

      expect(result.isErr, isTrue);
      expect(settings.maxLiveInstances, 3);
    });

    test('rejects a change while an instance is live', () {
      final registry = HeadlessInstanceRegistry()..acquire('a');
      final settings = HeadlessWebViewSettings(registry);

      final result = settings.setMaxLiveInstances(6);

      expect(result.isErr, isTrue);
      expect(settings.maxLiveInstances, 3);
    });

    test('accepts a change before any instance is live', () {
      final settings = HeadlessWebViewSettings(HeadlessInstanceRegistry());

      final result = settings.setMaxLiveInstances(6);

      expect(result.isOk, isTrue);
      expect(settings.maxLiveInstances, 6);
    });
  });
}
