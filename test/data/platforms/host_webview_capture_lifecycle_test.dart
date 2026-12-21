import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/capture_instrumentation_script.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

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
