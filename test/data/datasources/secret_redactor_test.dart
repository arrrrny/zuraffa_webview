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
        expect(
          redacted.queryParameters[key],
          SecretRedactor.marker,
          reason: key,
        );
      }
    });

    test('mixed-case query parameter names are redacted too', () {
      final redacted = redactor.redactUrl(
        Uri.parse(
          'https://a.test/x?apiKey=abc&X-API-Key=def&Access_Token=ghi&q=1',
        ),
      );

      expect(redacted.queryParameters['q'], '1');
      for (final key in ['apiKey', 'X-API-Key', 'Access_Token']) {
        expect(
          redacted.queryParameters[key],
          SecretRedactor.marker,
          reason: key,
        );
      }
    });

    test('a URL without secrets is returned unchanged', () {
      final url = Uri.parse('https://a.test/x?q=1');

      expect(redactor.redactUrl(url), same(url));
    });

    test('user info credentials are redacted', () {
      final url = Uri.parse('https://user:hunter2@a.test/x');

      final redacted = redactor.redactUrl(url);

      expect(redacted.userInfo, isNot(contains('hunter2')));
      expect(redacted.userInfo, isNot(contains('user')));
      expect(redacted.host, 'a.test');
      expect(redacted.toString(), isNot(contains('hunter2')));
    });

    test('a URL whose only secret is user info is not returned unchanged', () {
      final url = Uri.parse('https://user:hunter2@a.test/x');

      expect(redactor.redactUrl(url), isNot(same(url)));
    });

    test('repeated query parameters keep every value', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://a.test/x?a=1&a=2&token=t'),
      );

      expect(redacted.queryParametersAll['a'], ['1', '2']);
      expect(redacted.queryParametersAll['token'], [SecretRedactor.marker]);
    });

    test('token-shaped query values are redacted under an innocuous key', () {
      final redacted = redactor.redactUrl(
        Uri.parse(
          'https://a.test/x?trace=eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIn0.c2ln&q=1',
        ),
      );

      expect(redacted.queryParameters['trace'], SecretRedactor.marker);
      expect(redacted.queryParameters['q'], '1');
    });

    test('sensitive fragment pairs are redacted', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://a.test/cb#access_token=abc123&state=ok'),
      );

      expect(redacted.fragment, contains('access_token='));
      expect(redacted.fragment, contains('state=ok'));
      expect(redacted.fragment, isNot(contains('abc123')));
    });

    test('a token-shaped fragment is redacted', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://a.test/cb#ghp_0123456789abcdefghijklmnopqrstuvwxyz'),
      );

      expect(redacted.fragment, isNot(contains('ghp_0123456789')));
    });

    test(
      'token-shaped fragment values are redacted under an innocuous key',
      () {
        final redacted = redactor.redactUrl(
          Uri.parse('https://a.test/cb#trace=ghp_0123456789abcdefghijklmnop'),
        );

        expect(redacted.fragment, isNot(contains('ghp_0123456789')));
      },
    );

    test('fragment pairs without a value are kept next to redacted ones', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://a.test/cb#state&access_token=abc123'),
      );

      expect(redacted.fragment, contains('state'));
      expect(redacted.fragment, isNot(contains('abc123')));
    });

    test('a token-shaped fragment segment without a value is redacted', () {
      final redacted = redactor.redactUrl(
        Uri.parse(
          'https://a.test/cb#ghp_0123456789abcdefghijklmnopqrstuvwxyz&state=ok',
        ),
      );

      expect(redacted.fragment, isNot(contains('ghp_0123456789')));
      expect(redacted.fragment, contains('state=ok'));
    });

    test('a fragment with nothing sensitive is left alone', () {
      final url = Uri.parse('https://a.test/cb#state=ok&page=2');

      expect(redactor.redactUrl(url), same(url));
    });

    test('an empty query value survives a redaction elsewhere', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://a.test/x?q=&token=t'),
      );

      expect(redacted.queryParametersAll['q'], ['']);
      expect(redacted.queryParametersAll['token'], [SecretRedactor.marker]);
    });

    test('user info, query and fragment secrets are all redacted together', () {
      final redacted = redactor.redactUrl(
        Uri.parse('https://u:p@a.test/x?token=t#access_token=f'),
      );

      expect(redacted.userInfo, isNot(contains('p')));
      expect(redacted.query, isNot(contains('=t')));
      expect(redacted.fragment, isNot(contains('=f')));
    });

    test('redactText removes sensitive assignments from a form body', () {
      final redacted = redactor.redactText(
        'user=ada&password=hunter2&token=abc123&note=hi',
      );

      expect(redacted, contains('user=ada'));
      expect(redacted, contains('note=hi'));
      expect(redacted, isNot(contains('hunter2')));
      expect(redacted, isNot(contains('abc123')));
    });

    test('redactText removes sensitive assignments from a JSON body', () {
      final redacted = redactor.redactText(
        '{"password":"hunter2","q":1,"x-api-key":"k-9"}',
      );

      expect(redacted, isNot(contains('hunter2')));
      expect(redacted, isNot(contains('k-9')));
      expect(redacted, contains('"q":1'));
    });

    test('redactText removes embedded tokens and auth credentials', () {
      final redacted = redactor.redactText(
        'a eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIn0.c2ln b '
        'ghp_0123456789abcdefghijklmnopqrstuvwxyz c sk-0123456789abcdef d '
        'Authorization: Bearer topsecret',
      );

      for (final secret in [
        'eyJhbGciOiJIUzI1NiJ9',
        'ghp_0123456789',
        'sk-0123456789',
        'topsecret',
      ]) {
        expect(redacted, isNot(contains(secret)), reason: secret);
      }
      expect(redacted, contains('a '));
    });

    test('redactText leaves clean text unchanged', () {
      const clean = 'GET /index.html 200 OK';

      expect(redactor.redactText(clean), clean);
    });

    test('every token shape accepts its whole character class', () {
      const redactor = SecretRedactor();
      // One value per class member a mutation could drop: the JWT separator in
      // every segment, each alternation branch, and upper/lower/digit/symbol
      // runs of each token body.
      for (final value in <String>[
        'eyJ_a.eyJ_b.c_d',
        'eyJ-a.eyJ-b.c-d',
        'eyJ-_1.eyJ-_2.c-_3',
        'ghp_ABCDEFGHIJKLMNOPQRST',
        'ghp_abcdefghijklmnopqrst',
        'ghp_01234567890123456789',
        'gho_ABCDEFGHIJKLMNOPQRST',
        'ghs_ABCDEFGHIJKLMNOPQRST',
        'sk-ABCDEFGHIJKLMNOPQR',
        'sk-abcdefghijklmnop',
        'sk-0123456789012345',
        'pk-ABCDEFGHIJKLMNOPQR',
        'Bearer abcdefgh',
        'Basic ABCDEFGH',
        'Basic abcdefgh',
        'Basic 12345678',
        'Basic abc/defg=',
        'Basic abc+defg=',
      ]) {
        expect(
          redactor.redactHeaders({'x': value})['x'],
          SecretRedactor.marker,
          reason: value,
        );
      }
    });

    test('a Basic credential with a dash is not a token shape', () {
      const redactor = SecretRedactor();

      expect(
        redactor.redactHeaders({'x': 'Basic abc-defg='})['x'],
        'Basic abc-defg=',
      );
    });

    test('the marker never contains the original value', () {
      expect(SecretRedactor.marker.contains('abc123'), isFalse);
      expect(SecretRedactor.marker, '[REDACTED]');
    });

    test('an embedded JWT is replaced whole, across every class member', () {
      // Every segment carries a separator, a digit, a symbol and an upper-case
      // letter the mutant regexes of `_embeddedTokenShapes` would drop: a
      // partial match leaves the tail of the token in the text, so the exact
      // output pins the extent.
      const token = 'eyJK-1_a.eyJL-2_b.cM-3_d';

      expect(
        redactor.redactText('start $token end'),
        'start ${SecretRedactor.marker} end',
      );
    });

    test('every GitHub token prefix is redacted in free text', () {
      for (final prefix in ['ghp', 'gho', 'ghu', 'ghs', 'ghr', 'github_pat']) {
        final token = '${prefix}_KLMNOPQRST0123456789';

        expect(
          redactor.redactText('t $token z'),
          't ${SecretRedactor.marker} z',
          reason: prefix,
        );
      }
    });

    test('every short-token prefix is redacted in free text', () {
      for (final prefix in ['sk', 'pk', 'rk']) {
        final token = '$prefix-KLMNOPQRST0123456';

        expect(
          redactor.redactText('t $token z'),
          't ${SecretRedactor.marker} z',
          reason: prefix,
        );
      }
    });

    test('assignment keys match across the whole character class', () {
      // The first character (T) and a later upper-case character (T, P, I) are
      // outside the mutant classes; a shorter key match would not be
      // sensitive and the assignments would stay in the text.
      expect(
        redactor.redactText('Token: abc'),
        'Token: ${SecretRedactor.marker}',
      );
      expect(
        redactor.redactText('Access-Token: abc'),
        'Access-Token: ${SecretRedactor.marker}',
      );
      expect(
        redactor.redactText('APIKey: abc'),
        'APIKey: ${SecretRedactor.marker}',
      );
    });

    test('a digit in a key keeps the greedy key match', () {
      // `x1token` is one key and is not sensitive. A class without the digit
      // would stop at `x`, then match `token: abc` as its own sensitive pair.
      expect(redactor.redactText('x1token: abc'), 'x1token: abc');
    });

    test('a token-shaped fragment segment without a value keeps its slot', () {
      final redacted = redactor.redactUrl(
        Uri.parse(
          'https://a.test/cb#ghp_0123456789abcdefghijklmnopqrstuvwxyz&state=ok',
        ),
      );

      expect(redacted.fragment, contains('REDACTED'));
      expect(redacted.fragment.split('&'), hasLength(2));
      expect(redacted.fragment, contains('state=ok'));
    });
  });
}
