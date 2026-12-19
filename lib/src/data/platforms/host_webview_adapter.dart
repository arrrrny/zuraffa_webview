import 'dart:async';
import 'dart:convert';

import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/auth_challenge_response/auth_challenge_response.dart';
import '../../domain/entities/auth_credentials/auth_credentials.dart';
import '../../domain/entities/capture_log/capture_log.dart';
import '../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../domain/entities/context_menu_entry/context_menu_entry.dart';
import '../../domain/entities/cookie/cookie.dart';
import '../../domain/entities/cookie_collection/cookie_collection.dart';
import '../../domain/entities/dropped_file/dropped_file.dart';
import '../../domain/entities/effective_settings/effective_settings.dart';
import '../../domain/entities/embedded_view_size/embedded_view_size.dart';
import '../../domain/entities/find_session/find_session.dart';
import '../../domain/entities/injection_content/injection_content.dart';
import '../../domain/entities/interception_action/interception_action.dart';
import '../../domain/entities/interception_rule/interception_rule.dart';
import '../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../domain/entities/java_script_result/java_script_result.dart';
import '../../domain/entities/localhost_server/localhost_server.dart';
import '../../domain/entities/media_capture_state/media_capture_state.dart';
import '../../domain/entities/navigation_state/navigation_state.dart';
import '../../domain/entities/notification_permission/notification_permission.dart';
import '../../domain/entities/page_info/page_info.dart';
import '../../domain/entities/passkey_result/passkey_result.dart';
import '../../domain/entities/pdf_document/pdf_document.dart';
import '../../domain/entities/pdf_margins/pdf_margins.dart';
import '../../domain/entities/pdf_options/pdf_options.dart';
import '../../domain/entities/pdf_page_size/pdf_page_size.dart';
import '../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../domain/entities/print_job/print_job.dart';
import '../../domain/entities/print_job_info/print_job_info.dart';
import '../../domain/entities/print_job_list/print_job_list.dart';
import '../../domain/entities/print_job_state/print_job_state.dart';
import '../../domain/entities/print_settings/print_settings.dart';
import '../../domain/entities/proxy_settings/proxy_settings.dart';
import '../../domain/entities/same_site_policy/same_site_policy.dart';
import '../../domain/entities/screenshot/screenshot.dart';
import '../../domain/entities/script_injection_time/script_injection_time.dart';
import '../../domain/entities/service_worker_info/service_worker_info.dart';
import '../../domain/entities/service_worker_list/service_worker_list.dart';
import '../../domain/entities/settings_report/settings_report.dart';
import '../../domain/entities/storage_snapshot/storage_snapshot.dart';
import '../../domain/entities/swept_stores_result/swept_stores_result.dart';
import '../../domain/entities/trace_event/trace_event.dart';
import '../../domain/entities/tracing_settings/tracing_settings.dart';
import '../../domain/entities/user_script/user_script.dart';
import '../../domain/entities/user_script_group/user_script_group.dart';
import '../../domain/entities/web_archive/web_archive.dart';
import '../../domain/entities/web_auth_session_result/web_auth_session_result.dart';
import '../../domain/entities/web_history/web_history.dart';
import '../../domain/entities/web_history_entry/web_history_entry.dart';
import '../../domain/entities/web_message/web_message.dart';
import '../../domain/entities/web_message_channel/web_message_channel.dart';
import '../../domain/entities/web_notification/web_notification.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';
import '../../domain/entities/web_view_handle/web_view_handle.dart';
import '../../domain/entities/web_view_settings/web_view_settings.dart';
import '../../domain/intents/apply_settings_intent.dart';
import '../../domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import '../../domain/intents/capture_screenshot_intent.dart';
import '../../domain/intents/clear_find_intent.dart';
import '../../domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import '../../domain/intents/clear_storage_intent.dart';
import '../../domain/intents/close_browser_intent.dart';
import '../../domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
import '../../domain/intents/create_headless_webview_intent.dart';
import '../../domain/intents/create_pdf_intent.dart';
import '../../domain/intents/create_webview_intent.dart';
import '../../domain/intents/delete_cookie_intent.dart';
import '../../domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
import '../../domain/intents/dispose_webview_intent.dart';
import '../../domain/intents/evaluate_javascript_intent.dart';
import '../../domain/intents/find_in_page_intent.dart';
import '../../domain/intents/find_next_intent.dart';
import '../../domain/intents/find_previous_intent.dart';
import '../../domain/intents/go_back_intent.dart';
import '../../domain/intents/go_forward_intent.dart';
import '../../domain/intents/go_to_history_entry_intent.dart';
import '../../domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import '../../domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
import '../../domain/intents/load_request_intent.dart';
import '../../domain/intents/open_browser_intent.dart';
import '../../domain/intents/open_web_archive_intent.dart';
import '../../domain/intents/print_page_intent.dart';
import '../../domain/intents/read_captured_exchanges_intent.dart';
import '../../domain/intents/read_cookies_intent.dart';
import '../../domain/intents/read_credentials_intent/read_credentials_intent.dart';
import '../../domain/intents/read_effective_settings_intent.dart';
import '../../domain/intents/read_navigation_state_intent.dart';
import '../../domain/intents/read_page_info_intent.dart';
import '../../domain/intents/read_proxy_intent/read_proxy_intent.dart';
import '../../domain/intents/read_storage_intent.dart';
import '../../domain/intents/read_web_history_intent.dart';
import '../../domain/intents/reload_from_origin_intent.dart';
import '../../domain/intents/reload_intent.dart';
import '../../domain/intents/save_web_archive_intent.dart';
import '../../domain/intents/set_cookie_intent.dart';
import '../../domain/intents/set_proxy_intent/set_proxy_intent.dart';
import '../../domain/intents/start_capture_intent.dart';
import '../../domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import '../../domain/intents/start_tracing_intent/start_tracing_intent.dart';
import '../../domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import '../../domain/intents/stop_capture_intent.dart';
import '../../domain/intents/stop_loading_intent.dart';
import '../../domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import '../../domain/intents/stop_media_capture_intent.dart';
import '../../domain/intents/sweep_orphaned_stores_intent.dart';
import '../../domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
import '../../domain/intents/store_credentials_intent/store_credentials_intent.dart';
import '../../domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
import '../../domain/intents/write_storage_intent.dart';
import '../../domain/ports/print_job_registry.dart';
import '../../domain/ports/profile_store_key_resolver.dart';
import '../../domain/ports/webview_platform_port.dart';
import '../datasources/bridge_protocol.dart';
import '../datasources/bridge_runtime.dart';
import '../datasources/capture_feed.dart';
import '../datasources/capture_instrumentation_script.dart';
import '../datasources/capture_session.dart';
import '../datasources/credential_challenge_registry.dart';
import '../datasources/headless_view_pool.dart';
import '../datasources/print_job_manager.dart';
import '../datasources/profile_store_registry.dart';
import '../datasources/injection_content_resolver.dart';
import '../datasources/interception_evaluator.dart';
import '../datasources/javascript_evaluation.dart';
import '../datasources/javascript_result_mapper.dart';
import '../datasources/navigation_scheme_policy.dart';
import '../datasources/web_view_settings_policy.dart';
import '../datasources/webview_event_stream.dart';
import 'webview_content_host.dart';

/// The host-backed platform adapter: one implementation of the port over a
/// [WebViewContentHost].
///
/// It owns lifecycle policy only (live-view tracking, typed refusals, event
/// stream teardown); the engine work belongs to the host (an iframe on Web, a
/// method channel on native platforms). A host that cannot perform an
/// operation answers with a typed failure instead of pretending.
final class HostWebViewAdapter implements WebViewPlatformPort {
  HostWebViewAdapter(
    this._host, {
    HeadlessViewPool? headless,
    InjectionContentResolver? injectionResolver,
    CredentialChallengeRegistry? credentialChallenges,
    DateTime Function()? clock,
    Duration defaultResponseTimeout = const Duration(minutes: 5),
    Timer Function(Duration, void Function())? timerFactory,
  }) : _headless = headless ?? HeadlessViewPool(),
       _injection = injectionResolver ?? InjectionContentResolver(),
       _credentialChallenges =
           credentialChallenges ?? CredentialChallengeRegistry(),
       _clock = clock ?? DateTime.now,
       _responseTimeout = defaultResponseTimeout,
       _timerFactory = timerFactory ?? Timer.new;

  /// Ceiling for one script result, in UTF-8 bytes of its JSON form (FR-017).
  static const int maxJavaScriptResultBytes = 1024 * 1024;

  final WebViewContentHost _host;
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
  final Map<String, BridgeRuntime> _bridges = <String, BridgeRuntime>{};
  final Map<String, BridgeProtocol> _bridgeProtocols =
      <String, BridgeProtocol>{};
  final Map<String, Set<_PendingOperation>> _pending =
      <String, Set<_PendingOperation>>{};
  final Map<String, Map<String, UserScript>> _userScripts =
      <String, Map<String, UserScript>>{};
  final Map<String, String> _settingsById = <String, String>{};
  final Map<String, InterceptionEvaluator> _interceptors =
      <String, InterceptionEvaluator>{};
  final Map<String, String> _notificationPermissions = <String, String>{};
  final Map<String, Set<String>> _pendingPermissionRequests =
      <String, Set<String>>{};
  final Map<String, Set<String>> _deliveredClicks = <String, Set<String>>{};
  final Map<String, Map<String, _PendingEvent>> _pendingEvents =
      <String, Map<String, _PendingEvent>>{};
  final Duration _responseTimeout;
  final Timer Function(Duration, void Function()) _timerFactory;

  /// Challenges waiting for the app's answer, on a [ZfaStore]: auth kinds for
  /// HTTP auth, certificates, trust and SSL, and the passkey requests.
  final CredentialChallengeRegistry _credentialChallenges;

  @override
  String get platform => _host.capabilities.platform;

  @override
  PlatformCapabilities get capabilities => _host.capabilities;

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) =>
      _eventStream(webViewId).stream;

  WebViewEventStream _eventStream(String webViewId) => _events.putIfAbsent(
    webViewId,
    () => WebViewEventStream(
      _host
          .eventsOf(webViewId)
          .map((event) => _acceptEvent(webViewId, event))
          .where((event) => event != null)
          .cast<WebViewEvent>(),
    ),
  );

  /// Filters one engine event for [webViewId] and records the state it implies.
  ///
  /// A passkey request is validated before the app can show anything for it
  /// (FR-003) and remembered as answerable; a permission request is remembered
  /// the same way; a notification click is delivered exactly once (SC-004).
  /// Anything malformed or foreign is dropped.
  WebViewEvent? _acceptEvent(String webViewId, WebViewEvent event) {
    if (_viewIdOf(event) != webViewId) return null;
    switch (event) {
      case PasskeyRequested(:final request):
        if (!_isValidPasskeyRequest(
          requestKind: request.kind,
          relyingParty: request.relyingParty,
          challenge: request.challenge,
          optionsJson: request.optionsJson,
        )) {
          return null;
        }
        _credentialChallenges.track(
          webViewId,
          CredentialChallengeRegistry.passkeyFamily,
          request.requestId,
          CredentialChallengeRegistry.passkeyFamily,
        );
        return event;
      case NotificationPermissionRequested(:final requestId):
        (_pendingPermissionRequests[webViewId] ??= <String>{}).add(requestId);
        return event;
      case NotificationClicked(:final notification):
        final delivered = _deliveredClicks[webViewId] ??= <String>{};
        if (!delivered.add(notification.id)) return null;
        // A notification id is released once it is shown again; the bound
        // keeps one-shot ids from growing for the life of the view.
        if (delivered.length > 128) delivered.remove(delivered.first);
        return event;
      case JavaScriptDialogRequested(:final requestId, :final dialogKind):
        if (requestId.isEmpty) return null;
        if (dialogKind != 'alert' &&
            dialogKind != 'confirm' &&
            dialogKind != 'prompt') {
          return null;
        }
        _rememberEvent(webViewId, requestId, _pendingDialog);
        return event;
      case PermissionRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingPermission);
        return event;
      case WindowRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingWindow);
        return event;
      case FileChooserRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingFileChooser);
        return event;
      case DownloadRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingDownload);
        return event;
      case ContextMenuRequested(:final requestId):
        if (requestId.isEmpty) return null;
        _rememberEvent(webViewId, requestId, _pendingContextMenu);
        return event;
      case ContextMenuEntrySelected(:final entryId):
        if (entryId.isEmpty) return null;
        return event;
      case HttpAuthRequested(:final challengeId, :final host, :final scheme):
        if (host.isEmpty || scheme.isEmpty) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.httpAuth,
        )) {
          return null;
        }
        return event;
      case ClientCertRequested(
        :final challengeId,
        :final protectedSpace,
        :final certificateAuthoritiesJson,
      ):
        if (protectedSpace.isEmpty || !_isJson(certificateAuthoritiesJson)) {
          return null;
        }
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.clientCert,
        )) {
          return null;
        }
        return event;
      case ServerTrustRequested(
        :final challengeId,
        :final protectedSpace,
        :final certificateJson,
      ):
        if (protectedSpace.isEmpty || !_isJson(certificateJson)) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.serverTrust,
        )) {
          return null;
        }
        return event;
      case SslErrorOccurred(
        :final challengeId,
        :final url,
        :final certificateJson,
      ):
        if (url.isEmpty || !_isJson(certificateJson)) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.sslError,
        )) {
          return null;
        }
        return event;
      case SafeBrowsingHitOccurred(
        :final challengeId,
        :final threatenedUrl,
        :final threatType,
      ):
        if (threatenedUrl.isEmpty || threatType.isEmpty) return null;
        if (!_trackChallenge(
          webViewId,
          challengeId,
          _AuthChallengeKind.safeBrowsing,
        )) {
          return null;
        }
        return event;
      default:
        return event;
    }
  }

  static const String _pendingDialog = 'dialog';
  static const String _pendingPermission = 'permission';
  static const String _pendingWindow = 'window';
  static const String _pendingFileChooser = 'fileChooser';
  static const String _pendingDownload = 'download';
  static const String _pendingContextMenu = 'contextMenu';

  /// Remembers [requestId] as answerable and arms its default-answer timer.
  ///
  /// A request the app never answers is answered with the documented default
  /// when [_responseTimeout] elapses, so the page never hangs (FR-002,
  /// SC-002).
  void _rememberEvent(String webViewId, String requestId, String kind) {
    final pending = _pendingEvents[webViewId] ??= <String, _PendingEvent>{};
    // A duplicate request id replaces the entry: disarm the timer it would
    // otherwise leave armed for the full timeout.
    pending[requestId]?.timer?.cancel();
    final entry = _PendingEvent(kind);
    entry.timer = _timerFactory(_responseTimeout, () {
      if (pending[requestId] != entry) return;
      unawaited(_answerDefault(webViewId, requestId, kind));
    });
    pending[requestId] = entry;
  }

  /// Answers [requestId] with the documented default for [kind].
  Future<void> _answerDefault(
    String webViewId,
    String requestId,
    String kind,
  ) async {
    final pending = _pendingEvents[webViewId];
    final entry = pending?[requestId];
    if (entry == null || entry.kind != kind) return;
    entry.timer?.cancel();
    pending!.remove(requestId);
    await _respondDefault(webViewId, requestId, kind);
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
      await _respondDefault(webViewId, requestId, entry.kind);
    }
    _pendingEvents.remove(webViewId);
  }

  /// Sends the documented default answer for one pending request.
  Future<void> _respondDefault(
    String webViewId,
    String requestId,
    String kind,
  ) async {
    switch (kind) {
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
  static bool _isValidPasskeyRequest({
    required String requestKind,
    required String relyingParty,
    required String challenge,
    required String optionsJson,
  }) {
    if (requestKind != 'create' && requestKind != 'get') return false;
    if (relyingParty.isEmpty || challenge.isEmpty) return false;
    return _jsonObjectOf(optionsJson) != null;
  }

  /// The view an event belongs to.
  ///
  /// The union has no shared field, so each leaf is matched explicitly; the
  /// switch is exhaustive and a new leaf is a compile error here.
  static String? _viewIdOf(WebViewEvent event) => switch (event) {
    Created(:final webViewId) => webViewId,
    LoadStarted(:final webViewId) => webViewId,
    ProgressChanged(:final webViewId) => webViewId,
    LoadStopped(:final webViewId) => webViewId,
    LoadFailed(:final webViewId) => webViewId,
    BridgeMessageReceived(:final webViewId) => webViewId,
    NavigationStateChanged(:final webViewId) => webViewId,
    CaptureRecorded(:final webViewId) => webViewId,
    PageTitleChanged(:final webViewId) => webViewId,
    PageUrlChanged(:final webViewId) => webViewId,
    HistoryChanged(:final webViewId) => webViewId,
    WebMessageReceived(:final webViewId) => webViewId,
    PrintJobStateChanged(:final webViewId) => webViewId,
    MediaCaptureStateChanged(:final webViewId) => webViewId,
    PasskeyRequested(:final webViewId) => webViewId,
    NotificationPermissionRequested(:final webViewId) => webViewId,
    NotificationClicked(:final webViewId) => webViewId,
    JavaScriptDialogRequested(:final webViewId) => webViewId,
    ConsoleMessageLogged(:final webViewId) => webViewId,
    HttpErrorReceived(:final webViewId) => webViewId,
    NetworkErrorReceived(:final webViewId) => webViewId,
    ProcessTerminated(:final webViewId) => webViewId,
    ProcessUnresponsive(:final webViewId) => webViewId,
    PermissionRequested(:final webViewId) => webViewId,
    WindowRequested(:final webViewId) => webViewId,
    FileChooserRequested(:final webViewId) => webViewId,
    FullscreenChanged(:final webViewId) => webViewId,
    DownloadRequested(:final webViewId) => webViewId,
    DownloadProgressChanged(:final webViewId) => webViewId,
    ContextMenuRequested(:final webViewId) => webViewId,
    ContextMenuEntrySelected(:final webViewId) => webViewId,
    HttpAuthRequested(:final webViewId) => webViewId,
    ClientCertRequested(:final webViewId) => webViewId,
    ServerTrustRequested(:final webViewId) => webViewId,
    SslErrorOccurred(:final webViewId) => webViewId,
    SafeBrowsingHitOccurred(:final webViewId) => webViewId,
    Disposed(:final webViewId) => webViewId,
  };

  @override
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('createView')) {
      return Result.err(_unsupportedFailure('createView'));
    }
    const policy = WebViewSettingsPolicy();
    final plan = policy.plan(
      intent.settingsJson,
      platform: _host.capabilities.platform,
    );
    if (plan.isErr) return Result.err(plan.errorOrNull!);
    final settings = plan.valueOrNull!;
    final created = await _host.createView(
      initialUrl: intent.initialUrl ?? 'about:blank',
      settingsJson: jsonEncode(settings.appliedSettings),
      profileId: intent.profileId,
    );
    if (created.isErr) return Result.err(created.errorOrNull!);
    final id = created.valueOrNull!;
    if (id.isEmpty) {
      return Result.err(_invalidRequest('createView returned no handle'));
    }
    _live.add(id);
    // The native host emits `created` while this call is still running, so no
    // caller can have subscribed yet: the adapter owns the event.
    _eventStream(id).inject(Created.fromTrusted(webViewId: id));
    // Track only what the host actually received, like the runtime path
    // below: the full effective profile would record ignored/unsupported
    // values, so a repeat of one would compare equal and never be reported.
    _settingsById[id] = jsonEncode(settings.appliedSettings);
    _attachBridge(id, settings.effectiveJson);
    return Result.ok(
      WebViewHandle.fromTrusted(id: id, settingsReport: settings.toReport()),
    );
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('createHeadlessView')) {
      return Result.err(_unsupportedFailure('createHeadlessView'));
    }
    final cap = intent.maxLiveInstances;
    if (cap != null && _headless.liveCount == 0) {
      if (cap < 1) {
        return Result.err(
          AppFailure.unexpected(
            message: 'maxLiveInstances must be at least 1',
            code: 'webview.invalidRequest',
          ),
        );
      }
      _headless.maxLiveInstances = cap;
    }
    final created = await createView(
      CreateWebViewIntent(
        profileId: intent.profileId,
        initialUrl: intent.initialUrl,
        settingsJson: intent.settingsJson,
      ),
      requestId: requestId,
      context: context,
    );
    if (created.isErr) return created;
    final id = created.valueOrNull!.id;
    _headless.acquire(
      id,
      context: context,
      onAbandoned: (abandoned) => unawaited(_disposeView(abandoned)),
    );
    return created;
  }

  /// The live/queued state of headless view [id], or null when it is not one.
  HeadlessViewState? headlessStateOf(String id) => _headless.stateOf(id);

  /// Ids of headless views promoted from the queue to a live slot (FR-007).
  ///
  /// The owner of a queued view listens here to learn that a slot freed
  /// instead of polling [headlessStateOf].
  Stream<String> get headlessResumed => _headless.resumed;

  @override
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('disposeView')) {
      return Future.value(Result.err(_unsupportedFailure('disposeView')));
    }
    return _disposeView(intent.webViewId);
  }

  Future<Result<WebViewHandle, AppFailure>> _disposeView(String id) async {
    if (!_live.remove(id)) {
      // Idempotent: a second dispose is a no-op success (FR-007).
      return Result.ok(WebViewHandle.fromTrusted(id: id));
    }
    _settlePending(id);
    await _answerPendingEvents(id);
    await _answerPendingAuthChallenges(id);
    _headless.release(id);
    _userScripts.remove(id);
    _settingsById.remove(id);
    _interceptors.remove(id);
    _bridgeProtocols.remove(id);
    _scriptGroups.remove(id);
    _messageChannels.remove(id);
    _notificationPermissions.remove(id);
    _credentialChallenges.clearFamily(
      id,
      CredentialChallengeRegistry.passkeyFamily,
    );
    _pendingPermissionRequests.remove(id);
    _deliveredClicks.remove(id);
    await _bridges.remove(id)?.dispose();
    final result = await _host.disposeView(id);
    await _events.remove(id)?.dispose();
    await _captureFeeds.remove(id)?.stop();
    _captureSessions.remove(id)?.stop();
    return result.isErr
        ? Result.err(result.errorOrNull!)
        : Result.ok(WebViewHandle.fromTrusted(id: id));
  }

  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (intent.loadType == 'html' || intent.loadType == 'htmlString') {
      final html = intent.html;
      if (html == null || html.isEmpty || intent.uri != null) {
        return Future.value(
          Result.err(
            _invalidRequest('an html request requires html and no URI'),
          ),
        );
      }
      final baseUri = Uri.tryParse(intent.baseUri ?? '');
      if (intent.baseUri != null && baseUri == null) {
        return Future.value(
          Result.err(_invalidRequest('baseUri is not a URI')),
        );
      }
      return _guard(
        'loadRequest',
        intent.webViewId,
        () => _host
            .loadHtml(intent.webViewId, html, baseUri: baseUri)
            .then((result) => _thenRead(intent.webViewId, result)),
      );
    }
    if (intent.html != null) {
      return Future.value(
        Result.err(_invalidRequest('only an html request carries html')),
      );
    }
    final parsedUri = Uri.tryParse(intent.uri ?? '');
    if (parsedUri == null) {
      return Future.value(Result.err(_invalidRequest('uri is not a URI')));
    }
    var uri = parsedUri;
    final evaluator = _interceptors[intent.webViewId];
    if (evaluator != null && evaluator.enabled) {
      switch (evaluator.evaluate(uri)) {
        case Block():
          return Future.value(
            Result.err(
              AppFailure.policyDenied(
                message: 'Blocked by an interception rule',
                code: 'webview.blocked',
              ),
            ),
          );
        case Redirect(uri: final redirectUri):
          // Validated when the rules were installed.
          uri = Uri.parse(redirectUri);
        case Allow():
          break;
      }
    }
    if (intent.loadType == 'remote' &&
        (!uri.hasAuthority ||
            !(uri.isScheme('http') || uri.isScheme('https')))) {
      return Future.value(
        Result.err(
          _invalidRequest('a remote request requires an absolute http(s) URI'),
        ),
      );
    }
    final allowed = const NavigationSchemePolicy().check(uri);
    if (allowed.isErr) return Future.value(Result.err(allowed.errorOrNull!));
    final method = intent.method.toLowerCase();
    if (method == 'post' && (intent.body == null || intent.body!.isEmpty)) {
      return Future.value(
        Result.err(_invalidRequest('a POST requires a body')),
      );
    }
    if (method != 'post' && intent.body != null && intent.body!.isNotEmpty) {
      return Future.value(
        Result.err(_invalidRequest('only a POST carries a body')),
      );
    }
    return _guard(
      'loadRequest',
      intent.webViewId,
      () => _host
          .navigate(intent.webViewId, uri)
          .then((result) => _thenRead(intent.webViewId, result)),
    );
  }

  @override
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'reload',
    intent.webViewId,
    () => _host
        .reload(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  @override
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'stopLoading',
    intent.webViewId,
    () => _host
        .stop(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  @override
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'goBack',
    intent.webViewId,
    () => _host
        .goBack(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  @override
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'goForward',
    intent.webViewId,
    () => _host
        .goForward(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard('readNavigationState', intent.webViewId, () async {
    final state = await _host.readNavigationState(intent.webViewId);
    if (state.isErr) return Result.err(state.errorOrNull!);
    final value = state.valueOrNull!;
    if (value.progress < 0 || value.progress > 1) {
      return Result.err(_invalidRequest('progress must be within 0..1'));
    }
    return Result.ok(value);
  });

  @override
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'goToHistoryEntry',
    intent.webViewId,
    () => _host
        .goToHistoryEntry(intent.webViewId, intent.index)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  @override
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('readWebHistory', intent.webViewId, () async {
    final result = await _host.readWebHistory(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_historyFrom(result.valueOrNull));
  });

  @override
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _guard(
    'reloadFromOrigin',
    intent.webViewId,
    () => _host
        .reloadFromOrigin(intent.webViewId)
        .then((result) => _thenRead(intent.webViewId, result)),
  );

  @override
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('readPageInfo', intent.webViewId, () async {
    final result = await _host.readPageInfo(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_pageInfoFrom(result.valueOrNull));
  });

  @override
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('readEffectiveSettings', intent.webViewId, () async {
    final result = await _host.readEffectiveSettings(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return _effectiveFrom(result.valueOrNull);
  });

  /// Decodes a raw effective-settings reply into its typed halves.
  ///
  /// The halves are decoded independently and every failure is returned typed,
  /// naming the half and the offending field paths: a host that reports
  /// defaults stays distinguishable from a host reply that does not decode.
  Result<EffectiveSettings, AppFailure> _effectiveFrom(Object? raw) {
    if (raw is! Map) {
      return Result.err(
        _platformFailure(
          'readEffectiveSettings',
          'answered with a ${raw.runtimeType}, not a map',
        ),
      );
    }
    final map = raw.cast<Object?, Object?>();
    final settings = _settingsFrom(map['settings']);
    if (settings.isErr) return Result.err(settings.errorOrNull!);
    final report = _reportFrom(map['report']);
    if (report.isErr) return Result.err(report.errorOrNull!);
    return Result.ok(
      EffectiveSettings.fromTrusted(
        settings: settings.valueOrNull!,
        report: report.valueOrNull!,
      ),
    );
  }

  Result<WebViewSettings, AppFailure> _settingsFrom(Object? raw) {
    if (raw is! Map) {
      return Result.err(
        _platformFailure('readEffectiveSettings', 'reported no settings map'),
      );
    }
    return WebViewSettings.fromWire(
      raw.cast<String, Object?>(),
      mode: ZorphyWireMode.tolerant,
    ).fold<Result<WebViewSettings, AppFailure>>(
      Result.ok,
      (error) => Result.err(
        _platformFailure(
          'readEffectiveSettings',
          'reported settings that do not decode '
              '(${error.violations.map((violation) => violation.path).join(', ')})',
        ),
      ),
    );
  }

  Result<SettingsReport, AppFailure> _reportFrom(Object? raw) {
    if (raw is! Map) {
      return Result.err(
        _platformFailure('readEffectiveSettings', 'reported no report map'),
      );
    }
    return SettingsReport.fromWire(
      raw.cast<String, Object?>(),
      mode: ZorphyWireMode.tolerant,
    ).fold<Result<SettingsReport, AppFailure>>(
      Result.ok,
      (error) => Result.err(
        _platformFailure(
          'readEffectiveSettings',
          'reported a report that does not decode '
              '(${error.violations.map((violation) => violation.path).join(', ')})',
        ),
      ),
    );
  }

  AppFailure _platformFailure(String operation, String detail) =>
      AppFailure.unexpected(
        message: '$operation $detail',
        code: 'webview.platformFailure',
      );

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  ) async {
    if (!capabilities.supportedOperations.contains('respondToPasskey')) {
      return Result.err(_unsupportedFailure('respondToPasskey'));
    }
    if (!_live.contains(webViewId)) return Result.err(_disposedFailure());
    if (requestId.isEmpty ||
        !_credentialChallenges.contains(
          webViewId,
          CredentialChallengeRegistry.passkeyFamily,
          requestId,
        )) {
      return Result.err(_invalidRequest('Unknown passkey request'));
    }
    final Map<String, Object?> encoded;
    switch (result) {
      case PasskeyCredential(:final credentialJson):
        if (_jsonObjectOf(credentialJson) == null) {
          return Result.err(
            _invalidRequest('The passkey credential is not a JSON object'),
          );
        }
        encoded = <String, Object?>{
          'status': 'credential',
          'credentialJson': credentialJson,
        };
      case PasskeyCancelled():
        encoded = <String, Object?>{'status': 'cancelled'};
      case PasskeyFailed(:final code, :final message):
        if (code.isEmpty) {
          return Result.err(_invalidRequest('The passkey failure has no code'));
        }
        encoded = <String, Object?>{
          'status': 'failed',
          'code': code,
          'message': message,
        };
    }
    final sent = await _host.respondToPasskey(webViewId, requestId, encoded);
    if (sent.isOk) {
      _credentialChallenges.remove(
        webViewId,
        CredentialChallengeRegistry.passkeyFamily,
        requestId,
      );
    }
    return sent;
  }

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  ) async {
    if (!capabilities.supportedOperations.contains(
      'respondToNotificationPermission',
    )) {
      return Result.err(_unsupportedFailure('respondToNotificationPermission'));
    }
    if (!_live.contains(webViewId)) return Result.err(_disposedFailure());
    final pending = _pendingPermissionRequests[webViewId];
    if (requestId.isEmpty || pending == null || !pending.contains(requestId)) {
      return Result.err(_invalidRequest('Unknown notification request'));
    }
    final status = switch (permission) {
      NotificationGranted() => 'granted',
      NotificationDenied() => 'denied',
      NotificationDefault() => 'default',
    };
    final sent = await _host.respondToNotificationPermission(
      webViewId,
      requestId,
      status,
    );
    if (sent.isErr) return sent;
    pending.remove(requestId);
    // The decision persists for the session (SC-003), recorded only once the
    // host confirmed it.
    _notificationPermissions[webViewId] = status;
    return sent;
  }

  /// Answers one pending request of [webViewId] exactly once (FR-013).
  Future<Result<void, AppFailure>> _respondToEvent(
    String webViewId,
    String requestId,
    String capability,
    String kind,
    Future<Result<void, AppFailure>> Function() send,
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

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToJavaScriptDialog',
    _pendingDialog,
    () => _host.respondToJavaScriptDialog(webViewId, requestId, response),
  );

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToPermission',
    _pendingPermission,
    () => _host.respondToPermission(webViewId, requestId, granted),
  );

  @override
  Future<Result<void, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToWindow',
    _pendingWindow,
    () => _host.respondToWindow(webViewId, requestId, allow),
  );

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToFileChooser',
    _pendingFileChooser,
    () => _host.respondToFileChooser(webViewId, requestId, paths),
  );

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  }) {
    return _respondToEvent(
      webViewId,
      requestId,
      'respondToDownload',
      _pendingDownload,
      () {
        if (destinationPath != null && destinationPath.isEmpty) {
          return Future.value(
            Result.err(
              _invalidRequest('A download destination cannot be empty'),
            ),
          );
        }
        return _host.respondToDownload(
          webViewId,
          requestId,
          allow,
          allow ? destinationPath : null,
        );
      },
    );
  }

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _respondToEvent(
    webViewId,
    requestId,
    'respondToContextMenu',
    _pendingContextMenu,
    () => _host.respondToContextMenu(webViewId, requestId),
  );

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _run('addContentBlockerRules', webViewId, () async {
    for (final rule in rules) {
      if (rule.identifier.isEmpty) {
        return Result.err(
          _invalidRequest('A content blocker rule needs an identifier'),
        );
      }
    }
    final result = await _host.addContentBlockerRules(webViewId, rules);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => _run('removeContentBlockerRules', webViewId, () async {
    if (identifiers.any((identifier) => identifier.isEmpty)) {
      return Result.err(
        _invalidRequest('A content blocker identifier cannot be empty'),
      );
    }
    final result = await _host.removeContentBlockerRules(
      webViewId,
      identifiers,
    );
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  ) => _run('respondToAuthChallenge', webViewId, () async {
    if (challengeId.isEmpty) {
      return Result.err(_invalidRequest('A challenge id is required'));
    }
    final kindName = _credentialChallenges.kindOf(
      webViewId,
      CredentialChallengeRegistry.authFamily,
      challengeId,
    );
    if (kindName == null) return Result.err(_staleChallengeFailure());
    final kind = _AuthChallengeKind.values.asNameMap()[kindName];
    if (kind == null) return Result.err(_staleChallengeFailure());
    final encoded = _encodeAuthResponse(kind, response);
    if (encoded == null) {
      return Result.err(
        _invalidRequest('The response does not answer challenge $challengeId'),
      );
    }
    final sent = await _host.respondToAuthChallenge(
      webViewId,
      challengeId,
      encoded,
    );
    if (sent.isOk) {
      _credentialChallenges.remove(
        webViewId,
        CredentialChallengeRegistry.authFamily,
        challengeId,
      );
    }
    return sent;
  });

  /// The wire form of [response] for a [kind] challenge.
  ///
  /// Null when [response] does not belong to that challenge kind or omits a
  /// field the host needs (FR-002, FR-004..FR-007). Credentials are carried
  /// only here, on the command path, never in an event or a failure (FR-011).
  static Map<String, Object?>? _encodeAuthResponse(
    _AuthChallengeKind kind,
    AuthChallengeResponse response,
  ) {
    switch (kind) {
      case _AuthChallengeKind.httpAuth:
        switch (response) {
          case HttpAuthProvided(:final username, :final password):
            if (username.isEmpty) return null;
            return <String, Object?>{
              'kind': 'httpAuth',
              'status': 'provided',
              'username': username,
              'password': password,
            };
          case HttpAuthCancelled():
            return <String, Object?>{'kind': 'httpAuth', 'status': 'cancelled'};
          default:
            return null;
        }
      case _AuthChallengeKind.clientCert:
        switch (response) {
          case ClientCertProvided(:final certificateChainJson, :final keyJson):
            if (!_isJson(certificateChainJson)) return null;
            if (keyJson != null && keyJson.isEmpty) return null;
            return <String, Object?>{
              'kind': 'clientCert',
              'status': 'provided',
              'certificateChainJson': certificateChainJson,
              'keyJson': ?keyJson,
            };
          case ClientCertCancelled():
            return <String, Object?>{
              'kind': 'clientCert',
              'status': 'cancelled',
            };
          default:
            return null;
        }
      case _AuthChallengeKind.serverTrust:
        switch (response) {
          case ServerTrustAccepted():
            return <String, Object?>{
              'kind': 'serverTrust',
              'status': 'accepted',
            };
          case ServerTrustRejected():
            return <String, Object?>{
              'kind': 'serverTrust',
              'status': 'rejected',
            };
          default:
            return null;
        }
      case _AuthChallengeKind.sslError:
        switch (response) {
          case SslErrorProceeded():
            return <String, Object?>{'kind': 'sslError', 'status': 'proceeded'};
          case SslErrorCancelled():
            return <String, Object?>{'kind': 'sslError', 'status': 'cancelled'};
          default:
            return null;
        }
      case _AuthChallengeKind.safeBrowsing:
        switch (response) {
          case SafeBrowsingAllowed():
            return <String, Object?>{
              'kind': 'safeBrowsing',
              'status': 'allowed',
            };
          case SafeBrowsingBlocked():
            return <String, Object?>{
              'kind': 'safeBrowsing',
              'status': 'blocked',
            };
          default:
            return null;
        }
    }
  }

  /// The secure answer to an unanswered challenge: cancel or block (FR-008).
  static const Map<_AuthChallengeKind, Map<String, Object?>> _secureDefaults =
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

  AppFailure _staleChallengeFailure() => AppFailure.conflict(
    message: 'The challenge is stale or already answered',
    code: 'webview.staleChallenge',
  );

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) {
    if (!_supports('showNotification')) {
      return Future.value(Result.err(_unsupportedFailure('showNotification')));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Future.value(Result.err(problem));
    if (notification.title.isEmpty) {
      return Future.value(
        Result.err(_invalidRequest('A notification needs a title')),
      );
    }
    final permission = _notificationPermissions[webViewId] ?? 'default';
    if (permission != 'granted') {
      return Future.value(
        Result.err(
          AppFailure.policyDenied(
            message: 'Notification permission is $permission',
            code: 'webview.notificationDenied',
          ),
        ),
      );
    }
    return _host.showNotification(webViewId, notification).then((shown) {
      // Shown again means clickable again: release the click dedupe id.
      if (shown.isOk) _deliveredClicks[webViewId]?.remove(notification.id);
      return shown;
    });
  }

  /// Parses [raw] as a JSON object, or null when it is anything else.
  static Map<String, Object?>? _jsonObjectOf(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) return decoded.cast<String, Object?>();
    } on FormatException {
      return null;
    }
    return null;
  }

  /// Decodes a raw host history map, degrading to an empty history.
  WebHistory _historyFrom(Object? raw) {
    if (raw is! Map) {
      return WebHistory.fromTrusted(currentIndex: -1, entries: const []);
    }
    final map = raw.cast<Object?, Object?>();
    final entries = <WebHistoryEntry>[];
    final rawEntries = map['entries'];
    if (rawEntries is List) {
      for (var position = 0; position < rawEntries.length; position++) {
        final item = rawEntries[position];
        if (item is! Map) continue;
        final entry = item.cast<Object?, Object?>();
        final index = entry['index'];
        final url = entry['url'];
        entries.add(
          WebHistoryEntry.fromTrusted(
            index: index is num ? index.toInt() : position,
            url: url is String ? Uri.tryParse(url) : null,
            title: entry['title'] as String?,
            isCurrent: entry['isCurrent'] == true,
          ),
        );
      }
    }
    final current = map['currentIndex'];
    return WebHistory.fromTrusted(
      currentIndex: current is num
          ? current.toInt()
          : (entries.isEmpty ? -1 : 0),
      entries: entries,
    );
  }

  /// Decodes a raw host page snapshot, degrading to documented defaults.
  PageInfo _pageInfoFrom(Object? raw) {
    Uri? uri(Object? value) => value is String ? Uri.tryParse(value) : null;
    if (raw is! Map) {
      return PageInfo.fromTrusted(
        url: null,
        originalUrl: null,
        title: null,
        progress: 0,
        isLoading: false,
        hasOnlySecureContent: false,
      );
    }
    final map = raw.cast<Object?, Object?>();
    final progress = map['progress'];
    return PageInfo.fromTrusted(
      url: uri(map['url']),
      originalUrl: uri(map['originalUrl']),
      title: map['title'] as String?,
      progress: progress is num ? progress.toDouble().clamp(0, 1) : 0,
      isLoading: map['isLoading'] == true,
      hasOnlySecureContent: map['hasOnlySecureContent'] == true,
    );
  }

  @override
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('evaluateJavaScript', intent.webViewId, () async {
      final result = await _host.evaluateJavaScript(
        intent.webViewId,
        intent.script,
      );
      if (result.isErr) {
        final failure = result.errorOrNull!;
        if (failure.code == 'webview.javascriptException') {
          return Result.ok(
            JavaScriptException.fromTrusted(
              message: failure.message,
              stack: null,
            ),
          );
        }
        return Result.err(failure);
      }
      final value = result.valueOrNull;
      final size = _jsonSize(value);
      if (size != null && size > maxJavaScriptResultBytes) {
        return Result.err(
          AppFailure.boundaryViolation(
            message:
                'The script result exceeds $maxJavaScriptResultBytes bytes',
            violations: const [],
            code: 'webview.resultTooLarge',
          ),
        );
      }
      return Result.ok(mapJavaScriptResult(value));
    });
  }

  @override
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('setCookie', intent.webViewId, () async {
    final invalid = _validateCookie(intent);
    if (invalid != null) return Result.err(invalid);
    final result = await _host.setCookie(intent.webViewId, {
      'name': intent.name,
      'value': intent.value,
      'domain': intent.domain,
      'path': intent.path,
      'expiresAt': intent.expiresAt,
      'secure': intent.secure,
      'httpOnly': intent.httpOnly,
      'sameSite': intent.sameSite,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    final expiresAt = intent.expiresAt;
    return Result.ok(
      Cookie.fromTrusted(
        name: intent.name,
        value: intent.value,
        domain: intent.domain,
        path: intent.path,
        expiresAt: expiresAt == null ? null : DateTime.tryParse(expiresAt),
        secure: intent.secure,
        httpOnly: intent.httpOnly,
        sameSite: _sameSitePolicy(intent.sameSite),
      ),
    );
  });

  @override
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    final url = Uri.tryParse(intent.url);
    if (url == null || !url.hasScheme || url.host.isEmpty) {
      return Result.err(
        AppFailure.unexpected(
          message: 'url is not a valid URI',
          code: 'webview.invalidRequest',
        ),
      );
    }
    return _run('readCookies', intent.webViewId, () async {
      final result = await _host.readCookies(intent.webViewId, url);
      if (result.isErr) return Result.err(result.errorOrNull!);
      final raw = result.valueOrNull;
      final entries = raw is List ? raw : const <Object?>[];
      return Result.ok(
        CookieCollection.fromTrusted(
          cookies: [
            for (final entry in entries)
              if (entry is Map) _cookieFromNative(entry),
          ].where((cookie) => !_isExpired(cookie)).toList(),
        ),
      );
    });
  }

  /// Whether [cookie]'s expiry is at or before the current clock (FR-004).
  bool _isExpired(Cookie cookie) {
    final expiresAt = cookie.expiresAt;
    return expiresAt != null && !expiresAt.isAfter(_clock());
  }

  /// The typed refusal for an invalid [SetCookieIntent], or null when valid.
  ///
  /// Validation happens before the platform is called, so a bad cookie is
  /// never partially written (FR-014).
  AppFailure? _validateCookie(SetCookieIntent intent) {
    if (intent.name.isEmpty) {
      return _invalidRequest('Cookie name must not be empty');
    }
    if (intent.domain.isEmpty) {
      return _invalidRequest('Cookie domain must not be empty');
    }
    if (!intent.path.startsWith('/')) {
      return _invalidRequest('Cookie path must start with /');
    }
    final expiresAt = intent.expiresAt;
    if (expiresAt != null && DateTime.tryParse(expiresAt) == null) {
      return _invalidRequest('Cookie expiry is not an ISO-8601 date');
    }
    if (intent.sameSite.toLowerCase() == 'none' && !intent.secure) {
      return _invalidRequest('SameSite=None requires Secure');
    }
    return null;
  }

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) async {
    if (!_supports('clearCookies')) {
      return Result.err(_unsupportedFailure('clearCookies'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return _host.clearCookies(webViewId);
  }

  Cookie _cookieFromNative(Map<Object?, Object?> map) => Cookie.fromTrusted(
    name: map['name'] as String? ?? '',
    value: map['value'] as String? ?? '',
    domain: map['domain'] as String? ?? '',
    path: map['path'] as String? ?? '/',
    expiresAt: DateTime.tryParse(map['expiresAt'] as String? ?? ''),
    secure: map['secure'] == true,
    httpOnly: map['httpOnly'] == true,
    sameSite: _sameSitePolicy(map['sameSite'] as String? ?? ''),
  );

  static SameSitePolicy _sameSitePolicy(String raw) =>
      switch (raw.toLowerCase()) {
        'none' => const NonePolicy(),
        'lax' => const LaxPolicy(),
        'strict' => const StrictPolicy(),
        _ => const UnspecifiedPolicy(),
      };

  @override
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('deleteCookie')) {
      return Result.err(_unsupportedFailure('deleteCookie'));
    }
    final problem = _unavailableFailure(intent.webViewId);
    if (problem != null) return Result.err(problem);
    if (intent.name.isEmpty) {
      return Result.err(_invalidRequest('Cookie name must not be empty'));
    }
    final result = await _host.deleteCookie(
      intent.webViewId,
      intent.name,
      intent.domain,
      intent.path,
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(WebViewHandle.fromTrusted(id: intent.webViewId));
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('writeStorage', intent.webViewId, () async {
      final origin = await _checkOrigin(intent.webViewId, intent.origin);
      if (origin.isErr) return Result.err(origin.errorOrNull!);
      final area = intent.area;
      if (area != 'local' && area != 'session') {
        return Result.err(
          AppFailure.unexpected(
            message: 'Unknown storage area $area',
            code: 'webview.invalidRequest',
          ),
        );
      }
      final Map<String, String> entries;
      try {
        final decoded = jsonDecode(intent.entriesJson);
        if (decoded is! Map) {
          return Result.err(_invalidStoragePayload());
        }
        entries = <String, String>{
          for (final entry in decoded.entries)
            '${entry.key}': entry.value is String
                ? entry.value as String
                : '${entry.value}',
        };
      } on FormatException {
        return Result.err(_invalidStoragePayload());
      }
      final result = await _host.writeStorage(intent.webViewId, area, entries);
      if (result.isErr) return Result.err(result.errorOrNull!);
      return Result.ok(
        StorageSnapshot.fromTrusted(area: area, entries: entries),
      );
    });
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('readStorage', intent.webViewId, () async {
      final origin = await _checkOrigin(intent.webViewId, intent.origin);
      if (origin.isErr) return Result.err(origin.errorOrNull!);
      final area = intent.area;
      if (area != 'local' && area != 'session') {
        return Result.err(
          AppFailure.unexpected(
            message: 'Unknown storage area $area',
            code: 'webview.invalidRequest',
          ),
        );
      }
      final result = await _host.readStorage(intent.webViewId, area);
      if (result.isErr) return Result.err(result.errorOrNull!);
      final raw = result.valueOrNull;
      try {
        final decoded = raw is String ? jsonDecode(raw) : raw;
        final entries = <String, String>{};
        if (decoded is Map) {
          for (final entry in decoded.entries) {
            entries['${entry.key}'] = '${entry.value}';
          }
        }
        return Result.ok(
          StorageSnapshot.fromTrusted(area: area, entries: entries),
        );
      } on FormatException {
        return Result.err(_invalidStoragePayload());
      }
    });
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('clearStorage', intent.webViewId, () async {
      final origin = await _checkOrigin(intent.webViewId, intent.origin);
      if (origin.isErr) return Result.err(origin.errorOrNull!);
      final area = intent.area;
      if (area != 'local' && area != 'session') {
        return Result.err(
          AppFailure.unexpected(
            message: 'Unknown storage area $area',
            code: 'webview.invalidRequest',
          ),
        );
      }
      final result = await _host.clearStorage(intent.webViewId, area);
      if (result.isErr) return Result.err(result.errorOrNull!);
      return Result.ok(
        StorageSnapshot.fromTrusted(
          area: area,
          entries: const <String, String>{},
        ),
      );
    });
  }

  @override
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  }) async {
    if (!_supports('listStorageOrigins')) {
      return Result.err(_unsupportedFailure('listStorageOrigins'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (area != null && !_storageAreas.contains(area)) {
      return Result.err(_invalidRequest('Unknown storage area $area'));
    }
    final result = await _host.listStorageOrigins(webViewId, area);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final raw = result.valueOrNull;
    final origins = <String>{};
    if (raw is List) {
      for (final entry in raw) {
        final origin = entry is String ? _normalizedOrigin(entry) : null;
        if (origin != null) origins.add(origin);
      }
    }
    return Result.ok(origins.toList()..sort());
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) async {
    if (!_supports('readOriginStorage')) {
      return Result.err(_unsupportedFailure('readOriginStorage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (!_storageAreas.contains(area)) {
      return Result.err(_invalidRequest('Unknown storage area $area'));
    }
    final normalized = _normalizedOrigin(origin);
    if (normalized == null) {
      return Result.err(_invalidRequest('Origin must be scheme://host[:port]'));
    }
    final result = await _host.readOriginStorage(webViewId, normalized, area);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final raw = result.valueOrNull;
    try {
      final decoded = raw is String ? jsonDecode(raw) : raw;
      final entries = <String, String>{};
      if (decoded is Map) {
        for (final entry in decoded.entries) {
          entries['${entry.key}'] = '${entry.value}';
        }
      }
      return Result.ok(
        StorageSnapshot.fromTrusted(area: area, entries: entries),
      );
    } on FormatException {
      return Result.err(_invalidStoragePayload());
    }
  }

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  }) async {
    if (!_supports('deleteOriginStorage')) {
      return Result.err(_unsupportedFailure('deleteOriginStorage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (area != null && !_storageAreas.contains(area)) {
      return Result.err(_invalidRequest('Unknown storage area $area'));
    }
    final normalized = _normalizedOrigin(origin);
    if (normalized == null) {
      return Result.err(_invalidRequest('Origin must be scheme://host[:port]'));
    }
    return _host.deleteOriginStorage(webViewId, normalized, area);
  }

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) async {
    if (!_supports('deleteAllStorage')) {
      return Result.err(_unsupportedFailure('deleteAllStorage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return _host.deleteAllStorage(webViewId);
  }

  static const Set<String> _storageAreas = {'local', 'session'};

  /// The canonical `scheme://host[:port]` form of [origin], or null when
  /// [origin] is not a bare origin.
  static String? _normalizedOrigin(String origin) {
    final uri = Uri.tryParse(origin);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    if (uri.hasQuery || uri.hasFragment) return null;
    if (uri.userInfo.isNotEmpty) return null;
    if (uri.path.isNotEmpty && uri.path != '/') return null;
    final port = uri.hasPort ? ':${uri.port}' : '';
    return '${uri.scheme}://${uri.host}$port';
  }

  AppFailure _invalidStoragePayload() => AppFailure.unexpected(
    message: 'entriesJson is not a JSON object',
    code: 'webview.invalidRequest',
  );

  AppFailure _invalidRequest(String message) =>
      AppFailure.unexpected(message: message, code: 'webview.invalidRequest');

  /// Refuses a storage operation whose caller names a different origin than
  /// the one the view is on (FR-022).
  Future<Result<void, AppFailure>> _checkOrigin(
    String webViewId,
    String? expected,
  ) async {
    if (expected == null) return Result.ok(null);
    final state = await _host.readNavigationState(webViewId);
    if (state.isErr) return Result.err(state.errorOrNull!);
    final url = state.valueOrNull?.url;
    final origin = url == null ? null : '${url.scheme}://${url.authority}';
    if (origin == expected) return Result.ok(null);
    return Result.err(
      AppFailure.policyDenied(
        message: 'The page origin $origin is not $expected',
        code: 'webview.originMismatch',
      ),
    );
  }

  /// The UTF-8 size of [value]'s JSON form, or null when it is not encodable.
  static int? _jsonSize(Object? value) {
    try {
      return utf8.encode(jsonEncode(value)).length;
    } on Object {
      return null;
    }
  }

  /// Serves the page bridge for [id] when the resolved settings enable it.
  void _attachBridge(String id, String settingsJson) {
    final settings = (jsonDecode(settingsJson) as Map).cast<String, Object?>();
    if (settings['bridgeEnabled'] != true) return;
    final origins = (settings['bridgeAllowedOrigins'] as List? ?? const [])
        .whereType<String>()
        .toList(growable: false);
    final protocol = BridgeProtocol(allowedOrigins: origins);
    _bridgeProtocols[id] = protocol;
    _bridges[id] = BridgeRuntime(host: _host, webViewId: id, protocol: protocol)
      ..attach();
  }

  @override
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    final webViewId = intent.webViewId;
    if (!_supports('startCapture')) {
      return Result.err(_unsupportedFailure('startCapture'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    // The capture instrumentation posts through the page bridge
    // (window.zuraffaWebview.callHandler); without it the script would install
    // and silently record nothing.
    if (!_bridgeProtocols.containsKey(webViewId)) {
      return Result.err(
        AppFailure.policyDenied(
          message:
              'Capture posts through the page bridge; enable bridgeEnabled',
          code: 'webview.bridgeDisabled',
        ),
      );
    }
    final session = _captureSessions.putIfAbsent(
      webViewId,
      () => CaptureSession(
        webViewId: webViewId,
        capacity: intent.capacity ?? 200,
        bodyByteLimit: intent.bodyByteLimit ?? 512 * 1024,
      ),
    )..start();
    _captureFeeds
        .putIfAbsent(
          webViewId,
          () =>
              CaptureFeed(host: _host, webViewId: webViewId, session: session),
        )
        .start();
    await _host.evaluateJavaScript(webViewId, captureInstrumentationScript);
    return Result.ok(CaptureLog.fromTrusted(exchanges: session.read()));
  }

  @override
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('stopCapture')) {
      return Result.err(_unsupportedFailure('stopCapture'));
    }
    await _captureFeeds.remove(intent.webViewId)?.stop();
    final session = _captureSessions.remove(intent.webViewId);
    final log = session == null
        ? CaptureLog.fromTrusted(exchanges: const [])
        : CaptureLog.fromTrusted(exchanges: session.read());
    session?.stop();
    return Result.ok(log);
  }

  @override
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('readCapturedExchanges')) {
      return Future.value(
        Result.err(_unsupportedFailure('readCapturedExchanges')),
      );
    }
    final session = _captureSessions[intent.webViewId];
    return Future.value(
      Result.ok(
        CaptureLog.fromTrusted(
          exchanges: session?.read(limit: intent.limit) ?? const [],
        ),
      ),
    );
  }

  @override
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  ) async {
    if (!_supports('setInterceptionRules')) {
      return Result.err(_unsupportedFailure('setInterceptionRules'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final ids = <String>{};
    for (final rule in rules) {
      if (!ids.add(rule.id)) {
        return Result.err(
          AppFailure.conflict(
            message: 'Duplicate interception rule ${rule.id}',
            code: 'webview.conflict',
          ),
        );
      }
      final action = rule.action;
      if (action is Redirect && Uri.tryParse(action.uri) == null) {
        return Result.err(
          _invalidRequest('a redirect rule has an invalid URI'),
        );
      }
    }
    _interceptors[webViewId] = InterceptionEvaluator(
      rules: rules,
      enabled: rules.isNotEmpty,
    );
    return Result.ok(null);
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    return _run('applySettings', intent.webViewId, () async {
      const policy = WebViewSettingsPolicy();
      final previous = _settingsById[intent.webViewId] ?? '{}';
      final plan = policy.plan(
        intent.settingsJson,
        platform: _host.capabilities.platform,
        previousJson: previous,
      );
      if (plan.isErr) return Result.err(plan.errorOrNull!);
      final settings = plan.valueOrNull!;
      if (settings.appliedSettings.isNotEmpty) {
        final applied = await _host.applySettings(
          intent.webViewId,
          jsonEncode(settings.appliedSettings),
        );
        if (applied.isErr) return Result.err(applied.errorOrNull!);
      }
      // Track only what the host actually received: merge the applied values
      // onto the previous profile. Storing the full effective profile would
      // record ignored/unsupported changes the host never applied, so a repeat
      // of one would look unchanged and stop being reported as ignored.
      final tracked = <String, Object?>{
        ...(jsonDecode(previous) as Map).cast<String, Object?>(),
        ...settings.appliedSettings,
      };
      _settingsById[intent.webViewId] = jsonEncode(tracked);
      return Result.ok(
        WebViewHandle.fromTrusted(
          id: intent.webViewId,
          settingsReport: settings.toReport(),
        ),
      );
    });
  }

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    if (!_supports('addUserScript')) {
      return Result.err(_unsupportedFailure('addUserScript'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (script.source.trim().isEmpty) {
      return Result.err(_invalidRequest('a user script needs a source'));
    }
    final registry = _userScripts[webViewId] ??= <String, UserScript>{};
    if (registry.containsKey(script.id)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A script with id ${script.id} is already injected',
          code: 'webview.conflict',
        ),
      );
    }
    registry[script.id] = script;
    return _host.addUserScript(webViewId, script);
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    if (!_supports('removeUserScript')) {
      return Result.err(_unsupportedFailure('removeUserScript'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    _userScripts[webViewId]?.remove(scriptId);
    return _host.removeUserScript(webViewId, scriptId);
  }

  @override
  Future<Result<List<UserScript>, AppFailure>> userScripts(
    String webViewId,
  ) async {
    if (!_supports('userScripts')) {
      return Result.err(_unsupportedFailure('userScripts'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return Result.ok(
      List<UserScript>.unmodifiable(
        (_userScripts[webViewId] ?? const <String, UserScript>{}).values,
      ),
    );
  }

  @override
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  ) async {
    if (!_supports('registerBridgeHandler')) {
      return Result.err(_unsupportedFailure('registerBridgeHandler'));
    }
    final protocol = _bridgeProtocols[webViewId];
    if (protocol == null) {
      return Result.err(_unsupportedFailure('registerBridgeHandler'));
    }
    return protocol.registerHandler(
      handler,
      (message) => callback(message.payloadJson),
    );
  }

  @override
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  ) async {
    if (!_supports('unregisterBridgeHandler')) {
      return Result.err(_unsupportedFailure('unregisterBridgeHandler'));
    }
    final protocol = _bridgeProtocols[webViewId];
    if (protocol == null) {
      return Result.err(_unsupportedFailure('unregisterBridgeHandler'));
    }
    return protocol.unregisterHandler(handler);
  }

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    if (!_supports('sendBridgeMessage')) {
      return Result.err(_unsupportedFailure('sendBridgeMessage'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return _host.sendBridgeMessage(webViewId, handler, payloadJson);
  }

  @override
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) {
    if (!_supports('injectStyle')) {
      return Future.value(Result.err(_unsupportedFailure('injectStyle')));
    }
    return _installInjection(webViewId, content, injectionTime, style: true);
  }

  @override
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) {
    if (!_supports('injectJavaScript')) {
      return Future.value(Result.err(_unsupportedFailure('injectJavaScript')));
    }
    return _installInjection(webViewId, content, injectionTime, style: false);
  }

  /// Resolves [content] and installs it as one user script.
  Future<Result<void, AppFailure>> _installInjection(
    String webViewId,
    InjectionContent content,
    ScriptInjectionTime injectionTime, {
    required bool style,
  }) async {
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final resolved = await _injection.resolve(content);
    if (resolved.isErr) return Result.err(resolved.errorOrNull!);
    return addUserScript(
      webViewId,
      UserScript.fromTrusted(
        id: '${style ? 'style' : 'script'}-${_nextInjectionId++}',
        source: style
            ? composeStyleInjection(resolved.valueOrNull!)
            : resolved.valueOrNull!,
        injectionTime: injectionTime,
        allowList: const <String>[],
        blockList: const <String>[],
        forMainFrameOnly: true,
      ),
    );
  }

  @override
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  ) async {
    if (!_supports('addUserScriptGroup')) {
      return Future.value(
        Result.err(_unsupportedFailure('addUserScriptGroup')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final groups = _scriptGroups[webViewId] ??= <String, List<String>>{};
    if (groups.containsKey(group.id)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A script group with id ${group.id} is already injected',
          code: 'webview.conflict',
        ),
      );
    }
    final installed = <String>[];
    Future<Result<void, AppFailure>> install(
      InjectionContent content,
      int index, {
      required bool style,
    }) async {
      final resolved = await _injection.resolve(content);
      if (resolved.isErr) return Result.err(resolved.errorOrNull!);
      final id = '${group.id}:${style ? 'css' : 'js'}:$index';
      final added = await addUserScript(
        webViewId,
        UserScript.fromTrusted(
          id: id,
          source: style
              ? composeStyleInjection(resolved.valueOrNull!)
              : resolved.valueOrNull!,
          injectionTime: group.injectionTime,
          allowList: const <String>[],
          blockList: const <String>[],
          forMainFrameOnly: group.forMainFrameOnly,
        ),
      );
      if (added.isOk) installed.add(id);
      return added;
    }

    for (var index = 0; index < group.scripts.length; index++) {
      final result = await install(group.scripts[index], index, style: false);
      if (result.isErr) {
        final remaining = await _rollbackGroup(webViewId, installed);
        if (remaining.isNotEmpty) groups[group.id] = remaining;
        return result;
      }
    }
    for (var index = 0; index < group.styles.length; index++) {
      final result = await install(group.styles[index], index, style: true);
      if (result.isErr) {
        final remaining = await _rollbackGroup(webViewId, installed);
        if (remaining.isNotEmpty) groups[group.id] = remaining;
        return result;
      }
    }
    groups[group.id] = installed;
    return Result.ok(null);
  }

  /// Removes [installed] and returns the ids that could not be removed, so
  /// the caller can keep them reachable through their group id.
  Future<List<String>> _rollbackGroup(
    String webViewId,
    List<String> installed,
  ) async {
    final remaining = <String>[];
    for (final id in installed) {
      final removed = await removeUserScript(webViewId, id);
      if (removed.isErr) remaining.add(id);
    }
    return remaining;
  }

  @override
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  ) async {
    if (!_supports('removeUserScriptGroup')) {
      return Future.value(
        Result.err(_unsupportedFailure('removeUserScriptGroup')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final groups = _scriptGroups[webViewId];
    final ids = groups?[groupId];
    if (ids == null) {
      return Result.err(
        AppFailure.notFound(
          message: 'No script group named $groupId',
          code: 'webview.notFound',
        ),
      );
    }
    final remaining = <String>[];
    AppFailure? failure;
    for (final id in ids) {
      final removed = await removeUserScript(webViewId, id);
      if (removed.isErr) {
        remaining.add(id);
        failure ??= removed.errorOrNull;
      }
    }
    if (remaining.isEmpty) {
      groups?.remove(groupId);
    } else {
      // Keep the members that are still injected natively reachable.
      groups?[groupId] = remaining;
    }
    return failure == null ? Result.ok(null) : Result.err(failure);
  }

  @override
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  ) async {
    if (!_supports('createWebMessageChannel')) {
      return Result.err(_unsupportedFailure('createWebMessageChannel'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final created = await _host.createMessageChannel(webViewId);
    if (created.isErr) return Result.err(created.errorOrNull!);
    final id = created.valueOrNull!;
    (_messageChannels[webViewId] ??= <String>{}).add(id);
    return Result.ok(
      WebMessageChannel.fromTrusted(id: id, webViewId: webViewId),
    );
  }

  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) async {
    if (!_supports('postWebMessage')) {
      return Future.value(Result.err(_unsupportedFailure('postWebMessage')));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (!(_messageChannels[webViewId]?.contains(channelId) ?? false)) {
      return Result.err(_channelClosed());
    }
    if (!_isJson(dataJson)) {
      return Result.err(_invalidRequest('dataJson is not valid JSON'));
    }
    return _host.postWebMessage(webViewId, channelId, dataJson);
  }

  @override
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  ) async {
    if (!_supports('closeWebMessageChannel')) {
      return Future.value(
        Result.err(_unsupportedFailure('closeWebMessageChannel')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (!(_messageChannels[webViewId]?.remove(channelId) ?? false)) {
      return Result.err(_channelClosed());
    }
    final closed = await _host.closeMessageChannel(webViewId, channelId);
    if (closed.isErr && _live.contains(webViewId)) {
      // The port contract removes before closing, but a failed native close
      // leaves the channel delivering page messages: restore it so posting is
      // not refused on a channel that is still open.
      _messageChannels[webViewId]?.add(channelId);
    }
    return closed;
  }

  @override
  Stream<WebMessage> webMessagesOf(String webViewId) =>
      eventsOf(webViewId)
          .where((event) => event is WebMessageReceived)
          .map((event) => (event as WebMessageReceived).message);

  AppFailure _channelClosed() => AppFailure.conflict(
    message: 'The message channel is closed',
    code: 'webview.channelClosed',
  );

  static bool _isJson(String raw) {
    try {
      jsonDecode(raw);
      return true;
    } on FormatException {
      return false;
    }
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('openBrowser')) {
      return Future.value(Result.err(_unsupportedFailure('openBrowser')));
    }
    final uri = Uri.tryParse(intent.url);
    if (uri == null) {
      return Future.value(Result.err(_invalidRequest('url is not a URI')));
    }
    final allowed = const NavigationSchemePolicy().check(uri);
    if (allowed.isErr) return Future.value(Result.err(allowed.errorOrNull!));
    return createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: intent.url,
        settingsJson: '{}',
      ),
      requestId: requestId,
      context: context,
    );
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    if (!_supports('closeBrowser')) {
      return Future.value(Result.err(_unsupportedFailure('closeBrowser')));
    }
    return _disposeView(intent.webViewId);
  }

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
    } catch (error, stackTrace) {
      _pending[webViewId]?.remove(pending);
      return Future.value(Result.err(AppFailure.from(error, stackTrace)));
    }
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
    );
    return completer.future;
  }

  /// Answers every unanswered challenge of [webViewId] with its secure
  /// default before the view goes away (FR-008, SC-004).
  Future<void> _answerPendingAuthChallenges(String webViewId) async {
    for (final challenge in _credentialChallenges.drainAuth(webViewId)) {
      final kind = _AuthChallengeKind.values.asNameMap()[challenge.kind];
      final answer = kind == null ? null : _secureDefaults[kind];
      if (answer == null) continue;
      await _host.respondToAuthChallenge(
        webViewId,
        challenge.challengeId,
        answer,
      );
    }
  }

  /// Settles every in-flight operation of [webViewId] as disposed (FR-007).
  void _settlePending(String webViewId) {
    final pending = _pending.remove(webViewId);
    if (pending == null) return;
    for (final operation in pending) {
      operation.settle(_disposedFailure());
    }
  }

  Future<Result<NavigationState, AppFailure>> _guard(
    String capability,
    String webViewId,
    Future<Result<NavigationState, AppFailure>> Function() operation,
  ) => _run(capability, webViewId, operation);

  /// Reads the engine's navigation state after a host command.
  ///
  /// The command reply carries no state, and FR-005 forbids an optimistic
  /// local guess, so the state is read back from the engine.
  Future<Result<NavigationState, AppFailure>> _thenRead(
    String webViewId,
    Result<void, AppFailure> result,
  ) async {
    if (result.isErr) {
      return Result.err(result.errorOrNull!);
    }
    return _host.readNavigationState(webViewId);
  }

  // ---- Platform services (proxy, credentials, server, workers, tracing,
  // web-auth, print) ----

  TracingSettings _tracing = TracingSettings.fromTrusted(
    categories: const <String>[],
    destination: null,
  );

  @override
  Stream<TraceEvent> get traceEvents => _host.traceEvents;

  @override
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('setProxy')) {
      return Result.err(_unsupportedFailure('setProxy'));
    }
    final problem = _proxyProblem(intent.host, intent.port);
    if (problem != null) return Result.err(problem);
    final result = await _host.setProxy(<String, Object?>{
      'host': intent.host,
      'port': intent.port,
      'username': intent.username,
      'password': intent.password,
      'bypassList': intent.bypassList,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_appliedProxy(intent));
  }

  @override
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('readProxy')) {
      return Result.err(_unsupportedFailure('readProxy'));
    }
    final result = await _host.readProxy();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_proxyOf(result.valueOrNull));
  }

  @override
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('clearProxy')) {
      return Result.err(_unsupportedFailure('clearProxy'));
    }
    final result = await _host.clearProxy();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(ProxySettings.fromTrusted(bypassList: const <String>[]));
  }

  @override
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('storeCredentials')) {
      return Result.err(_unsupportedFailure('storeCredentials'));
    }
    final problem = _credentialsProblem(
      intent.host,
      intent.realm,
      intent.username,
    );
    if (problem != null) return Result.err(problem);
    final result = await _host.storeCredentials(<String, Object?>{
      'host': intent.host,
      'realm': intent.realm,
      'username': intent.username,
      'password': intent.password,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _credentialsOf(
        result.valueOrNull,
        host: intent.host,
        realm: intent.realm,
        username: intent.username,
        password: intent.password,
      ),
    );
  }

  @override
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('readCredentials')) {
      return Result.err(_unsupportedFailure('readCredentials'));
    }
    final problem = _credentialsProblem(intent.host, intent.realm, null);
    if (problem != null) return Result.err(problem);
    final result = await _host.readCredentials(intent.host, intent.realm);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _credentialsOf(
        result.valueOrNull,
        host: intent.host,
        realm: intent.realm,
        username: '',
        password: '',
      ),
    );
  }

  @override
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('deleteCredentials')) {
      return Result.err(_unsupportedFailure('deleteCredentials'));
    }
    final problem = _credentialsProblem(intent.host, intent.realm, null);
    if (problem != null) return Result.err(problem);
    final result = await _host.deleteCredentials(intent.host, intent.realm);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      AuthCredentials.fromTrusted(
        host: intent.host,
        realm: intent.realm,
        username: '',
        password: '',
      ),
    );
  }

  @override
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('startLocalhostServer')) {
      return Result.err(_unsupportedFailure('startLocalhostServer'));
    }
    if (intent.root.isEmpty) {
      return Result.err(_invalidRequest('The server root must not be empty'));
    }
    if (intent.port < 1 || intent.port > 65535) {
      return Result.err(_invalidRequest('The server port must be 1..65535'));
    }
    final result = await _host.startLocalhostServer(intent.root, intent.port);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _serverOf(
        result.valueOrNull,
        root: intent.root,
        port: intent.port,
        running: true,
      ),
    );
  }

  @override
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('stopLocalhostServer')) {
      return Result.err(_unsupportedFailure('stopLocalhostServer'));
    }
    final result = await _host.stopLocalhostServer();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      _serverOf(result.valueOrNull, root: '', port: 0, running: false),
    );
  }

  @override
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('listServiceWorkers')) {
      return Result.err(_unsupportedFailure('listServiceWorkers'));
    }
    final result = await _host.listServiceWorkers();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_workersOf(result.valueOrNull));
  }

  @override
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('unregisterServiceWorker')) {
      return Result.err(_unsupportedFailure('unregisterServiceWorker'));
    }
    if (intent.scope.isEmpty) {
      return Result.err(
        _invalidRequest('A service-worker scope must not be empty'),
      );
    }
    final result = await _host.unregisterServiceWorker(intent.scope);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_workersOf(result.valueOrNull));
  }

  @override
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('configureTracing')) {
      return Result.err(_unsupportedFailure('configureTracing'));
    }
    if (intent.categories.isEmpty) {
      return Result.err(
        _invalidRequest('At least one tracing category is required'),
      );
    }
    final result = await _host.configureTracing(<String, Object?>{
      'categories': intent.categories,
      'destination': intent.destination,
    });
    if (result.isErr) return Result.err(result.errorOrNull!);
    _tracing = TracingSettings.fromTrusted(
      categories: intent.categories,
      destination: intent.destination,
    );
    return Result.ok(_tracing);
  }

  @override
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('startTracing')) {
      return Result.err(_unsupportedFailure('startTracing'));
    }
    final result = await _host.startTracing();
    if (result.isErr) return Result.err(result.errorOrNull!);
    _tracing = _tracingOf(result.valueOrNull) ?? _tracing;
    return Result.ok(_tracing);
  }

  @override
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('stopTracing')) {
      return Result.err(_unsupportedFailure('stopTracing'));
    }
    final result = await _host.stopTracing();
    if (result.isErr) return Result.err(result.errorOrNull!);
    _tracing = _tracingOf(result.valueOrNull) ?? _tracing;
    return Result.ok(_tracing);
  }

  @override
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('startWebAuthSession')) {
      return Result.err(_unsupportedFailure('startWebAuthSession'));
    }
    final uri = Uri.tryParse(intent.url);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return Result.err(
        _invalidRequest('The session URL must be http or https'),
      );
    }
    if (intent.callbackScheme.isEmpty) {
      return Result.err(_invalidRequest('A callback scheme is required'));
    }
    final result = await _host.startWebAuthSession(
      intent.url,
      intent.callbackScheme,
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_webAuthOf(result.valueOrNull));
  }

  @override
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('listPrintJobs')) {
      return Result.err(_unsupportedFailure('listPrintJobs'));
    }
    final result = await _host.listPrintJobs();
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_printJobsOf(result.valueOrNull));
  }

  @override
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('cancelPrintJob')) {
      return Result.err(_unsupportedFailure('cancelPrintJob'));
    }
    if (intent.jobId.isEmpty) {
      return Result.err(_invalidRequest('A print job id must not be empty'));
    }
    final result = await _host.cancelPrintJob(intent.jobId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_printJobsOf(result.valueOrNull));
  }

  static Map<Object?, Object?> _rawMap(Object? raw) =>
      raw is Map ? raw.cast<Object?, Object?>() : const <Object?, Object?>{};

  static String? _stringOf(Object? value) => value is String ? value : null;

  static List<String> _stringsOf(Object? value) => <String>[
    for (final entry in value is List ? value : const <Object?>[])
      if (entry is String) entry,
  ];

  AppFailure? _proxyProblem(String? host, int? port) {
    if (host != null && host.isEmpty) {
      return _invalidRequest('A proxy host must not be empty');
    }
    if (port != null && (port < 1 || port > 65535)) {
      return _invalidRequest('A proxy port must be 1..65535');
    }
    return null;
  }

  AppFailure? _credentialsProblem(String host, String realm, String? username) {
    if (host.isEmpty) return _invalidRequest('A credentials host is required');
    if (realm.isEmpty) {
      return _invalidRequest('A credentials realm is required');
    }
    if (username != null && username.isEmpty) {
      return _invalidRequest('A credentials username is required');
    }
    return null;
  }

  ProxySettings _appliedProxy(SetProxyIntent intent) =>
      ProxySettings.fromTrusted(
        host: intent.host,
        port: intent.port,
        username: intent.username,
        password: intent.password,
        bypassList: intent.bypassList,
      );

  ProxySettings _proxyOf(Object? raw) {
    final map = _rawMap(raw);
    final port = map['port'];
    return ProxySettings.fromTrusted(
      host: _stringOf(map['host']),
      port: port is int ? port : null,
      username: _stringOf(map['username']),
      password: _stringOf(map['password']),
      bypassList: _stringsOf(map['bypassList']),
    );
  }

  TracingSettings? _tracingOf(Object? raw) {
    if (raw is! Map) return null;
    final categories = raw['categories'];
    if (categories is! List) return null;
    final destination = raw['destination'];
    return TracingSettings.fromTrusted(
      categories: categories.whereType<String>().toList(growable: false),
      destination: destination is String ? destination : null,
    );
  }

  AuthCredentials _credentialsOf(
    Object? raw, {
    required String host,
    required String realm,
    required String username,
    required String password,
  }) {
    final map = _rawMap(raw);
    return AuthCredentials.fromTrusted(
      host: _stringOf(map['host']) ?? host,
      realm: _stringOf(map['realm']) ?? realm,
      username: _stringOf(map['username']) ?? username,
      password: _stringOf(map['password']) ?? password,
    );
  }

  LocalhostServer _serverOf(
    Object? raw, {
    required String root,
    required int port,
    required bool running,
  }) {
    final map = _rawMap(raw);
    final rawPort = map['port'];
    return LocalhostServer.fromTrusted(
      root: _stringOf(map['root']) ?? root,
      port: rawPort is int ? rawPort : port,
      running: map['running'] is bool ? map['running']! as bool : running,
    );
  }

  ServiceWorkerList _workersOf(Object? raw) {
    final entries = raw is List ? raw : const <Object?>[];
    return ServiceWorkerList.fromTrusted(
      workers: <ServiceWorkerInfo>[
        for (final entry in entries)
          if (entry is Map)
            ServiceWorkerInfo.fromTrusted(
              scope: _stringOf(entry['scope']) ?? '',
              state: _stringOf(entry['state']) ?? '',
              origin: _stringOf(entry['origin']) ?? '',
            ),
      ],
    );
  }

  WebAuthSessionResult _webAuthOf(Object? raw) {
    final map = _rawMap(raw);
    return WebAuthSessionResult.fromTrusted(
      callbackUrl: _stringOf(map['callbackUrl']),
      cancelled: map['cancelled'] == true,
      errorMessage: _stringOf(map['errorMessage']),
    );
  }

  PrintJobList _printJobsOf(Object? raw) {
    final entries = raw is List ? raw : const <Object?>[];
    return PrintJobList.fromTrusted(
      jobs: <PrintJobInfo>[
        for (final entry in entries)
          if (entry is Map)
            PrintJobInfo.fromTrusted(
              id: _stringOf(entry['id']) ?? '',
              name: _stringOf(entry['name']) ?? '',
              state: _stringOf(entry['state']) ?? '',
            ),
      ],
    );
  }

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) => _run('setPullToRefresh', webViewId, () async {
    final result = await _host.setPullToRefresh(webViewId, enabled);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) => _run('takeDroppedFiles', webViewId, () async {
    final result = await _host.takeDroppedFiles(webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final files = <DroppedFile>[];
    for (final file in result.valueOrNull!) {
      if (file.path.isEmpty) continue;
      files.add(file);
    }
    return Result.ok(List<DroppedFile>.unmodifiable(files));
  });

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  ) => _run('setContextMenuEntries', webViewId, () async {
    final ids = <String>{};
    for (final entry in entries) {
      if (entry.id.isEmpty || entry.label.isEmpty) {
        return Result.err(
          _invalidRequest('a context-menu entry needs an id and a label'),
        );
      }
      if (!ids.add(entry.id)) {
        return Result.err(
          AppFailure.conflict(
            message: 'Duplicate context-menu entry ${entry.id}',
            code: 'webview.conflict',
          ),
        );
      }
    }
    final result = await _host.setContextMenuEntries(webViewId, [
      for (final entry in entries)
        ContextMenuEntry.fromTrusted(id: entry.id, label: entry.label),
    ]);
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  }) => _run('reportViewSize', webViewId, () async {
    if (width < 0 || height < 0) {
      return Result.err(_invalidRequest('a view size cannot be negative'));
    }
    if (!devicePixelRatio.isFinite || devicePixelRatio <= 0) {
      return Result.err(
        _invalidRequest('devicePixelRatio must be a positive number'),
      );
    }
    final result = await _host.reportViewSize(
      webViewId,
      EmbeddedViewSize.fromTrusted(
        width: width,
        height: height,
        devicePixelRatio: devicePixelRatio,
      ),
    );
    return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
  });

  @override
  Future<Result<void, AppFailure>> insertText(String webViewId, String text) {
    if (text.isEmpty) return Future.value(Result.ok(null));
    return _run('insertText', webViewId, () async {
      final result = await _host.insertText(webViewId, text);
      return result.isErr ? Result.err(result.errorOrNull!) : Result.ok(null);
    });
  }

  // ---------------------------------------------------------------------
  // Media, print and capture (spec 008)
  // ---------------------------------------------------------------------

  @override
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('printPage', intent.webViewId, () async {
    if (intent.jobName.trim().isEmpty) {
      return Result.err(_invalidRequest('a print job needs a name'));
    }
    if (intent.copies < 1) {
      return Result.err(_invalidRequest('copies must be at least 1'));
    }
    final options = _pdfOptions(
      pageWidth: intent.pageWidth,
      pageHeight: intent.pageHeight,
      marginTop: intent.marginTop,
      marginRight: intent.marginRight,
      marginBottom: intent.marginBottom,
      marginLeft: intent.marginLeft,
      background: intent.background,
    );
    if (options.isErr) return Result.err(options.errorOrNull!);
    final settings = PrintSettings.fromTrusted(
      options: options.valueOrNull!,
      copies: intent.copies,
    );
    final result = await _host.printPage(
      intent.webViewId,
      intent.jobName,
      intent.frameName,
      jsonEncode(settings.toWire()),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final id = reply?['id'];
    final state = _printStateOf(reply?['state']);
    if (id is! String || id.isEmpty || state == null) {
      return Result.err(_invalidRequest('printPage returned a malformed job'));
    }
    final name = reply?['name'];
    return Result.ok(
      PrintJob.fromTrusted(
        webViewId: intent.webViewId,
        id: id,
        name: name is String && name.isNotEmpty ? name : intent.jobName,
        state: state,
      ),
    );
  });

  @override
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('createPdf', intent.webViewId, () async {
    final options = _pdfOptions(
      pageWidth: intent.pageWidth,
      pageHeight: intent.pageHeight,
      marginTop: intent.marginTop,
      marginRight: intent.marginRight,
      marginBottom: intent.marginBottom,
      marginLeft: intent.marginLeft,
      background: intent.background,
    );
    if (options.isErr) return Result.err(options.errorOrNull!);
    final result = await _host.createPdf(
      intent.webViewId,
      jsonEncode(options.valueOrNull!.toWire()),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final bytes = _bytesOf(reply?['bytes']);
    final pageCount = _intOf(reply?['pageCount']);
    if (bytes == null || bytes.isEmpty || pageCount == null || pageCount < 1) {
      return Result.err(_invalidRequest('createPdf returned no PDF'));
    }
    return Result.ok(
      PdfDocument.fromTrusted(
        bytes: List<int>.unmodifiable(bytes),
        pageCount: pageCount,
      ),
    );
  });

  @override
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('captureScreenshot', intent.webViewId, () async {
    final hasX = intent.x != null;
    final hasY = intent.y != null;
    final hasWidth = intent.width != null;
    final hasHeight = intent.height != null;
    final anyRegion = hasX || hasY || hasWidth || hasHeight;
    if (anyRegion && !(hasX && hasY && hasWidth && hasHeight)) {
      return Result.err(
        _invalidRequest('a capture region needs x, y, width and height'),
      );
    }
    if (hasWidth && (intent.width! <= 0 || intent.height! <= 0)) {
      return Result.err(_invalidRequest('a capture region must be positive'));
    }
    if (hasX && (intent.x! < 0 || intent.y! < 0)) {
      return Result.err(_invalidRequest('a capture region cannot be negative'));
    }
    final result = await _host.captureScreenshot(
      intent.webViewId,
      x: intent.x,
      y: intent.y,
      width: intent.width,
      height: intent.height,
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final bytes = _bytesOf(reply?['bytes']);
    final width = _intOf(reply?['width']);
    final height = _intOf(reply?['height']);
    if (bytes == null ||
        bytes.isEmpty ||
        width == null ||
        height == null ||
        width <= 0 ||
        height <= 0) {
      return Result.err(_invalidRequest('captureScreenshot returned no image'));
    }
    return Result.ok(
      Screenshot.fromTrusted(
        bytes: List<int>.unmodifiable(bytes),
        width: width,
        height: height,
      ),
    );
  });

  @override
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('saveWebArchive', intent.webViewId, () async {
    final result = await _host.saveWebArchive(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    final bytes = _bytesOf(reply?['bytes']);
    if (bytes == null || bytes.isEmpty) {
      return Result.err(_invalidRequest('saveWebArchive returned no archive'));
    }
    final mimeType = reply?['mimeType'];
    return Result.ok(
      WebArchive.fromTrusted(
        bytes: List<int>.unmodifiable(bytes),
        mimeType: mimeType is String && mimeType.isNotEmpty
            ? mimeType
            : 'application/x-webarchive',
      ),
    );
  });

  @override
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('openWebArchive', intent.webViewId, () async {
    if (intent.data.isEmpty) {
      return Result.err(_invalidRequest('an archive cannot be empty'));
    }
    if (intent.mimeType.trim().isEmpty) {
      return Result.err(_invalidRequest('an archive needs a mime type'));
    }
    final result = await _host.openWebArchive(
      intent.webViewId,
      base64Encode(intent.data),
      intent.mimeType,
    );
    return result.isErr
        ? Result.err(result.errorOrNull!)
        : Result.ok(WebViewHandle.fromTrusted(id: intent.webViewId));
  });

  @override
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('findInPage', intent.webViewId, () async {
    if (intent.query.isEmpty) {
      final cleared = await _host.clearFind(intent.webViewId);
      if (cleared.isErr) return Result.err(cleared.errorOrNull!);
      return Result.ok(
        FindSession.fromTrusted(query: '', matchCount: 0, activeIndex: -1),
      );
    }
    final result = await _host.findInPage(intent.webViewId, intent.query);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return _findSession(intent.query, result.valueOrNull);
  });

  @override
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run(
    'findNext',
    intent.webViewId,
    () async => _findResult(await _host.findNext(intent.webViewId)),
  );

  @override
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run(
    'findPrevious',
    intent.webViewId,
    () async => _findResult(await _host.findPrevious(intent.webViewId)),
  );

  @override
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('clearFind', intent.webViewId, () async {
    final result = await _host.clearFind(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      FindSession.fromTrusted(query: '', matchCount: 0, activeIndex: -1),
    );
  });

  @override
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _run('stopMediaCapture', intent.webViewId, () async {
    final result = await _host.stopMediaCapture(intent.webViewId);
    if (result.isErr) return Result.err(result.errorOrNull!);
    final reply = _mapOf(result.valueOrNull);
    return Result.ok(
      MediaCaptureStopped.fromTrusted(
        camera: reply?['camera'] == true,
        microphone: reply?['microphone'] == true,
      ),
    );
  });

  @override
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    if (!_supports('sweepOrphanedStores')) {
      return Result.err(_unsupportedFailure('sweepOrphanedStores'));
    }
    final result = await _host.sweepOrphanedStores(intent.activeProfileIds);
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(_sweptStoresOf(result.valueOrNull));
  }

  /// Builds a [SweptStoresResult] from a raw host reply.
  ///
  /// A malformed report degrades to a zero sweep instead of pretending a
  /// removal: the identifiers are the only proof of what was deleted.
  SweptStoresResult _sweptStoresOf(Object? raw) {
    final map = _mapOf(raw);
    final count = _intOf(map?['sweptCount']);
    return SweptStoresResult.fromTrusted(
      sweptCount: count == null || count < 0 ? 0 : count,
      removedIdentifiers: _stringsOf(map?['removedIdentifiers']),
    );
  }

  /// Decodes a raw find reply, keeping its match invariants.
  Result<FindSession, AppFailure> _findResult(Result<Object?, AppFailure> raw) {
    if (raw.isErr) return Result.err(raw.errorOrNull!);
    return _findSession(null, raw.valueOrNull);
  }

  /// Builds a [FindSession] from a raw host reply.
  ///
  /// A missing or negative count is malformed; the active index is pinned to
  /// the match range so `matchCount == 0` always means no active match.
  Result<FindSession, AppFailure> _findSession(String? query, Object? raw) {
    final map = _mapOf(raw);
    final count = _intOf(map?['matchCount']);
    if (count == null || count < 0) {
      return Result.err(_invalidRequest('find returned no match count'));
    }
    final reportedQuery = map?['query'];
    final active = _intOf(map?['activeIndex']);
    return Result.ok(
      FindSession.fromTrusted(
        query: reportedQuery is String ? reportedQuery : (query ?? ''),
        matchCount: count,
        activeIndex: count == 0
            ? -1
            : (active == null || active < 0 || active >= count ? 0 : active),
      ),
    );
  }

  /// Validates page metrics and builds their value object (FR-009).
  Result<PdfOptions, AppFailure> _pdfOptions({
    required double pageWidth,
    required double pageHeight,
    required double marginTop,
    required double marginRight,
    required double marginBottom,
    required double marginLeft,
    required bool background,
  }) {
    if (!pageWidth.isFinite ||
        !pageHeight.isFinite ||
        pageWidth <= 0 ||
        pageHeight <= 0) {
      return Result.err(_invalidRequest('page size must be positive'));
    }
    for (final margin in <double>[
      marginTop,
      marginRight,
      marginBottom,
      marginLeft,
    ]) {
      if (!margin.isFinite || margin < 0) {
        return Result.err(_invalidRequest('margins cannot be negative'));
      }
    }
    return Result.ok(
      PdfOptions.fromTrusted(
        pageSize: PdfPageSize.fromTrusted(width: pageWidth, height: pageHeight),
        margins: PdfMargins.fromTrusted(
          top: marginTop,
          right: marginRight,
          bottom: marginBottom,
          left: marginLeft,
        ),
        background: background,
      ),
    );
  }

  /// Decodes one print job state from a name or a tagged map.
  PrintJobState? _printStateOf(Object? raw) {
    if (raw is PrintJobState) return raw;
    final map = raw is Map ? raw.cast<Object?, Object?>() : null;
    final name = raw is String ? raw : map?['state'] ?? map?['kind'];
    switch (name) {
      case 'queued':
        return PrintJobQueued();
      case 'printing':
        return PrintJobPrinting();
      case 'completed':
        return PrintJobCompleted();
      case 'failed':
        final code = map?['code'];
        final message = map?['message'];
        return PrintJobFailed.fromTrusted(
          code: code is String ? code : 'webview.unknown',
          message: message is String ? message : 'The print job failed',
        );
    }
    return null;
  }

  Map<Object?, Object?>? _mapOf(Object? raw) =>
      raw is Map ? raw.cast<Object?, Object?>() : null;

  int? _intOf(Object? raw) => raw is num ? raw.toInt() : null;

  /// Decodes bytes as a base64 string or a list of byte values.
  List<int>? _bytesOf(Object? raw) {
    if (raw is String) {
      try {
        return base64Decode(raw);
      } on FormatException {
        return null;
      }
    }
    if (raw is List) {
      final bytes = <int>[];
      for (final value in raw) {
        if (value is! int || value < 0 || value > 255) return null;
        bytes.add(value);
      }
      return bytes;
    }
    return null;
  }

  AppFailure _disposedFailure() => AppFailure.conflict(
    message: 'The WebView has been disposed',
    code: 'webview.disposed',
  );

  AppFailure _queuedFailure() => AppFailure.conflict(
    message: 'The headless WebView is queued until a live slot frees',
    code: 'webview.queued',
  );

  /// Why [webViewId] cannot run an operation now, or null when it can.
  ///
  /// The one gate every view-scoped port method goes through: a disposed id is
  /// `webview.disposed`, and a headless id waiting for a live slot is
  /// `webview.queued`.
  AppFailure? _unavailableFailure(String webViewId) {
    if (!_live.contains(webViewId)) return _disposedFailure();
    if (_headless.stateOf(webViewId) == HeadlessViewState.queued) {
      return _queuedFailure();
    }
    return null;
  }

  bool _supports(String operation) =>
      capabilities.supportedOperations.contains(operation);

  AppFailure _unsupportedFailure(String operation) => AppFailure.unexpected(
    message: 'The platform does not support $operation',
    code: 'webview.unsupported',
  );
}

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

/// One in-flight port operation that [HostWebViewAdapter.disposeView] can
/// settle early with a typed disposed failure (FR-007).
final class _PendingOperation {
  _PendingOperation(this.settle);

  /// Completes the caller with [failure] unless it already settled.
  final void Function(AppFailure failure) settle;
}

/// One request event waiting for the app's answer.
///
/// The adapter keeps these so it can answer exactly once (FR-013), apply the
/// documented default when the app stays silent (FR-002), and answer every
/// outstanding request before a dispose (FR-014).
final class _PendingEvent {
  _PendingEvent(this.kind);

  /// The documented kind: `dialog`, `permission`, `window`, `fileChooser`,
  /// `download` or `contextMenu`.
  final String kind;

  /// The default-answer timer, armed when the event is accepted.
  Timer? timer;
}
