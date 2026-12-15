import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/effective_settings/effective_settings.dart';
import 'package:zuraffa_webview/src/domain/entities/settings_report/settings_report.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings/web_view_settings.dart';
import 'package:zuraffa_webview/src/domain/intents/read_effective_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_effective_settings.dart';

import '../../helpers/recording_webview_port.dart';
import '../../helpers/settings_wire_fixtures.dart';

void main() {
  EffectiveSettings effectiveReply() => EffectiveSettings.fromTrusted(
    settings: WebViewSettings.fromWire(requiredSettingsWire()).getOrThrow(),
    report: SettingsReport.fromWire(settingsReportWire()).getOrThrow(),
  );

  group('ReadEffectiveSettingsUseCase', () {
    test('returns the port reply and forwards the trace id', () async {
      final reply = effectiveReply();
      final port = RecordingWebViewPort()
        ..readEffectiveSettingsResult = Result.ok(reply);
      final useCase = ReadEffectiveSettingsUseCase(port);

      final result = await useCase.call(
        ReadEffectiveSettingsIntent(webViewId: 'w1', requestNonce: 'n1'),
        ZfaContext.root(traceId: 'eff-1'),
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, same(reply));
      expect(port.requestIds, ['eff-1']);
      expect(port.lastContext?.traceId, 'eff-1');
    });

    test('propagates a typed port failure unchanged', () async {
      final failure = AppFailure.unexpected(
        message: 'host lost the view',
        code: 'webview.notFound',
      );
      final port = RecordingWebViewPort()
        ..readEffectiveSettingsResult = Result.err(failure);
      final useCase = ReadEffectiveSettingsUseCase(port);

      final result = await useCase.call(
        ReadEffectiveSettingsIntent(webViewId: 'w1', requestNonce: 'n2'),
        ZfaContext.root(traceId: 'eff-2'),
      );

      expect(result.isErr, isTrue);
      expect(result.errorOrNull, same(failure));
    });

    test('each call reaches the port once with its own request id', () async {
      final port = RecordingWebViewPort()
        ..readEffectiveSettingsResult = Result.ok(effectiveReply());
      final useCase = ReadEffectiveSettingsUseCase(port);

      await useCase.call(
        ReadEffectiveSettingsIntent(webViewId: 'w1', requestNonce: 'n3'),
        ZfaContext.root(traceId: 'eff-3'),
      );
      await useCase.call(
        ReadEffectiveSettingsIntent(webViewId: 'w1', requestNonce: 'n4'),
        ZfaContext.root(traceId: 'eff-4'),
      );

      expect(port.requestIds, ['eff-3', 'eff-4']);
    });
  });
}
