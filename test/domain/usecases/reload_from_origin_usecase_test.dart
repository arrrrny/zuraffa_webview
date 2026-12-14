import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/reload_from_origin.dart';

import '../../helpers/recording_webview_port.dart';

void main() {
  group('ReloadFromOriginUseCase (FR-004)', () {
    test(
      'dispatches the origin intent, distinct from a plain reload',
      () async {
        final port = RecordingWebViewPort();
        final useCase = ReloadFromOriginUseCase(testTaskRunner(), port);

        final result = await useCase.call(
          ReloadFromOriginIntent(webViewId: 'w1', requestNonce: 'r1'),
          ZfaContext.root(traceId: 'o1'),
        );

        expect(result.isOk, isTrue);
        expect(port.reloadFromOriginCalls, 1);
        expect(port.reloadCalls, 0);
        expect(port.reloadFromOriginIntent?.webViewId, 'w1');
      },
    );
  });
}
