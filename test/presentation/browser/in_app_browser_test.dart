import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/browser_chrome_options/browser_chrome_options.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/browser/in_app_browser.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

Widget wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

BrowserChromeOptions chrome({
  bool showToolbar = true,
  String? title,
  int backgroundColor = 0xFFFFFFFF,
  int foregroundColor = 0xFF000000,
  bool showShareAction = false,
  bool showCopyAction = false,
}) => BrowserChromeOptions.fromTrusted(
  title: title,
  showToolbar: showToolbar,
  backgroundColor: backgroundColor,
  foregroundColor: foregroundColor,
  showShareAction: showShareAction,
  showCopyAction: showCopyAction,
);

void main() {
  late RecordingWebViewPort port;
  late WebViewController controller;

  setUp(() async {
    port = RecordingWebViewPort();
    controller = (await WebViewController.create(
      port: port,
      runner: testTaskRunner(),
    )).valueOrNull!;
  });

  tearDown(() => controller.dispose());

  testWidgets('shows the live url, title and progress from events', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));
    port.emit(
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://a.test/page'),
        title: 'Page',
        progress: 0.5,
        canGoBack: true,
        canGoForward: false,
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.textContaining('https://a.test/page'), findsOneWidget);
    expect(find.textContaining('Page'), findsOneWidget);
    expect(find.textContaining('50'), findsOneWidget);
  });

  testWidgets('back, forward and reload dispatch to the controller', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));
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
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('browser-back')));
    await tester.tap(find.byKey(const ValueKey('browser-forward')));
    await tester.tap(find.byKey(const ValueKey('browser-reload')));
    await tester.pump();

    expect(port.goBackCalls, 1);
    expect(port.goForwardCalls, 1);
    expect(port.reloadCalls, 1);
  });

  testWidgets('back and forward are inert without history', (tester) async {
    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));

    await tester.tap(find.byKey(const ValueKey('browser-back')));
    await tester.tap(find.byKey(const ValueKey('browser-forward')));
    await tester.pump();

    expect(port.goBackCalls, 0);
    expect(port.goForwardCalls, 0);
  });

  testWidgets('close disposes the controller once', (tester) async {
    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));

    await tester.tap(find.byKey(const ValueKey('browser-close')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('browser-close')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();

    expect(port.disposeCalls, 1);
  });

  testWidgets('chrome options hide the toolbar and prefer a custom title', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          chrome: chrome(showToolbar: false),
        ),
      ),
    );
    await tester.pump();
    expect(find.byKey(const ValueKey('browser-back')), findsNothing);

    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          chrome: chrome(title: 'Docs'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Docs'), findsOneWidget);
  });

  testWidgets('share and copy actions render and run', (tester) async {
    final clipboard = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        clipboard.add(call);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    port.emit(
      LoadStarted.fromTrusted(
        webViewId: 'w1',
        url: Uri.parse('https://a.test/x'),
      ),
    );
    var shared = 0;

    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          chrome: chrome(showShareAction: true, showCopyAction: true),
          onShare: () => shared++,
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('browser-share')));
    await tester.tap(find.byKey(const ValueKey('browser-copy')));
    await tester.pump();

    expect(shared, 1);
    expect(clipboard.single.method, 'Clipboard.setData');
    expect((clipboard.single.arguments as Map)['text'], 'https://a.test/x');
  });

  testWidgets('chrome colors default and override the rendered surface', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));
    await tester.pump();
    expect(
      tester.widget<ColoredBox>(find.byType(ColoredBox).first).color,
      const Color(0xFFFFFFFF),
    );
    expect(
      tester.widget<Text>(find.text('0%')).style?.color,
      const Color(0xFF000000),
    );

    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          chrome: chrome(
            backgroundColor: 0xFF112233,
            foregroundColor: 0xFF445566,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      tester.widget<ColoredBox>(find.byType(ColoredBox).first).color,
      const Color(0xFF112233),
    );
    expect(
      tester.widget<Text>(find.text('0%')).style?.color,
      const Color(0xFF445566),
    );
  });
}
