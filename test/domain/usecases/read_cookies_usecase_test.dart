import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie_collection/cookie_collection.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';
import 'package:zuraffa_webview/src/domain/intents/read_cookies_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_cookies.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ReadCookiesUseCase (FR-018)', () {
    test('forwards the url and returns the collection', () async {
      final port = RecordingWebViewPort();
      port.readCookiesResult = Result.ok(
        CookieCollection.fromTrusted(
          cookies: [
            Cookie.fromTrusted(
              name: 'session',
              value: 'v1',
              domain: 'example.com',
              path: '/',
              expiresAt: null,
              secure: false,
              httpOnly: false,
              sameSite: const LaxPolicy(),
            ),
          ],
        ),
      );
      final useCase = ReadCookiesUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
        ZfaContext.root(traceId: 'rc1'),
      );

      expect(result.valueOrNull?.cookies.single.name, 'session');
      expect(port.readCookiesCalls, 1);
      expect(port.readCookiesIntent?.url, 'https://example.com/');
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.storage(message: 'no store');
      final port = RecordingWebViewPort()
        ..readCookiesResult = Result.err(failure);
      final useCase = ReadCookiesUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
        ZfaContext.root(traceId: 'rc2'),
      );

      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = ReadCookiesUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadCookiesIntent(webViewId: 'w1', url: 'https://example.com/'),
        ZfaContext.root(traceId: 'rc3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.readCookiesCalls, 0);
    });
  });
}
