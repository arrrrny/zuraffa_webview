import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_context_menu.dart';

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
        MaterialApp(
          home: WebViewContextMenuRegion(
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
        MaterialApp(
          home: WebViewContextMenuRegion(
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
        MaterialApp(
          home: WebViewContextMenuRegion(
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
        MaterialApp(
          home: WebViewContextMenuRegion(
            onStandard: (_) {},
            standardEntries: const [],
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);

      expect(find.byType(PopupMenuItem<Object>), findsNothing);
    });

    testWidgets('standard entries without custom ones have no divider', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: WebViewContextMenuRegion(
            onStandard: (_) {},
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      );

      await openMenu(tester);

      expect(find.byType(PopupMenuDivider), findsNothing);
    });
  });
}
