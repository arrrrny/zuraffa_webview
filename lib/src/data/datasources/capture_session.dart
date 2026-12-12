import '../../domain/entities/captured_exchange/captured_exchange.dart';
import 'capture_buffer.dart';
import 'capture_recorder.dart';

/// The capture state of one WebView.
///
/// Inactive until [start]; while active, every recorded exchange is redacted and
/// stored in a bounded buffer. [stop] releases the buffer and drops anything
/// that arrives afterwards (FR-039..FR-041).
final class CaptureSession {
  CaptureSession({
    required this.webViewId,
    this.capacity = 200,
    this.bodyByteLimit = 512 * 1024,
  });

  /// The view this session observes.
  final String webViewId;

  /// Maximum retained exchanges.
  final int capacity;

  /// Maximum stored body size in UTF-8 bytes.
  final int bodyByteLimit;

  CaptureRecorder? _recorder;

  /// Whether exchanges are being captured.
  bool get isActive => _recorder != null;

  /// Begins capturing. A second call keeps the existing buffer.
  void start() {
    _recorder ??= CaptureRecorder(
      buffer: CaptureBuffer(capacity: capacity, bodyByteLimit: bodyByteLimit),
    );
  }

  /// Records one exchange, or returns null when capture is inactive.
  CapturedExchange? record({
    required String id,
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
  }) => _recorder?.record(
    id: id,
    webViewId: webViewId,
    requestUri: requestUri,
    method: method,
    requestHeaders: requestHeaders,
    startedAt: startedAt,
    durationMs: durationMs,
    statusCode: statusCode,
    responseHeaders: responseHeaders,
    contentType: contentType,
    sizeBytes: sizeBytes,
    body: body,
  );

  /// Retained exchanges, newest first. Empty when inactive.
  List<CapturedExchange> read({int? limit}) =>
      _recorder?.read(limit: limit) ?? const <CapturedExchange>[];

  /// Stops capturing and releases the buffer. Idempotent.
  void stop() => _recorder = null;
}
