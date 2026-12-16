import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_challenge_response/auth_challenge_response.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_credentials/auth_credentials.dart';
import 'package:zuraffa_webview/src/domain/entities/captured_exchange/captured_exchange.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_request/passkey_request.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';
import 'package:zuraffa_webview/src/domain/entities/proxy_settings/proxy_settings.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';
import 'package:zuraffa_webview/src/domain/entities/storage_snapshot/storage_snapshot.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_http_method/web_view_http_method.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_load_type/web_view_load_type.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_request/web_view_request.dart';

const String _secret = 'S3CR3T-do-not-print';

/// Asserts [text] carries the redaction marker and never the secret itself.
void _expectRedacted(String text, {String secret = _secret}) {
  expect(text, isNot(contains(secret)));
  expect(text, contains('<redacted>'));
}

void main() {
  group('secret fields are redacted from toString()', () {
    test('Cookie.value', () {
      final cookie = Cookie.fromTrusted(
        name: 'session',
        value: _secret,
        domain: 'example.com',
        path: '/',
        expiresAt: null,
        secure: true,
        httpOnly: true,
        sameSite: const LaxPolicy(),
      );

      _expectRedacted(cookie.toString());
      expect(cookie.toString(), contains('session'));
      expect(cookie.toString(), contains('example.com'));
    });

    test('AuthCredentials.username and password', () {
      final credentials = AuthCredentials.fromTrusted(
        host: 'example.com',
        realm: 'realm',
        username: _secret,
        password: '$_secret-2',
      );

      final text = credentials.toString();
      _expectRedacted(text);
      expect(text, isNot(contains('$_secret-2')));
      expect(text, contains('example.com'));
    });

    test('PasskeyCredential.credentialJson', () {
      final credential = PasskeyCredential.fromTrusted(
        credentialJson: '{"id":"$_secret"}',
      );

      _expectRedacted(credential.toString());
    });

    test('StorageSnapshot.entries', () {
      final snapshot = StorageSnapshot.fromTrusted(
        area: 'localStorage',
        entries: <String, String>{'token': _secret},
      );

      final text = snapshot.toString();
      _expectRedacted(text);
      expect(text, contains('localStorage'));
    });

    test('CapturedExchange headers and body', () {
      final exchange = CapturedExchange.fromTrusted(
        id: 'x1',
        webViewId: 'w1',
        requestUri: Uri.parse('https://example.com/a'),
        method: 'GET',
        requestHeaders: <String, String>{'authorization': 'Bearer $_secret'},
        statusCode: 200,
        responseHeaders: <String, String>{'set-cookie': _secret},
        contentType: 'application/json',
        sizeBytes: 2,
        startedAt: DateTime.utc(2030),
        durationMs: 1,
        body: '{"password":"$_secret"}',
        redactedFields: const [],
      );

      _expectRedacted(exchange.toString());
      expect(exchange.toString(), contains('example.com'));
    });

    test('ProxySettings.username and password', () {
      final proxy = ProxySettings.fromTrusted(
        host: 'proxy.example.com',
        port: 8080,
        username: _secret,
        password: '$_secret-2',
        bypassList: const [],
      );

      final text = proxy.toString();
      _expectRedacted(text);
      expect(text, isNot(contains('$_secret-2')));
      expect(text, contains('proxy.example.com'));
    });

    test('HttpAuthProvided.username and password', () {
      final provided = HttpAuthProvided.fromTrusted(
        username: _secret,
        password: '$_secret-2',
      );

      final text = provided.toString();
      _expectRedacted(text);
      expect(text, isNot(contains('$_secret-2')));
    });

    test('ClientCertProvided certificate and key', () {
      final provided = ClientCertProvided.fromTrusted(
        certificateChainJson: _secret,
        keyJson: '$_secret-2',
      );

      final text = provided.toString();
      _expectRedacted(text);
      expect(text, isNot(contains('$_secret-2')));
    });

    test('PasskeyRequest challenge and options', () {
      final request = PasskeyRequest.fromTrusted(
        requestId: 'r1',
        kind: 'create',
        relyingParty: 'example.com',
        challenge: _secret,
        userJson: '{"name":"$_secret"}',
        optionsJson: '{"challenge":"$_secret"}',
      );

      _expectRedacted(request.toString());
      expect(request.toString(), contains('example.com'));
    });

    test('WebViewEvent PasskeyRequested challenge, user and options', () {
      final event = PasskeyRequested.fromTrusted(
        webViewId: 'w1',
        request: PasskeyRequest.fromTrusted(
          requestId: 'r1',
          kind: 'create',
          relyingParty: 'example.com',
          challenge: _secret,
          userJson: '{"name":"$_secret"}',
          optionsJson: '{"challenge":"$_secret"}',
        ),
      );

      _expectRedacted(event.toString());
      expect(event.toString(), contains('example.com'));
    });

    test('WebViewRequest headers and body', () {
      final request = WebViewRequest.fromTrusted(
        loadType: const Remote(),
        uri: Uri.parse('https://example.com/a'),
        method: const Get(),
        headers: <String, String>{'cookie': _secret},
        body: 'token=$_secret',
        html: null,
        baseUri: null,
      );

      _expectRedacted(request.toString());
      expect(request.toString(), contains('example.com'));
    });
  });
}
