import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/keep_alive_config/keep_alive_config.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_keep_alive.dart';

import '../../helpers/fake_webview_content_host.dart';

Future<(WebViewController, FakeWebViewContentHost)> controllerFor(
  String viewId,
) async {
  final host = FakeWebViewContentHost(viewId: viewId);
  final created = await WebViewController.create(
    port: HostWebViewAdapter(host),
  );
  return (created.valueOrNull!, host);
}

void main() {
  group('KeepAliveViewRegistry (FR-004, FR-005, SC-002, SC-003)', () {
    test('a parked view is returned on re-attach and never disposed', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 2),
      );
      final (controller, host) = await controllerFor('w1');

      final parked = await registry.park('tab-1', controller);

      expect(parked.valueOrNull, isNull);
      expect(registry.contains('tab-1'), isTrue);
      expect(registry.limit, 2);
      expect(registry.length, 1);
      expect(registry.keys, ['tab-1']);
      expect(host.calls.where((call) => call.startsWith('dispose(')), isEmpty);

      final taken = registry.take('tab-1');

      expect(identical(taken, controller), isTrue);
      expect(registry.contains('tab-1'), isFalse);
      expect(host.calls.where((call) => call.startsWith('dispose(')), isEmpty);
      await controller.dispose();
    });

    test('parking a live key is a conflict', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 3),
      );
      final (first, _) = await controllerFor('w1');
      final (second, host) = await controllerFor('w2');
      await registry.park('k', first);

      final result = await registry.park('k', second);

      expect(result.errorOrNull?.code, 'webview.conflict');
      expect(host.calls.where((call) => call.startsWith('dispose(')), isEmpty);
      await registry.disposeAll();
      await second.dispose();
    });

    test('an empty key is an invalid request', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 3),
      );
      final (controller, _) = await controllerFor('w1');

      final result = await registry.park('', controller);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      await controller.dispose();
    });

    test('a non-positive limit is an invalid request', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 0),
      );
      final (controller, _) = await controllerFor('w1');

      final result = await registry.park('k', controller);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      await controller.dispose();
    });

    test('the oldest view is released when the limit is exceeded', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 1),
      );
      final (first, firstHost) = await controllerFor('w1');
      final (second, secondHost) = await controllerFor('w2');
      await registry.park('old', first);

      final result = await registry.park('new', second);

      expect(result.valueOrNull, 'old');
      expect(registry.keys, ['new']);
      expect(
        firstHost.calls.where((call) => call.startsWith('dispose(')),
        hasLength(1),
      );
      expect(
        secondHost.calls.where((call) => call.startsWith('dispose(')),
        isEmpty,
      );
      await registry.disposeAll();
    });

    test('release disposes exactly the named view', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 3),
      );
      final (first, firstHost) = await controllerFor('w1');
      final (second, secondHost) = await controllerFor('w2');
      await registry.park('a', first);
      await registry.park('b', second);

      await registry.release('a');
      await registry.release('missing');

      expect(registry.keys, ['b']);
      expect(firstHost.calls, contains('dispose(w1)'));
      expect(
        secondHost.calls.where((call) => call.startsWith('dispose(')),
        isEmpty,
      );
      await registry.disposeAll();
    });

    test('disposeAll releases every retained view', () async {
      final registry = KeepAliveViewRegistry(
        config: const KeepAliveConfig.fromTrusted(limit: 3),
      );
      final (first, firstHost) = await controllerFor('w1');
      final (second, secondHost) = await controllerFor('w2');
      await registry.park('a', first);
      await registry.park('b', second);

      await registry.disposeAll();

      expect(registry.length, 0);
      expect(firstHost.calls, contains('dispose(w1)'));
      expect(secondHost.calls, contains('dispose(w2)'));
    });
  });
}
