import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/runtime.dart';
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
        mapper.map(platformCode: 'invalidRequest').code,
        'webview.invalidRequest',
      );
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

    test('a PDF export failure keeps its native detail', () {
      const mapper = WebViewFailureMapper();

      final failure = mapper.map(
        platformCode: 'pdfExportFailed',
        message: 'The operation could not be completed [WebKitErrorDomain 102]',
      );

      expect(failure.code, 'webview.pdfExportFailed');
      expect(failure.message, contains('WebKitErrorDomain 102'));
    });

    test('a network failure carries its reason and vendor code', () {
      const mapper = WebViewFailureMapper();

      NetworkFailure failureFor(String code, [int? status]) =>
          mapper.map(platformCode: code, statusCode: status) as NetworkFailure;

      expect(
        failureFor('net::err_name_not_resolved').reason,
        NetworkFailureReason.dns,
      );
      expect(failureFor('-1003').reason, NetworkFailureReason.dns);
      expect(
        failureFor('net::err_ssl_protocol_error').reason,
        NetworkFailureReason.tls,
      );
      expect(
        failureFor('net::err_connection_reset').reason,
        NetworkFailureReason.reset,
      );
      expect(
        failureFor('net::err_connection_closed').reason,
        NetworkFailureReason.reset,
      );
      expect(
        failureFor('net::err_internet_disconnected').reason,
        NetworkFailureReason.offline,
      );
      expect(failureFor('-1009').reason, NetworkFailureReason.offline);
      expect(failureFor('http', 503).reason, NetworkFailureReason.protocol);
      expect(failureFor('http', 503).vendorCode, 'http');
      expect(failureFor('-1009').vendorCode, '-1009');
      expect(
        failureFor('net::err_name_not_resolved').reason,
        NetworkFailureReason.dns,
      );
    });

    test('unsupported and rejected input are policy or boundary failures', () {
      const mapper = WebViewFailureMapper();

      expect(
        mapper.map(platformCode: 'unsupported'),
        isA<PolicyDeniedFailure>(),
      );
      expect(
        mapper.map(platformCode: 'unsupportedFileType'),
        isA<PolicyDeniedFailure>(),
      );
      expect(
        mapper.map(platformCode: 'invalidRequest'),
        isA<BoundaryViolationFailure>(),
      );
    });

    test('classify normalizes timeouts and platform exceptions', () {
      const mapper = WebViewFailureMapper();

      final timeout = mapper.classify(
        TimeoutException('the host did not answer'),
        StackTrace.empty,
      );
      expect(timeout!.code, 'webview.timeout');
      expect(timeout.message, 'the host did not answer');

      final fromPlatform = mapper.classify(
        PlatformException(
          code: 'http',
          message: 'bad gateway',
          details: <String, Object?>{'statusCode': 502},
        ),
        StackTrace.empty,
      );
      expect(fromPlatform, isA<NetworkFailure>());
      expect((fromPlatform! as NetworkFailure).statusCode, 502);

      expect(
        (mapper.classify(PlatformException(code: '-1009'), StackTrace.empty)!
                as NetworkFailure)
            .reason,
        NetworkFailureReason.offline,
      );
      expect(
        (mapper.classify(
          PlatformException(code: 'storage', details: 7),
          StackTrace.empty,
        ))!.code,
        'webview.storageUnavailable',
      );

      final typed = mapper.map(platformCode: 'timeout');
      expect(identical(mapper.classify(typed, null), typed), isTrue);
      expect(mapper.classify(StateError('not mine'), null), isNull);
      expect(mapper.classify(StateError('not mine'), null), isNull);
    });
  });
}
