import 'dart:convert';

import 'package:zuraffa_core/zuraffa_core.dart';

/// Resolves and validates the settings payload a view is created with.
///
/// The wire payload is a JSON object of setting names to values; this policy
/// fills the documented defaults for anything omitted and refuses payloads that
/// are not an object or that enable the bridge without an allowed origin
/// (FR-011, FR-037). The defaults are the ones the native hosts apply when a key
/// is absent, made explicit so every host receives the same resolved value.
final class WebViewSettingsPolicy {
  const WebViewSettingsPolicy();

  /// The documented defaults, exactly.
  static const Map<String, Object?> defaults = <String, Object?>{
    'javaScriptEnabled': true,
    'domStorageEnabled': true,
    'bridgeEnabled': false,
    'captureEnabled': false,
    'debuggingEnabled': false,
    'mixedContentMode': 'neverAllow',
  };

  /// Resolves [settingsJson] to the effective settings object, or a typed
  /// `webview.invalidRequest` failure.
  Result<String, AppFailure> resolve(String settingsJson) {
    final Object? decoded;
    try {
      decoded = jsonDecode(settingsJson);
    } on FormatException {
      return Result.err(_invalid('settingsJson is not JSON'));
    }
    if (decoded is! Map) {
      return Result.err(_invalid('settingsJson is not a JSON object'));
    }
    final supplied = decoded.cast<String, Object?>();
    final resolved = <String, Object?>{...defaults, ...supplied};
    final bridgeEnabled = resolved['bridgeEnabled'];
    if (bridgeEnabled is! bool) {
      return Result.err(_invalid('bridgeEnabled is not a boolean'));
    }
    if (bridgeEnabled) {
      final origins = resolved['bridgeAllowedOrigins'];
      if (origins is! List || origins.isEmpty) {
        return Result.err(
          _invalid('bridgeEnabled requires at least one allowed origin'),
        );
      }
    }
    return Result.ok(jsonEncode(resolved));
  }

  AppFailure _invalid(String message) =>
      AppFailure.unexpected(message: message, code: 'webview.invalidRequest');
}
