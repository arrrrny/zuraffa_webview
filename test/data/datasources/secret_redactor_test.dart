import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/secret_redactor.dart';

void main() {
  group('SecretRedactor (FR-040)', () {
    const redactor = SecretRedactor();

    test('sensitive header names are redacted case-insensitively', () {
      final redacted = redactor.redactHeaders({
        'Authorization': 'Bearer abc123',
        'COOKIE': 'sid=1',
        'set-cookie': 'sid=1',
        'Proxy-Authorization': 'Basic xyz',
        'x-api-key': 'k-1',
        'accept': 'application/json',
      });

      expect(redacted['Authorization'], SecretRedactor.marker);
      expect(redacted['COOKIE'], SecretRedactor.marker);
      expect(redacted['set-cookie'], SecretRedactor.marker);
      expect(redacted['Proxy-Authorization'], SecretRedactor.marker);
      expect(redacted['x-api-key'], SecretRedactor.marker);
      expect(redacted['accept'], 'application/json');
    });

    test('token-shaped values are redacted under an innocuous key', () {
      final redacted = redactor.redactHeaders({
        'x-trace': 'eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIn0.c2lnbmF0dXJl',
        'x-session': 'ghp_0123456789abcdefghijklmnopqrstuvwxyz',
      });

      expect(redacted['x-trace'], SecretRedactor.marker);
      expect(redacted['x-session'], SecretRedactor.marker);
    });

    test('sensitive query parameters are redacted by name', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://a.test/x?token=abc&q=1&api_key=k&password=p'),
      );

      expect(redacted.queryParameters['q'], '1');
      for (final key in ['token', 'api_key', 'password']) {
        expect(redacted.queryParameters[key], SecretRedactor.marker, reason: key);
      }
    });

    test('a URL without secrets is returned unchanged', () {
      final url = Uri.parse('https://a.test/x?q=1');

      expect(redactor.redactUrl(url), url);
    });

    test('the marker never contains the original value', () {
      expect(SecretRedactor.marker.contains('abc123'), isFalse);
      expect(SecretRedactor.marker, '[REDACTED]');
    });
  });
}
