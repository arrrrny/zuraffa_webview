import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/page_info/page_info.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history/web_history.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_effective_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_web_history_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';

import '../../helpers/fake_webview_content_host.dart';
import '../../helpers/settings_wire_fixtures.dart';

final context = ZfaContext.root(traceId: 't');

Future<HostWebViewAdapter> liveAdapter({FakeWebViewContentHost? host}) async {
  final adapter = HostWebViewAdapter(host ?? FakeWebViewContentHost());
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
  group('HostWebViewAdapter kernel ports', () {
    test('initialNavigationStateOf answers the neutral state', () async {
      final adapter = await liveAdapter();

      final state = adapter.initialNavigationStateOf('w1');

      expect(state.url, isNull);
      expect(state.progress, 0);
      expect(state.canGoBack, isFalse);
    });

    test('profileStoreKeys resolves through the shared registry', () async {
      final adapter = await liveAdapter();

      expect(adapter.profileStoreKeys.storeKey('p'), 'p');
    });

    test('createPrintJobRegistry mints an independent registry', () async {
      final adapter = await liveAdapter();

      final first = adapter.createPrintJobRegistry();
      final second = adapter.createPrintJobRegistry();

      expect(identical(first, second), isFalse);
      await first.dispose();
      await second.dispose();
    });
  });

  group('HostWebViewAdapter history and page info (FR-001, FR-003, FR-004, FR-006)', () {
    test('goToHistoryEntry forwards the index exactly once [U21]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.goToHistoryEntry(
        GoToHistoryEntryIntent(webViewId: 'w1', index: 2),
        requestId: 'r',
        context: context,
      );

      expect(result.isOk, isTrue);
      expect(host.goToHistoryIndexes, [2]);
    });

    test(
      'goToHistoryEntry reports the host navigation state, not a guess [U21a]',
      () async {
        final host = FakeWebViewContentHost()
          ..stateResult = Result.ok(
            NavigationState.fromTrusted(
              url: Uri.parse('https://b.test/after'),
              title: 'After',
              isLoading: false,
              progress: 1,
              canGoBack: true,
              canGoForward: false,
            ),
          );
        final adapter = await liveAdapter(host: host);

        final result = await adapter.goToHistoryEntry(
          GoToHistoryEntryIntent(webViewId: 'w1', index: 1),
          requestId: 'r',
          context: context,
        );

        expect(result.valueOrNull?.url, Uri.parse('https://b.test/after'));
        expect(result.valueOrNull?.title, 'After');
        expect(result.valueOrNull?.canGoBack, isTrue);
        expect(host.calls, contains('read(w1)'));
      },
    );

    test('readWebHistory maps order and the current index [U22]', () async {
      final host = FakeWebViewContentHost()
        ..historyResult = Result.ok({
          'currentIndex': 1,
          'entries': [
            {
              'index': 0,
              'url': 'https://a.test/',
              'title': 'A',
              'isCurrent': false,
            },
            {
              'index': 1,
              'url': 'https://b.test/',
              'title': 'B',
              'isCurrent': true,
            },
          ],
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.readWebHistory(
        ReadWebHistoryIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      final WebHistory history = result.valueOrNull!;
      expect(history.currentIndex, 1);
      expect(history.entries.map((e) => e.index), [0, 1]);
      expect(history.entries.map((e) => e.url), [
        Uri.parse('https://a.test/'),
        Uri.parse('https://b.test/'),
      ]);
      expect(history.entries.map((e) => e.isCurrent), [false, true]);
    });

    test(
      'readWebHistory maps an empty reply to an empty history [U23]',
      () async {
        final host = FakeWebViewContentHost()
          ..historyResult = Result.ok({
            'currentIndex': -1,
            'entries': <Object?>[],
          });
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readWebHistory(
          ReadWebHistoryIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        expect(result.valueOrNull!.entries, isEmpty);
        expect(result.valueOrNull!.currentIndex, -1);
      },
    );

    test('reloadFromOrigin forwards exactly once [U24]', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      await adapter.reloadFromOrigin(
        ReloadFromOriginIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      expect(host.reloadFromOriginCalls, 1);
    });

    test('reloadFromOrigin reports the host navigation state [U24a]', () async {
      final host = FakeWebViewContentHost()
        ..stateResult = Result.ok(
          NavigationState.fromTrusted(
            url: Uri.parse('https://a.test/reloaded'),
            title: 'Reloaded',
            isLoading: true,
            progress: 0.2,
            canGoBack: false,
            canGoForward: true,
          ),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.reloadFromOrigin(
        ReloadFromOriginIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull?.url, Uri.parse('https://a.test/reloaded'));
      expect(result.valueOrNull?.progress, 0.2);
      expect(result.valueOrNull?.canGoForward, isTrue);
      expect(host.calls, contains('read(w1)'));
    });

    test('readPageInfo maps every field [U25]', () async {
      final host = FakeWebViewContentHost()
        ..pageInfoResult = Result.ok({
          'url': 'https://b.test/after',
          'originalUrl': 'https://b.test/before',
          'title': 'After',
          'progress': 0.5,
          'isLoading': true,
          'hasOnlySecureContent': false,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.readPageInfo(
        ReadPageInfoIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      final PageInfo page = result.valueOrNull!;
      expect(page.url, Uri.parse('https://b.test/after'));
      expect(page.originalUrl, Uri.parse('https://b.test/before'));
      expect(page.title, 'After');
      expect(page.progress, 0.5);
      expect(page.isLoading, isTrue);
      expect(page.hasOnlySecureContent, isFalse);
    });

    test(
      'readWebHistory degrades a non-map reply to an empty history [U25a]',
      () async {
        final host = FakeWebViewContentHost()..historyResult = Result.ok('raw');
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readWebHistory(
          ReadWebHistoryIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        expect(result.valueOrNull!.currentIndex, -1);
        expect(result.valueOrNull!.entries, isEmpty);
      },
    );

    test(
      'readWebHistory defaults the current index to 0 when absent [U25b]',
      () async {
        final host = FakeWebViewContentHost()
          ..historyResult = Result.ok({
            'entries': [
              {'index': 0, 'url': 'https://a.test/'},
            ],
          });
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readWebHistory(
          ReadWebHistoryIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        expect(result.valueOrNull!.currentIndex, 0);
      },
    );

    test(
      'readPageInfo degrades a non-map reply to documented defaults [U25c]',
      () async {
        final host = FakeWebViewContentHost()..pageInfoResult = Result.ok(42);
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readPageInfo(
          ReadPageInfoIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        final PageInfo page = result.valueOrNull!;
        expect(page.url, isNull);
        expect(page.originalUrl, isNull);
        expect(page.title, isNull);
        expect(page.progress, 0);
        expect(page.isLoading, isFalse);
        expect(page.hasOnlySecureContent, isFalse);
      },
    );

    test('readEffectiveSettings refuses a non-map reply typed', () async {
      final host = FakeWebViewContentHost()
        ..effectiveSettingsResult = Result.ok(42);
      final adapter = await liveAdapter(host: host);

      final result = await adapter.readEffectiveSettings(
        ReadEffectiveSettingsIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.code, 'webview.platformFailure');
      expect(result.errorOrNull!.message, contains('not a map'));
      expect(host.effectiveSettingsReads, ['w1']);
    });

    test(
      'readEffectiveSettings refuses a reply without a settings map',
      () async {
        final host = FakeWebViewContentHost()
          ..effectiveSettingsResult = Result.ok(<String, Object?>{
            'report': settingsReportWire(),
          });
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readEffectiveSettings(
          ReadEffectiveSettingsIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.platformFailure');
        expect(result.errorOrNull!.message, contains('no settings map'));
      },
    );

    test(
      'readEffectiveSettings names the fields of a malformed settings map',
      () async {
        final host = FakeWebViewContentHost()
          ..effectiveSettingsResult = Result.ok(<String, Object?>{
            'settings': <String, Object?>{
              ...requiredSettingsWire(),
              'javaScriptEnabled': null,
            },
            'report': settingsReportWire(),
          });
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readEffectiveSettings(
          ReadEffectiveSettingsIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.platformFailure');
        expect(
          result.errorOrNull!.message,
          contains('settings that do not decode (/javaScriptEnabled)'),
        );
      },
    );

    test(
      'readEffectiveSettings refuses a reply without a report map',
      () async {
        final host = FakeWebViewContentHost()
          ..effectiveSettingsResult = Result.ok(<String, Object?>{
            'settings': requiredSettingsWire(),
          });
        final adapter = await liveAdapter(host: host);

        final result = await adapter.readEffectiveSettings(
          ReadEffectiveSettingsIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.platformFailure');
        expect(result.errorOrNull!.message, contains('no report map'));
      },
    );

    test('readEffectiveSettings refuses a malformed report', () async {
      final host = FakeWebViewContentHost()
        ..effectiveSettingsResult = Result.ok(<String, Object?>{
          'settings': requiredSettingsWire(),
          'report': <String, Object?>{'platform': 'macos'},
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.readEffectiveSettings(
        ReadEffectiveSettingsIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull!.code, 'webview.platformFailure');
      expect(
        result.errorOrNull!.message,
        contains('report that does not decode'),
      );
    });

    test('readEffectiveSettings decodes settings and report', () async {
      final host = FakeWebViewContentHost()
        ..effectiveSettingsResult = Result.ok(<String, Object?>{
          'settings': <String, Object?>{
            ...requiredSettingsWire(),
            'forceDark': 'AUTO',
          },
          'report': settingsReportWire(
            applied: <String>['javaScriptEnabled'],
            unsupported: <String>['forceDark'],
          ),
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.readEffectiveSettings(
        ReadEffectiveSettingsIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      final effective = result.valueOrNull!;
      expect(effective.settings.javaScriptEnabled, isTrue);
      expect(effective.settings.forceDark, 'AUTO');
      expect(effective.report.platform, 'macos');
      expect(effective.report.applied, ['javaScriptEnabled']);
      expect(effective.report.unsupported, ['forceDark']);
    });

    test(
      'an undeclared operation refuses typed and never reaches the host [U26]',
      () async {
        final host = FakeWebViewContentHost()
          ..capabilities = FakeWebViewContentHost.capabilitiesWithout([
            'goToHistoryEntry',
          ]);
        final adapter = await liveAdapter(host: host);

        final result = await adapter.goToHistoryEntry(
          GoToHistoryEntryIntent(webViewId: 'w1', index: 0),
          requestId: 'r',
          context: context,
        );

        expect(result.errorOrNull?.code, 'webview.unsupported');
        expect(host.goToHistoryIndexes, isEmpty);
      },
    );

    test('a host failure surfaces typed with its code [U27]', () async {
      final failure = AppFailure.network(message: 'offline');
      final host = FakeWebViewContentHost()
        ..historyResult = Result.err(failure);
      final adapter = await liveAdapter(host: host);

      final result = await adapter.readWebHistory(
        ReadWebHistoryIntent(webViewId: 'w1'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, failure.code);
    });

    test('a host that throws synchronously maps to AppFailure [U29]', () async {
      final host = FakeWebViewContentHost()
        ..loadHtmlSyncThrow = StateError('boom');
      final adapter = await liveAdapter(host: host);

      final result = await adapter.loadRequest(
        LoadRequestIntent(
          webViewId: 'w1',
          loadType: 'html',
          method: 'get',
          headersJson: '{}',
          html: '<p>x</p>',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, isNotNull);
    });

    test('a disposed view refuses all four operations [U28]', () async {
      final adapter = await liveAdapter();
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'd',
        context: context,
      );

      for (final result in [
        await adapter.goToHistoryEntry(
          GoToHistoryEntryIntent(webViewId: 'w1', index: 0),
          requestId: 'r',
          context: context,
        ),
        await adapter.readWebHistory(
          ReadWebHistoryIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        ),
        await adapter.reloadFromOrigin(
          ReloadFromOriginIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        ),
        await adapter.readPageInfo(
          ReadPageInfoIntent(webViewId: 'w1'),
          requestId: 'r',
          context: context,
        ),
      ]) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
    });
  });

  group('HostWebViewAdapter load request forwarding (#152)', () {
    Future<Result<NavigationState, AppFailure>> load(
      FakeWebViewContentHost host, {
      String method = 'get',
      String headersJson = '{}',
      String? body,
    }) async {
      final adapter = await liveAdapter(host: host);
      return adapter.loadRequest(
        LoadRequestIntent(
          webViewId: 'w1',
          loadType: 'remote',
          uri: 'https://a.test/next',
          method: method,
          headersJson: headersJson,
          body: body,
        ),
        requestId: 'r',
        context: context,
      );
    }

    test('forwards method, headers and body to the host', () async {
      final host = FakeWebViewContentHost();

      final result = await load(
        host,
        method: 'post',
        headersJson: '{"x-token":"abc","accept":"text/html"}',
        body: 'a=1',
      );

      expect(result.isOk, isTrue);
      final navigation = host.navigations.single;
      expect(navigation.webViewId, 'w1');
      expect(navigation.uri, Uri.parse('https://a.test/next'));
      expect(navigation.method, 'POST');
      expect(navigation.headers, {'x-token': 'abc', 'accept': 'text/html'});
      expect(navigation.body, 'a=1');
    });

    test('a malformed headersJson is refused typed before the host', () async {
      for (final raw in <String>['not json', '[]', '"x"', '{"a":1}']) {
        final host = FakeWebViewContentHost();

        final result = await load(host, headersJson: raw);

        expect(result.errorOrNull?.code, 'webview.invalidRequest', reason: raw);
        expect(host.navigations, isEmpty, reason: raw);
      }
    });

    test('an empty headersJson sends no headers', () async {
      final host = FakeWebViewContentHost();

      final result = await load(host, headersJson: '');

      expect(result.isOk, isTrue);
      expect(host.navigations.single.headers, isEmpty);
    });
  });
}
