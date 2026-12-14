import 'package:zuraffa_core/zuraffa_core.dart';

/// Translates native platform codes into the public typed failure vocabulary.
///
/// Raw platform codes and messages are diagnostic only: they reach
/// [diagnostics] (never the returned failure's public message), so a UI or log
/// can never surface a native code as user-facing text (FR-048).
final class WebViewFailureMapper {
  const WebViewFailureMapper({this.diagnostics});

  final void Function(String message)? diagnostics;

  /// Maps one native failure report to an [AppFailure].
  AppFailure map({String? platformCode, String? message, int? statusCode}) {
    final detail = message ?? 'The platform reported a failure';

    switch ((platformCode ?? '').toLowerCase()) {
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
        return _network(detail, statusCode);
      case 'http':
        if (statusCode != null && statusCode >= 400) {
          return _network(detail, statusCode);
        }
      case 'disposed':
        return AppFailure.conflict(message: detail, code: 'webview.disposed');
      case 'invalidrequest':
        return AppFailure.unexpected(
          message: detail,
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
          violations: const [],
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
        return AppFailure.unexpected(
          message: detail,
          code: 'webview.unsupported',
        );
      case 'unsupportedfiletype':
        return AppFailure.unexpected(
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
    }

    diagnostics?.call(
      'Unknown platform failure code=${platformCode ?? 'null'} message=$detail',
    );
    return AppFailure.unexpected(
      message: 'The platform reported an unknown failure',
      code: 'webview.unknown',
    );
  }

  AppFailure _network(String detail, int? statusCode) => AppFailure.network(
    message: statusCode == null ? detail : '$detail (HTTP $statusCode)',
    statusCode: statusCode,
    code: 'webview.loadFailed',
  );
}
