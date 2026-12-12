import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/create_web_view.dart';

import '../../helpers/fake_webview_content_host.dart';
import '../../helpers/recording_webview_port.dart';

CreateWebViewIntent intent({String settingsJson = '{}'}) =>
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'https://a.test/',
      settingsJson: settingsJson,
    );

void main() {
  group('CreateWebViewUseCase (FR-001)', () {
    test('resolves a handle and forwards the configuration', () async {
      final port = RecordingWebViewPort();
      final useCase = CreateWebViewUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        intent(),
        ZfaContext.root(traceId: 'c1'),
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull?.id, 'w1');
      expect(port.createCalls, 1);
      expect(port.createIntent?.profileId, 'default');
      expect(port.createIntent?.initialUrl, 'https://a.test/');
      expect(port.requestIds.single, isNotEmpty);
    });

    test(
      'an invalid configuration fails typed and never reaches the host',
      () async {
        final host = FakeWebViewContentHost();
        final useCase = CreateWebViewUseCase(
          testTaskRunner(),
          HostWebViewAdapter(host),
        );

        final result = await useCase.call(
          intent(settingsJson: 'not json'),
          ZfaContext.root(traceId: 'c2'),
        );

        expect(result.isErr, isTrue);
        expect(result.errorOrNull?.code, 'webview.invalidRequest');
        expect(host.calls, isEmpty);
        await host.close();
      },
    );
  });
}
