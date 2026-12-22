import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_feed.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_instrumentation_script.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

/// Emits one well-formed capture exchange over the page bridge.
void emitCapture(FakeWebViewContentHost host) {
  host.emit(
    BridgeMessageReceived.fromTrusted(
      webViewId: 'w1',
      messageId: 'm1',
      handler: captureHandlerName,
      payloadJson: jsonEncode(<String, Object?>{
        'id': 'x1',
        'url': 'https://a.test/api/orders',
        'method': 'GET',
        'startedAt': '2026-01-02T03:04:05.000Z',
        'durationMs': 1,
      }),
      origin: 'https://a.test',
    ),
  );
}

Future<List<Object?>> readCaptured(HostWebViewAdapter adapter) async {
  final read = await adapter.readCapturedExchanges(
    ReadCapturedExchangesIntent(webViewId: 'w1'),
    requestId: 'read',
    context: context,
  );
  expect(read.isOk, isTrue, reason: '${read.errorOrNull}');
  return read.valueOrNull!.exchanges;
}

Future<HostWebViewAdapter> live(FakeWebViewContentHost host) async {
  final adapter = HostWebViewAdapter(host);
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: jsonEncode(<String, Object?>{
        'bridgeEnabled': true,
        'bridgeAllowedOrigins': const ['*'],
      }),
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

void main() {
  group('HostWebViewAdapter capture instrumentation lifecycle', () {
    test('startCapture installs the wrappers for every document', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host);

      final started = await adapter.startCapture(
        StartCaptureIntent(webViewId: 'w1'),
        requestId: 'capture',
        context: context,
      );

      expect(started.isOk, isTrue, reason: '${started.errorOrNull}');
      final script = host.addedUserScripts.single;
      expect(script.source, captureInstrumentationScript);
      expect(script.injectionTime, const DocumentStart());
      expect(script.forMainFrameOnly, isTrue);
      // The document already live still gets the wrappers immediately.
      expect(
        host.evaluatedScripts.map((entry) => entry.$2),
        contains(captureInstrumentationScript),
      );
    });

    test('a second startCapture reuses the installed script', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host);

      for (final request in ['first', 'second']) {
        final started = await adapter.startCapture(
          StartCaptureIntent(webViewId: 'w1'),
          requestId: request,
          context: context,
        );
        expect(started.isOk, isTrue, reason: '${started.errorOrNull}');
      }

      expect(host.addedUserScripts, hasLength(1));
    });

    test('startCapture surfaces a failed wrapper installation', () async {
      final host = FakeWebViewContentHost()
        ..voidResult = Result.err(
          AppFailure.unexpected(message: 'no scripts', code: 'webview.failed'),
        );
      final adapter = await live(host);

      final started = await adapter.startCapture(
        StartCaptureIntent(webViewId: 'w1'),
        requestId: 'capture',
        context: context,
      );

      expect(started.isErr, isTrue);
      expect(started.errorOrNull?.message, 'no scripts');
      // The failed installation must not leave capture running behind the
      // error: a bridge message emitted afterwards is not recorded.
      emitCapture(host);
      await Future<void>.delayed(Duration.zero);
      expect(await readCaptured(adapter), isEmpty);
    });

    test(
      'a host without user scripts still instruments the live page',
      () async {
        final host = FakeWebViewContentHost(
          capabilities: FakeWebViewContentHost.capabilitiesWithout(const [
            'addUserScript',
          ]),
        );
        final adapter = await live(host);

        final started = await adapter.startCapture(
          StartCaptureIntent(webViewId: 'w1'),
          requestId: 'capture',
          context: context,
        );

        expect(started.isOk, isTrue, reason: '${started.errorOrNull}');
        expect(host.addedUserScripts, isEmpty);
        expect(
          host.evaluatedScripts.map((entry) => entry.$2),
          contains(captureInstrumentationScript),
        );
      },
    );

    test('stopCapture surfaces a failed script removal', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host);
      await adapter.startCapture(
        StartCaptureIntent(webViewId: 'w1'),
        requestId: 'capture',
        context: context,
      );
      host.removeUserScriptResult = Result.err(
        AppFailure.unexpected(message: 'still there', code: 'webview.failed'),
      );

      final stopped = await adapter.stopCapture(
        StopCaptureIntent(webViewId: 'w1'),
        requestId: 'stop',
        context: context,
      );

      expect(stopped.isErr, isTrue);
      expect(stopped.errorOrNull?.message, 'still there');
      // A reported stop stops recording even when the script removal failed,
      // and the script id is kept so a retry can remove it.
      emitCapture(host);
      await Future<void>.delayed(Duration.zero);
      expect(await readCaptured(adapter), isEmpty);
      host.removeUserScriptResult = null;
      final retried = await adapter.stopCapture(
        StopCaptureIntent(webViewId: 'w1'),
        requestId: 'stop-again',
        context: context,
      );
      expect(retried.isOk, isTrue, reason: '${retried.errorOrNull}');
      expect(host.removedUserScripts, hasLength(2));
    });

    test('stopCapture removes the document-start script', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host);
      await adapter.startCapture(
        StartCaptureIntent(webViewId: 'w1'),
        requestId: 'capture',
        context: context,
      );
      final scriptId = host.addedUserScripts.single.id;

      final stopped = await adapter.stopCapture(
        StopCaptureIntent(webViewId: 'w1'),
        requestId: 'stop',
        context: context,
      );

      expect(stopped.isOk, isTrue, reason: '${stopped.errorOrNull}');
      expect(host.removedUserScripts.single, ('w1', scriptId));
    });
  });
}
