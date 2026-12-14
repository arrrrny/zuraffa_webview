import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/page_info/page_info.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/usecases/read_page_info.dart';

import '../../helpers/recording_webview_port.dart';

PageInfo samplePageInfo() => PageInfo.fromTrusted(
  url: Uri.parse('https://example.com/after'),
  originalUrl: Uri.parse('https://example.com/before'),
  title: 'After',
  progress: 0.5,
  isLoading: true,
  hasOnlySecureContent: false,
);

void main() {
  group('ReadPageInfoUseCase (FR-006)', () {
    test('returns the port snapshot unchanged', () async {
      final port = RecordingWebViewPort(
        readPageInfoResult: Result.ok(samplePageInfo()),
      );
      final useCase = ReadPageInfoUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadPageInfoIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'p1'),
      );

      expect(result.valueOrNull, equals(samplePageInfo()));
      expect(port.readPageInfoCalls, 1);
    });

    test('returns a typed failure when the port fails', () async {
      final failure = AppFailure.network(message: 'offline');
      final port = RecordingWebViewPort(
        readPageInfoResult: Result.err(failure),
      );
      final useCase = ReadPageInfoUseCase(testTaskRunner(), port);

      final result = await useCase.call(
        ReadPageInfoIntent(webViewId: 'w1'),
        ZfaContext.root(traceId: 'p2'),
      );

      expect(result.errorOrNull, same(failure));
    });
  });
}
