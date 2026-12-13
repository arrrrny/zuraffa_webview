import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/headless_instance_registry.dart';
import 'package:zuraffa_webview/src/presentation/webview/headless_webview.dart';

void main() {
  group('HeadlessInstanceRegistry (FR-027)', () {
    test('accepts exactly the cap, then releases the least-recently-used', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 2);

      expect(registry.acquire('a').valueOrNull, isNull);
      expect(registry.acquire('b').valueOrNull, isNull);
      final third = registry.acquire('c');

      expect(third.valueOrNull, 'a');
      expect(registry.liveCount, 2);
      expect(registry.liveIds, containsAll(['b', 'c']));
    });

    test('re-acquiring an id makes it the most recently used', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 2)
        ..acquire('a')
        ..acquire('b')
        ..acquire('a');

      expect(registry.acquire('c').valueOrNull, 'b');
    });

    test('with nothing releasable it fails with webview.capacityExceeded', () {
      final registry = HeadlessInstanceRegistry(
        maxLiveInstances: 1,
        canRelease: (_) => false,
      )..acquire('a');

      final result = registry.acquire('b');

      expect(result.isErr, isTrue);
      expect(result.errorOrNull?.code, 'webview.capacityExceeded');
      expect(registry.liveIds, ['a']);
    });

    test('release frees a slot', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 1)
        ..acquire('a')
        ..release('a');

      expect(registry.liveCount, 0);
      expect(registry.acquire('b').valueOrNull, isNull);
    });

    test('one hundred create/dispose cycles leave nothing live', () {
      final registry = HeadlessInstanceRegistry(maxLiveInstances: 3);

      for (var i = 0; i < 100; i++) {
        expect(registry.acquire('w$i').isOk, isTrue, reason: 'cycle $i');
        registry.release('w$i');
        expect(registry.liveCount, 0, reason: 'cycle $i');
      }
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
  test('setters', () {
    final r = HeadlessInstanceRegistry(maxLiveInstances: 2);
    r.maxLiveInstances = 1;
    r.canRelease = (_) => false;
    r.release('ghost');
    expect(r.maxLiveInstances, 1);
    expect(r.liveCount, 0);
  });

  test('rejects a cap below one on construction and setter', () {
    expect(
      () => HeadlessInstanceRegistry(maxLiveInstances: 0),
      throwsA(isA<ArgumentError>()),
    );

    final registry = HeadlessInstanceRegistry(maxLiveInstances: 2);
    expect(() => registry.maxLiveInstances = 0, throwsA(isA<ArgumentError>()));
    expect(registry.maxLiveInstances, 2);
  });
}
