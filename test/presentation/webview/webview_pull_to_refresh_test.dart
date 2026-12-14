import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_pull_to_refresh.dart';

void main() {
  group('PullToRefreshController (FR-006, SC-004)', () {
    late int refreshes;

    PullToRefreshController build({bool enabled = true}) =>
        PullToRefreshController(
          enabled: enabled,
          onRefresh: () async => refreshes++,
        );

    setUp(() => refreshes = 0);

    test('a disabled gesture ignores every drag', () {
      final controller = build(enabled: false);

      expect(controller.enabled, isFalse);
      expect(controller.atScrollTop, isTrue);
      controller.drag(80);

      expect(controller.dragOffset, 0);
      expect(controller.phase, PullToRefreshPhase.idle);
      expect(refreshes, 0);
    });

    test('a drag away from the scroll top is ignored', () {
      final controller = build()..atScrollTop = false;

      controller.drag(80);

      expect(controller.dragOffset, 0);
    });

    test('a drag at the top arms past the trigger and clamps at the max', () {
      final controller = build();

      controller.drag(40);
      expect(controller.phase, PullToRefreshPhase.idle);
      controller.drag(40);
      expect(controller.phase, PullToRefreshPhase.armed);
      controller.drag(1000);
      expect(controller.dragOffset, controller.maxDistance);
      controller.drag(-10);
      expect(controller.dragOffset, controller.maxDistance - 10);
    });

    test('a released armed gesture refreshes', () async {
      final controller = build();
      controller.drag(80);

      final refreshed = await controller.release();

      expect(refreshed, isTrue);
      expect(refreshes, 1);
      expect(controller.dragOffset, 0);
      expect(controller.phase, PullToRefreshPhase.idle);
    });

    test('a released unarmed gesture just resets', () async {
      final controller = build();
      controller.drag(10);

      final refreshed = await controller.release();

      expect(refreshed, isFalse);
      expect(refreshes, 0);
      expect(controller.dragOffset, 0);
    });

    test('a refresh is not entered twice', () async {
      final gate = Completer<void>();
      final controller = PullToRefreshController(
        enabled: true,
        onRefresh: () => gate.future,
      );

      final first = controller.refresh();
      final second = controller.refresh();

      expect(identical(first, second), isTrue);
      expect(controller.phase, PullToRefreshPhase.refreshing);
      controller.drag(80);
      expect(controller.dragOffset, controller.triggerDistance);
      gate.complete();
      await first;
      expect(controller.phase, PullToRefreshPhase.idle);
    });

    test('a refresh that settles after disposal does not notify', () async {
      final gate = Completer<void>();
      final controller = PullToRefreshController(
        enabled: true,
        onRefresh: () => gate.future,
      );
      var notifications = 0;
      controller.addListener(() => notifications++);

      final running = controller.refresh();
      controller.dispose();
      gate.complete();
      await running;

      expect(notifications, 1);
    });

    test('disabling mid-gesture resets the pull', () {
      final controller = build();
      controller.drag(80);

      controller.enabled = false;

      expect(controller.dragOffset, 0);
      expect(controller.phase, PullToRefreshPhase.idle);
    });

    test('leaving the top mid-gesture resets the pull', () {
      final controller = build();
      controller.drag(80);

      controller.atScrollTop = false;

      expect(controller.dragOffset, 0);
      expect(controller.phase, PullToRefreshPhase.idle);
    });

    test('setting the same enabled or top value does not notify', () {
      final controller = build(enabled: false);
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.enabled = false;
      controller.atScrollTop = true;

      expect(notifications, 0);
    });
  });

  group('WebViewPullToRefresh widget', () {
    testWidgets('dragging at the top refreshes when enabled', (tester) async {
      var refreshes = 0;
      var dragStarts = 0;
      final controller = PullToRefreshController(
        enabled: true,
        onRefresh: () async => refreshes++,
      );
      await tester.pumpWidget(
        WebViewPullToRefresh(
          controller: controller,
          onDragStart: () => dragStarts++,
          child: const SizedBox(width: 200, height: 200),
        ),
      );

      await tester.drag(find.byType(WebViewPullToRefresh), const Offset(0, 90));
      await tester.pumpAndSettle();

      expect(dragStarts, 1);
      expect(refreshes, 1);
    });

    testWidgets('dragging does nothing when disabled', (tester) async {
      var refreshes = 0;
      final controller = PullToRefreshController(
        enabled: false,
        onRefresh: () async => refreshes++,
      );
      await tester.pumpWidget(
        WebViewPullToRefresh(
          controller: controller,
          child: const SizedBox(width: 200, height: 200),
        ),
      );

      await tester.drag(find.byType(WebViewPullToRefresh), const Offset(0, 90));
      await tester.pumpAndSettle();

      expect(refreshes, 0);
    });

    testWidgets('the indicator follows the pull and cancel resets it', (
      tester,
    ) async {
      final controller = PullToRefreshController(
        enabled: true,
        onRefresh: () async {},
      );
      await tester.pumpWidget(
        WebViewPullToRefresh(
          controller: controller,
          child: const SizedBox(width: 200, height: 200),
        ),
      );

      controller.drag(30);
      await tester.pump();
      expect(controller.dragOffset, 30);

      await tester.drag(
        find.byType(WebViewPullToRefresh),
        const Offset(0, -10),
      );
      await tester.pumpAndSettle();
      expect(controller.dragOffset, 0);
    });

    testWidgets('a cancelled drag resets the pull', (tester) async {
      final controller = PullToRefreshController(
        enabled: true,
        onRefresh: () async {},
      );
      await tester.pumpWidget(
        WebViewPullToRefresh(
          controller: controller,
          child: const SizedBox(width: 200, height: 200),
        ),
      );
      controller.drag(70);
      await tester.pump();
      expect(controller.dragOffset, greaterThan(0));
      final detector = tester.widget<GestureDetector>(
        find.descendant(
          of: find.byType(WebViewPullToRefresh),
          matching: find.byType(GestureDetector),
        ),
      );

      detector.onVerticalDragCancel!();
      await tester.pump();

      expect(controller.dragOffset, 0);
    });
  });
}
