import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/delete_cookie.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  test('forwards the cookie and returns the handle', () async {
    final port = RecordingWebViewPort();
    final result = await DeleteCookieUseCase(testTaskRunner(), port).call(
      DeleteCookieIntent(webViewId: 'w1', name: 's', domain: null, path: null),
      ZfaContext.root(traceId: 'd1'),
    );
    expect(result.isOk, isTrue);
    expect(port.deleteCookieCalls, 1);
  });
}
