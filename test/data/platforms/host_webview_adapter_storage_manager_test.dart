import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

Future<HostWebViewAdapter> liveAdapter(FakeWebViewContentHost host) async {
  final adapter = HostWebViewAdapter(host);
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

void main() {
  group('Storage origin manager (US3, FR-009..FR-011, SC-004)', () {
    test(
      'listStorageOrigins returns each origin exactly once, sorted',
      () async {
        final host = FakeWebViewContentHost()
          ..storageOriginsResult = Result.ok(<Object?>[
            'https://b.test',
            'https://a.test',
            'https://b.test',
          ]);
        final adapter = await liveAdapter(host);

        final result = await adapter.listStorageOrigins('w1', area: 'local');

        expect(result.valueOrNull, ['https://a.test', 'https://b.test']);
        expect(host.storageOriginLists, [('w1', 'local')]);
      },
    );

    test('listStorageOrigins forwards a null area as every area', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      await adapter.listStorageOrigins('w1');

      expect(host.storageOriginLists, [('w1', null)]);
    });

    test(
      'listStorageOrigins refuses an unknown area before the host',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.listStorageOrigins('w1', area: 'disk');

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.storageOriginLists, isEmpty);
      },
    );

    test('listStorageOrigins degrades a non-list reply to empty', () async {
      final host = FakeWebViewContentHost()
        ..storageOriginsResult = Result.ok('not a list');
      final adapter = await liveAdapter(host);

      final result = await adapter.listStorageOrigins('w1');

      expect(result.valueOrNull, isEmpty);
    });

    test(
      'readOriginStorage returns every key/value pair of the origin',
      () async {
        final host = FakeWebViewContentHost()
          ..originStorageReadResult = Result.ok('{"a":"1","b":"2"}');
        final adapter = await liveAdapter(host);

        final result = await adapter.readOriginStorage(
          'w1',
          'https://a.test',
          'local',
        );

        expect(result.valueOrNull!.area, 'local');
        expect(result.valueOrNull!.entries, {'a': '1', 'b': '2'});
        expect(host.originStorageReads, [('w1', 'https://a.test', 'local')]);
      },
    );

    test('readOriginStorage normalizes the origin before the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      await adapter.readOriginStorage('w1', 'https://a.test/', 'local');

      expect(host.originStorageReads, [('w1', 'https://a.test', 'local')]);
    });

    test(
      'readOriginStorage refuses a malformed origin before the host',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.readOriginStorage(
          'w1',
          'not an origin',
          'local',
        );

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.originStorageReads, isEmpty);
      },
    );

    test('readOriginStorage refuses an origin with a path', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.readOriginStorage(
        'w1',
        'https://a.test/some/page',
        'local',
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.originStorageReads, isEmpty);
    });

    test('readOriginStorage refuses an unknown area before the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.readOriginStorage(
        'w1',
        'https://a.test',
        'disk',
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.originStorageReads, isEmpty);
    });

    test('readOriginStorage surfaces a malformed payload typed', () async {
      final host = FakeWebViewContentHost()
        ..originStorageReadResult = Result.ok('not json');
      final adapter = await liveAdapter(host);

      final result = await adapter.readOriginStorage(
        'w1',
        'https://a.test',
        'local',
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('deleteOriginStorage forwards origin and area exactly once', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.deleteOriginStorage(
        'w1',
        'https://a.test',
        area: 'session',
      );

      expect(result.isOk, isTrue);
      expect(host.originStorageDeletes, [('w1', 'https://a.test', 'session')]);
    });

    test(
      'deleteOriginStorage refuses a malformed origin before the host',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.deleteOriginStorage('w1', '');

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.originStorageDeletes, isEmpty);
      },
    );

    test('deleteOriginStorage refuses an origin carrying userinfo', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.deleteOriginStorage(
        'w1',
        'https://user:pass@a.test',
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.originStorageDeletes, isEmpty);
    });

    test('deleteAllStorage clears every origin of the profile once', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      final result = await adapter.deleteAllStorage('w1');

      expect(result.isOk, isTrue);
      expect(host.deleteAllStorageCalls, 1);
    });

    test(
      'the four manager operations refuse a disposed view [FR-013]',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);
        await adapter.disposeView(
          DisposeWebViewIntent(webViewId: 'w1'),
          requestId: 'dispose',
          context: context,
        );

        expect(
          (await adapter.listStorageOrigins('w1')).errorOrNull?.code,
          'webview.disposed',
        );
        expect(
          (await adapter.readOriginStorage(
            'w1',
            'https://a.test',
            'local',
          )).errorOrNull?.code,
          'webview.disposed',
        );
        expect(
          (await adapter.deleteOriginStorage(
            'w1',
            'https://a.test',
          )).errorOrNull?.code,
          'webview.disposed',
        );
        expect(
          (await adapter.deleteAllStorage('w1')).errorOrNull?.code,
          'webview.disposed',
        );
        expect(host.storageOriginLists, isEmpty);
        expect(host.deleteAllStorageCalls, 0);
      },
    );

    test(
      'the manager operations refuse typed when the host lacks them',
      () async {
        final host = FakeWebViewContentHost()
          ..capabilities = FakeWebViewContentHost.capabilitiesWithout(const [
            'listStorageOrigins',
            'readOriginStorage',
            'deleteOriginStorage',
            'deleteAllStorage',
          ]);
        final adapter = await liveAdapter(host);

        expect(
          (await adapter.listStorageOrigins('w1')).errorOrNull?.code,
          'webview.unsupported',
        );
        expect(
          (await adapter.readOriginStorage(
            'w1',
            'https://a.test',
            'local',
          )).errorOrNull?.code,
          'webview.unsupported',
        );
        expect(
          (await adapter.deleteOriginStorage(
            'w1',
            'https://a.test',
          )).errorOrNull?.code,
          'webview.unsupported',
        );
        expect(
          (await adapter.deleteAllStorage('w1')).errorOrNull?.code,
          'webview.unsupported',
        );
      },
    );

    test('a host failure surfaces typed with its code', () async {
      final host = FakeWebViewContentHost()
        ..storageOriginsResult = Result.err(
          AppFailure.unexpected(
            message: 'boom',
            code: 'webview.storageUnavailable',
          ),
        );
      final adapter = await liveAdapter(host);

      final result = await adapter.listStorageOrigins('w1');

      expect(result.errorOrNull?.code, 'webview.storageUnavailable');
    });

    test('an origin with a query or fragment is refused', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host);

      expect(
        (await adapter.readOriginStorage(
          'w1',
          'https://a.test/?q=1',
          'local',
        )).errorOrNull?.code,
        'webview.invalidRequest',
      );
      expect(
        (await adapter.readOriginStorage(
          'w1',
          'https://a.test/#f',
          'local',
        )).errorOrNull?.code,
        'webview.invalidRequest',
      );
      expect(host.originStorageReads, isEmpty);
    });

    test('readOriginStorage maps a map reply and an empty payload', () async {
      final host = FakeWebViewContentHost()
        ..originStorageReadResult = Result.ok(<Object?, Object?>{
          'k': 'v',
          'n': 3,
        });
      final adapter = await liveAdapter(host);

      final mapped = await adapter.readOriginStorage(
        'w1',
        'https://a.test',
        'local',
      );

      expect(mapped.valueOrNull!.entries, {'k': 'v', 'n': '3'});

      host.originStorageReadResult = Result.ok(42);
      final empty = await adapter.readOriginStorage(
        'w1',
        'https://a.test',
        'local',
      );

      expect(empty.valueOrNull!.entries, isEmpty);
    });

    test(
      'deleteOriginStorage refuses an unknown area before the host',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await liveAdapter(host);

        final result = await adapter.deleteOriginStorage(
          'w1',
          'https://a.test',
          area: 'disk',
        );

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.originStorageDeletes, isEmpty);
      },
    );
  });
}
