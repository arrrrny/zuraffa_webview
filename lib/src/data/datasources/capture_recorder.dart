import '../../domain/entities/captured_exchange/captured_exchange.dart';
import 'capture_buffer.dart';
import 'secret_redactor.dart';

/// Builds a [CapturedExchange] from a raw platform observation, redacts it and
/// stores it in the bounded [CaptureBuffer] (FR-039, FR-040).
///
/// Redaction happens before storage, so a secret never lands in the buffer or
/// in anything derived from it. The buffer owns the size and content-type
/// limits of the stored body.
final class CaptureRecorder {
  CaptureRecorder({
    required CaptureBuffer buffer,
    SecretRedactor redactor = const SecretRedactor(),
  }) : this._(buffer, redactor);

  CaptureRecorder._(this._buffer, this._redactor);

  final CaptureBuffer _buffer;
  final SecretRedactor _redactor;

  /// Records one exchange, returning the stored (redacted, bounded) value.
  CapturedExchange record({
    required String id,
    required String webViewId,
    required Uri requestUri,
    required String method,
    required Map<String, String> requestHeaders,
    required DateTime startedAt,
    required int durationMs,
    int? statusCode,
    Map<String, String> responseHeaders = const {},
    String? contentType,
    int sizeBytes = 0,
    String? body,
  }) {
    final redactedUri = _redactor.redactUrl(requestUri);
    final redactedRequest = _redactor.redactHeaders(requestHeaders);
    final redactedResponse = _redactor.redactHeaders(responseHeaders);
    final redactedBody = body == null ? null : _redactor.redactText(body);

    final redactedFields = <String>{
      for (final entry in requestHeaders.entries)
        if (redactedRequest[entry.key] != entry.value) entry.key.toLowerCase(),
      for (final entry in responseHeaders.entries)
        if (redactedResponse[entry.key] != entry.value) entry.key.toLowerCase(),
      for (final entry in requestUri.queryParameters.entries)
        if (redactedUri.queryParameters[entry.key] != entry.value)
          entry.key.toLowerCase(),
      if (redactedBody != body) 'body',
    }.toList();

    final exchange = CapturedExchange.fromTrusted(
      id: id,
      webViewId: webViewId,
      requestUri: redactedUri,
      method: method,
      requestHeaders: redactedRequest,
      statusCode: statusCode,
      responseHeaders: redactedResponse,
      contentType: contentType,
      sizeBytes: sizeBytes,
      startedAt: startedAt,
      durationMs: durationMs < 0 ? 0 : durationMs,
      body: redactedBody,
      redactedFields: redactedFields,
    );
    _buffer.add(exchange);
    return _buffer.read(limit: 1).single;
  }

  /// The retained exchanges, newest first.
  List<CapturedExchange> read({int? limit}) => _buffer.read(limit: limit);
}
