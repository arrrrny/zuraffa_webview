import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/webview_failure_mapper.dart';

void main() {
  group('WebViewFailureMapper (FR-048)', () {
    test('maps the documented native codes to their public failures', () {
      const mapper = WebViewFailureMapper();

      expect(mapper.map(platformCode: '-1001').code, 'webview.timeout');
      expect(
        mapper.map(platformCode: 'NET::ERR_TIMED_OUT').code,
        'webview.timeout',
      );
      expect(mapper.map(platformCode: '-1009').code, 'webview.loadFailed');
      expect(mapper.map(platformCode: '-1003').code, 'webview.loadFailed');
      expect(mapper.map(platformCode: '-999').code, 'webview.cancelled');
      expect(mapper.map(platformCode: 'disposed').code, 'webview.disposed');
      expect(
        mapper.map(platformCode: 'capacity').code,
        'webview.capacityExceeded',
      );
      expect(
        mapper.map(platformCode: 'tooLarge').code,
        'webview.resultTooLarge',
      );
      expect(
        mapper.map(platformCode: 'permission').code,
        'webview.crossOrigin',
      );
      expect(
        mapper.map(platformCode: 'unsupported').code,
        'webview.unsupported',
      );
      expect(
        mapper.map(platformCode: 'storage').code,
        'webview.storageUnavailable',
      );
      expect(
        mapper.map(platformCode: 'notFound').code,
        'webview.captureEntryNotFound',
      );
      expect(
        mapper.map(platformCode: 'javascriptException').code,
        'webview.javascriptException',
      );
      expect(
        mapper.map(platformCode: 'webContentProcessTerminated').code,
        'webview.webContentProcessTerminated',
      );
    });

    test('an HTTP status is carried only from 400 upward', () {
      const mapper = WebViewFailureMapper();

      final clientError = mapper.map(platformCode: 'http', statusCode: 400);
      final redirect = mapper.map(platformCode: 'http', statusCode: 399);

      expect(clientError.code, 'webview.loadFailed');
      expect(clientError.message, contains('400'));
      expect(redirect.code, 'webview.unknown');
    });

    test('an unknown code is diagnosed but never leaks into the message', () {
      final seen = <String>[];
      final mapper = WebViewFailureMapper(diagnostics: seen.add);

      final failure = mapper.map(platformCode: '-4242', message: 'mystery');

      expect(failure.code, 'webview.unknown');
      expect(failure.message, isNot(contains('-4242')));
      expect(seen.single, contains('-4242'));
    });
  });
}
