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

    expect(proxy.valueOrNull, isA<Map<Object?, Object?>>());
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

  test('proxy operations carry the profile id across the channel', () async {
    final payloads = <String, Map<Object?, Object?>>{};
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<String, Object?>();
      payloads[args['op'] as String] = (args['payload'] as Map)
          .cast<Object?, Object?>();
      return {'ok': true, 'value': null};
    });
    final service = host();

    await service.setProxy({'profileId': 'work', 'host': 'h', 'port': 1});
    await service.clearProxy(profileId: 'home');
    await service.readProxy(profileId: 'work');

    expect(payloads['setProxy']?['profileId'], 'work');
    expect(payloads['clearProxy']?['profileId'], 'home');
    expect(payloads['readProxy']?['profileId'], 'work');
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

    test('the trace stream survives stop and start (FR-011)', () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {'ok': true, 'value': null},
      );
      final service = host();
      final events = <TraceEvent>[];
      var firstDone = false;
      // ONE subscription for the host's lifetime: stop must not end it.
      final subscription = service.traceEvents.listen(
        events.add,
        onDone: () => firstDone = true,
      );

      Future<void> emit(String name) => messenger.handlePlatformMessage(
        channelName,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('event', {
            'type': 'traceEvent',
            'payload': {'name': name},
          }),
        ),
        (_) {},
      );

      await emit('before');
      await service.stopTracing();
      // A late native event after stop is still delivered on the open stream
      // instead of throwing into a closed one.
      await emit('late');
      await service.startTracing();
      await emit('after');
      await pumpEventQueue();
      await subscription.cancel();

      expect(firstDone, isFalse);
      expect(events.map((event) => event.name), ['before', 'late', 'after']);
    });

    test('the trace stream closes with its last listener', () async {
      final service = host();
      final stream = service.traceEvents;
      final subscription = stream.listen((_) {});
      await subscription.cancel();

      var closed = false;
      final late = stream.listen((_) {}, onDone: () => closed = true);
      await pumpEventQueue();
      await late.cancel();

      expect(closed, isTrue);
    });

    test('a listener after the last one left gets a live stream', () async {
      final service = host();
      final first = service.traceEvents.listen((_) {});
      await first.cancel();

      final events = <TraceEvent>[];
      final second = service.traceEvents.listen(events.add);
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
      await second.cancel();

      expect(events.single.name, 'after');
    });
  });
}
