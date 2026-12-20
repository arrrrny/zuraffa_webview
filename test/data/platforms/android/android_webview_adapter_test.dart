import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(androidWebViewChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final context = ZfaContext.root(traceId: 'android-test');

  const bridgeSettings =
      '{"javaScriptEnabled":true,"bridgeEnabled":true,'
      '"bridgeAllowedOrigins":["https://a.test"]}';

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  List<MethodCall> mockHost() {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      final args = (call.arguments as Map).cast<String, Object?>();
      return switch (args['op']) {
        'createView' => {'ok': true, 'value': 'w1'},
        _ => {'ok': true, 'value': null},
      };
    });
    return calls;
  }

  void emitEvent(String type, Map<String, Object?> payload) {
    unawaited(
      messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('event', {
            'webViewId': 'w1',
            'type': type,
            'payload': payload,
          }),
        ),
        (_) {},
      ),
    );
  }

  Future<String> openWithBridge(WebViewPlatformPort adapter) async {
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'https://a.test/',
        settingsJson: bridgeSettings,
      ),
      requestId: 'create',
      context: context,
    );
    expect(
      created.isOk,
      isTrue,
      reason: 'create failed: ${created.errorOrNull}',
    );
    return created.valueOrNull!.id;
  }

  test('the Android adapter answers on the Android channel', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': 'w1'};
    });

    final adapter = createAndroidWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'r1',
      context: ZfaContext.root(traceId: 'android-test'),
    );

    expect(created.valueOrNull?.id, 'w1');
    expect(received!.method, 'invoke');
    expect((received!.arguments as Map)['op'], 'createView');
  });

  test('the descriptor names Android and its operations', () {
    final capabilities = createAndroidWebViewAdapter().capabilities;

    expect(capabilities.platform, 'android');
    expect(capabilities.supportedOperations, contains('createView'));
    expect(capabilities.supportsEmbedded, isTrue);
  });

  test('the descriptor declares capture and bridge registration', () {
    final capabilities = createAndroidWebViewAdapter().capabilities;

    expect(capabilities.supportsCapture, isTrue);
    expect(capabilities.supportsBridge, isTrue);
    expect(
      capabilities.supportedOperations,
      containsAll(<String>[
        'startCapture',
        'stopCapture',
        'readCapturedExchanges',
        'registerBridgeHandler',
        'unregisterBridgeHandler',
        'startWebAuthSession',
        'printPage',
        'createPdf',
        'findInPage',
        'findNext',
        'findPrevious',
        'clearFind',
        'createWebMessageChannel',
        'postWebMessage',
        'closeWebMessageChannel',
      ]),
    );
  });

  test('capture records page exchanges and redacts their secrets', () async {
    final calls = mockHost();
    final adapter = createAndroidWebViewAdapter();
    final id = await openWithBridge(adapter);

    final started = await adapter.startCapture(
      StartCaptureIntent(webViewId: id),
      requestId: 'start',
      context: context,
    );
    expect(started.isOk, isTrue);
    final injected = calls.singleWhere(
      (call) => (call.arguments as Map)['op'] == 'evaluateJavaScript',
    );
    final script = ((injected.arguments as Map)['payload'] as Map)['script'];
    expect(script, contains('__zuraffaCaptureInstalled'));

    emitEvent('bridgeMessage', {
      'messageId': 'm1',
      'handler': 'zuraffa.capture',
      'origin': 'https://a.test',
      'payloadJson': jsonEncode({
        'id': 'fetch-1',
        'url': 'https://a.test/api?token=abc',
        'method': 'GET',
        'requestHeaders': {'authorization': 'Bearer abc'},
        'startedAt': '2026-01-01T00:00:00.000Z',
        'durationMs': 12,
        'statusCode': 200,
        'sizeBytes': 2,
        'body': '{"password":"hunter2"}',
      }),
    });
    await Future<void>.delayed(Duration.zero);

    final read = await adapter.readCapturedExchanges(
      ReadCapturedExchangesIntent(webViewId: id),
      requestId: 'read',
      context: context,
    );
    final exchanges = read.valueOrNull!.exchanges;
    expect(exchanges, hasLength(1));
    expect(exchanges.single.requestHeaders['authorization'], '[REDACTED]');
    expect(
      exchanges.single.redactedFields,
      containsAll(<String>['authorization', 'token', 'body']),
    );

    final stopped = await adapter.stopCapture(
      StopCaptureIntent(webViewId: id),
      requestId: 'stop',
      context: context,
    );
    expect(stopped.valueOrNull!.exchanges, hasLength(1));
  });

  test('capture without the page bridge is a typed refusal', () async {
    mockHost();
    final adapter = createAndroidWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'https://a.test/',
        settingsJson: '{}',
      ),
      requestId: 'create',
      context: context,
    );
    final id = created.valueOrNull!.id;

    final started = await adapter.startCapture(
      StartCaptureIntent(webViewId: id),
      requestId: 'start',
      context: context,
    );

    expect(started.isErr, isTrue);
    expect(started.errorOrNull?.code, 'webview.bridgeDisabled');
  });

  test('a registered bridge handler answers the page over the host', () async {
    final calls = mockHost();
    final adapter = createAndroidWebViewAdapter();
    final id = await openWithBridge(adapter);
    final received = <String>[];

    final registered = await adapter.registerBridgeHandler(id, 'echo', (
      payload,
    ) async {
      received.add(payload);
      return payload;
    });
    expect(registered.isOk, isTrue);

    emitEvent('bridgeMessage', {
      'messageId': 'm7',
      'handler': 'echo',
      'origin': 'https://a.test',
      'payloadJson': '{"x":1}',
    });
    await Future<void>.delayed(Duration.zero);

    expect(received, ['{"x":1}']);
    final reply = calls.lastWhere(
      (call) => (call.arguments as Map)['op'] == 'sendBridgeMessage',
    );
    final payload = (reply.arguments as Map)['payload'] as Map;
    expect(payload['handler'], 'echo');
    expect(jsonDecode(payload['payloadJson'] as String), {
      'replyTo': 'm7',
      'payloadJson': '{"x":1}',
    });

    final removed = await adapter.unregisterBridgeHandler(id, 'echo');
    expect(removed.isOk, isTrue);
  });

  test('the bridge origin allowlist refuses a foreign page', () async {
    final calls = mockHost();
    final adapter = createAndroidWebViewAdapter();
    final id = await openWithBridge(adapter);
    var called = false;
    await adapter.registerBridgeHandler(id, 'echo', (payload) async {
      called = true;
      return payload;
    });

    emitEvent('bridgeMessage', {
      'messageId': 'm8',
      'handler': 'echo',
      'origin': 'https://evil.test',
      'payloadJson': '{"x":1}',
    });
    await Future<void>.delayed(Duration.zero);

    expect(called, isFalse);
    final reply = calls.lastWhere(
      (call) => (call.arguments as Map)['op'] == 'sendBridgeMessage',
    );
    final payload = (reply.arguments as Map)['payload'] as Map;
    expect(jsonDecode(payload['payloadJson'] as String), {
      'replyTo': 'm8',
      'error': {'code': 'webview.bridgeOriginDenied'},
    });
  });

  test('the descriptor declares the mobile interactive surface', () {
    final capabilities =
        createAndroidWebViewAdapter().capabilities.supportedOperations;

    expect(
      capabilities,
      containsAll(<String>[
        'readPageInfo',
        'readWebHistory',
        'goToHistoryEntry',
        'reloadFromOrigin',
        'respondToJavaScriptDialog',
        'respondToWindow',
        'respondToAuthChallenge',
        'respondToDownload',
        'respondToPermission',
        'respondToFileChooser',
        'setPullToRefresh',
        'captureScreenshot',
        'addContentBlockerRules',
        'removeContentBlockerRules',
        'listStorageOrigins',
        'readOriginStorage',
        'deleteOriginStorage',
        'deleteAllStorage',
        'respondToPasskey',
        'respondToNotificationPermission',
        'showNotification',
        'reportViewSize',
        'insertText',
        'takeDroppedFiles',
      ]),
    );
  });

  test('the descriptor declares the platform services surface', () {
    final capabilities =
        createAndroidWebViewAdapter().capabilities.supportedOperations;

    expect(
      capabilities,
      containsAll(<String>[
        'setProxy',
        'readProxy',
        'clearProxy',
        'storeCredentials',
        'readCredentials',
        'deleteCredentials',
        'startLocalhostServer',
        'stopLocalhostServer',
        'configureTracing',
        'startTracing',
        'stopTracing',
        'saveWebArchive',
        'openWebArchive',
        'stopMediaCapture',
      ]),
    );
  });
}
