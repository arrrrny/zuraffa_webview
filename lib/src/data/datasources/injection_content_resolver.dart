import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/injection_content/injection_content.dart';

/// Fetches the text behind a URL injection.
typedef UrlContentFetcher = Future<String> Function(Uri url);

/// Resolves injected content to text before it reaches a platform host
/// (FR-008..FR-010).
///
/// Inline content is returned verbatim. An asset is read through the injected
/// [AssetBundle] (the application's bundle by default). A URL is fetched by the
/// injected fetcher: the plugin never opens a socket itself, so the host that
/// wires it decides the transport. Every failure is a typed [AppFailure] with
/// a stable code, never a raw exception.
final class InjectionContentResolver {
  InjectionContentResolver({AssetBundle? assets, this.fetch})
    : _assets = assets ?? rootBundle;

  /// Ceiling for one resolved injection, in UTF-8 bytes.
  static const int maxInjectionBytes = 1024 * 1024;

  final AssetBundle _assets;

  /// Fetches URL-sourced content; null when the host has no transport.
  final UrlContentFetcher? fetch;

  /// Resolves [content] to its text, or the typed failure.
  Future<Result<String, AppFailure>> resolve(InjectionContent content) async {
    switch (content) {
      case StringInjection(:final content):
        return _sizeCheck(content);
      case AssetInjection(:final assetPath):
        final String loaded;
        try {
          loaded = await _assets.loadString(assetPath);
        } on Object catch (error) {
          return Result.err(
            AppFailure.unexpected(
              message: 'The asset $assetPath could not be read: $error',
              code: 'webview.injectionAssetMissing',
            ),
          );
        }
        return _sizeCheck(loaded);
      case UrlInjection(:final url):
        final uri = Uri.tryParse(url);
        if (uri == null ||
            !uri.hasAuthority ||
            !(uri.isScheme('http') || uri.isScheme('https'))) {
          return Result.err(
            AppFailure.unexpected(
              message: '$url is not an absolute http(s) URL',
              code: 'webview.invalidRequest',
            ),
          );
        }
        final fetch = this.fetch;
        if (fetch == null) {
          return Result.err(
            AppFailure.unexpected(
              message: 'No URL fetcher is configured for this host',
              code: 'webview.injectionFetchUnavailable',
            ),
          );
        }
        final String fetched;
        try {
          fetched = await fetch(uri);
        } on TimeoutException {
          return Result.err(
            AppFailure.timeout(
              message: 'Fetching $uri timed out',
              code: 'webview.injectionTimeout',
            ),
          );
        } on FormatException catch (error) {
          return Result.err(
            AppFailure.unexpected(
              message:
                  'The content of $uri is not valid UTF-8: ${error.message}',
              code: 'webview.injectionParseFailed',
            ),
          );
        } on Object catch (error) {
          return Result.err(
            AppFailure.unexpected(
              message: 'Fetching $uri failed: $error',
              code: 'webview.injectionFetchFailed',
            ),
          );
        }
        return _sizeCheck(fetched);
    }
  }

  Result<String, AppFailure> _sizeCheck(String content) {
    final size = utf8.encode(content).length;
    if (size > maxInjectionBytes) {
      return Result.err(
        AppFailure.boundaryViolation(
          message: 'The injection exceeds $maxInjectionBytes bytes',
          violations: const [],
          code: 'webview.injectionTooLarge',
        ),
      );
    }
    return Result.ok(content);
  }
}
