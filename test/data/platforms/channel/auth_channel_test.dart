import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

const channelName = 'dev.zuraffa.test/auth';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const ['respondToAuthChallenge'],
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

  group('auth challenge commands', () {
    test('respondToAuthChallenge sends the challenge and response', () async {
      MethodCall? received;
      messenger.setMockMethodCallHandler(channel, (call) async {
        received = call;
        return {'ok': true, 'value': null};
      });

      final result = await host().respondToAuthChallenge('w1', 'c1', {
        'kind': 'httpAuth',
        'status': 'cancelled',
      });

      expect(result.isOk, isTrue);
      final args = (received!.arguments as Map).cast<String, Object?>();
      expect(args['op'], 'respondToAuthChallenge');
      final payload = (args['payload'] as Map).cast<String, Object?>();
      expect(payload['webViewId'], 'w1');
      expect(payload['challengeId'], 'c1');
      expect(payload['response'], {'kind': 'httpAuth', 'status': 'cancelled'});
    });

    test('a native error reply becomes a typed failure', () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {
          'ok': false,
          'code': 'staleChallenge',
          'message': 'no',
        },
      );

      final result = await host().respondToAuthChallenge('w1', 'c1', {
        'kind': 'httpAuth',
        'status': 'cancelled',
      });

      expect(result.errorOrNull?.code, 'webview.staleChallenge');
    });
  });

  group('auth challenge events', () {
    test('every challenge event is decoded with its details', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'httpAuthRequested',
        'payload': {
          'challengeId': 'c1',
          'host': 'a.test',
          'realm': 'realm',
          'scheme': 'basic',
          'previousFailure': true,
        },
      });
      await emit({
        'webViewId': 'w1',
        'type': 'clientCertRequested',
        'payload': {
          'challengeId': 'c2',
          'protectedSpace': 'https://a.test',
          'certificateAuthoritiesJson': '["CN=CA"]',
        },
      });
      await emit({
        'webViewId': 'w1',
        'type': 'serverTrustRequested',
        'payload': {
          'challengeId': 'c3',
          'protectedSpace': 'https://a.test',
          'certificateJson': '{"subject":"CN=a.test"}',
        },
      });
      await emit({
        'webViewId': 'w1',
        'type': 'sslErrorOccurred',
        'payload': {
          'challengeId': 'c4',
          'url': 'https://a.test/',
          'certificateJson': '{"subject":"CN=a.test"}',
        },
      });
      await emit({
        'webViewId': 'w1',
        'type': 'safeBrowsingHitOccurred',
        'payload': {
          'challengeId': 'c5',
          'threatenedUrl': 'https://evil.test/',
          'threatType': 'phishing',
        },
      });

      final http = events.whereType<HttpAuthRequested>().single;
      expect(http.challengeId, 'c1');
      expect(http.host, 'a.test');
      expect(http.realm, 'realm');
      expect(http.scheme, 'basic');
      expect(http.previousFailure, isTrue);
      expect(
        events
            .whereType<ClientCertRequested>()
            .single
            .certificateAuthoritiesJson,
        '["CN=CA"]',
      );
      expect(
        events.whereType<ServerTrustRequested>().single.certificateJson,
        '{"subject":"CN=a.test"}',
      );
      expect(
        events.whereType<SslErrorOccurred>().single.url,
        'https://a.test/',
      );
      expect(
        events.whereType<SafeBrowsingHitOccurred>().single.threatType,
        'phishing',
      );
    });

    test('missing optional challenge fields degrade to defaults', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      await emit({
        'webViewId': 'w1',
        'type': 'httpAuthRequested',
        'payload': {'challengeId': 'c1'},
      });
      await emit({
        'webViewId': 'w1',
        'type': 'serverTrustRequested',
        'payload': {'challengeId': 'c2'},
      });

      final http = events.whereType<HttpAuthRequested>().single;
      expect(http.host, '');
      expect(http.realm, '');
      expect(http.scheme, '');
      expect(http.previousFailure, isFalse);
      expect(
        events.whereType<ServerTrustRequested>().single.certificateJson,
        '{}',
      );
    });

    test('a challenge without an id is dropped', () async {
      final events = <WebViewEvent>[];
      host().eventsOf('w1').listen(events.add);

      for (final type in <String>[
        'httpAuthRequested',
        'clientCertRequested',
        'serverTrustRequested',
        'sslErrorOccurred',
        'safeBrowsingHitOccurred',
      ]) {
        await emit({
          'webViewId': 'w1',
          'type': type,
          'payload': {'challengeId': 7},
        });
      }

      expect(events, isEmpty);
    });
  });
}
