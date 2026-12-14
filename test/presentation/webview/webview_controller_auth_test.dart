import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_challenge_response/auth_challenge_response.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

Future<WebViewController> liveController(RecordingWebViewPort port) async {
  final created = await WebViewController.create(
    port: port,
    runner: testTaskRunner(),
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return created.valueOrNull!;
}

HttpAuthRequested httpAuth({
  String challengeId = 'c1',
  bool previousFailure = false,
}) => HttpAuthRequested.fromTrusted(
  webViewId: 'w1',
  challengeId: challengeId,
  host: 'a.test',
  realm: 'realm',
  scheme: 'basic',
  previousFailure: previousFailure,
);

Future<void> settle() => Future<void>.delayed(Duration.zero);

void main() {
  group('WebViewController auth challenges (FR-001..FR-007)', () {
    test('challenges surface as typed streams', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final http = <HttpAuthRequested>[];
      final cert = <ClientCertRequested>[];
      final trust = <ServerTrustRequested>[];
      final ssl = <SslErrorOccurred>[];
      final safe = <SafeBrowsingHitOccurred>[];
      controller.httpAuthRequests.listen(http.add);
      controller.clientCertRequests.listen(cert.add);
      controller.serverTrustRequests.listen(trust.add);
      controller.sslErrors.listen(ssl.add);
      controller.safeBrowsingHits.listen(safe.add);

      port.emit(httpAuth(previousFailure: true));
      port.emit(
        ClientCertRequested.fromTrusted(
          webViewId: 'w1',
          challengeId: 'c2',
          protectedSpace: 'https://a.test',
          certificateAuthoritiesJson: '["CN=CA"]',
        ),
      );
      port.emit(
        ServerTrustRequested.fromTrusted(
          webViewId: 'w1',
          challengeId: 'c3',
          protectedSpace: 'https://a.test',
          certificateJson: '{"subject":"CN=a.test"}',
        ),
      );
      port.emit(
        SslErrorOccurred.fromTrusted(
          webViewId: 'w1',
          challengeId: 'c4',
          url: 'https://a.test/',
          certificateJson: '{}',
        ),
      );
      port.emit(
        SafeBrowsingHitOccurred.fromTrusted(
          webViewId: 'w1',
          challengeId: 'c5',
          threatenedUrl: 'https://evil.test/',
          threatType: 'phishing',
        ),
      );
      await settle();

      expect(http.single.previousFailure, isTrue);
      expect(cert.single.certificateAuthoritiesJson, '["CN=CA"]');
      expect(trust.single.certificateJson, '{"subject":"CN=a.test"}');
      expect(ssl.single.url, 'https://a.test/');
      expect(safe.single.threatType, 'phishing');
      await controller.dispose();
    });

    test('an answer is forwarded to the port', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final response = HttpAuthProvided.fromTrusted(
        username: 'user',
        password: 'pass',
      );

      final result = await controller.respondToAuthChallenge(
        challengeId: 'c1',
        response: response,
      );

      expect(result.isOk, isTrue);
      expect(port.respondToAuthChallengeCalls, 1);
      expect(port.authChallengeId, 'c1');
      expect(port.authChallengeResponse, response);
      await controller.dispose();
    });

    test('a disposed view refuses the answer', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      await controller.dispose();

      final result = await controller.respondToAuthChallenge(
        challengeId: 'c1',
        response: HttpAuthCancelled.fromTrusted(),
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
      expect(port.respondToAuthChallengeCalls, 0);
    });
  });
}
