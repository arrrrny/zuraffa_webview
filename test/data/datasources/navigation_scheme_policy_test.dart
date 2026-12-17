import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/navigation_scheme_policy.dart';

void main() {
  group('NavigationSchemePolicy (FR-029)', () {
    const policy = NavigationSchemePolicy();

    test('every browsing scheme is navigable', () {
      for (final url in <String>[
        'https://a.test/',
        'http://a.test/',
        'file:///tmp/x.html',
        'about:blank',
        'asset:///x.html',
        'chrome://settings',
      ]) {
        expect(policy.check(Uri.parse(url)).isOk, isTrue, reason: url);
      }
    });

    test('a scheme-less (relative) URI is navigable', () {
      expect(policy.check(Uri.parse('/relative')).isOk, isTrue);
    });

    test('a non-browsing scheme is refused with the scheme named', () {
      for (final url in <String>[
        'javascript:alert(1)',
        'tel:+123456',
        'intent://x',
      ]) {
        final result = policy.check(Uri.parse(url));

        expect(result.errorOrNull?.code, 'webview.schemeDenied', reason: url);
        expect(
          result.errorOrNull?.message,
          contains('${Uri.parse(url).scheme}:'),
          reason: url,
        );
      }
    });

    test('a custom allowlist replaces the defaults', () {
      const strict = NavigationSchemePolicy(allowedSchemes: <String>{'https'});

      expect(strict.check(Uri.parse('http://a.test/')).isErr, isTrue);
      expect(strict.check(Uri.parse('https://a.test/')).isOk, isTrue);
    });

    test('the default set is exactly the browsing schemes', () {
      expect(NavigationSchemePolicy.defaultAllowedSchemes, <String>{
        'http',
        'https',
        'file',
        'about',
        'asset',
        'chrome',
      });
    });
  });
}
