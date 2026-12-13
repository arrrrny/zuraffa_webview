import 'package:zuraffa_core/zuraffa_core.dart';

/// Guards which URL schemes a navigation may target.
///
/// Only browsing schemes are navigable inside a WebView; anything else
/// (`javascript:`, `intent:`, `tel:`, ...) belongs to the app or the OS, never
/// to a loaded page (FR-029). A refused scheme is answered before the host is
/// touched, so the current page is unchanged.
final class NavigationSchemePolicy {
  const NavigationSchemePolicy({this.allowedSchemes = defaultAllowedSchemes});

  /// The schemes a WebView may navigate to.
  static const Set<String> defaultAllowedSchemes = <String>{
    'http',
    'https',
    'file',
    'about',
    'asset',
    'chrome',
  };

  /// Schemes this policy accepts.
  final Set<String> allowedSchemes;

  /// Accepts [uri] when its scheme is navigable (or absent).
  Result<void, AppFailure> check(Uri uri) {
    final scheme = uri.scheme.toLowerCase();
    if (scheme.isEmpty || allowedSchemes.contains(scheme)) {
      return Result.ok(null);
    }
    return Result.err(
      AppFailure.policyDenied(
        message: 'The $scheme: scheme is not navigable in a WebView',
        code: 'webview.schemeDenied',
      ),
    );
  }
}
