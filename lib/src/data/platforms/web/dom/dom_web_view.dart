part of '../dom_web_content_host.dart';

final class _DomView {
  _DomView({required this.iframe});

  final web.HTMLIFrameElement iframe;
  final StreamController<WebViewEvent> events =
      StreamController<WebViewEvent>.broadcast();
  JSFunction? onLoad;

  /// Releases the iframe and its listeners, always closing [events].
  ///
  /// [tearDownDomView] owns the `try/finally`: a browser that refuses the
  /// detachment must not leave the event stream open (or the load listener
  /// attached) forever.
  Future<void> dispose() => tearDownDomView(
    removeListener: () {
      final listener = onLoad;
      if (listener != null) iframe.removeEventListener('load', listener);
    },
    detach: () => iframe.remove(),
    closeEvents: () async => events.close(),
  );
}
