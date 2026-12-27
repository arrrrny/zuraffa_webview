part of '../host_webview_adapter.dart';

/// The host-backed platform adapter: one implementation of the port over a
/// [WebViewContentHost].
///
/// It owns lifecycle policy only (live-view tracking, typed refusals, event
/// stream teardown); the engine work belongs to the host (an iframe on Web, a
/// method channel on native platforms). A host that cannot perform an
/// operation answers with a typed failure instead of pretending.

final class HostWebViewAdapter extends _HostWebViewAdapterBase
    implements WebViewPlatformPort {
  HostWebViewAdapter(
    super._host, {
    super.headless,
    super.injectionResolver,
    super.credentialChallenges,
    super.clock,
    super.defaultResponseTimeout,
    super.navigationTimeout,
    super.timerFactory,
  });

  /// Ceiling for one script result, in UTF-8 bytes of its JSON form (FR-017).
  static const int maxJavaScriptResultBytes = 1024 * 1024;
}
