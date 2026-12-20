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

/// Inserts `<base href="...">` without displacing the document's doctype.
///
/// The base tag belongs in `<head>`; when the document has no head the tag
/// follows the doctype, so the doctype stays the leading declaration and the
/// page renders in standards mode instead of quirks mode.
///
/// Raw-text elements are not parsed: a `<head>` literal inside a
/// `<script>`/`<style>` block is still matched.
String _withBaseHref(String html, Uri baseUri) {
  final tag = baseHrefTag(baseUri);
  final headEnd = _headTagEnd(html);
  if (headEnd != null) {
    return html.replaceRange(headEnd, headEnd, tag);
  }
  final doctype = RegExp(
    r'^\s*<!doctype[^>]*>',
    caseSensitive: false,
  ).firstMatch(html);
  if (doctype != null) {
    return html.replaceRange(doctype.end, doctype.end, tag);
  }
  return '$tag$html';
}

/// The end offset of the document's first real `<head ...>` start tag.
///
/// The pattern is quote-aware, so a `>` inside a quoted attribute does not end
/// the tag early, and a match that starts inside an HTML comment is skipped.
int? _headTagEnd(String html) {
  final pattern = RegExp(
    r'''<head\b(?:[^>"']|"[^"]*"|'[^']*')*>''',
    caseSensitive: false,
  );
  for (final match in pattern.allMatches(html)) {
    if (!_insideComment(html, match.start)) return match.end;
  }
  return null;
}

/// Whether [index] falls inside an `<!-- ... -->` comment.
bool _insideComment(String html, int index) {
  var from = 0;
  while (true) {
    final open = html.indexOf('<!--', from);
    if (open < 0 || open >= index) return false;
    final close = html.indexOf('-->', open + 4);
    if (close < 0 || close + 3 > index) return true;
    from = close + 3;
  }
}
