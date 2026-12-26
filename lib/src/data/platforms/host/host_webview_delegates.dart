part of '../host_webview_adapter.dart';

const String _pendingDialog = 'dialog';
const String _pendingPermission = 'permission';
const String _pendingWindow = 'window';
const String _pendingNavigation = 'navigation';
const String _pendingFileChooser = 'fileChooser';
const String _pendingDownload = 'download';
const String _pendingContextMenu = 'contextMenu';

/// The secure answer to an unanswered challenge: cancel or block (FR-008).
const Map<_AuthChallengeKind, Map<String, Object?>> _secureDefaults =
    <_AuthChallengeKind, Map<String, Object?>>{
      _AuthChallengeKind.httpAuth: <String, Object?>{
        'kind': 'httpAuth',
        'status': 'cancelled',
      },
      _AuthChallengeKind.clientCert: <String, Object?>{
        'kind': 'clientCert',
        'status': 'cancelled',
      },
      _AuthChallengeKind.serverTrust: <String, Object?>{
        'kind': 'serverTrust',
        'status': 'rejected',
      },
      _AuthChallengeKind.sslError: <String, Object?>{
        'kind': 'sslError',
        'status': 'cancelled',
      },
      _AuthChallengeKind.safeBrowsing: <String, Object?>{
        'kind': 'safeBrowsing',
        'status': 'blocked',
      },
    };

/// The authentication challenge kinds the adapter tracks.
///
/// The response a challenge accepts is decided by its kind, so the kind is
/// carried from delivery to answer.
enum _AuthChallengeKind {
  httpAuth,
  clientCert,
  serverTrust,
  sslError,
  safeBrowsing,
}

extension _HostWebViewDelegatesPending on _HostWebViewAdapterBase {
  // ---- pending-event lifecycle, generic dispatch and challenge tracking ----

  /// Remembers [requestId] as answerable and arms its default-answer timer.
  ///
  /// A request the app never answers is answered with the documented default
  /// when [_responseTimeout] elapses, so the page never hangs (FR-002,
  /// SC-002).
  void _rememberEvent(
    String webViewId,
    String requestId,
    String kind, {
    bool allowDefault = true,
    bool downloadDefault = false,
    Duration? timeout,
  }) {
    final pending = _pendingEvents[webViewId] ??= <String, _PendingEvent>{};
    // A duplicate request id replaces the entry: disarm the timer it would
    // otherwise leave armed for the full timeout.
    pending[requestId]?.timer?.cancel();
    final entry = _PendingEvent(
      kind,
      allowDefault: allowDefault,
      downloadDefault: downloadDefault,
    );
    entry.timer = _timerFactory(timeout ?? _responseTimeout, () {
      if (pending[requestId] != entry) return;
      unawaited(_answerDefault(webViewId, requestId, entry));
    });
    pending[requestId] = entry;
  }

  /// Answers [requestId] with the documented default of its pending entry.
  Future<void> _answerDefault(
    String webViewId,
    String requestId,
    _PendingEvent entry,
  ) async {
    final pending = _pendingEvents[webViewId];
    if (pending?[requestId] != entry) return;
    entry.timer?.cancel();
    pending!.remove(requestId);
    await _respondDefault(webViewId, requestId, entry);
  }

  /// Answers every pending request of a disposing view with its default
  /// (FR-014) before the host is released.
  Future<void> _answerPendingEvents(String webViewId) async {
    final pending = _pendingEvents[webViewId];
    if (pending == null) return;
    for (final requestId in pending.keys.toList()) {
      final entry = pending[requestId];
      if (entry == null) continue;
      entry.timer?.cancel();
      pending.remove(requestId);
      await _respondDefault(webViewId, requestId, entry);
    }
    _pendingEvents.remove(webViewId);
  }

  /// Sends the documented default answer for one pending request.
  Future<void> _respondDefault(
    String webViewId,
    String requestId,
    _PendingEvent entry,
  ) async {
    switch (entry.kind) {
      case _pendingDialog:
        await _host.respondToJavaScriptDialog(
          webViewId,
          requestId,
          JavaScriptDialogResponse.fromTrusted(accepted: false, text: null),
        );
      case _pendingPermission:
        await _host.respondToPermission(webViewId, requestId, false);
      case _pendingWindow:
        await _host.respondToWindow(webViewId, requestId, false);
      case _pendingNavigation:
        // The engine's own decision: a showable response loads, anything
        // else downloads, and a download action stays a download.
        await _host.respondToNavigation(
          webViewId,
          requestId,
          entry.allowDefault,
          download: entry.downloadDefault,
        );
      case _pendingFileChooser:
        await _host.respondToFileChooser(
          webViewId,
          requestId,
          const <String>[],
        );
      case _pendingDownload:
        await _host.respondToDownload(webViewId, requestId, false, null);
      case _pendingContextMenu:
        await _host.respondToContextMenu(webViewId, requestId);
    }
  }

  /// Records [challengeId] as answerable for [webViewId] under [kind].
  ///
  /// Returns whether it is new: an id already waiting is a duplicate and is
  /// dropped (FR-010).
  bool _trackChallenge(
    String webViewId,
    String challengeId,
    _AuthChallengeKind kind,
  ) => _credentialChallenges.track(
    webViewId,
    CredentialChallengeRegistry.authFamily,
    challengeId,
    kind.name,
  );

  /// Whether a passkey request is well formed: a known ceremony, a relying
  /// party and challenge, and JSON options.
  bool _isValidPasskeyRequest({
    required String requestKind,
    required String relyingParty,
    required String challenge,
    required String optionsJson,
  }) {
    if (requestKind != 'create' && requestKind != 'get') return false;
    if (relyingParty.isEmpty || challenge.isEmpty) return false;
    return _jsonObjectOf(optionsJson) != null;
  }

  /// Answers one pending request of [webViewId] exactly once (FR-013).
  Future<Result<T, AppFailure>> _respondToEvent<T>(
    String webViewId,
    String requestId,
    String capability,
    String kind,
    Future<Result<T, AppFailure>> Function() send,
  ) async {
    if (!_supports(capability)) {
      return Result.err(_unsupportedFailure(capability));
    }
    if (!_live.contains(webViewId)) return Result.err(_disposedFailure());
    final pending = _pendingEvents[webViewId];
    final entry = pending?[requestId];
    if (requestId.isEmpty || entry == null || entry.kind != kind) {
      return Result.err(_invalidRequest('Unknown $kind request'));
    }
    final sent = await send();
    if (sent.isOk) {
      entry.timer?.cancel();
      pending!.remove(requestId);
    }
    return sent;
  }
}

/// One request event waiting for the app's answer.
///
/// The adapter keeps these so it can answer exactly once (FR-013), apply the
/// documented default when the app stays silent (FR-002), and answer every
/// outstanding request before a dispose (FR-014).
final class _PendingEvent {
  _PendingEvent(
    this.kind, {
    this.allowDefault = true,
    this.downloadDefault = false,
  });

  /// The documented kind: `dialog`, `permission`, `window`, `navigation`,
  /// `fileChooser`, `download` or `contextMenu`.
  final String kind;

  /// The navigation default: keep the navigation unless the engine could not
  /// show the response, and download when it could not.
  final bool allowDefault;
  final bool downloadDefault;

  /// The default-answer timer, armed when the event is accepted.
  Timer? timer;
}
