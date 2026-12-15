import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/headless_view_pool.dart';
import 'package:zuraffa_webview/src/presentation/webview/headless_webview.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  testWidgets('a headless view never renders on screen (FR-008, SC-004)', (
    tester,
  ) async {
    final controller = (await WebViewController.create(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    )).valueOrNull!;
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: HeadlessWebView(controller: controller)),
      ),
    );

    expect(find.byType(HeadlessWebView), findsOneWidget);
    expect(tester.getSize(find.byType(SizedBox)), Size.zero);
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('unmounting leaves the controller to its caller', (tester) async {
    final controller = (await WebViewController.create(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    )).valueOrNull!;
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: HeadlessWebView(controller: controller),
      ),
    );
    await tester.pumpWidget(const SizedBox());

    expect(controller.isDisposed, isFalse);
  });

  test('the settings cap changes only while no headless view is live', () {
    final pool = HeadlessViewPool(maxLiveInstances: 2);
    final settings = HeadlessWebViewSettings(pool);

    expect(settings.maxLiveInstances, 2);
    expect(
      settings.setMaxLiveInstances(0).errorOrNull?.code,
      'webview.invalidRequest',
    );
    expect(settings.setMaxLiveInstances(3).isOk, isTrue);
    expect(settings.maxLiveInstances, 3);

    pool.acquire('a');

    expect(
      settings.setMaxLiveInstances(1).errorOrNull?.code,
      'webview.conflict',
    );
    expect(settings.maxLiveInstances, 3);
  });

  testWidgets('a controller swap resubscribes to the new controller', (
    tester,
  ) async {
    final first = (await WebViewController.create(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    )).valueOrNull!;
    final second = (await WebViewController.create(
      port: RecordingWebViewPort(),
      runner: testTaskRunner(),
    )).valueOrNull!;
    addTearDown(first.dispose);
    addTearDown(second.dispose);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: HeadlessWebView(controller: first),
      ),
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: HeadlessWebView(controller: second),
      ),
    );

    expect(
      tester.widget<HeadlessWebView>(find.byType(HeadlessWebView)).controller,
      same(second),
    );
  });
}
