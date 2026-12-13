import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/web_view_configuration/web_view_configuration.dart';
import '../../domain/entities/web_view_http_method/web_view_http_method.dart';
import '../../domain/entities/web_view_load_type/web_view_load_type.dart';
import '../../domain/entities/web_view_request/web_view_request.dart';

/// Validates a configuration before a view is created.
///
/// Zorphy entities carry no field constraints, so the composition invariant -
/// a configuration is valid only when its initial request is - lives here
/// (FR-001, FR-002).
final class WebViewConfigurationPolicy {
  const WebViewConfigurationPolicy();

  /// Accepts [configuration] when its optional request is valid.
  Result<void, AppFailure> validate(WebViewConfiguration configuration) =>
      validateRequest(configuration.initialRequest);

  /// Accepts [request] when exactly one payload source matches its load type.
  Result<void, AppFailure> validateRequest(WebViewRequest? request) {
    if (request == null) return Result.ok(null);
    final uri = request.uri;
    if (request.loadType is HtmlString) {
      if (request.html == null || request.html!.isEmpty || uri != null) {
        return Result.err(_invalid('an html request requires html and no URI'));
      }
      return Result.ok(null);
    }
    if (request.html != null) {
      return Result.err(_invalid('only an html request carries html'));
    }
    if (uri == null) return Result.err(_invalid('a request requires a URI'));
    if (request.loadType is Remote &&
        (!uri.hasAuthority ||
            !(uri.isScheme('http') || uri.isScheme('https')))) {
      return Result.err(
        _invalid('a remote request requires an absolute http(s) URI'),
      );
    }
    final body = request.body;
    if (request.method is Post) {
      if (body == null || body.isEmpty) {
        return Result.err(_invalid('a POST requires a body'));
      }
    } else if (body != null && body.isNotEmpty) {
      return Result.err(_invalid('only a POST carries a body'));
    }
    return Result.ok(null);
  }

  AppFailure _invalid(String message) =>
      AppFailure.unexpected(message: message, code: 'webview.invalidRequest');
}
