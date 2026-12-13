import 'dart:async';

import '../../domain/entities/web_view_event/web_view_event.dart';

/// A lifecycle-safe view over one platform event stream.
///
/// Forwards events in emission order, drops anything arriving after [dispose],
/// and closes the exposed stream on dispose. It owns no platform state: an
/// adapter produced [source] (contracts/platform-port.md).
///
/// The `created` event is replayed: the adapter injects it while the create
/// call is still running, so it is remembered (see [inject]) and delivered to
/// every listener that subscribes later, while all other events keep the plain
/// broadcast semantics.
final class WebViewEventStream {
  WebViewEventStream(Stream<WebViewEvent> source) {
    _subscription = source.listen(_onEvent, onError: _onError);
  }

  final StreamController<WebViewEvent> _controller =
      StreamController<WebViewEvent>.broadcast();
  StreamSubscription<WebViewEvent>? _subscription;
  Created? _created;
  bool _sawDisposed = false;
  bool _disposed = false;

  /// The events of one view, in engine order.
  Stream<WebViewEvent> get stream => Stream<WebViewEvent>.multi((multi) {
    final created = _created;
    if (created != null) multi.add(created);
    final subscription = _controller.stream.listen(
      multi.add,
      onError: multi.addError,
      onDone: multi.close,
    );
    multi.onCancel = subscription.cancel;
  });

  /// Whether forwarding has stopped.
  bool get isDisposed => _disposed;

  /// The ordering ends of one view's sequence: `created` opens it and
  /// `disposed` closes it.
  static int rankOf(WebViewEvent event) => switch (event) {
    Created() => 0,
    Disposed() => 2,
    _ => 1,
  };

  /// Adds [event] to the stream.
  ///
  /// A `created` event is also remembered and replayed to later listeners;
  /// the adapter emits it before any caller can have subscribed.
  void inject(WebViewEvent event) {
    if (_disposed) return;
    if (event is Created) _created = event;
    if (_controller.hasListener) _controller.add(event);
  }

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
    _created = null;
    await _subscription?.cancel();
    _subscription = null;
    await _controller.close();
  }
}
