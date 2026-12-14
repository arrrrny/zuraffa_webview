import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

const channelName = 'dev.zuraffa.test/print-capture';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const ['createView', 'disposeView'],
  supportsEmbedded: true,
  supportsHeadless: true,
  supportsBrowser: true,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: true,
  notes: null,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  MethodChannelWebViewContentHost host() => MethodChannelWebViewContentHost(
    channel: channel,
    capabilities: capabilities(),
    timeout: const Duration(seconds: 5),
  );

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('every print, capture and media operation sends its envelope', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return {
        'ok': true,
        'value': <String, Object?>{'id': 'j1'},
      };
    });
    final h = host();

    await h.printPage('w1', 'Job', 'main', '{"copies":1}');
    await h.createPdf('w1', '{"background":true}');
    await h.captureScreenshot('w1', x: 1, y: 2, width: 3, height: 4);
    await h.saveWebArchive('w1');
    await h.openWebArchive('w1', 'AA==', 'application/x-webarchive');
    await h.findInPage('w1', 'needle');
    await h.findNext('w1');
    await h.findPrevious('w1');
    await h.clearFind('w1');
    await h.stopMediaCapture('w1');

    expect(calls.map((call) => (call.arguments as Map)['op']), [
      'printPage',
      'createPdf',
      'captureScreenshot',
      'saveWebArchive',
      'openWebArchive',
      'findInPage',
      'findNext',
      'findPrevious',
      'clearFind',
      'stopMediaCapture',
    ]);
    final print = (calls.first.arguments as Map)['payload'] as Map;
    expect(print['webViewId'], 'w1');
    expect(print['jobName'], 'Job');
    expect(print['frameName'], 'main');
    expect(print['settingsJson'], '{"copies":1}');
    final shot = (calls[2].arguments as Map)['payload'] as Map;
    expect(
      <Object?>[shot['x'], shot['y'], shot['width'], shot['height']],
      [1, 2, 3, 4],
    );
  });

  test('print job state events decode every state', () async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);
    Future<void> send(String type, Map<String, Object?> payload) =>
        messenger.handlePlatformMessage(
          channelName,
          const StandardMethodCodec().encodeMethodCall(
            MethodCall('event', {
              'webViewId': 'w1',
              'type': type,
              'payload': payload,
            }),
          ),
          (_) {},
        );

    await send('printJobStateChanged', {'jobId': 'j1', 'state': 'queued'});
    await send('printJobStateChanged', {'jobId': 'j1', 'state': 'printing'});
    await send('printJobStateChanged', {'jobId': 'j1', 'state': 'completed'});
    await send('printJobStateChanged', {
      'jobId': 'j1',
      'state': {'state': 'failed', 'code': 'webview.timeout', 'message': 'x'},
    });
    await send('printJobStateChanged', {
      'jobId': 'j1',
      'state': {'state': 'failed'},
    });
    await send('printJobStateChanged', {'jobId': 'j1', 'state': 'sideways'});
    await send('printJobStateChanged', {'jobId': 42, 'state': 'queued'});
    await send('printJobStateChanged', {
      'jobId': 'j1',
      'state': <String, Object?>{},
    });
    await Future<void>.delayed(Duration.zero);

    final states = events
        .cast<PrintJobStateChanged>()
        .map((event) => event.state)
        .toList();
    expect(states, hasLength(5));
    expect(states[0], isA<PrintJobQueued>());
    expect(states[1], isA<PrintJobPrinting>());
    expect(states[2], isA<PrintJobCompleted>());
    expect((states[3] as PrintJobFailed).code, 'webview.timeout');
    expect((states[4] as PrintJobFailed).code, 'webview.unknown');
    expect((states[4] as PrintJobFailed).message, 'The print job failed');
  });

  test('media capture events decode every state', () async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);
    Future<void> send(Map<String, Object?> payload) =>
        messenger.handlePlatformMessage(
          channelName,
          const StandardMethodCodec().encodeMethodCall(
            MethodCall('event', {
              'webViewId': 'w1',
              'type': 'mediaCaptureStateChanged',
              'payload': payload,
            }),
          ),
          (_) {},
        );

    await send({'state': 'started', 'camera': true, 'microphone': false});
    await send({'state': 'stopped', 'camera': true, 'microphone': true});
    await send({
      'state': 'failed',
      'code': 'NotAllowedError',
      'message': 'denied',
    });
    await send({'state': 'failed'});
    await send({'state': 'sideways'});
    await Future<void>.delayed(Duration.zero);

    final states = events
        .cast<MediaCaptureStateChanged>()
        .map((event) => event.state)
        .toList();
    expect(states, hasLength(4));
    expect((states[0] as MediaCaptureStarted).camera, isTrue);
    expect((states[0] as MediaCaptureStarted).microphone, isFalse);
    expect((states[1] as MediaCaptureStopped).microphone, isTrue);
    expect((states[2] as MediaCaptureFailed).code, 'NotAllowedError');
    expect((states[3] as MediaCaptureFailed).code, 'webview.unknown');
    expect((states[3] as MediaCaptureFailed).message, 'The capture failed');
  });
}
