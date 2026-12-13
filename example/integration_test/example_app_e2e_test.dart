import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';
import 'package:zuraffa_webview_example/main.dart';

/// Polls [condition] across real frames until it holds or the deadline passes.
///
/// A `pumpAndSettle` never settles while a WebView is loading, so the driver
/// polls instead.
Future<void> poll(
  WidgetTester tester,
  bool Function() condition,
  String what, {
  Duration timeout = const Duration(seconds: 30),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (condition()) return;
    await tester.pump(const Duration(milliseconds: 250));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  fail('timed out waiting for $what');
}

/// Taps a control that may race a rebuild: resolves the finder fresh, retries,
/// and fails with the finder's description.
Future<void> tapStable(WidgetTester tester, Finder finder) async {
  for (var attempt = 0; attempt < 8; attempt++) {
    final matches = finder.evaluate().toList();
    if (matches.isNotEmpty) {
      try {
        await tester.tap(find.byWidget(matches.first.widget));
        await tester.pump(const Duration(milliseconds: 250));
        return;
      } on StateError {
        // The element went away between resolve and tap; retry.
      }
    }
    await tester.pump(const Duration(milliseconds: 250));
  }
  fail('could not tap $finder');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'the example drives every toolbar control',
    (tester) async {
      await tester.pumpWidget(const ExampleApp());
      await tester.pump();

      // The view opens asynchronously in initState.
      await poll(
        tester,
        () => find.byType(WebView).evaluate().isNotEmpty,
        'the embedded WebView',
      );
      expect(find.byTooltip('Back'), findsOneWidget);
      expect(find.byTooltip('Forward'), findsOneWidget);
      expect(find.byTooltip('Reload'), findsOneWidget);
      expect(find.byTooltip('Stop'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'about:blank');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await poll(
        tester,
        () => find.textContaining('about:blank').evaluate().isNotEmpty,
        'the status line to follow the load',
      );

      await tapStable(tester, find.byTooltip('Reload'));
      await tapStable(tester, find.byTooltip('Stop'));
      await tapStable(tester, find.byTooltip('Back'));
      await tapStable(tester, find.byTooltip('Forward'));

      expect(tester.takeException(), isNull);
    },
    skip: !Platform.isMacOS,
  );
}
