/// Releases one DOM-backed view without ever leaking its event stream.
///
/// [removeListener] detaches the view's DOM listeners, [detach] removes the
/// element and [closeEvents] closes the broadcast stream. Detaching an element
/// can throw (the browser refuses some removals, and a test double may fail on
/// purpose); the stream must still close, or every listener of the view stays
/// subscribed to a controller nobody will ever close again.
///
/// The listener removal runs before the detachment, and both run inside the
/// `try`, so the `finally` closes the events on every failure path. The first
/// error is rethrown once the stream is closed.
Future<void> tearDownDomView({
  required void Function() removeListener,
  required void Function() detach,
  required Future<void> Function() closeEvents,
}) async {
  try {
    removeListener();
    detach();
  } finally {
    await closeEvents();
  }
}
