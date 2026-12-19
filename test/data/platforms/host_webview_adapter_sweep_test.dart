import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/intents/sweep_orphaned_stores_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 'sweep');

void main() {
  group('sweepOrphanedStores', () {
    test('forwards the active profile ids and maps the report', () async {
      final host = FakeWebViewContentHost()
        ..sweepOrphanedStoresResult = Result.ok(<Object?, Object?>{
          'sweptCount': 2,
          'removedIdentifiers': <Object?>['id-1', 7, 'id-2'],
        });
      final adapter = HostWebViewAdapter(host);

      final result = await adapter.sweepOrphanedStores(
        SweepOrphanedStoresIntent(activeProfileIds: const ['default', 'work']),
        requestId: 'r1',
        context: context,
      );

      expect(result.valueOrNull?.sweptCount, 2);
      expect(result.valueOrNull?.removedIdentifiers, ['id-1', 'id-2']);
      expect(host.sweptActiveProfileIds, [
        ['default', 'work'],
      ]);
    });

    test('a malformed report degrades to a zero sweep', () async {
      final host = FakeWebViewContentHost()
        ..sweepOrphanedStoresResult = Result.ok(<Object?, Object?>{
          'sweptCount': -3,
          'removedIdentifiers': 'not-a-list',
        });
      final adapter = HostWebViewAdapter(host);

      final result = await adapter.sweepOrphanedStores(
        SweepOrphanedStoresIntent(activeProfileIds: const []),
        requestId: 'r2',
        context: context,
      );

      expect(result.valueOrNull?.sweptCount, 0);
      expect(result.valueOrNull?.removedIdentifiers, isEmpty);
    });

    test(
      'a positive count with malformed identifiers degrades to zero',
      () async {
        final host = FakeWebViewContentHost()
          ..sweepOrphanedStoresResult = Result.ok(<Object?, Object?>{
            'sweptCount': 2,
            'removedIdentifiers': 'not-a-list',
          });
        final adapter = HostWebViewAdapter(host);

        final result = await adapter.sweepOrphanedStores(
          SweepOrphanedStoresIntent(activeProfileIds: const []),
          requestId: 'r5',
          context: context,
        );

        expect(result.valueOrNull?.sweptCount, 0);
        expect(result.valueOrNull?.removedIdentifiers, isEmpty);
      },
    );

    test('a host failure stays typed', () async {
      final failure = AppFailure.unexpected(
        message: 'boom',
        code: 'webview.unknown',
      );
      final host = FakeWebViewContentHost()
        ..sweepOrphanedStoresResult = Result.err(failure);
      final adapter = HostWebViewAdapter(host);

      final result = await adapter.sweepOrphanedStores(
        SweepOrphanedStoresIntent(activeProfileIds: const ['default']),
        requestId: 'r3',
        context: context,
      );

      expect(result.errorOrNull, same(failure));
    });

    test('an undeclared platform refuses typed before the host', () async {
      final host = FakeWebViewContentHost(
        capabilities: PlatformCapabilities.fromTrusted(
          platform: 'bare',
          supportedOperations: const [],
          supportsEmbedded: false,
          supportsHeadless: false,
          supportsBrowser: false,
          supportsBridge: false,
          supportsCapture: false,
          supportsInterception: false,
          supportsFileAccess: false,
        ),
      );
      final adapter = HostWebViewAdapter(host);

      final result = await adapter.sweepOrphanedStores(
        SweepOrphanedStoresIntent(activeProfileIds: const ['default']),
        requestId: 'r4',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
      expect(host.sweptActiveProfileIds, isEmpty);
    });
  });
}
