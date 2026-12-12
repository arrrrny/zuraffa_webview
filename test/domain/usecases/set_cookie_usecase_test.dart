import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/set_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/set_cookie.dart';

import '../../helpers/recording_webview_port.dart';

SetCookieIntent intent() => SetCookieIntent(
  webViewId: 'w1',
  name: 'session',
  value: 'v1',
  domain: 'example.com',
  path: '/',
  expiresAt: null,
  secure: false,
  httpOnly: false,
  sameSite: 'lax',
);

void main() {
  group('SetCookieUseCase (FR-019)', () {
    test('forwards the cookie and returns the stored value', () async {
      final port = RecordingWebViewPort();
      final useCase = SetCookieUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'k1'),
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull?.name, 'session');
      expect(port.setCookieCalls, 1);
      expect(port.setCookieIntent?.sameSite, 'lax');
      expect(port.requestIds.single, isNotEmpty);
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.storage(message: 'disk');
      final port = RecordingWebViewPort()
        ..setCookieResult = Result.err(failure);
      final useCase = SetCookieUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'k2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('a cancelled context never reaches the port', () async {
      final token = CancellationToken()..cancel();
      final port = RecordingWebViewPort();
      final useCase = SetCookieUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'k3', cancellation: token),
      );

      expect(result.isErr, isTrue);
      expect(port.setCookieCalls, 0);
    });
  });
}
