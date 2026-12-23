part of 'webview_windows_content_host.dart';

final class _WindowsView {
  _WindowsView(this.controller);

  /// The most history entries kept; the WebView2 wrapper reports URL changes
  /// only, so this list is the sole history record and must not grow forever.
  static const int maxHistoryEntries = 200;

  final ww.WebviewController controller;
  final StreamController<WebViewEvent> events =
      StreamController<WebViewEvent>.broadcast();
  final List<StreamSubscription<Object?>> subscriptions =
      <StreamSubscription<Object?>>[];
  final Map<String, ww.ScriptID> scripts = <String, ww.ScriptID>{};

  Future<void> dispose() async {
    Object? cancelError;
    StackTrace? cancelStackTrace;
    for (final subscription in subscriptions) {
      try {
        await subscription.cancel();
      } on Object catch (error, stackTrace) {
        // One broken subscription must not keep the others (or the
        // controller and the event stream) alive; the first error is
        // rethrown once everything is released.
        cancelError ??= error;
        cancelStackTrace ??= stackTrace;
      }
    }
    subscriptions.clear();
    try {
      await controller.dispose();
    } finally {
      await events.close();
    }
    if (cancelError != null) {
      Error.throwWithStackTrace(cancelError, cancelStackTrace!);
    }
  }

  /// The navigation history recorded from the engine's URL stream.
  final List<_HistoryEntry> history = <_HistoryEntry>[];
  int historyIndex = -1;
  Uri? url;
  String title = '';
  bool isLoading = false;
  bool canGoBack = false;
  bool canGoForward = false;

  /// Records [uri] as a history entry, or moves to the existing one.
  ///
  /// The wrapper reports URL changes only, not the back-forward index, so a
  /// URL already in the recorded history resolves to its nearest entry and a
  /// new URL truncates the forward entries, exactly like a fresh push.
  void record(Uri? uri, String title) {
    if (uri == null) return;
    final current = historyIndex >= 0 && historyIndex < history.length
        ? history[historyIndex].url
        : null;
    if (current == uri) {
      updateCurrentTitle(title);
      return;
    }
    var nearest = -1;
    var distance = history.length;
    for (var index = 0; index < history.length; index++) {
      final candidateDistance = (index - historyIndex).abs();
      if (history[index].url == uri && candidateDistance < distance) {
        nearest = index;
        distance = candidateDistance;
      }
    }
    if (nearest >= 0) {
      historyIndex = nearest;
      updateCurrentTitle(title);
      return;
    }
    if (historyIndex < history.length - 1) {
      history.removeRange(historyIndex + 1, history.length);
    }
    history.add(_HistoryEntry(uri, title));
    historyIndex = history.length - 1;
    _evictOverflow();
  }

  /// Drops the oldest entries past [maxHistoryEntries], keeping the index on
  /// the same entry by shifting it with the evicted prefix.
  void _evictOverflow() {
    final excess = history.length - maxHistoryEntries;
    if (excess <= 0) return;
    history.removeRange(0, excess);
    historyIndex -= excess;
    if (historyIndex < 0) historyIndex = 0;
  }

  void updateCurrentTitle(String value) {
    if (historyIndex < 0 || historyIndex >= history.length) return;
    history[historyIndex] = _HistoryEntry(history[historyIndex].url, value);
  }
}

final class _HistoryEntry {
  _HistoryEntry(this.url, this.title);

  final Uri? url;
  final String title;
}
