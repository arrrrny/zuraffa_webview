import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/trace_event/trace_event.dart';

const channelName = 'dev.zuraffa.test/platform-services';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const ['createView'],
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

  test('every service operation travels as one typed envelope', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      final args = (call.arguments as Map).cast<String, Object?>();
      if (args['op'] == 'readProxy') {
        return {
          'ok': true,
          'value': {
            'host': 'proxy.test',
            'port': 8080,
            'bypassList': <String>[],
          },
        };
      }
      return {'ok': true, 'value': null};
    });
    final service = host();

    await service.setProxy({'host': 'h', 'port': 1});
    await service.clearProxy();
    final proxy = await service.readProxy();
    await service.storeCredentials({'host': 'h'});
    await service.readCredentials('h', 'realm');
    await service.deleteCredentials('h', 'realm');
    await service.startLocalhostServer('/tmp', 8080);
    await service.stopLocalhostServer();
    await service.listServiceWorkers();
    await service.unregisterServiceWorker('scope');
    await service.configureTracing({
      'categories': ['network'],
    });
    await service.startTracing();
    await service.stopTracing();
    await service.startWebAuthSession('https://a.test/', 'app');
    await service.listPrintJobs();
    await service.cancelPrintJob('job-1');

    expect(proxy.valueOrNull, isA<Map>());
    expect(
      calls.map((call) {
        final args = (call.arguments as Map).cast<String, Object?>();
        return args['op'];
      }),
      [
        'setProxy',
        'clearProxy',
        'readProxy',
        'storeCredentials',
        'readCredentials',
        'deleteCredentials',
        'startLocalhostServer',
        'stopLocalhostServer',
        'listServiceWorkers',
        'unregisterServiceWorker',
        'configureTracing',
        'startTracing',
        'stopTracing',
        'startWebAuthSession',
        'listPrintJobs',
        'cancelPrintJob',
      ],
    );
    final credentials = (calls[4].arguments as Map).cast<String, Object?>();
    expect((credentials['payload'] as Map)['realm'], 'realm');
  });

  test(
    'an error envelope becomes a typed failure for a void operation',
    () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {'ok': false, 'code': 'permission', 'message': 'no'},
      );

      final result = await host().setProxy({'host': 'h'});

      expect(result.isErr, isTrue);
      expect(result.errorOrNull?.code, 'webview.crossOrigin');
    },
  );

  group('trace events', () {
    test('a well-formed trace event reaches the stream', () async {
      final service = host();
      final events = <TraceEvent>[];
      final subscription = service.traceEvents.listen(events.add);

      await messenger.handlePlatformMessage(
        channelName,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('event', {
            'type': 'traceEvent',
            'payload': {
              'name': 'load',
              'category': 'network',
              'timestampMicros': 12,
              'payloadJson': '{"url":"https://a.test/"}',
            },
          }),
        ),
        (_) {},
      );
      await pumpEventQueue();
      await subscription.cancel();

      expect(events.single.name, 'load');
      expect(events.single.category, 'network');
      expect(events.single.timestampMicros, 12);
      expect(events.single.payloadJson, '{"url":"https://a.test/"}');
    });

    test('a malformed trace event is dropped', () async {
      final service = host();
      final events = <TraceEvent>[];
      final subscription = service.traceEvents.listen(events.add);
      final codec = const StandardMethodCodec();

      for (final payload in <Object?>[
        'not-a-map',
        <String, Object?>{'category': 'network'},
      ]) {
        await messenger.handlePlatformMessage(
          channelName,
          codec.encodeMethodCall(
            MethodCall('event', {'type': 'traceEvent', 'payload': payload}),
          ),
          (_) {},
        );
      }
      await pumpEventQueue();
      await subscription.cancel();

      expect(events, isEmpty);
    });

    test('missing optional trace fields fall back to safe defaults', () async {
      final service = host();
      final events = <TraceEvent>[];
      final subscription = service.traceEvents.listen(events.add);

      await messenger.handlePlatformMessage(
        channelName,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('event', {
            'type': 'traceEvent',
            'payload': {'name': 'n', 'category': 7, 'timestampMicros': 'x'},
          }),
        ),
        (_) {},
      );
      await pumpEventQueue();
      await subscription.cancel();

      expect(events.single.category, '');
      expect(events.single.timestampMicros, 0);
      expect(events.single.payloadJson, isNull);
    });

    test('stop ends the stream and start reopens it (FR-011)', () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {'ok': true, 'value': null},
      );
      final service = host();
      var firstDone = false;
      final first = <TraceEvent>[];
      final firstSubscription = service.traceEvents.listen(
        first.add,
        onDone: () => firstDone = true,
      );

      await messenger.handlePlatformMessage(
        channelName,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('event', {
            'type': 'traceEvent',
            'payload': {'name': 'before'},
          }),
        ),
        (_) {},
      );
      await service.stopTracing();
      await pumpEventQueue();
      expect(firstDone, isTrue);

      // A late native event after stop is dropped instead of throwing.
      await messenger.handlePlatformMessage(
        channelName,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('event', {
            'type': 'traceEvent',
            'payload': {'name': 'late'},
          }),
        ),
        (_) {},
      );

      await service.startTracing();
      final second = <TraceEvent>[];
      final secondSubscription = service.traceEvents.listen(second.add);
      await messenger.handlePlatformMessage(
        channelName,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('event', {
            'type': 'traceEvent',
            'payload': {'name': 'after'},
          }),
        ),
        (_) {},
      );
      await pumpEventQueue();
      await firstSubscription.cancel();
      await secondSubscription.cancel();

      expect(first.map((event) => event.name), ['before']);
      expect(second.map((event) => event.name), ['after']);
    });
  });
}
