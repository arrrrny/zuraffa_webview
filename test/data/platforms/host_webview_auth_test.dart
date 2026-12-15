import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/datasources/credential_challenge_registry.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_challenge_response/auth_challenge_response.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

const allAuthOperations = <String>[
  'createView',
  'disposeView',
  'respondToAuthChallenge',
];

PlatformCapabilities authCapabilities({
  List<String> operations = allAuthOperations,
}) => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: operations,
  supportsEmbedded: true,
  supportsHeadless: false,
  supportsBrowser: false,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes: null,
);

Future<HostWebViewAdapter> live({
  FakeWebViewContentHost? host,
  List<String> operations = allAuthOperations,
  CredentialChallengeRegistry? challenges,
}) async {
  final contentHost = host ?? FakeWebViewContentHost();
  contentHost.capabilities = authCapabilities(operations: operations);
  final adapter = HostWebViewAdapter(
    contentHost,
    credentialChallenges: challenges,
  );
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

HttpAuthRequested httpAuth({
  String webViewId = 'w1',
  String challengeId = 'c1',
  String host = 'a.test',
  String realm = 'realm',
  String scheme = 'basic',
  bool previousFailure = false,
}) => HttpAuthRequested.fromTrusted(
  webViewId: webViewId,
  challengeId: challengeId,
  host: host,
  realm: realm,
  scheme: scheme,
  previousFailure: previousFailure,
);

ClientCertRequested clientCert({
  String webViewId = 'w1',
  String challengeId = 'c1',
  String protectedSpace = 'https://a.test',
  String certificateAuthoritiesJson = '["CN=CA"]',
}) => ClientCertRequested.fromTrusted(
  webViewId: webViewId,
  challengeId: challengeId,
  protectedSpace: protectedSpace,
  certificateAuthoritiesJson: certificateAuthoritiesJson,
);

ServerTrustRequested serverTrust({
  String webViewId = 'w1',
  String challengeId = 'c1',
  String protectedSpace = 'https://a.test',
  String certificateJson = '{"subject":"CN=a.test"}',
}) => ServerTrustRequested.fromTrusted(
  webViewId: webViewId,
  challengeId: challengeId,
  protectedSpace: protectedSpace,
  certificateJson: certificateJson,
);

SslErrorOccurred sslError({
  String webViewId = 'w1',
  String challengeId = 'c1',
  String url = 'https://a.test/',
  String certificateJson = '{"subject":"CN=a.test"}',
}) => SslErrorOccurred.fromTrusted(
  webViewId: webViewId,
  challengeId: challengeId,
  url: url,
  certificateJson: certificateJson,
);

SafeBrowsingHitOccurred safeBrowsing({
  String webViewId = 'w1',
  String challengeId = 'c1',
  String threatenedUrl = 'https://evil.test/',
  String threatType = 'phishing',
}) => SafeBrowsingHitOccurred.fromTrusted(
  webViewId: webViewId,
  challengeId: challengeId,
  threatenedUrl: threatenedUrl,
  threatType: threatType,
);

Future<void> settle() => Future<void>.delayed(Duration.zero);

/// Emits [event] and lets the adapter deliver it.
Future<void> open(
  HostWebViewAdapter adapter, {
  required FakeWebViewContentHost host,
  required WebViewEvent event,
}) async {
  host.emit(event);
  await settle();
}

void main() {
  group('auth challenge events (FR-001, FR-004..FR-007, FR-009)', () {
    test('every challenge kind is delivered with its details', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      host.emit(httpAuth(challengeId: 'c1', previousFailure: true));
      host.emit(clientCert(challengeId: 'c2'));
      host.emit(serverTrust(challengeId: 'c3'));
      host.emit(sslError(challengeId: 'c4'));
      host.emit(safeBrowsing(challengeId: 'c5'));
      await settle();

      final request = events.whereType<HttpAuthRequested>().single;
      expect(request.host, 'a.test');
      expect(request.realm, 'realm');
      expect(request.scheme, 'basic');
      expect(request.previousFailure, isTrue);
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

    test('malformed challenges are dropped before the app sees them', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      for (final event in <WebViewEvent>[
        httpAuth(challengeId: ''),
        httpAuth(host: ''),
        httpAuth(scheme: ''),
        clientCert(challengeId: ''),
        clientCert(certificateAuthoritiesJson: 'not json'),
        serverTrust(certificateJson: '[]x'),
        sslError(url: ''),
        sslError(certificateJson: ''),
        safeBrowsing(threatenedUrl: ''),
        safeBrowsing(threatType: ''),
      ]) {
        host.emit(event);
      }
      await settle();

      expect(events.where((event) => event is! Created), isEmpty);
    });

    test('the same challenge id is delivered once', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      host.emit(httpAuth());
      host.emit(httpAuth());
      await settle();

      expect(events.whereType<HttpAuthRequested>(), hasLength(1));
    });

    test('a challenge of another view is not delivered', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);

      host.emit(httpAuth(webViewId: 'other'));
      await settle();

      expect(events.where((event) => event is! Created), isEmpty);
    });
  });

  group('respondToAuthChallenge (FR-002, FR-005..FR-007)', () {
    test('HTTP credentials are encoded for the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host, event: httpAuth());

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthProvided.fromTrusted(username: 'user', password: 'pass'),
      );

      expect(result.isOk, isTrue);
      final sent = host.authResponses.single;
      expect(sent.$1, 'w1');
      expect(sent.$2, 'c1');
      expect(sent.$3, {
        'kind': 'httpAuth',
        'status': 'provided',
        'username': 'user',
        'password': 'pass',
      });
    });

    test('every cancel/failure choice is encoded', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final cases =
          <(String, WebViewEvent, AuthChallengeResponse, Map<String, Object?>)>[
            (
              'c1',
              httpAuth(challengeId: 'c1'),
              HttpAuthCancelled.fromTrusted(),
              {'kind': 'httpAuth', 'status': 'cancelled'},
            ),
            (
              'c2',
              clientCert(challengeId: 'c2'),
              ClientCertCancelled.fromTrusted(),
              {'kind': 'clientCert', 'status': 'cancelled'},
            ),
            (
              'c3',
              serverTrust(challengeId: 'c3'),
              ServerTrustRejected.fromTrusted(),
              {'kind': 'serverTrust', 'status': 'rejected'},
            ),
            (
              'c4',
              sslError(challengeId: 'c4'),
              SslErrorCancelled.fromTrusted(),
              {'kind': 'sslError', 'status': 'cancelled'},
            ),
            (
              'c5',
              safeBrowsing(challengeId: 'c5'),
              SafeBrowsingBlocked.fromTrusted(),
              {'kind': 'safeBrowsing', 'status': 'blocked'},
            ),
          ];
      for (final (id, event, response, _) in cases) {
        await open(adapter, host: host, event: event);
        final result = await adapter.respondToAuthChallenge('w1', id, response);
        expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      }

      expect(
        host.authResponses.map((sent) => sent.$3).toList(),
        cases.map((entry) => entry.$4).toList(),
      );
    });

    test('every accept/proceed choice is encoded', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final cases =
          <(String, WebViewEvent, AuthChallengeResponse, Map<String, Object?>)>[
            (
              'c1',
              clientCert(challengeId: 'c1'),
              ClientCertProvided.fromTrusted(
                certificateChainJson: '["cert"]',
                keyJson: '{"key":1}',
              ),
              {
                'kind': 'clientCert',
                'status': 'provided',
                'certificateChainJson': '["cert"]',
                'keyJson': '{"key":1}',
              },
            ),
            (
              'c2',
              serverTrust(challengeId: 'c2'),
              ServerTrustAccepted.fromTrusted(),
              {'kind': 'serverTrust', 'status': 'accepted'},
            ),
            (
              'c3',
              sslError(challengeId: 'c3'),
              SslErrorProceeded.fromTrusted(),
              {'kind': 'sslError', 'status': 'proceeded'},
            ),
            (
              'c4',
              safeBrowsing(challengeId: 'c4'),
              SafeBrowsingAllowed.fromTrusted(),
              {'kind': 'safeBrowsing', 'status': 'allowed'},
            ),
          ];
      for (final (id, event, response, _) in cases) {
        await open(adapter, host: host, event: event);
        final result = await adapter.respondToAuthChallenge('w1', id, response);
        expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      }

      expect(
        host.authResponses.map((sent) => sent.$3).toList(),
        cases.map((entry) => entry.$4).toList(),
      );
    });

    test('a response for another challenge kind is refused', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[
        httpAuth(challengeId: 'c1'),
        clientCert(challengeId: 'c2'),
        serverTrust(challengeId: 'c3'),
        sslError(challengeId: 'c4'),
        safeBrowsing(challengeId: 'c5'),
      ];
      for (final event in events) {
        await open(adapter, host: host, event: event);
      }

      // One answer that belongs to no challenge kind, per challenge kind.
      for (final (challengeId, foreign) in <(String, AuthChallengeResponse)>[
        ('c1', ClientCertCancelled.fromTrusted()),
        ('c2', ServerTrustAccepted.fromTrusted()),
        ('c3', SslErrorCancelled.fromTrusted()),
        ('c4', SafeBrowsingBlocked.fromTrusted()),
        ('c5', HttpAuthCancelled.fromTrusted()),
      ]) {
        final result = await adapter.respondToAuthChallenge(
          'w1',
          challengeId,
          foreign,
        );
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }
      expect(host.authResponses, isEmpty);
    });

    test('an unknown challenge is reported as stale', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'nope',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.staleChallenge');
      expect(host.authResponses, isEmpty);
    });

    test('a challenge is answered once', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host, event: httpAuth());

      final first = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );
      final second = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(first.isOk, isTrue);
      expect(second.errorOrNull?.code, 'webview.staleChallenge');
      expect(host.authResponses, hasLength(1));
    });

    test('an empty challenge id is refused', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.respondToAuthChallenge(
        'w1',
        '',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('HTTP credentials need a username', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host, event: httpAuth());

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthProvided.fromTrusted(username: '', password: 'pass'),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a client certificate needs a chain', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host, event: clientCert());

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        ClientCertProvided.fromTrusted(certificateChainJson: ''),
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('a host failure keeps the challenge answerable', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host, event: httpAuth());
      host.voidResult = Result.err(
        AppFailure.unexpected(message: 'down', code: 'webview.timeout'),
      );

      final failed = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );
      host.voidResult = Result.ok(null);
      final retried = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(failed.isErr, isTrue);
      expect(retried.isOk, isTrue);
      expect(host.authResponses, hasLength(2));
    });

    test('a disposed view is refused with webview.disposed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
    });

    test('an unsupported platform is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await open(adapter, host: host, event: httpAuth());
      host.capabilities = authCapabilities(operations: const []);

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('a stored kind the enum no longer knows is stale', () async {
      final host = FakeWebViewContentHost();
      final challenges = CredentialChallengeRegistry();
      final adapter = await live(host: host, challenges: challenges);
      challenges.track(
        'w1',
        CredentialChallengeRegistry.authFamily,
        'c1',
        'renamedKind',
      );

      final result = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.staleChallenge');
      expect(host.authResponses, isEmpty);
    });
  });

  group('secure defaults and redaction (FR-008, FR-011, SC-003, SC-004)', () {
    test(
      'dispose answers pending challenges with the secure defaults',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await live(host: host);
        for (final event in <WebViewEvent>[
          httpAuth(challengeId: 'c1'),
          clientCert(challengeId: 'c2'),
          serverTrust(challengeId: 'c3'),
          sslError(challengeId: 'c4'),
          safeBrowsing(challengeId: 'c5'),
        ]) {
          await open(adapter, host: host, event: event);
        }

        await adapter.disposeView(
          DisposeWebViewIntent(webViewId: 'w1'),
          requestId: 'dispose',
          context: context,
        );

        expect(host.authResponses.map((sent) => sent.$3['status']).toList(), [
          'cancelled',
          'cancelled',
          'rejected',
          'cancelled',
          'blocked',
        ]);
      },
    );

    test('dispose skips a stored kind the enum no longer knows', () async {
      final host = FakeWebViewContentHost();
      final challenges = CredentialChallengeRegistry();
      final adapter = await live(host: host, challenges: challenges);
      challenges.track(
        'w1',
        CredentialChallengeRegistry.authFamily,
        'c1',
        'renamedKind',
      );
      challenges.track(
        'w1',
        CredentialChallengeRegistry.authFamily,
        'c2',
        'httpAuth',
      );

      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      expect(host.authResponses.map((sent) => sent.$2), ['c2']);
      expect(host.authResponses.single.$3, {
        'kind': 'httpAuth',
        'status': 'cancelled',
      });
    });

    test('credentials never appear in events or errors', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter.eventsOf('w1').listen(events.add);
      await open(
        adapter,
        host: host,
        event: httpAuth(challengeId: 'c1'),
      );

      final sent = await adapter.respondToAuthChallenge(
        'w1',
        'c1',
        HttpAuthProvided.fromTrusted(username: 'user', password: 'hunter2'),
      );
      await open(
        adapter,
        host: host,
        event: httpAuth(challengeId: 'c2'),
      );
      final refused = await adapter.respondToAuthChallenge(
        'w1',
        'c2',
        HttpAuthProvided.fromTrusted(username: '', password: 'hunter2'),
      );

      expect(sent.isOk, isTrue);
      expect(refused.isErr, isTrue);
      final visible = [
        for (final event in events) event.toString(),
        '${refused.errorOrNull}',
      ].join('\n');
      expect(visible, isNot(contains('hunter2')));
    });
  });
}
