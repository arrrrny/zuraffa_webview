import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

/// Embedded acceptance: the widget must mount a REAL platform view backed by
/// the same WKWebView the command channel manages, then dispose it cleanly.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the embedded WebView mounts a platform view and disposes', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: WebView(
          port: createIosWebViewAdapter(),
          runner: ZfaTaskRunner(
            storage: InMemoryTaskStorage(),
            ownerId: 'embed',
          ),
          initialUrl: 'about:blank',
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 2));

    expect(find.byType(UiKitView), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
  });
}
