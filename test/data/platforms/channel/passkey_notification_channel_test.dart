import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

const channelName = 'dev.zuraffa.test/passkeys';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const [
    'respondToPasskey',
    'respondToNotificationPermission',
    'showNotification',
  ],
  supportsEmbedded: true,
  supportsHeadless: true,
  supportsBrowser: true,
  supportsBridge: true,
  supportsCapture: true,
  supportsInterception: true,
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
  );

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Future<void> emit(Map<String, Object?> event) async {
    await messenger.handlePlatformMessage(
      channelName,
      const StandardMethodCodec().encodeMethodCall(MethodCall('event', event)),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);
  }

  group('passkey and notification commands', () {
    test('respondToPasskey sends the request id and encoded result', () async {
      MethodCall? received;
      messenger.setMockMethodCallHandler(channel, (call) async {
        received = call;
        return {'ok': true, 'value': null};
      });

      final result = await host().respondToPasskey('w1', 'p1', {
        'status': 'credential',
        'credentialJson': '{"id":"c"}',
      });

      expect(result.isOk, isTrue);
      final args = (received!.arguments as Map).cast<String, Object?>();
      expect(args['op'], 'respondToPasskey');
      final payload = (args['payload'] as Map).cast<String, Object?>();
      expect(payload['webViewId'], 'w1');
      expect(payload['requestId'], 'p1');
      expect(payload['result'], {
        'status': 'credential',
        'credentialJson': '{"id":"c"}',
      });
    });

    test('respondToNotificationPermission sends the decision', () async {
      MethodCall? received;
      messenger.setMockMethodCallHandler(channel, (call) async {
        received = call;
        return {'ok': true, 'value': null};
      });

      final result = await host().respondToNotificationPermission(
        'w1',
        'p1',
        'granted',
      );

      expect(result.isOk, isTrue);
      final args = (received!.arguments as Map).cast<String, Object?>();
      expect(args['op'], 'respondToNotificationPermission');
      final payload = (args['payload'] as Map).cast<String, Object?>();
      expect(payload['requestId'], 'p1');
      expect(payload['permission'], 'granted');
    });

    test('showNotification encodes the notification fields', () async {
      MethodCall? received;
      messenger.setMockMethodCallHandler(channel, (call) async {
        received = call;
        return {'ok': true, 'value': null};
      });

      final result = await host().showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{"a":1}',
        ),
      );

      expect(result.isOk, isTrue);
      final args = (received!.arguments as Map).cast<String, Object?>();
      expect(args['op'], 'showNotification');
      final payload = (args['payload'] as Map).cast<String, Object?>();
      expect(payload['webViewId'], 'w1');
      expect(payload['notification'], {
        'id': 'n1',
        'title': 'T',
        'body': 'B',
        'dataJson': '{"a":1}',
      });
    });

    test('a native error reply becomes a typed failure', () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {'ok': false, 'code': 'unsupported', 'message': 'no'},
      );

      final result = await host().respondToPasskey('w1', 'p1', {
        'status': 'cancelled',
      });

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('a denied notification maps to its typed code', () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {
          'ok': false,
          'code': 'notificationDenied',
          'message': 'no',
        },
      );

      final result = await host().showNotification(
        'w1',
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(result.errorOrNull?.code, 'webview.notificationDenied');
    });
  });

  group('passkey and notification events', () {
    test('a passkey request is decoded with its options', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'passkeyRequested',
        'payload': {
          'requestId': 'p1',
          'kind': 'create',
          'relyingParty': 'a.test',
          'challenge': 'Y2hhbGxlbmdl',
          'userJson': '{"id":"u1"}',
          'optionsJson': '{"userVerification":"required"}',
        },
      });

      final event = events.single as PasskeyRequested;
      expect(event.webViewId, 'w1');
      expect(event.request.requestId, 'p1');
      expect(event.request.kind, 'create');
      expect(event.request.relyingParty, 'a.test');
      expect(event.request.challenge, 'Y2hhbGxlbmdl');
      expect(event.request.userJson, '{"id":"u1"}');
      expect(event.request.optionsJson, '{"userVerification":"required"}');
    });

    test('missing optional passkey fields degrade to defaults', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'passkeyRequested',
        'payload': {
          'requestId': 'p1',
          'kind': 'get',
          'relyingParty': 'a.test',
          'challenge': 'Y2hhbGxlbmdl',
        },
      });

      final event = events.single as PasskeyRequested;
      expect(event.request.userJson, isNull);
      expect(event.request.optionsJson, '{}');
    });

    test('a malformed passkey request is dropped', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      const good = <String, Object?>{
        'requestId': 'p1',
        'kind': 'create',
        'relyingParty': 'a.test',
        'challenge': 'Y2hhbGxlbmdl',
      };
      for (final broken in <Map<String, Object?>>[
        {...good}..remove('requestId'),
        {...good, 'kind': 7},
        {...good, 'relyingParty': null},
        {...good, 'challenge': false},
      ]) {
        await emit({
          'webViewId': 'w1',
          'type': 'passkeyRequested',
          'payload': broken,
        });
      }

      expect(events, isEmpty);
    });

    test('a notification permission request is decoded', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'notificationPermissionRequested',
        'payload': {'requestId': 'p1'},
      });

      expect(
        (events.single as NotificationPermissionRequested).requestId,
        'p1',
      );
    });

    test('a permission request without an id is dropped', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'notificationPermissionRequested',
        'payload': {'requestId': 3},
      });

      expect(events, isEmpty);
    });

    test('a notification click carries its payload', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'notificationClicked',
        'payload': {
          'notificationId': 'n1',
          'title': 'T',
          'body': 'B',
          'dataJson': '{"a":1}',
        },
      });

      final event = events.single as NotificationClicked;
      expect(event.notification.id, 'n1');
      expect(event.notification.title, 'T');
      expect(event.notification.body, 'B');
      expect(event.notification.dataJson, '{"a":1}');
    });

    test('a click without a notification id is dropped', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'notificationClicked',
        'payload': {'title': 'T'},
      });

      expect(events, isEmpty);
    });
  });
}
