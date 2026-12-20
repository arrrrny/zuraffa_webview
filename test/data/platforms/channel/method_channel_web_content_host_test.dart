import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';

const channelName = 'dev.zuraffa.test/webview';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const [
    'createView',
    'loadRequest',
    'readNavigationState',
    'disposeView',
  ],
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

  MethodChannelWebViewContentHost host({
    Duration? timeout,
    bool decodesTaggedJson = false,
  }) => MethodChannelWebViewContentHost(
    channel: channel,
    capabilities: capabilities(),
    timeout: timeout ?? const Duration(seconds: 5),
    decodesTaggedJson: decodesTaggedJson,
  );

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('createView sends one typed envelope and decodes the handle', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': 'w1'};
    });

    final created = await host().createView(
      initialUrl: 'https://a.test/',
      settingsJson: '{"javaScriptEnabled":true}',
    );

    expect(created.valueOrNull, 'w1');
    expect(received!.method, 'invoke');
    final args = (received!.arguments as Map).cast<String, Object?>();
    expect(args['op'], 'createView');
    expect(args['v'], 1);
    expect(args['id'], isNotEmpty);
    expect((args['payload'] as Map)['initialUrl'], 'https://a.test/');
  });

  test('an error envelope becomes its documented typed failure', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': false, 'code': 'timeout', 'message': 'slow'},
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.timeout');
    expect(created.errorOrNull?.message, 'slow');
  });

  test('a valid statusCode reaches the failure', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': false,
        'code': 'network',
        'message': 'offline',
        'statusCode': 503,
      },
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.loadFailed');
    expect(created.errorOrNull?.message, 'offline (HTTP 503)');
  });

  test('a non-string message is ignored and the valid code maps', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': false, 'code': 'timeout', 'message': 42},
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.timeout');
  });

  test('a non-string code falls back to the unknown mapping', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': false, 'code': 7, 'message': 'odd'},
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.unknown');
  });

  test('a non-int statusCode is ignored', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': false,
        'code': 'network',
        'message': 'offline',
        'statusCode': 'nope',
      },
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.loadFailed');
    expect(created.errorOrNull?.message, 'offline');
  });

  test('a PlatformException maps through the failure mapper', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async =>
          throw PlatformException(code: 'permission', message: 'no'),
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.errorOrNull?.code, 'webview.crossOrigin');
  });

  test('a missing native host is a typed unsupported failure', () async {
    // No mock handler registered: the messenger answers MissingPluginException.
    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.unsupported');
  });

  test('a slow native call times out typed', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      return {'ok': true, 'value': 'late'};
    });

    final created = await host(timeout: const Duration(milliseconds: 20))
        .createView(initialUrl: 'about:blank', settingsJson: '{}');

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.timeout');
  });

  test('an unexpected transport error becomes a typed failure', () async {
    final throwing = MethodChannelWebViewContentHost(
      channel: _ThrowingChannel(),
      capabilities: capabilities(),
      timeout: const Duration(seconds: 5),
    );

    final created = await throwing.createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull, isA<UnexpectedFailure>());
  });

  test(
    'readNavigationState decodes the native snapshot field by field',
    () async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        final op = (call.arguments as Map)['op'];
        if (op == 'createView') return {'ok': true, 'value': 'w1'};
        return {
          'ok': true,
          'value': {
            'url': 'https://a.test/',
            'title': 'A',
            'isLoading': false,
            'progress': 1.5,
            'canGoBack': true,
            'canGoForward': false,
          },
        };
      });
      final h = host();
      await h.createView(initialUrl: 'about:blank', settingsJson: '{}');

      final state = await h.readNavigationState('w1');

      expect(state.valueOrNull?.url, Uri.parse('https://a.test/'));
      expect(state.valueOrNull?.title, 'A');
      expect(state.valueOrNull?.progress, 1);
      expect(state.valueOrNull?.canGoBack, isTrue);
    },
  );

  test('a native event is decoded into the view event stream', () async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);

    await messenger.handlePlatformMessage(
      channelName,
      const StandardMethodCodec().encodeMethodCall(
        MethodCall('event', {
          'webViewId': 'w1',
          'type': 'progressChanged',
          'payload': {'progress': 0.5},
        }),
      ),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);

    expect(events.single, isA<ProgressChanged>());
    expect((events.single as ProgressChanged).progress, 0.5);
  });

  test(
    'evaluateJavaScript sends the script and returns the raw value',
    () async {
      MethodCall? received;
      messenger.setMockMethodCallHandler(channel, (call) async {
        received = call;
        return {'ok': true, 'value': 2};
      });

      final result = await host().evaluateJavaScript('w1', '1+1');

      expect(result.valueOrNull, 2);
      final args = (received!.arguments as Map).cast<String, Object?>();
      expect(args['op'], 'evaluateJavaScript');
      expect((args['payload'] as Map)['script'], '1+1');
      expect((args['payload'] as Map)['webViewId'], 'w1');
    },
  );

  test('evaluateJavaScript maps a native error reply', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': false, 'code': 'toolarge', 'message': 'big'},
    );

    final result = await host().evaluateJavaScript('w1', 'x');

    expect(result.isErr, isTrue);
    expect(result.errorOrNull?.code, 'webview.resultTooLarge');
  });

  test('a tagged JSON answer keeps the container shape', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': true,
        'value': {'__zuraffaJson': '{"a":1,"b":[true,null],"c":"s"}'},
      },
    );

    final result = await host(decodesTaggedJson: true)
        .evaluateJavaScript('w1', 'obj');

    expect(result.valueOrNull, {
      'a': 1,
      'b': [true, null],
      'c': 's',
    });
  });

  test('the tagged JSON convention is left alone by default', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': true,
        'value': {'__zuraffaJson': '{"a":1}'},
      },
    );

    final result = await host().evaluateJavaScript('w1', 'obj');

    expect(result.valueOrNull, {'__zuraffaJson': '{"a":1}'});
  });

  test('a malformed tagged answer falls back to its raw text', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': true,
        'value': {'__zuraffaJson': 'not json'},
      },
    );

    final result = await host(decodesTaggedJson: true)
        .evaluateJavaScript('w1', 'obj');

    expect(result.valueOrNull, 'not json');
  });

  test('a native bridge message is decoded into the event stream', () async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);

    await messenger.handlePlatformMessage(
      channelName,
      const StandardMethodCodec().encodeMethodCall(
        MethodCall('event', {
          'webViewId': 'w1',
          'type': 'bridgeMessage',
          'payload': {
            'messageId': 'm1',
            'handler': 'geo.lookup',
            'payloadJson': '{"city":"Izmir"}',
            'origin': 'https://a.test',
          },
        }),
      ),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);

    final message = events.single as BridgeMessageReceived;
    expect(message.handler, 'geo.lookup');
    expect(message.origin, 'https://a.test');
  });

  test('sendBridgeMessage sends the op envelope', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': null};
    });

    final result = await host().sendBridgeMessage(
      'w1',
      'session.changed',
      '{"a":1}',
    );

    expect(result.isOk, isTrue);
    final args = (received!.arguments as Map).cast<String, Object?>();
    expect(args['op'], 'sendBridgeMessage');
    final payload = (args['payload'] as Map).cast<String, Object?>();
    expect(payload['handler'], 'session.changed');
    expect(payload['payloadJson'], '{"a":1}');
  });

  test(
    'navigate carries the request fields in the loadRequest payload',
    () async {
      Map<Object?, Object?>? payload;
      messenger.setMockMethodCallHandler(channel, (call) async {
        final args = (call.arguments as Map).cast<Object?, Object?>();
        if (args['op'] == 'loadRequest') {
          payload = (args['payload'] as Map).cast<Object?, Object?>();
        }
        return {'ok': true, 'value': null};
      });

      final result = await host().navigate('w1', Uri.parse('https://a.test/'));

      expect(result.isOk, isTrue);
      expect(payload!['webViewId'], 'w1');
      expect(payload!['uri'], 'https://a.test/');
      expect(payload!['method'], 'GET');
      expect(payload!['headersJson'], '{}');
      expect(payload!.containsKey('body'), isTrue);
      expect(payload!['body'], isNull);
    },
  );

  test('a load request crosses the adapter and the channel intact', () async {
    Map<Object?, Object?>? payload;
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<Object?, Object?>();
      switch (args['op']) {
        case 'loadRequest':
          payload = (args['payload'] as Map).cast<Object?, Object?>();
        case 'createView':
          return {'ok': true, 'value': 'w1'};
        case 'readNavigationState':
          return {
            'ok': true,
            'value': {'url': 'https://a.test/', 'progress': 0},
          };
      }
      return {'ok': true, 'value': null};
    });
    final adapter = HostWebViewAdapter(host());
    final context = ZfaContext.root(traceId: 'cross-layer');
    await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'c',
      context: context,
    );

    final result = await adapter.loadRequest(
      LoadRequestIntent(
        webViewId: 'w1',
        loadType: 'remote',
        uri: 'https://a.test/next',
        method: 'post',
        headersJson: '{"x-token":"abc"}',
        body: 'a=1',
      ),
      requestId: 'r',
      context: context,
    );

    expect(result.isOk, isTrue);
    expect(payload!['webViewId'], 'w1');
    expect(payload!['uri'], 'https://a.test/next');
    expect(payload!['method'], 'POST');
    expect(payload!['headersJson'], '{"x-token":"abc"}');
    expect(payload!['body'], 'a=1');
  });

  test('every navigation op sends its envelope', () async {
    final ops = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      ops.add((call.arguments as Map)['op'] as String);
      return {'ok': true, 'value': null};
    });

    final h = host();
    await h.navigate('w1', Uri.parse('https://a.test/'));
    await h.reload('w1');
    await h.stop('w1');
    await h.goBack('w1');
    await h.goForward('w1');

    expect(ops, [
      'loadRequest',
      'reload',
      'stopLoading',
      'goBack',
      'goForward',
    ]);
  });

  test('user scripts send their source and id over the envelope', () async {
    final sent = <Map<Object?, Object?>>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      sent.add((call.arguments as Map).cast<Object?, Object?>());
      return {'ok': true, 'value': null};
    });

    final h = host();
    await h.addUserScript(
      'w1',
      UserScript.fromTrusted(
        id: 's1',
        source: 'window.x = 1;',
        injectionTime: const DocumentStart(),
        allowList: const [],
        blockList: const [],
      ),
    );
    await h.addUserScript(
      'w1',
      UserScript.fromTrusted(
        id: 's2',
        source: 'window.y = 2;',
        injectionTime: const DocumentEnd(),
        allowList: const [],
        blockList: const [],
      ),
    );
    final addPayload = (sent.first['payload'] as Map).cast<Object?, Object?>();
    final script = (addPayload['script'] as Map).cast<Object?, Object?>();
    expect(addPayload['webViewId'], 'w1');
    expect(script['id'], 's1');
    expect(script['source'], 'window.x = 1;');
    expect(script['injectionTime'], 'documentStart');
    expect(script['forMainFrameOnly'], true);
    final endScript = ((sent[1]['payload'] as Map)['script'] as Map)
        .cast<Object?, Object?>();
    expect(endScript['injectionTime'], 'documentEnd');
    expect(endScript['forMainFrameOnly'], true);
    await h.addUserScript(
      'w1',
      UserScript.fromTrusted(
        id: 's3',
        source: 'window.z = 3;',
        injectionTime: const DocumentStart(),
        allowList: const [],
        blockList: const [],
        forMainFrameOnly: false,
      ),
    );
    final frameScript = ((sent[2]['payload'] as Map)['script'] as Map)
        .cast<Object?, Object?>();
    expect(frameScript['forMainFrameOnly'], false);
    await h.removeUserScript('w1', 's1');
    final removePayload = (sent.last['payload'] as Map)
        .cast<Object?, Object?>();
    expect(removePayload['scriptId'], 's1');
  });

  test('loadHtml sends the html and the base uri', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': null};
    });

    final result = await host().loadHtml(
      'w1',
      '<h1>hi</h1>',
      baseUri: Uri.parse('https://a.test/'),
    );

    expect(result.isOk, isTrue);
    final args = (received!.arguments as Map).cast<String, Object?>();
    expect(args['op'], 'loadHtml');
    final payload = (args['payload'] as Map).cast<String, Object?>();
    expect(payload['webViewId'], 'w1');
    expect(payload['html'], '<h1>hi</h1>');
    expect(payload['baseUri'], 'https://a.test/');
  });

  test('every native event type decodes', () async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);
    Future<void> send(String type, [Map<String, Object?> payload = const {}]) =>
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

    await send('created');
    await send('loadStarted', {'url': 'https://a.test/'});
    await send('loadStopped', {'url': 'https://a.test/', 'title': 'A'});
    await send('loadFailed', {
      'code': 'x',
      'message': 'm',
      'isMainFrame': false,
    });
    await send('bridgeMessage', {'handler': 'h'});
    await send('webMessage', {
      'channelId': 'c1',
      'dataJson': '{"a":1}',
      'sourceOrigin': 'https://a.test',
      'sourceFrameId': 'main',
    });
    await send('webMessage', {});
    // Non-string fields are defaulted, never thrown on: the decoder is total.
    await send('webMessage', {
      'channelId': 'c1',
      'dataJson': 42,
      'sourceOrigin': <String, Object?>{},
      'sourceFrameId': 7,
    });
    await send('loadStopped', {'url': 'https://a.test/', 'title': 42});
    await send('loadFailed', {'statusCode': 'nope'});
    await send('unknown');
    await send('disposed');
    await Future<void>.delayed(Duration.zero);

    expect(events.map((e) => e.runtimeType.toString()), [
      'Created',
      'LoadStarted',
      'LoadStopped',
      'LoadFailed',
      'WebMessageReceived',
      'WebMessageReceived',
      'LoadStopped',
      'LoadFailed',
      'Disposed',
    ]);
    final malformed = events[5] as WebMessageReceived;
    expect(malformed.message.dataJson, 'null');
    expect(malformed.message.sourceOrigin, '');
    expect(malformed.message.sourceFrameId, 'main');
    expect((events[6] as LoadStopped).title, isNull);
    expect((events[7] as LoadFailed).statusCode, isNull);
    expect((events[3] as LoadFailed).isMainFrame, isFalse);
    expect((events[7] as LoadFailed).isMainFrame, isNull);
  });

  test(
    'an empty reply, a malformed state and a failed dispose are typed',
    () async {
      messenger.setMockMethodCallHandler(channel, (call) async => null);
      final h = host();
      final empty = await h.createView(
        initialUrl: 'about:blank',
        settingsJson: '{}',
      );
      expect(empty.isErr, isTrue);

      messenger.setMockMethodCallHandler(channel, (call) async {
        final op = (call.arguments as Map)['op'];
        if (op == 'createView') return {'ok': true, 'value': 'w1'};
        if (op == 'readNavigationState') {
          return {'ok': true, 'value': 'not a map'};
        }
        return {'ok': false, 'code': 'storage', 'message': 'x'};
      });
      expect((await h.readNavigationState('w1')).isErr, isTrue);
      expect((await h.disposeView('w1')).isErr, isTrue);
    },
  );

  test('the remaining host operations send their envelopes', () async {
    final ops = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      ops.add((call.arguments as Map)['op'] as String);
      return {'ok': true, 'value': null};
    });
    final h = host();
    await h.applySettings('w1', '{"javaScriptEnabled":false}');
    await h.setCookie('w1', {'name': 'n'});
    await h.readCookies('w1', Uri.parse('https://a.test/'));
    await h.clearCookies('w1');
    await h.writeStorage('w1', 'local', {'k': 'v'});
    await h.readStorage('w1', 'local');
    await h.clearStorage('w1', 'local');
    await h.deleteCookie('w1', 'n', null, '/');
    expect(ops, [
      'applySettings',
      'setCookie',
      'readCookies',
      'clearCookies',
      'writeStorage',
      'readStorage',
      'clearStorage',
      'deleteCookie',
    ]);
  });

  test('an empty create handle is a typed failure', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': true, 'value': ''},
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
  });

  test('a raw transport error is normalized', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => throw StateError('boom'),
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
  });

  test('a malformed error reply is normalized', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': false, 'code': 42, 'message': 'x'},
    );

    final created = await host().createView(
      initialUrl: 'about:blank',
      settingsJson: '{}',
    );

    expect(created.isErr, isTrue);
  });

  test('page-state native events are decoded into the stream', () async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);
    Future<void> emit(String type, Map<String, Object?> payload) =>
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

    await emit('pageTitleChanged', {'title': 'T'});
    await emit('pageUrlChanged', {'url': 'https://a.test/'});
    await emit('historyChanged', {'canGoBack': true, 'canGoForward': false});
    await Future<void>.delayed(Duration.zero);

    expect(events[0], isA<PageTitleChanged>());
    expect((events[0] as PageTitleChanged).title, 'T');
    expect(events[1], isA<PageUrlChanged>());
    expect((events[1] as PageUrlChanged).url, Uri.parse('https://a.test/'));
    expect(events[2], isA<HistoryChanged>());
    expect((events[2] as HistoryChanged).canGoBack, isTrue);
  });

  test('history and page-info operations send their envelopes', () async {
    final ops = <String>[];
    final payloads = <String, Map<Object?, Object?>>{};
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<Object?, Object?>();
      ops.add(args['op'] as String);
      payloads[args['op'] as String] = (args['payload'] as Map)
          .cast<Object?, Object?>();
      return {'ok': true, 'value': null};
    });
    final h = host();
    await h.goToHistoryEntry('w1', 3);
    await h.readWebHistory('w1');
    await h.reloadFromOrigin('w1');
    await h.readPageInfo('w1');
    await h.readEffectiveSettings('w1');
    expect(ops, [
      'goToHistoryEntry',
      'readWebHistory',
      'reloadFromOrigin',
      'readPageInfo',
      'readEffectiveSettings',
    ]);
    expect(payloads['goToHistoryEntry'], {'webViewId': 'w1', 'index': 3});
    expect(payloads['readWebHistory'], {'webViewId': 'w1'});
    expect(payloads['readEffectiveSettings'], {'webViewId': 'w1'});
  });

  test('message channel operations send their envelopes', () async {
    final ops = <String>[];
    final payloads = <String, Map<Object?, Object?>>{};
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<Object?, Object?>();
      final op = args['op'] as String;
      ops.add(op);
      payloads[op] = (args['payload'] as Map).cast<Object?, Object?>();
      return op == 'createMessageChannel'
          ? {'ok': true, 'value': 'channel-1'}
          : {'ok': true, 'value': null};
    });
    final h = host();

    final created = await h.createMessageChannel('w1');
    expect(created.valueOrNull, 'channel-1');
    await h.postWebMessage('w1', 'channel-1', '{"a":1}');
    await h.closeMessageChannel('w1', 'channel-1');

    expect(ops, [
      'createMessageChannel',
      'postWebMessage',
      'closeMessageChannel',
    ]);
    expect(payloads['postWebMessage'], {
      'webViewId': 'w1',
      'channelId': 'channel-1',
      'dataJson': '{"a":1}',
    });
    expect(payloads['closeMessageChannel'], {
      'webViewId': 'w1',
      'channelId': 'channel-1',
    });
  });

  test('a message channel without an id is a typed failure', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': true, 'value': null},
    );

    final created = await host().createMessageChannel('w1');

    expect(created.isErr, isTrue);
  });

  test('the storage manager operations send their payloads', () async {
    final ops = <String>[];
    final payloads = <String, Map<Object?, Object?>>{};
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = (call.arguments as Map).cast<Object?, Object?>();
      ops.add(args['op'] as String);
      payloads[args['op'] as String] = (args['payload'] as Map)
          .cast<Object?, Object?>();
      return {'ok': true, 'value': '{"k":"v"}'};
    });
    final h = host();
    await h.listStorageOrigins('w1', 'local');
    await h.readOriginStorage('w1', 'https://a.test', 'session');
    await h.deleteOriginStorage('w1', 'https://a.test', null);
    await h.deleteAllStorage('w1');
    expect(ops, [
      'listStorageOrigins',
      'readOriginStorage',
      'deleteOriginStorage',
      'deleteAllStorage',
    ]);
    expect(payloads['listStorageOrigins'], {
      'webViewId': 'w1',
      'area': 'local',
    });
    expect(payloads['readOriginStorage'], {
      'webViewId': 'w1',
      'origin': 'https://a.test',
      'area': 'session',
    });
    expect(payloads['deleteOriginStorage'], {
      'webViewId': 'w1',
      'origin': 'https://a.test',
      'area': null,
    });
    expect(payloads['deleteAllStorage'], {'webViewId': 'w1'});
  });

  test('sweepOrphanedStores forwards the active profile ids', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {
        'ok': true,
        'value': {
          'sweptCount': 1,
          'removedIdentifiers': ['store-orphan'],
        },
      };
    });

    final swept = await host().sweepOrphanedStores(const ['default', 'work']);

    expect(swept.valueOrNull, {
      'sweptCount': 1,
      'removedIdentifiers': ['store-orphan'],
    });
    final args = (received!.arguments as Map).cast<String, Object?>();
    expect(args['op'], 'sweepOrphanedStores');
    expect((args['payload'] as Map)['activeProfileIds'], ['default', 'work']);
  });
}

/// A channel whose transport throws a plain error, not a [PlatformException]:
/// the shape the host's generic failure fallback exists for.
class _ThrowingChannel extends MethodChannel {
  _ThrowingChannel() : super(channelName);

  @override
  Future<T?> invokeMethod<T>(String method, [dynamic arguments]) async {
    throw StateError('boom');
  }
}
