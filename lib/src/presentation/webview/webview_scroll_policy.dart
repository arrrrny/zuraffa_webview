/// How a scroll inside an embedded page arbitrates with a scrollable parent.
///
/// Platform views consume gestures natively, so the policy is enforced by the
/// host that forwards page scrolls (the Web and Linux Dart hosts) and is
/// documented for native hosts, where WebKit owns the scroll view.
enum WebViewScrollPolicy {
  /// The page scrolls until it reaches an edge, then the parent takes over.
  pageFirst,

  /// The parent scrolls until it reaches an edge, then the page takes over.
  parentFirst,

  /// The page always consumes the scroll.
  pageOnly,

  /// The parent always consumes the scroll.
  parentOnly,
}

extension WebViewScrollPolicyBehavior on WebViewScrollPolicy {
  /// Whether the page should handle a scroll while it is at [atPageEdge].
  ///
  /// A page at its edge cannot scroll further, so `pageFirst` hands the
  /// gesture to the parent there; `parentFirst` does the opposite.
  bool pageHandles({required bool atPageEdge}) => switch (this) {
    WebViewScrollPolicy.pageFirst => !atPageEdge,
    WebViewScrollPolicy.parentFirst => atPageEdge,
    WebViewScrollPolicy.pageOnly => true,
    WebViewScrollPolicy.parentOnly => false,
  };
}
