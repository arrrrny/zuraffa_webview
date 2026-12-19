import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/presentation/webview/embedded_webview.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_context_menu.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/fake_webview_content_host.dart';

final class RecordingMenuHandler implements WebViewContextMenuHandler {
  final List<String> calls = <String>[];

  @override
  Future<void> copy() async => calls.add('copy');
  @override
  Future<void> cut() async => calls.add('cut');
  @override
  Future<void> paste() async => calls.add('paste');
  @override
  Future<void> selectAll() async => calls.add('selectAll');
}

void main() {
  late FakeWebViewContentHost host;
  late WebViewController controller;

  setUp(() async {
    host = FakeWebViewContentHost();
    controller = (await WebViewController.create(
      port: HostWebViewAdapter(host),
    )).valueOrNull!;
  });

  tearDown(() async {
    await controller.dispose();
    await host.close();
  });

  Widget wrap(Widget child) => _Host(child: child);

  group('EmbeddedWebView sizing (FR-001, FR-003)', () {
    testWidgets('a constrained box is reported', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 320,
            height: 240,
            child: EmbeddedWebView(
              controller: controller,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );
      await tester.pump();

      final size = host.reportedViewSizes.last.$2;
      expect(size.width, 320);
      expect(size.height, 240);
      expect(size.devicePixelRatio, greaterThan(0));
    });

    testWidgets('a zero-size box is reported without a crash', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 0,
            height: 0,
            child: EmbeddedWebView(
              controller: controller,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );
      await tester.pump();

      final size = host.reportedViewSizes.last.$2;
      expect(size.width, 0);
      expect(size.height, 0);
    });

    testWidgets('an unbounded axis is reported as zero', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                EmbeddedWebView(
                  controller: controller,
                  surfaceBuilder: (_, _) => const SizedBox(height: 10),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      final size = host.reportedViewSizes.last.$2;
      expect(size.width, 200);
      expect(size.height, 0);
    });

    testWidgets('a resize is reported once per change', (tester) async {
      Widget build(double width) => wrap(
        SizedBox(
          width: width,
          height: 100,
          child: EmbeddedWebView(
            controller: controller,
            surfaceBuilder: (_, _) => const SizedBox.expand(),
          ),
        ),
      );
      await tester.pumpWidget(build(100));
      await tester.pump();
      final first = host.reportedViewSizes.length;
      await tester.pumpWidget(build(150));
      await tester.pump();

      expect(host.reportedViewSizes.length, first + 1);
      expect(host.reportedViewSizes.last.$2.width, 150);
    });

    testWidgets('a reported size reaches onSizeChanged', (tester) async {
      final sizes = <({int width, int height, double devicePixelRatio})>[];
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 320,
            height: 240,
            child: EmbeddedWebView(
              controller: controller,
              onSizeChanged: sizes.add,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(sizes, isNotEmpty);
      expect(sizes.last.width, 320);
      expect(sizes.last.height, 240);
    });

    test('pixelsFor clamps and rounds', () {
      expect(EmbeddedWebView.pixelsFor(10.4), 10);
      expect(EmbeddedWebView.pixelsFor(10.6), 11);
      expect(EmbeddedWebView.pixelsFor(-1), 0);
      expect(EmbeddedWebView.pixelsFor(double.infinity), 0);
      expect(EmbeddedWebView.pixelsFor(double.nan), 0);
    });
  });

  group('EmbeddedWebView input (FR-002, SC-001)', () {
    testWidgets('IME text is inserted once', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(EditableText), 'hello');
      await tester.pump();

      expect(host.insertedTexts, [('w1', 'hello')]);
    });

    testWidgets('input capture can be turned off', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              enableInputCapture: false,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      expect(find.byType(EditableText), findsNothing);
    });

    testWidgets('a special key is dispatched to the page', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              enableInputCapture: false,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );
      // The listener autofocuses, so no manual focus request is needed.
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();

      expect(
        host.evaluatedScripts.any((entry) => entry.$2.contains('ArrowDown')),
        isTrue,
      );
    });
  });

  group('EmbeddedWebView interactions', () {
    testWidgets('a standard context entry runs through the handler', (
      tester,
    ) async {
      final handler = RecordingMenuHandler();
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              contextMenuHandler: handler,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      await tester.tap(
        find.byType(WebViewContextMenuRegion),
        buttons: kSecondaryButton,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();

      expect(handler.calls, ['copy']);
    });

    testWidgets('every standard entry reaches the handler', (tester) async {
      final handler = RecordingMenuHandler();
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              contextMenuHandler: handler,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      for (final label in ['Cut', 'Paste', 'Select All']) {
        await tester.tap(
          find.byType(WebViewContextMenuRegion),
          buttons: kSecondaryButton,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      expect(handler.calls, ['cut', 'paste', 'selectAll']);
    });

    testWidgets('without a surface builder the platform surface is used', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(controller: controller),
          ),
        ),
      );

      expect(find.textContaining('not available on linux'), findsOneWidget);
    });

    testWidgets('a custom context action runs its callback', (tester) async {
      var shared = false;
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              contextMenuHandler: RecordingMenuHandler(),
              contextMenuActions: [
                WebViewContextMenuAction(
                  id: 'share',
                  label: 'Share',
                  onSelected: () => shared = true,
                ),
              ],
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      await tester.tap(
        find.byType(WebViewContextMenuRegion),
        buttons: kSecondaryButton,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Share'));
      await tester.pumpAndSettle();

      expect(shared, isTrue);
    });

    testWidgets('a native drop reaches the app', (tester) async {
      final drops = StreamController<DroppedFile>();
      final accepted = <DroppedFile>[];
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              nativeDrops: drops.stream,
              onFileDropped: accepted.add,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      drops.add(
        const DroppedFile.fromTrusted(path: '/a.png', mimeType: 'image/png'),
      );
      await tester.pump();

      expect(accepted.single.path, '/a.png');
      await drops.close();
    });

    testWidgets('a drop with no callbacks is ignored', (tester) async {
      final drops = StreamController<DroppedFile>();
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              nativeDrops: drops.stream,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      drops.add(
        const DroppedFile.fromTrusted(path: '/a.png', mimeType: 'image/png'),
      );
      await tester.pump();

      await drops.close();
    });

    testWidgets('a pull at the top reloads the page', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              pullToRefresh: true,
              atScrollTop: () => true,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      await tester.drag(find.byType(EmbeddedWebView), const Offset(0, 90));
      await tester.pumpAndSettle();

      expect(host.calls, contains('reload(w1)'));
    });

    testWidgets('a pull away from the top does not reload', (tester) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 200,
            height: 200,
            child: EmbeddedWebView(
              controller: controller,
              pullToRefresh: true,
              atScrollTop: () => false,
              surfaceBuilder: (_, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );

      await tester.drag(find.byType(EmbeddedWebView), const Offset(0, 90));
      await tester.pumpAndSettle();

      expect(host.calls, isNot(contains('reload(w1)')));
    });

    testWidgets('a rebuilt widget with new settings rebinds', (tester) async {
      Widget build(bool pull) => wrap(
        SizedBox(
          width: 200,
          height: 200,
          child: EmbeddedWebView(
            controller: controller,
            pullToRefresh: pull,
            surfaceBuilder: (_, _) => const SizedBox.expand(),
          ),
        ),
      );
      await tester.pumpWidget(build(false));
      await tester.pumpWidget(build(true));
      await tester.pump();

      await tester.drag(find.byType(EmbeddedWebView), const Offset(0, 90));
      await tester.pumpAndSettle();

      expect(host.calls, contains('reload(w1)'));
    });

    test('contextMenuEntriesOf maps actions in order', () {
      final entries = contextMenuEntriesOf([
        WebViewContextMenuAction(id: 'a', label: 'A', onSelected: () {}),
        WebViewContextMenuAction(id: 'b', label: 'B', onSelected: () {}),
      ]);

      expect(entries, [(id: 'a', label: 'A'), (id: 'b', label: 'B')]);
    });
  });

  group('ControllerContextMenuHandler', () {
    late String? copied;
    late Object? clipboardReply;

    setUp(() {
      copied = null;
      clipboardReply = {'text': 'pasted'};
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            switch (call.method) {
              case 'Clipboard.setData':
                copied = (call.arguments as Map)['text'] as String?;
                return null;
              case 'Clipboard.getData':
                return clipboardReply;
            }
            return null;
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    test('copy sends a non-empty selection', () async {
      host.javaScriptResult = Result.ok('selected');

      await ControllerContextMenuHandler(controller).copy();

      expect(copied, 'selected');
    });

    test('copy with an empty selection writes nothing', () async {
      host.javaScriptResult = Result.ok('');

      await ControllerContextMenuHandler(controller).copy();

      expect(copied, isNull);
    });

    test('copy with a non-string result writes nothing', () async {
      host.javaScriptResult = Result.ok(42);

      await ControllerContextMenuHandler(controller).copy();

      expect(copied, isNull);
    });

    test('cut copies then deletes the selection', () async {
      host.javaScriptResult = Result.ok('selected');

      await ControllerContextMenuHandler(controller).cut();

      expect(copied, 'selected');
      expect(
        host.evaluatedScripts.any(
          (entry) => entry.$2.contains('execCommand(\'delete\')'),
        ),
        isTrue,
      );
    });

    test('paste inserts the clipboard text', () async {
      await ControllerContextMenuHandler(controller).paste();

      expect(host.insertedTexts, [('w1', 'pasted')]);
    });

    test('paste with an empty clipboard inserts nothing', () async {
      clipboardReply = {'text': ''};

      await ControllerContextMenuHandler(controller).paste();

      expect(host.insertedTexts, isEmpty);
    });

    test('paste with no clipboard data inserts nothing', () async {
      clipboardReply = null;

      await ControllerContextMenuHandler(controller).paste();

      expect(host.insertedTexts, isEmpty);
    });

    test('selectAll runs the page command', () async {
      await ControllerContextMenuHandler(controller).selectAll();

      expect(
        host.evaluatedScripts.any(
          (entry) => entry.$2.contains("execCommand('selectAll')"),
        ),
        isTrue,
      );
    });
  });

  group('ContextMenuEntry mapping', () {
    test('a view size compares structurally', () {
      expect(
        const EmbeddedViewSize.fromTrusted(
          width: 1,
          height: 2,
          devicePixelRatio: 1,
        ),
        const EmbeddedViewSize.fromTrusted(
          width: 1,
          height: 2,
          devicePixelRatio: 1,
        ),
      );
    });
  });
}

/// A widgets-only host for the embedded view: [Directionality] for text,
/// [MediaQuery] for the device pixel ratio, and an [Overlay] the context menu
/// inserts itself into. The entry is marked for rebuild when the child changes
/// so a test can pump new settings over the same element tree.
final class _Host extends StatefulWidget {
  const _Host({required this.child});

  final Widget child;

  @override
  State<_Host> createState() => _HostState();
}

final class _HostState extends State<_Host> {
  late final OverlayEntry _entry = OverlayEntry(
    // The Overlay's theater lays entries out with tight full-screen
    // constraints; Align loosens them for the child like a Scaffold body.
    builder: (_) => Align(alignment: Alignment.topLeft, child: widget.child),
  );

  @override
  void didUpdateWidget(_Host oldWidget) {
    super.didUpdateWidget(oldWidget);
    _entry.markNeedsBuild();
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.ltr,
    child: MediaQuery(
      data: const MediaQueryData(),
      child: Overlay(initialEntries: [_entry]),
    ),
  );
}
