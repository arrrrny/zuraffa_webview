part of '../host_webview_adapter.dart';

/// The host-backed platform adapter: one implementation of the port over a
/// [WebViewContentHost].
///
/// It owns lifecycle policy only (live-view tracking, typed refusals, event
/// stream teardown); the engine work belongs to the host (an iframe on Web, a
/// method channel on native platforms). A host that cannot perform an
/// operation answers with a typed failure instead of pretending.
///
/// The port's forwarders live in the two mixins [_WebViewLifecycleOps] and
/// [_WebViewSettingsOps]; this file holds the state, the constructor and the
/// members that are not forwarders.
final class HostWebViewAdapter
    with _WebViewLifecycleOps, _WebViewSettingsOps
    implements WebViewPlatformPort {
  HostWebViewAdapter(
    this._host, {
    HeadlessViewPool? headless,
    InjectionContentResolver? injectionResolver,
    CredentialChallengeRegistry? credentialChallenges,
    DateTime Function()? clock,
    Duration defaultResponseTimeout = const Duration(minutes: 5),
    Duration navigationTimeout = const Duration(seconds: 30),
    Timer Function(Duration, void Function())? timerFactory,
  }) : _headless = headless ?? HeadlessViewPool(),
       _injection = injectionResolver ?? InjectionContentResolver(),
       _credentialChallenges =
           credentialChallenges ?? CredentialChallengeRegistry(),
       _clock = clock ?? DateTime.now,
       _responseTimeout = defaultResponseTimeout,
       _navigationResponseTimeout = navigationTimeout,
       _timerFactory = timerFactory ?? Timer.new;

  /// Ceiling for one script result, in UTF-8 bytes of its JSON form (FR-017).
  static const int maxJavaScriptResultBytes = 1024 * 1024;
  final WebViewContentHost _host;
  final HeadlessViewPool _headless;
  final InjectionContentResolver _injection;
  int _nextInjectionId = 0;
  final Map<String, Map<String, List<String>>> _scriptGroups =
      <String, Map<String, List<String>>>{};
  final Map<String, Set<String>> _messageChannels = <String, Set<String>>{};

  /// The wall clock for cookie expiry decisions (FR-004).
  final DateTime Function() _clock;
  final Set<String> _live = <String>{};
  final Map<String, WebViewEventStream> _events =
      <String, WebViewEventStream>{};
  final Map<String, CaptureSession> _captureSessions =
      <String, CaptureSession>{};
  final Map<String, CaptureFeed> _captureFeeds = <String, CaptureFeed>{};

  /// The capture instrumentation user-script installed per view, if any.
  final Map<String, String> _captureScripts = <String, String>{};
  final Map<String, BridgeRuntime> _bridges = <String, BridgeRuntime>{};
  final Map<String, BridgeProtocol> _bridgeProtocols =
      <String, BridgeProtocol>{};
  final Map<String, Set<_PendingOperation>> _pending =
      <String, Set<_PendingOperation>>{};
  final Map<String, Map<String, UserScript>> _userScripts =
      <String, Map<String, UserScript>>{};
  final Map<String, String> _settingsById = <String, String>{};
  final Map<String, SettingsReport> _settingsReportById =
      <String, SettingsReport>{};
  final Map<String, InterceptionEvaluator> _interceptors =
      <String, InterceptionEvaluator>{};
  final Map<String, String> _notificationPermissions = <String, String>{};
  final Map<String, Set<String>> _pendingPermissionRequests =
      <String, Set<String>>{};
  final Map<String, Set<String>> _deliveredClicks = <String, Set<String>>{};
  final Map<String, Map<String, _PendingEvent>> _pendingEvents =
      <String, Map<String, _PendingEvent>>{};
  final Duration _responseTimeout;

  /// How long a held navigation decision waits for the app's answer.
  ///
  /// WebKit blocks the page on the decision, so this is deliberately much
  /// shorter than [_responseTimeout]: enabling `useShouldOverrideUrlLoading`
  /// without answering `navigationRequests` must not stall every main-frame
  /// navigation for minutes.
  final Duration _navigationResponseTimeout;
  final Timer Function(Duration, void Function()) _timerFactory;

  /// Challenges waiting for the app's answer, on a [ZfaStore]: auth kinds for
  /// HTTP auth, certificates, trust and SSL, and the passkey requests.
  final CredentialChallengeRegistry _credentialChallenges;
  TracingSettings _tracing = TracingSettings.fromTrusted(
    categories: const <String>[],
    destination: null,
  );

  @override
  ProfileStoreKeyResolver get profileStoreKeys => ProfileStoreRegistry.shared;
  @override
  PrintJobRegistry createPrintJobRegistry() => PrintJobManager();
  @override
  NavigationState initialNavigationStateOf(String webViewId) =>
      NavigationState.fromTrusted(
        url: null,
        title: null,
        isLoading: false,
        progress: 0,
        canGoBack: false,
        canGoForward: false,
      );
  @override
  String get platform => _host.capabilities.platform;
  @override
  PlatformCapabilities get capabilities => _host.capabilities;
  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _eventStream(webViewId).stream;

  /// The live/queued state of headless view [id], or null when it is not one.
  HeadlessViewState? headlessStateOf(String id) => _headless.stateOf(id);

  /// Ids of headless views promoted from the queue to a live slot (FR-007).
  ///
  /// The owner of a queued view listens here to learn that a slot freed
  /// instead of polling [headlessStateOf].
  Stream<String> get headlessResumed => _headless.resumed;
  @override
  Stream<WebMessage> webMessagesOf(String webViewId) =>
      eventsOf(webViewId)
          .where((event) => event is WebMessageReceived)
          .map((event) => (event as WebMessageReceived).message);

  Future<Result<T, AppFailure>> _run<T>(
    String capability,
    String webViewId,
    Future<Result<T, AppFailure>> Function() body,
  ) {
    if (!_supports(capability)) {
      return Future.value(Result.err(_unsupportedFailure(capability)));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Future.value(Result.err(problem));
    final completer = Completer<Result<T, AppFailure>>();
    final pending = _PendingOperation((failure) {
      if (!completer.isCompleted) completer.complete(Result.err(failure));
    });
    (_pending[webViewId] ??= <_PendingOperation>{}).add(pending);
    final Future<Result<T, AppFailure>> outcome;
    try {
      outcome = body();
    } on Object catch (error, stackTrace) {
      _pending[webViewId]?.remove(pending);
      return Future.value(Result.err(AppFailure.from(error, stackTrace)));
    }
    unawaited(
      outcome.then(
        (result) {
          _pending[webViewId]?.remove(pending);
          if (!completer.isCompleted) completer.complete(result);
        },
        onError: (Object error, StackTrace stackTrace) {
          _pending[webViewId]?.remove(pending);
          if (!completer.isCompleted) {
            completer.complete(Result.err(AppFailure.from(error, stackTrace)));
          }
        },
      ),
    );
    return completer.future;
  }

  @override
  Stream<TraceEvent> get traceEvents => _host.traceEvents;
}
