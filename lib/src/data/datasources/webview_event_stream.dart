import 'dart:async';

import '../../domain/entities/web_view_event/web_view_event.dart';

/// A lifecycle-safe view over one platform event stream.
///
/// Forwards events in emission order, drops anything arriving after [dispose],
/// and closes the exposed broadcast stream on dispose. It owns no platform
/// state: an adapter produced [source] (contracts/platform-port.md).
final class WebViewEventStream {
  WebViewEventStream(Stream<WebViewEvent> source) {
    _subscription = source.listen(_onEvent, onError: _onError);
  }

  final StreamController<WebViewEvent> _controller =
      StreamController<WebViewEvent>.broadcast();
  StreamSubscription<WebViewEvent>? _subscription;
  bool _disposed = false;
  bool _sawDisposed = false;

  /// The events of one view, in engine order.
  Stream<WebViewEvent> get stream => _controller.stream;

  /// Whether forwarding has stopped.
  bool get isDisposed => _disposed;

  /// The ordering ends of one view's sequence: `created` opens it and
  /// `disposed` closes it.
  static int rankOf(WebViewEvent event) => switch (event) {
    Created() => 0,
    Disposed() => 2,
    _ => 1,
  };

  void _onEvent(WebViewEvent event) {
    if (_disposed || _sawDisposed) return;
    if (event is Disposed) _sawDisposed = true;
    _controller.add(event);
  }

  void _onError(Object error, StackTrace stackTrace) {
    if (_disposed) return;
    _controller.addError(error, stackTrace);
  }

  /// Stops forwarding, cancels the source subscription and closes the stream.
  ///
  /// Idempotent.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _subscription?.cancel();
    _subscription = null;
    await _controller.close();
  }
}
