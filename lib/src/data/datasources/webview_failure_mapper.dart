import 'dart:async';

import 'package:flutter/services.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

/// Translates native platform codes into the public typed failure vocabulary.
///
/// Raw platform codes and messages are diagnostic only: they reach
/// [diagnostics] (never the returned failure's public message), so a UI or log
/// can never surface a native code as user-facing text (FR-048).
///
/// It is also the package's failure classifier: [classify] is the
/// `FailureClassifier` a bootstrap registers, so a raw error crossing a host
/// boundary is normalized with the same vocabulary [map] answers for a native
/// code.
final class WebViewFailureMapper {
  const WebViewFailureMapper({this.diagnostics});

  final void Function(String message)? diagnostics;

  /// Classifies a raw [error] at a host boundary, or answers `null` when it is
  /// not one this mapper recognizes (the next classifier in the chain wins).
  ///
  /// A [TimeoutException] is the host not answering in time, a
  /// [PlatformException] carries the native code and message [map] speaks, and
  /// an already typed [AppFailure] is returned untouched. It never throws for
  /// an error it does not recognize (AGENTS.md rule 4).
  AppFailure? classify(Object error, StackTrace? stackTrace) {
    if (error is AppFailure) return error;
    if (error is TimeoutException) {
      return AppFailure.timeout(
        message: error.message ?? 'The platform did not answer in time',
        code: 'webview.timeout',
      );
    }
    if (error is PlatformException) {
      return map(
        platformCode: error.code,
        message: error.message,
        statusCode: _statusOf(error.details),
      );
    }
    return null;
  }

  /// Maps one native failure report to an [AppFailure].
  AppFailure map({String? platformCode, String? message, int? statusCode}) {
    final detail = message ?? 'The platform reported a failure';
    final code = (platformCode ?? '').toLowerCase();

    switch (code) {
      case 'timeout':
      case '-1001':
      case 'net::err_timed_out':
        return AppFailure.timeout(message: detail, code: 'webview.timeout');
      case 'cancelled':
      case '-999':
      case 'net::err_aborted':
        return AppFailure.cancelled(message: detail, code: 'webview.cancelled');
      case 'network':
      case '-1009':
      case '-1003':
      case 'net::err_internet_disconnected':
      case 'net::err_name_not_resolved':
      case 'net::err_connection_reset':
      case 'net::err_connection_closed':
      case 'net::err_ssl_protocol_error':
        return _network(detail, statusCode, platformCode);
      case 'http':
        if (statusCode != null && statusCode >= 400) {
          return _network(detail, statusCode, platformCode);
        }
        return AppFailure.unexpected(message: detail, code: 'webview.unknown');
      case 'disposed':
        return AppFailure.conflict(message: detail, code: 'webview.disposed');
      case 'invalidrequest':
        return AppFailure.boundaryViolation(
          message: detail,
          violations: const <FieldViolation>[],
          code: 'webview.invalidRequest',
        );
      case 'stalechallenge':
        return AppFailure.conflict(
          message: detail,
          code: 'webview.staleChallenge',
        );
      case 'notificationdenied':
        return AppFailure.policyDenied(
          message: detail,
          code: 'webview.notificationDenied',
        );
      case 'capacity':
        return AppFailure.conflict(
          message: detail,
          code: 'webview.capacityExceeded',
        );
      case 'toolarge':
        return AppFailure.boundaryViolation(
          message: detail,
          violations: const <FieldViolation>[],
          code: 'webview.resultTooLarge',
        );
      case 'permission':
      case 'securityerror':
        return AppFailure.policyDenied(
          message: detail,
          code: 'webview.crossOrigin',
        );
      case 'javascriptexception':
        return AppFailure.unexpected(
          message: detail,
          code: 'webview.javascriptException',
        );
      case 'unsupported':
        return AppFailure.policyDenied(
          message: detail,
          code: 'webview.unsupported',
        );
      case 'unsupportedfiletype':
        return AppFailure.policyDenied(
          message: detail,
          code: 'webview.unsupportedFileType',
        );
      case 'notfound':
        return AppFailure.notFound(
          message: detail,
          code: 'webview.captureEntryNotFound',
        );
      case 'storage':
        return AppFailure.storage(
          message: detail,
          code: 'webview.storageUnavailable',
        );
      case 'pdfexportfailed':
        return AppFailure.unexpected(
          message: detail,
          code: 'webview.pdfExportFailed',
        );
    }

    diagnostics?.call(
      'Unknown platform failure code=${platformCode ?? 'null'} message=$detail',
    );
    return AppFailure.unexpected(
      message: 'The platform reported an unknown failure',
      code: 'webview.unknown',
    );
  }

  AppFailure _network(String detail, int? statusCode, String? platformCode) =>
      AppFailure.network(
        message: statusCode == null ? detail : '$detail (HTTP $statusCode)',
        statusCode: statusCode,
        reason: _reasonOf(platformCode, statusCode),
        vendorCode: platformCode,
        code: 'webview.loadFailed',
      );

  /// The finite transport cause for a native code, or `null` when unnamed.
  static NetworkFailureReason? _reasonOf(
    String? platformCode,
    int? statusCode,
  ) {
    switch ((platformCode ?? '').toLowerCase()) {
      case 'net::err_name_not_resolved':
      case '-1003':
        return NetworkFailureReason.dns;
      case 'net::err_ssl_protocol_error':
        return NetworkFailureReason.tls;
      case 'net::err_connection_reset':
      case 'net::err_connection_closed':
        return NetworkFailureReason.reset;
      case 'net::err_internet_disconnected':
      case '-1009':
        return NetworkFailureReason.offline;
    }
    return statusCode != null ? NetworkFailureReason.protocol : null;
  }

  /// A status code carried in a platform exception's details, when present.
  static int? _statusOf(Object? details) => switch (details) {
    final int status => status,
    final Map<Object?, Object?> map when map['statusCode'] is num =>
      (map['statusCode']! as num).toInt(),
    _ => null,
  };
}
