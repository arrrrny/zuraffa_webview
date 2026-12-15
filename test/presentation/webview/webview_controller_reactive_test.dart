import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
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

    test('page info and history reads fill their signals', () async {
      expect(controller.pageInfo.value, isNull);
      expect(controller.webHistory.value, isNull);

      await controller.readPageInfo();
      await controller.readWebHistory();

      expect(controller.pageInfo.value, isNotNull);
      expect(controller.webHistory.value, isNotNull);
    });

    test('dispatch routes a navigation intent and mirrors the slice', () async {
      final ctx = ZfaContext.root(traceId: 'reactive-test');
      final result = await controller.dispatch(
        ReloadIntent(webViewId: 'w1'),
        ctx,
      );

      expect(result.isOk, isTrue);
      expect(port.reloadCalls, 1);
      expect(
        controller.navigationSlice.value,
        isA<AsyncSliceReady<NavigationState>>(),
      );
    });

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
