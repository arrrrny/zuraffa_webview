import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_widget.dart';

import '../../helpers/recording_webview_port.dart';

Widget wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

/// Pumps a bounded number of frames instead of `pumpAndSettle`, which can
/// never settle while a durable task is in flight.
Future<void> pumpFrames(WidgetTester tester, {int frames = 10}) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}

void main() {
  group('WebView widget (FR-001, FR-007)', () {
    testWidgets(
      'mount creates one view and renders the surface for its handle',
      (tester) async {
        final port = RecordingWebViewPort();
        WebViewHandle? rendered;

        await tester.pumpWidget(
          wrap(
            WebView(
              port: port,
              runner: testTaskRunner(),
              initialUrl: 'https://a.test/',
              surfaceBuilder: (context, handle) {
                rendered = handle;
                return const SizedBox();
              },
            ),
          ),
        );
        await pumpFrames(tester);

        expect(port.createCalls, 1);
        expect(port.createIntent?.initialUrl, 'https://a.test/');
        expect(rendered?.id, 'w1');
      },
    );

    testWidgets('unmount disposes the self-created view exactly once', (
      tester,
    ) async {
      final port = RecordingWebViewPort();

      await tester.pumpWidget(
        wrap(
          WebView(
            port: port,
            runner: testTaskRunner(),
            surfaceBuilder: (context, handle) => const SizedBox(),
          ),
        ),
      );
      await pumpFrames(tester);
      await tester.pumpWidget(wrap(const SizedBox()));
      // The disposal chain runs through the durable task runner, whose async
      // work needs real time rather than the widget test's fake clock.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await pumpFrames(tester);

      expect(port.disposeCalls, 1);
    });

    testWidgets('a caller-owned controller is never disposed', (tester) async {
      final port = RecordingWebViewPort();
      final controller = (await WebViewController.create(
        port: port,
        runner: testTaskRunner(),
      )).valueOrNull!;

      await tester.pumpWidget(
        wrap(
          WebView(
            port: port,
            runner: testTaskRunner(),
            controller: controller,
            surfaceBuilder: (context, handle) => const SizedBox(),
          ),
        ),
      );
      await pumpFrames(tester);
      await tester.pumpWidget(wrap(const SizedBox()));
      await pumpFrames(tester);

      expect(port.disposeCalls, 0);
      await tester.runAsync(() => controller.dispose());
    });

    testWidgets('a failed create renders the typed failure', (tester) async {
      final port = RecordingWebViewPort(
        createResult: Result.err(
          AppFailure.conflict(message: 'cap', code: 'webview.capacityExceeded'),
        ),
      );

      await tester.pumpWidget(
        wrap(
          WebView(
            port: port,
            runner: testTaskRunner(),
            surfaceBuilder: (context, handle) => const SizedBox(),
          ),
        ),
      );
      await pumpFrames(tester);

      expect(find.textContaining('webview.capacityExceeded'), findsOneWidget);
    });
  });

  testWidgets('without a surface builder it falls back by platform', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);

    await tester.pumpWidget(
      wrap(WebView(port: RecordingWebViewPort(), runner: testTaskRunner())),
    );
    await pumpFrames(tester);

    expect(find.textContaining('not available on fuchsia'), findsOneWidget);
  });
  testWidgets('a configuration change recreates the owned view', (
    tester,
  ) async {
    final port = RecordingWebViewPort();
    Widget build(String settings) => wrap(
      WebView(
        port: port,
        runner: testTaskRunner(),
        settingsJson: settings,
        surfaceBuilder: (context, handle) => const SizedBox(),
      ),
    );

    await tester.pumpWidget(build('{"javaScriptEnabled":true}'));
    await pumpFrames(tester);
    expect(port.createCalls, 1);

    await tester.pumpWidget(build('{"javaScriptEnabled":false}'));
    await pumpFrames(tester);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();

    expect(port.createCalls, 2);
    expect(port.disposeCalls, 1);
  });

  testWidgets('each changing configuration field recreates the view', (
    tester,
  ) async {
    final port = RecordingWebViewPort();
    final other = RecordingWebViewPort();
    final runner = testTaskRunner();
    final otherRunner = testTaskRunner();
    Widget view({
      String? initialUrl,
      String profileId = 'default',
      RecordingWebViewPort? usePort,
      ZfaTaskRunner? useRunner,
    }) => wrap(
      WebView(
        port: usePort ?? port,
        runner: useRunner ?? runner,
        initialUrl: initialUrl,
        profileId: profileId,
        surfaceBuilder: (context, handle) => const SizedBox(),
      ),
    );

    await tester.pumpWidget(view());
    await pumpFrames(tester);
    expect(port.createCalls, 1);

    await tester.pumpWidget(view(initialUrl: 'https://a.test/'));
    await pumpFrames(tester);
    expect(port.createCalls, 2);

    await tester.pumpWidget(
      view(initialUrl: 'https://a.test/', profileId: 'work'),
    );
    await pumpFrames(tester);
    expect(port.createCalls, 3);

    await tester.pumpWidget(
      view(initialUrl: 'https://a.test/', profileId: 'work', usePort: other),
    );
    await pumpFrames(tester);
    expect(other.createCalls, 1);

    await tester.pumpWidget(
      view(
        initialUrl: 'https://a.test/',
        profileId: 'work',
        usePort: other,
        useRunner: otherRunner,
      ),
    );
    await pumpFrames(tester);
    expect(other.createCalls, 2);
  });

  testWidgets('unmounting before create completes disposes the late view', (
    tester,
  ) async {
    final port = RecordingWebViewPort()..createGate = Completer<void>();

    await tester.pumpWidget(
      wrap(
        WebView(
          port: port,
          runner: testTaskRunner(),
          surfaceBuilder: (context, handle) => const SizedBox(),
        ),
      ),
    );
    await tester.pump();
    await tester.pumpWidget(wrap(const SizedBox()));
    port.createGate!.complete();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();

    expect(port.disposeCalls, 1);
  });
}
