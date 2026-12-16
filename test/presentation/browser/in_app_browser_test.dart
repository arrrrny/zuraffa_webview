import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/browser_chrome_options/browser_chrome_options.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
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
    controller = (await WebViewController.create(port: port)).valueOrNull!;
  });

  tearDown(() => controller.dispose());

  testWidgets('shows the live url, title and progress from events', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));
    port.emit(
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        state: NavigationState.fromTrusted(
          url: Uri.parse('https://a.test/page'),
          title: 'Page',
          isLoading: 0.5 < 1,
          progress: 0.5,
          canGoBack: true,
          canGoForward: false,
        ),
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
        state: NavigationState.fromTrusted(
          url: Uri.parse('https://a.test/'),
          title: 'A',
          isLoading: 1 < 1,
          progress: 1,
          canGoBack: true,
          canGoForward: true,
        ),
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

  testWidgets('dismiss runs its callback once, closes and reports it', (
    tester,
  ) async {
    final events = <BrowserEvent>[];
    var dismissed = 0;
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          onDismiss: () => dismissed++,
          onEvent: events.add,
        ),
      ),
    );
    await tester.pump();

    expect(events.whereType<BrowserOpened>(), hasLength(1));

    await tester.tap(find.byKey(const ValueKey('browser-dismiss')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('browser-dismiss')));
    await tester.pump();

    expect(dismissed, 1);
    expect(events.whereType<BrowserClosed>(), hasLength(1));
  });

  testWidgets('close reports the closed event exactly once', (tester) async {
    final events = <BrowserEvent>[];
    await tester.pumpWidget(
      wrap(InAppBrowser(controller: controller, onEvent: events.add)),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('browser-close')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('browser-close')));
    await tester.pump();

    expect(events.whereType<BrowserClosed>(), hasLength(1));
  });

  testWidgets('menu items open, fire once and removed items are not shown', (
    tester,
  ) async {
    var opened = 0;
    var settings = 0;
    final items = [
      BrowserMenuItem(id: 'open', label: 'Open', onPressed: () => opened++),
      BrowserMenuItem(
        id: 'settings',
        label: 'Settings',
        onPressed: () => settings++,
      ),
    ];
    await tester.pumpWidget(
      wrap(InAppBrowser(controller: controller, menuItems: items)),
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('browser-menu-item-open')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('browser-menu')));
    await tester.pump();
    expect(
      find.byKey(const ValueKey('browser-menu-item-open')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('browser-menu-item-open')));
    await tester.pump();
    expect(opened, 1);
    expect(settings, 0);
    expect(find.byKey(const ValueKey('browser-menu-item-open')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('browser-menu')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('browser-menu-item-settings')));
    await tester.pump();
    expect(settings, 1);

    await tester.pumpWidget(
      wrap(InAppBrowser(controller: controller, menuItems: [items.first])),
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('browser-menu')));
    await tester.pump();
    expect(
      find.byKey(const ValueKey('browser-menu-item-settings')),
      findsNothing,
    );
    expect(
      find.byKey(const ValueKey('browser-menu-item-open')),
      findsOneWidget,
    );
  });

  testWidgets('custom action buttons render and fire', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          actions: [
            BrowserAction(id: 'bookmark', label: 'B', onPressed: () => taps++),
          ],
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('browser-action-bookmark')));
    await tester.pump();

    expect(taps, 1);
  });

  testWidgets('icons render for actions and menu items', (tester) async {
    const icon = IconData(0xe800, fontFamily: 'MaterialIcons');
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          actions: [
            BrowserAction(id: 'a', label: 'A', icon: icon, onPressed: () {}),
          ],
          menuItems: [
            BrowserMenuItem(id: 'm', label: 'M', icon: icon, onPressed: () {}),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(icon), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('browser-menu')));
    await tester.pump();

    expect(find.byIcon(icon), findsNWidgets(2));
  });

  testWidgets('presentation styles render their container', (tester) async {
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          presentationStyle: BrowserPresentationStyle.sheet,
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byKey(const ValueKey('browser-presentation-sheet')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('browser-presentation-popover')),
      findsNothing,
    );

    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          presentationStyle: BrowserPresentationStyle.popover,
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byKey(const ValueKey('browser-presentation-popover')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('browser-presentation-sheet')),
      findsNothing,
    );

    await tester.pumpWidget(wrap(InAppBrowser(controller: controller)));
    await tester.pump();
    expect(
      find.byKey(const ValueKey('browser-presentation-popover')),
      findsNothing,
    );
    expect(
      find.byKey(const ValueKey('browser-presentation-sheet')),
      findsNothing,
    );
  });

  testWidgets('navigation changes are reported as page events', (tester) async {
    final events = <BrowserEvent>[];
    await tester.pumpWidget(
      wrap(InAppBrowser(controller: controller, onEvent: events.add)),
    );
    await tester.pump();

    port.emit(
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        state: NavigationState.fromTrusted(
          url: Uri.parse('https://a.test/next'),
          title: 'Next',
          isLoading: 1 < 1,
          progress: 1,
          canGoBack: false,
          canGoForward: false,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    final pages = events.whereType<BrowserPageChanged>().toList();
    expect(pages, isNotEmpty);
    expect(pages.last.state.url, Uri.parse('https://a.test/next'));
  });

  testWidgets('a controller swap rebinds the navigation effect', (
    tester,
  ) async {
    final events = <BrowserEvent>[];
    final otherPort = RecordingWebViewPort();
    final other = (await WebViewController.create(port: otherPort))
        .valueOrNull!;
    addTearDown(other.dispose);

    await tester.pumpWidget(
      wrap(InAppBrowser(controller: controller, onEvent: events.add)),
    );
    await tester.pump();
    await tester.pumpWidget(
      wrap(InAppBrowser(controller: other, onEvent: events.add)),
    );
    await tester.pump();
    events.clear();

    port.emit(
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        state: NavigationState.fromTrusted(
          url: Uri.parse('https://old.test/'),
          title: 'old',
          isLoading: 1 < 1,
          progress: 1,
          canGoBack: false,
          canGoForward: false,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(events.whereType<BrowserPageChanged>(), isEmpty);

    otherPort.emit(
      NavigationStateChanged.fromTrusted(
        webViewId: 'w1',
        state: NavigationState.fromTrusted(
          url: Uri.parse('https://new.test/'),
          title: 'new',
          isLoading: 1 < 1,
          progress: 1,
          canGoBack: false,
          canGoForward: false,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(events.whereType<BrowserPageChanged>(), isNotEmpty);
  });

  testWidgets('a throwing dismiss callback still closes and reports it', (
    tester,
  ) async {
    final events = <BrowserEvent>[];
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          onDismiss: () => throw StateError('boom'),
          onEvent: events.add,
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('browser-dismiss')));
    await tester.pump();

    expect(tester.takeException(), isA<StateError>());
    expect(events.whereType<BrowserClosed>(), hasLength(1));
  });

  testWidgets('duplicate action or menu ids are a clear argument error', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        InAppBrowser(
          controller: controller,
          actions: [
            BrowserAction(id: 'dup', label: 'A', onPressed: () {}),
            BrowserAction(id: 'dup', label: 'B', onPressed: () {}),
          ],
        ),
      ),
    );

    expect(tester.takeException(), isA<ArgumentError>());
  });

  testWidgets('sheet and popover fit the available surface', (tester) async {
    await tester.pumpWidget(
      wrap(
        Center(
          child: SizedBox(
            width: 320,
            height: 400,
            child: InAppBrowser(
              controller: controller,
              presentationStyle: BrowserPresentationStyle.sheet,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final sheet = tester.getSize(
      find.byKey(const ValueKey('browser-presentation-sheet')),
    );
    expect(sheet.width, lessThanOrEqualTo(320 - 48));
    expect(sheet.height, lessThanOrEqualTo(400 - 48));

    await tester.pumpWidget(
      wrap(
        Center(
          child: SizedBox(
            width: 200,
            height: 300,
            child: InAppBrowser(
              controller: controller,
              presentationStyle: BrowserPresentationStyle.popover,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final popover = tester.getSize(
      find.byKey(const ValueKey('browser-presentation-popover')),
    );
    expect(popover.width, lessThanOrEqualTo(200));
    expect(popover.height, lessThanOrEqualTo(300));
  });
}
