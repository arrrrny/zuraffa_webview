import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_web_history_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

/// One adapter under contract test: its port plus a way to script its events.
abstract interface class PortHarness {
  /// The adapter instance.
  WebViewPlatformPort get port;

  /// How many calls have reached the platform host so far, or `null` when the
  /// harness cannot observe that boundary (it drives the real platform).
  int? get platformCalls;

  /// Emits an event as the platform engine would.
  void emit(WebViewEvent event);

  /// Releases the harness resources.
  Future<void> close();
}

CreateWebViewIntent _createIntent() => CreateWebViewIntent(
  profileId: 'default',
  initialUrl: 'https://a.test/',
  settingsJson: '{"javaScriptEnabled":true}',
);

LoadRequestIntent _loadIntent(String webViewId) => LoadRequestIntent(
  webViewId: webViewId,
  loadType: 'remote',
  uri: 'https://a.test/next',
  method: 'get',
  headersJson: '{}',
  body: null,
  html: null,
  baseUri: null,
);

/// Runs the shared contract every platform adapter must satisfy
/// (contracts/platform-port.md).
void runPlatformPortContract(
  String name,
  PortHarness Function() harnessFactory,
) {
  group('$name platform port contract', () {
    late PortHarness harness;
    late ZfaContext context;

    setUp(() {
      harness = harnessFactory();
      context = ZfaContext.root(traceId: 'contract');
    });

    tearDown(() => harness.close());

    Future<WebViewHandle> open() async {
      final created = await harness.port.createView(
        _createIntent(),
        requestId: 'create',
        context: context,
      );
      expect(
        created.isOk,
        isTrue,
        reason: 'create failed: ${created.errorOrNull}',
      );
      return created.valueOrNull!;
    }

    test('create yields a handle that accepts reads', () async {
      final handle = await open();

      final read = await harness.port.readNavigationState(
        ReadNavigationStateIntent(webViewId: handle.id),
        requestId: 'read',
        context: context,
      );

      expect(read.isOk, isTrue);
    });

    test('dispose is idempotent', () async {
      final handle = await open();

      final first = await harness.port.disposeView(
        DisposeWebViewIntent(webViewId: handle.id),
        requestId: 'd1',
        context: context,
      );
      final second = await harness.port.disposeView(
        DisposeWebViewIntent(webViewId: handle.id),
        requestId: 'd2',
        context: context,
      );

      expect(first.isOk, isTrue);
      expect(second.isOk, isTrue);
    });

    test('every operation after dispose fails with webview.disposed', () async {
      final handle = await open();
      await harness.port.disposeView(
        DisposeWebViewIntent(webViewId: handle.id),
        requestId: 'dispose',
        context: context,
      );

      final operations = <String, Future<Result<Object?, AppFailure>>>{
        'read': harness.port.readNavigationState(
          ReadNavigationStateIntent(webViewId: handle.id),
          requestId: 'r1',
          context: context,
        ),
        'load': harness.port.loadRequest(
          _loadIntent(handle.id),
          requestId: 'r2',
          context: context,
        ),
        'reload': harness.port.reload(
          ReloadIntent(webViewId: handle.id),
          requestId: 'r3',
          context: context,
        ),
        'stop': harness.port.stopLoading(
          StopLoadingIntent(webViewId: handle.id),
          requestId: 'r4',
          context: context,
        ),
        'back': harness.port.goBack(
          GoBackIntent(webViewId: handle.id),
          requestId: 'r5',
          context: context,
        ),
        'forward': harness.port.goForward(
          GoForwardIntent(webViewId: handle.id),
          requestId: 'r6',
          context: context,
        ),
      };

      for (final entry in operations.entries) {
        final result = await entry.value;
        expect(result.isErr, isTrue, reason: entry.key);
        expect(result.errorOrNull?.code, 'webview.disposed', reason: entry.key);
      }
    });

    test('history and page-info operations pass or refuse typed', () async {
      final handle = await open();

      final results = <String, Result<Object?, AppFailure>>{
        'goToHistoryEntry': await harness.port.goToHistoryEntry(
          GoToHistoryEntryIntent(webViewId: handle.id, index: 0),
          requestId: 'g',
          context: context,
        ),
        'readWebHistory': await harness.port.readWebHistory(
          ReadWebHistoryIntent(webViewId: handle.id),
          requestId: 'h',
          context: context,
        ),
        'reloadFromOrigin': await harness.port.reloadFromOrigin(
          ReloadFromOriginIntent(webViewId: handle.id),
          requestId: 'ro',
          context: context,
        ),
        'readPageInfo': await harness.port.readPageInfo(
          ReadPageInfoIntent(webViewId: handle.id),
          requestId: 'p',
          context: context,
        ),
      };

      for (final entry in results.entries) {
        final result = entry.value;
        expect(
          result.isOk || result.errorOrNull?.code == 'webview.unsupported',
          isTrue,
          reason: '${entry.key}: ${result.errorOrNull}',
        );
      }
    });

    test('events are forwarded in order and stop after dispose', () async {
      final handle = await open();
      final received = <WebViewEvent>[];
      var done = false;
      harness.port
          .eventsOf(handle.id)
          .listen(received.add, onDone: () => done = true);

      final first = Created.fromTrusted(webViewId: handle.id);
      final second = ProgressChanged.fromTrusted(
        webViewId: handle.id,
        progress: 0.5,
      );
      harness.emit(first);
      harness.emit(second);
      await Future<void>.delayed(Duration.zero);

      await harness.port.disposeView(
        DisposeWebViewIntent(webViewId: handle.id),
        requestId: 'dispose',
        context: context,
      );
      harness.emit(Disposed.fromTrusted(webViewId: handle.id));
      await Future<void>.delayed(Duration.zero);

      // The adapter delivers its own created event first (replayed from the
      // create call), then the engine events in order.
      expect(received.first, isA<Created>());
      expect(received.skip(1), [first, second]);
      expect(done, isTrue);
    });
  });
}
