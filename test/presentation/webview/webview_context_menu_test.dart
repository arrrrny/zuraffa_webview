import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_context_menu.dart';

/// A widgets-only host: the menu needs a [Directionality] to lay text out and
/// an [Overlay] to insert itself into.
Widget host(Widget child) => Directionality(
  textDirection: TextDirection.ltr,
  child: Overlay(initialEntries: [OverlayEntry(builder: (_) => child)]),
);

void main() {
  test('every standard entry has a label', () {
    expect(WebViewContextMenuStandard.values.map(webViewContextMenuLabel), [
      'Cut',
      'Copy',
      'Paste',
      'Select All',
    ]);
  });

  group('WebViewContextMenuRegion (FR-008, FR-009)', () {
    Future<void> openMenu(WidgetTester tester) async {
      await tester.tap(
        find.byType(WebViewContextMenuRegion),
        buttons: kSecondaryButton,
      );
      await tester.pumpAndSettle();
    }

    testWidgets('a standard entry runs its callback', (tester) async {
      final chosen = <WebViewContextMenuStandard>[];
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: chosen.add,
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);
      await tester.tap(find.text('Copy'));
      await tester.pumpAndSettle();

      expect(chosen, [WebViewContextMenuStandard.copy]);
    });

    testWidgets('a custom entry runs its callback', (tester) async {
      var shared = false;
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) {},
            actions: [
              WebViewContextMenuAction(
                id: 'share',
                label: 'Share',
                onSelected: () => shared = true,
              ),
            ],
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);
      await tester.tap(find.text('Share'));
      await tester.pumpAndSettle();

      expect(shared, isTrue);
    });

    testWidgets('dismissing the menu runs nothing', (tester) async {
      var ran = false;
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) => ran = true,
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();

      expect(ran, isFalse);
    });

    testWidgets('an empty entry set opens no menu', (tester) async {
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) {},
            standardEntries: const [],
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);

      expect(find.text('Cut'), findsNothing);
    });

    testWidgets('standard entries without custom ones have no divider', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) {},
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);

      expect(
        find.byKey(const ValueKey<String>('webview-context-menu-divider')),
        findsNothing,
      );
    });

    testWidgets('Escape dismisses the menu without choosing an entry', (
      tester,
    ) async {
      var ran = false;
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) => ran = true,
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      expect(find.text('Copy'), findsNothing);
      expect(ran, isFalse);
    });

    testWidgets('a row is a semantic button carrying its label', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) {},
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);
      final semantics = tester
          .getSemantics(find.text('Copy'))
          .getSemanticsData();

      expect(semantics.label, 'Copy');
      expect(semantics.flagsCollection.isButton, isTrue);
    });

    testWidgets('the panel stays inside a small overlay', (tester) async {
      tester.view.physicalSize = const Size(400, 200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) {},
            child: const SizedBox.expand(),
          ),
        ),
      );

      await tester.tapAt(const Offset(350, 150), buttons: kSecondaryButton);
      await tester.pumpAndSettle();

      final panel = tester.getRect(
        find
            .ancestor(of: find.text('Cut'), matching: find.byType(Column))
            .first,
      );
      expect(panel.left, greaterThanOrEqualTo(8));
      expect(panel.top, greaterThanOrEqualTo(8));
      expect(panel.right, lessThanOrEqualTo(392));
      expect(panel.bottom, lessThanOrEqualTo(192));
    });

    testWidgets('disposing the host while the menu is open runs nothing', (
      tester,
    ) async {
      var ran = false;
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) => ran = true,
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(ran, isFalse);
    });

    testWidgets('standard and custom entries are separated by a divider', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          WebViewContextMenuRegion(
            onStandard: (_) {},
            actions: [
              WebViewContextMenuAction(
                id: 'share',
                label: 'Share',
                onSelected: () {},
              ),
            ],
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);

      expect(
        find.byKey(const ValueKey<String>('webview-context-menu-divider')),
        findsOneWidget,
      );
    });
  });
}
