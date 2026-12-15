import 'dart:convert';

/// The page snapshot script the WebView2 host evaluates (FR-001).
///
/// One evaluation reads every field so the snapshot is atomic: the URL, the
/// title, whether the document is still loading and whether the origin is
/// secure all describe the same moment.
const String pageInfoScript =
    'JSON.stringify({'
    'url: location.href,'
    'title: document.title,'
    'loading: document.readyState !== "complete",'
    'secure: window.isSecureContext === true'
    '})';

/// Decodes the answer of [pageInfoScript] into the raw page-info map the
/// adapter turns into a `PageInfo`.
///
/// The native side is not a trusted producer: a missing or renamed key
/// degrades to its documented default instead of throwing across the port.
/// `progress` follows the navigation-state convention (1 when loaded, 0 while
/// loading) because WebView2 does not expose an estimated progress.
Map<String, Object?> decodePageInfo(Object? raw) {
  Map<Object?, Object?> map = const <Object?, Object?>{};
  if (raw is String && raw.isNotEmpty) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) map = decoded;
    } on FormatException {
      map = const <Object?, Object?>{};
    }
  } else if (raw is Map) {
    map = raw;
  }
  final url = map['url'];
  final originalUrl = map['originalUrl'] ?? url;
  final title = map['title'];
  final loading = map['loading'] == true;
  return <String, Object?>{
    'url': url is String ? url : null,
    'originalUrl': originalUrl is String ? originalUrl : null,
    'title': title is String && title.isNotEmpty ? title : null,
    'progress': loading ? 0 : 1,
    'isLoading': loading,
    'hasOnlySecureContent': map['secure'] == true,
  };
}

/// The signed offset `history.go` needs to reach [target], or null when
/// [target] is not one of the [length] recorded entries.
int? historyDelta({
  required int currentIndex,
  required int target,
  required int length,
}) {
  if (length <= 0) return null;
  if (currentIndex < 0 || currentIndex >= length) return null;
  if (target < 0 || target >= length) return null;
  return target - currentIndex;
}
