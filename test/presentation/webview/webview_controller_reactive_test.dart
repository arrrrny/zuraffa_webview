import 'package:flutter_test/flutter_test.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/testing.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/page_info/page_info.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

/// Allocation pressure that provokes a collection without any real-time
/// sleep: the detector needs the VM to have run a GC pass before its verdict,
/// and a heap of short-lived lists is the standard provocation (ZFC-016).
List<List<int>>? _junk;

Future<void> _collectionPressure() async {
  for (var round = 0; round < 20; round++) {
    _junk = List<List<int>>.generate(
      200,
      (index) => List<int>.filled(1000, index),
    );
    _junk?.length;
    await Future<void>.delayed(Duration.zero);
    _junk = null;
  }
}

/// Builds a controller, watches its reactive island, disposes it and returns
/// the detector.
///
/// The controller is a local of a separate function on purpose: once this
/// function returns no strong reference to it survives on the test's stack, so
/// the detector's weak references are the only thing left to observe.
Future<ZfaSignalLeakDetector> _disposeIsland() async {
  final detector = ZfaSignalLeakDetector();
  final controller = (await WebViewController.create(
    port: RecordingWebViewPort(),
  )).valueOrNull!;
  detector
    ..watch(controller.navigationState)
    ..watch(controller.pageInfo)
    ..watch(controller.webHistory)
    ..watch(controller.navigationSlice)
    ..watch(controller.canGoBack)
    ..watch(controller.canGoForward)
    ..watch(controller.isLoading);
  // Reading each computed subscribes it to the navigation signal, so the
  // detector watches a real graph and not seven isolated nodes.
  controller.canGoBack.value;
  controller.canGoForward.value;
  controller.isLoading.value;
  await controller.dispose();
  return detector;
}

void main() {
  group('WebViewController reactive surface (ZFC-004)', () {
    late RecordingWebViewPort port;
    late WebViewController controller;

    setUp(() async {
      port = RecordingWebViewPort();
      controller = (await WebViewController.create(port: port)).valueOrNull!;
    });

    tearDown(() async {
      await controller.dispose();
    });

    test('exposes the navigation state as a ZfaSignal', () {
      expect(controller.navigationState, isA<ZfaSignal<NavigationState>>());
      expect(controller.state, same(controller.navigationState));
    });

    test('computed flags track the navigation signal', () async {
      expect(controller.canGoBack.value, isFalse);
      expect(controller.canGoForward.value, isFalse);
      expect(controller.isLoading.value, isFalse);

      port.emit(
        NavigationStateChanged.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/'),
          title: 'A',
          progress: 0.5,
          canGoBack: true,
          canGoForward: true,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(controller.canGoBack.value, isTrue);
      expect(controller.canGoForward.value, isTrue);
      expect(controller.isLoading.value, isTrue);
    });

    test('every MockScenarioPolicy drives a typed outcome', () async {
      Result<PageInfo, AppFailure> scenario(MockScenarioPolicy policy) {
        final info = PageInfo.fromTrusted(
          url: Uri.parse('https://a.test/'),
          originalUrl: Uri.parse('https://a.test/'),
          title: 'A',
          progress: 1,
          isLoading: false,
          hasOnlySecureContent: true,
        );
        return switch (policy) {
          MockScenarioPolicy.happyPath => Result.ok(info),
          // An empty result is still a successful read: the platform answered
          // with an entity carrying no page data.
          MockScenarioPolicy.empty => Result.ok(
            PageInfo.fromTrusted(
              url: null,
              originalUrl: null,
              title: null,
              progress: 0,
              isLoading: false,
              hasOnlySecureContent: false,
            ),
          ),
          MockScenarioPolicy.failure => Result.err(
            AppFailure.unexpected(message: 'boom', code: 'webview.failed'),
          ),
          MockScenarioPolicy.timeout => Result.err(
            AppFailure.timeout(message: 'readPageInfo timed out'),
          ),
          MockScenarioPolicy.cancelled => Result.err(
            AppFailure.cancelled(message: 'readPageInfo cancelled'),
          ),
        };
      }

      for (final policy in MockScenarioPolicy.values) {
        port.readPageInfoResult = scenario(policy);
        final before = controller.pageInfo.value;
        final result = await controller.readPageInfo();
        final succeeded =
            policy == MockScenarioPolicy.happyPath ||
            policy == MockScenarioPolicy.empty;
        expect(result.isOk, succeeded, reason: '$policy');
        expect(
          controller.pageInfo.value,
          succeeded ? isNotNull : equals(before),
          reason: 'a refused read never poisons the cached signal ($policy)',
        );
      }
    });

    test('page info and history reads fill their signals', () async {
      expect(controller.pageInfo.value, isNull);
      expect(controller.webHistory.value, isNull);

      await controller.readPageInfo();
      await controller.readWebHistory();

      expect(controller.pageInfo.value, isNotNull);
      expect(controller.webHistory.value, isNotNull);
    });

    test(
      'dispatch routes every navigation intent and mirrors the slice',
      () async {
        final ctx = ZfaContext.root(traceId: 'reactive-test');

        Future<Result<NavigationState?, AppFailure>> dispatch(
          ZorphyIntentBase intent,
        ) => controller.dispatch(intent, ctx);

        expect(
          (await dispatch(
            LoadRequestIntent(
              webViewId: 'w1',
              loadType: 'remote',
              method: 'get',
              headersJson: '{}',
              uri: 'https://a.test/',
            ),
          )).isOk,
          isTrue,
        );
        expect(port.loadCalls, 1);

        expect((await dispatch(ReloadIntent(webViewId: 'w1'))).isOk, isTrue);
        expect(port.reloadCalls, 1);

        expect(
          (await dispatch(ReloadFromOriginIntent(webViewId: 'w1'))).isOk,
          isTrue,
        );
        expect(port.reloadFromOriginCalls, 1);

        // Back/forward short-circuit on the state's flags, so the engine must
        // report history before the dispatch can reach the port.
        port.emit(
          NavigationStateChanged.fromTrusted(
            webViewId: 'w1',
            url: Uri.parse('https://a.test/'),
            title: 'A',
            progress: 1,
            canGoBack: true,
            canGoForward: true,
          ),
        );
        await Future<void>.delayed(Duration.zero);

        expect((await dispatch(GoBackIntent(webViewId: 'w1'))).isOk, isTrue);
        expect(port.goBackCalls, 1);

        expect((await dispatch(GoForwardIntent(webViewId: 'w1'))).isOk, isTrue);
        expect(port.goForwardCalls, 1);

        expect(
          (await dispatch(StopLoadingIntent(webViewId: 'w1'))).isOk,
          isTrue,
        );
        expect(port.stopCalls, 1);

        expect(
          (await dispatch(ReadNavigationStateIntent(webViewId: 'w1'))).isOk,
          isTrue,
        );
        expect(port.readCalls, 1);

        // The cached history is empty, so index 0 is out of range: the arm is
        // exercised and its typed refusal is the documented outcome.
        expect(
          (await dispatch(GoToHistoryEntryIntent(webViewId: 'w1', index: 0)))
              .isErr,
          isTrue,
        );
        expect(port.readWebHistoryCalls, 1);

        expect(
          controller.navigationSlice.value,
          isA<AsyncSliceFailed<NavigationState>>(),
        );
      },
    );

    test(
      'dispatch rejects an unsupported intent with a typed failure',
      () async {
        final ctx = ZfaContext.root(traceId: 'reactive-test');
        final result = await controller.dispatch(
          ReadPageInfoIntent(webViewId: 'w1'),
          ctx,
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull!.code, 'webview.invalidRequest');
        expect(
          controller.navigationSlice.value,
          isA<AsyncSliceFailed<NavigationState>>(),
        );
      },
    );
  });

  test(
    'disposal releases the reactive island (ZfaSignalLeakDetector)',
    () async {
      final detector = await _disposeIsland();
      final report = await detector.verify(_collectionPressure);

      expect(
        report.certified,
        isTrue,
        reason: 'retained node indexes: ${report.retained}',
      );
    },
  );
}
