// Device acceptance for issue #210 (follow-up of #206/#207): the composed
// async-IIFE script must be awaited by the iOS and Android hosts, so an
// evaluation answers the settled value with its real type.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

/// The native port of the platform this test runs on, or `null` where the
/// plugin has no host (the acceptance items are iOS and Android; the macOS
/// host runs them too).
///
/// Android builds its channel host with a 60s per-op budget: the host's
/// default 10s cannot cover the first `createView` on a cold emulator
/// (measured `webview.timeout` twice in a row on a freshly booted AVD,
/// issue #210 run log).
WebViewPlatformPort? _adapter() {
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return createIosWebViewAdapter();
    case TargetPlatform.android:
      return createAndroidWebViewAdapter(timeout: const Duration(seconds: 60));
    case TargetPlatform.macOS:
      return createMacosWebViewAdapter();
    default:
      return null;
  }
}

const String _pageHtml =
    '<!doctype html><html><head><title>Acceptance</title></head>'
    '<body><h1 id="probe">hello</h1></body></html>';

Future<WebViewController> _createLoadedController() async {
  final adapter = _adapter();
  if (adapter == null) {
    fail('no webview host for $defaultTargetPlatform');
  }
  // The first native view on a cold Android emulator can exceed the host's
  // create budget: one retry after a 2s delay covers the cold start.
  var created = await WebViewController.create(port: adapter);
  if (!created.isOk && defaultTargetPlatform == TargetPlatform.android) {
    // ignore: avoid_print
    print('cold create failed (${created.errorOrNull}); retrying once');
    await Future<void>.delayed(const Duration(seconds: 2));
    created = await WebViewController.create(port: adapter);
  }
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  final controller = created.valueOrNull!;
  addTearDown(() async {
    final disposed = await controller.dispose();
    expect(disposed.isOk, isTrue, reason: '${disposed.errorOrNull}');
  });

  // No warm-up evaluation: the Android host installs the evaluation endpoint
  // when it creates the view, before any document loads (issue #220, fixed by
  // #221/PR #222), so the first evaluation on the first document is the real
  // one.

  // Android reports about:blank (not the base URL) as the finished data
  // load's URL, so only the Apple hosts can filter on the a.test host;
  // Android waits for the first LoadStopped after the dispatch.
  final wantHost = defaultTargetPlatform != TargetPlatform.android;
  final loaded = controller.events
      .firstWhere(
        (event) =>
            event is LoadStopped && (!wantHost || event.url?.host == 'a.test'),
      )
      .timeout(const Duration(seconds: 60));
  final dispatched = await controller.loadRequest(
    uri: null,
    loadType: 'html',
    html: _pageHtml,
    baseUri: 'https://a.test/',
  );
  final stopped = await loaded;
  expect(dispatched.isOk, isTrue, reason: '${dispatched.errorOrNull}');
  expect(stopped, isA<LoadStopped>());
  return controller;
}

/// Waits until the loaded page's marker element is in the document, so the
/// evaluation runs against the committed page rather than an empty intermediate
/// document. Android can emit the load stop before the document element exists
/// (issue #233 row 2: `document.documentElement` null at evaluation time), so
/// a LoadStopped alone is not a sufficient gate. Fails honestly if the document
/// never commits instead of passing on an empty one.
Future<void> _awaitLoadedDocument(WebViewController controller) async {
  final deadline = DateTime.now().add(const Duration(seconds: 30));
  const probe = "document.getElementById('probe') ? 1 : 0";
  while (DateTime.now().isBefore(deadline)) {
    final probeResult = await controller.evaluateJavaScript(script: probe);
    final value = probeResult.valueOrNull;
    if (probeResult.isOk && value is JavaScriptNumber && value.value == 1) {
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  fail('loaded document not ready within 30s (#probe never appeared)');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final supported =
      TargetPlatform.iOS == defaultTargetPlatform ||
      TargetPlatform.android == defaultTargetPlatform ||
      TargetPlatform.macOS == defaultTargetPlatform;

  testWidgets('evaluating 1+1 answers a JavaScriptNumber 2', (tester) async {
    final controller = await _createLoadedController();

    final evaluated = await controller.evaluateJavaScript(script: '1+1');
    expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
    final value = evaluated.valueOrNull;
    expect(
      value,
      isA<JavaScriptNumber>(),
      reason: 'expected JavaScriptNumber, got $value',
    );
    expect((value! as JavaScriptNumber).value, 2);
  }, skip: !supported);

  testWidgets('document.documentElement.outerHTML answers a JavaScriptString', (
    tester,
  ) async {
    final controller = await _createLoadedController();
    // Wait for the loaded page to commit before evaluating, so Android does
    // not evaluate against an empty intermediate document (row 2 red before
    // this gate; see _awaitLoadedDocument).
    await _awaitLoadedDocument(controller);

    final evaluated = await controller.evaluateJavaScript(
      script: 'document.documentElement.outerHTML',
    );
    expect(evaluated.isOk, isTrue, reason: '${evaluated.errorOrNull}');
    final value = evaluated.valueOrNull;
    expect(
      value,
      isA<JavaScriptString>(),
      reason: 'expected JavaScriptString, got $value',
    );
    final html = (value! as JavaScriptString).value;
    expect(html, contains('<h1 id="probe">hello</h1>'));
    expect(html, contains('<html'));
  }, skip: !supported);
}
