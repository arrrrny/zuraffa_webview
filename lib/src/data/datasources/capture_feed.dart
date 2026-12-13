import 'dart:async';
import 'dart:convert';

import '../../domain/entities/web_view_event/web_view_event.dart';
import '../platforms/webview_content_host.dart';
import 'capture_session.dart';

/// The reserved bridge handler the injected instrumentation calls.
const String captureHandlerName = 'zuraffa.capture';

/// Feeds a [CaptureSession] from the page's capture instrumentation.
///
/// The injected script wraps `fetch` and `XMLHttpRequest` and posts one JSON
/// object per exchange to [captureHandlerName] over the page bridge. This class
/// owns the subscription and the payload policy: an exchange that is malformed
/// or missing its request identity is dropped instead of failing the view, and
/// nothing is recorded after [stop] (FR-039..FR-041).
final class CaptureFeed {
  CaptureFeed({
    required WebViewContentHost host,
    required String webViewId,
    required CaptureSession session,
  }) : this._(host, webViewId, session);

  CaptureFeed._(this._host, this._webViewId, this._session);

  final WebViewContentHost _host;
  final String _webViewId;
  final CaptureSession _session;
  StreamSubscription<WebViewEvent>? _subscription;

  /// Subscribes to the view's events. Idempotent.
  void start() {
    if (_subscription != null) return;
    _subscription = _host.eventsOf(_webViewId).listen(_onEvent);
  }

  void _onEvent(WebViewEvent event) {
    if (event is! BridgeMessageReceived) return;
    if (event.handler != captureHandlerName) return;
    _record(event.payloadJson);
  }

  void _record(String payloadJson) {
    final Object? decoded;
    try {
      decoded = jsonDecode(payloadJson);
    } on FormatException {
      return;
    }
    if (decoded is! Map) return;
    final map = decoded.cast<String, Object?>();
    final url = map['url'];
    final method = map['method'];
    final startedAt = map['startedAt'];
    if (url is! String || method is! String || startedAt is! String) return;
    final requestUri = Uri.tryParse(url);
    final started = DateTime.tryParse(startedAt);
    if (requestUri == null || started == null) return;
    final id = map['id'];
    final duration = map['durationMs'];
    final status = map['statusCode'];
    final size = map['sizeBytes'];
    final contentType = map['contentType'];
    final body = map['body'];
    _session.record(
      id: id is String ? id : '$method $url',
      requestUri: requestUri,
      method: method,
      requestHeaders: _stringMap(map['requestHeaders']),
      startedAt: started,
      durationMs: duration is num ? duration.toInt() : 0,
      statusCode: status is num ? status.toInt() : null,
      responseHeaders: _stringMap(map['responseHeaders']),
      contentType: contentType is String ? contentType : null,
      sizeBytes: size is num ? size.toInt() : 0,
      body: body is String ? body : null,
    );
  }

  static Map<String, String> _stringMap(Object? raw) {
    if (raw is! Map) return const <String, String>{};
    final result = <String, String>{};
    raw.forEach((Object? key, Object? value) {
      if (key is String && value is String) result[key] = value;
    });
    return result;
  }

  /// Cancels the subscription. Idempotent.
  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
