import 'dart:async';
import 'dart:convert';

import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/effective_settings/effective_settings.dart';
import '../../data/datasources/print_job_manager.dart';
import '../../data/datasources/profile_store_registry.dart';
import '../../domain/entities/capture_log/capture_log.dart';
import '../../domain/entities/find_session/find_session.dart';
import '../../domain/entities/media_capture_state/media_capture_state.dart';
import '../../domain/entities/pdf_document/pdf_document.dart';
import '../../domain/entities/pdf_options/pdf_options.dart';
import '../../domain/entities/print_job/print_job.dart';
import '../../domain/entities/print_settings/print_settings.dart';
import '../../domain/entities/screenshot/screenshot.dart';
import '../../domain/entities/web_archive/web_archive.dart';
import '../../domain/entities/cookie/cookie.dart';
import '../../domain/entities/cookie_collection/cookie_collection.dart';
import '../../domain/entities/injection_content/injection_content.dart';
import '../../domain/entities/context_menu_entry/context_menu_entry.dart';
import '../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../domain/entities/dropped_file/dropped_file.dart';
import '../../domain/entities/embedded_view_size/embedded_view_size.dart';
import '../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../domain/entities/java_script_result/java_script_result.dart';
import '../../domain/entities/navigation_state/navigation_state.dart';
import '../../domain/entities/notification_permission/notification_permission.dart';
import '../../domain/entities/page_info/page_info.dart';
import '../../domain/entities/auth_challenge_response/auth_challenge_response.dart';
import '../../domain/entities/passkey_request/passkey_request.dart';
import '../../domain/entities/passkey_result/passkey_result.dart';
import '../../domain/entities/web_history/web_history.dart';
import '../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../domain/entities/script_injection_time/script_injection_time.dart';
import '../../domain/entities/settings_report/settings_report.dart';
import '../../domain/entities/storage_snapshot/storage_snapshot.dart';
import '../../domain/entities/user_script/user_script.dart';
import '../../domain/entities/user_script_group/user_script_group.dart';
import '../../domain/entities/web_message/web_message.dart';
import '../../domain/entities/web_message_channel/web_message_channel.dart';
import '../../domain/entities/web_notification/web_notification.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';
import '../../domain/entities/web_view_handle/web_view_handle.dart';
import '../../domain/intents/read_effective_settings_intent.dart';
import '../../domain/intents/apply_settings_intent.dart';
import '../../domain/intents/capture_screenshot_intent.dart';
import '../../domain/intents/clear_find_intent.dart';
import '../../domain/intents/create_pdf_intent.dart';
import '../../domain/intents/find_in_page_intent.dart';
import '../../domain/intents/find_next_intent.dart';
import '../../domain/intents/find_previous_intent.dart';
import '../../domain/intents/open_web_archive_intent.dart';
import '../../domain/intents/print_page_intent.dart';
import '../../domain/intents/save_web_archive_intent.dart';
import '../../domain/intents/stop_media_capture_intent.dart';
import '../../domain/intents/clear_storage_intent.dart';
import '../../domain/intents/close_browser_intent.dart';
import '../../domain/intents/create_headless_webview_intent.dart';
import '../../domain/intents/create_webview_intent.dart';
import '../../domain/intents/delete_cookie_intent.dart';
import '../../domain/intents/dispose_webview_intent.dart';
import '../../domain/intents/evaluate_javascript_intent.dart';
import '../../domain/intents/go_back_intent.dart';
import '../../domain/intents/go_forward_intent.dart';
import '../../domain/intents/go_to_history_entry_intent.dart';
import '../../domain/intents/load_request_intent.dart';
import '../../domain/intents/read_page_info_intent.dart';
import '../../domain/intents/read_web_history_intent.dart';
import '../../domain/intents/reload_from_origin_intent.dart';
import '../../domain/intents/open_browser_intent.dart';
import '../../domain/intents/read_captured_exchanges_intent.dart';
import '../../domain/intents/read_cookies_intent.dart';
import '../../domain/intents/read_navigation_state_intent.dart';
import '../../domain/intents/start_capture_intent.dart';
import '../../domain/intents/stop_capture_intent.dart';
import '../../domain/intents/read_storage_intent.dart';
import '../../domain/intents/set_cookie_intent.dart';
import '../../domain/intents/write_storage_intent.dart';
import '../../domain/intents/reload_intent.dart';
import '../../domain/intents/stop_loading_intent.dart';
import '../../domain/ports/webview_platform_port.dart';
import '../../domain/usecases/read_effective_settings.dart';
import 'javascript_evaluation.dart';
import '../../domain/usecases/apply_settings.dart';
import '../../domain/usecases/capture_screenshot.dart';
import '../../domain/usecases/clear_find.dart';
import '../../domain/usecases/create_pdf.dart';
import '../../domain/usecases/find_in_page.dart';
import '../../domain/usecases/find_next.dart';
import '../../domain/usecases/find_previous.dart';
import '../../domain/usecases/open_web_archive.dart';
import '../../domain/usecases/print_page.dart';
import '../../domain/usecases/save_web_archive.dart';
import '../../domain/usecases/stop_media_capture.dart';
import '../../domain/usecases/clear_storage.dart';
import '../../domain/usecases/close_browser.dart';
import '../../domain/usecases/create_headless_web_view.dart';
import '../../domain/usecases/create_web_view.dart';
import '../../domain/usecases/delete_cookie.dart';
import '../../domain/usecases/dispose_web_view.dart';
import '../../domain/usecases/evaluate_java_script.dart';
import '../../domain/usecases/go_back.dart';
import '../../domain/usecases/go_forward.dart';
import '../../domain/usecases/go_to_history_entry.dart';
import '../../domain/usecases/load_request.dart';
import '../../domain/usecases/read_page_info.dart';
import '../../domain/usecases/read_web_history.dart';
import '../../domain/usecases/reload_from_origin.dart';
import '../../domain/usecases/open_browser.dart';
import '../../domain/usecases/read_captured_exchanges.dart';
import '../../domain/usecases/read_cookies.dart';
import '../../domain/usecases/read_navigation_state.dart';
import '../../domain/usecases/read_storage.dart';
import '../../domain/usecases/reload.dart';
import '../../domain/usecases/set_cookie.dart';
import '../../domain/usecases/start_capture.dart';
import '../../domain/usecases/stop_capture.dart';
import '../../domain/usecases/write_storage.dart';
import '../../domain/usecases/stop_loading.dart';

/// The app-facing controller of one live WebView.
///
/// Every method is a thin, typed dispatch over the generated use cases; the
/// controller adds only the lifecycle policy (a single view, typed refusals
/// after disposal, exactly-once disposal).
final class WebViewController
    extends ZfaController<NavigationState, ZorphyIntentBase, NavigationState> {
  WebViewController({
    required WebViewHandle handle,
    required WebViewPlatformPort port,
    ZfaContext? context,
  }) : this._(
         handle,
         port,
         context ?? ZfaContext.root(traceId: 'webview-${handle.id}'),
       );

  WebViewController._(this.handle, this._port, this._context) {
    _eventSubscription = events.listen(_onEvent);
  }

  /// The identity of the view this controller owns.
  final WebViewHandle handle;

  /// The settings report of the latest settings call, when it carried one.
  SettingsReport? _settingsReport;

  /// The effective settings report of this view (FR-007).
  ///
  /// It is the creation plan until a successful [applySettings] replaces it,
  /// so a runtime change is visible here right after the call. The report is
  /// already typed on the handle: the platform boundary decodes it once, and
  /// this getter never re-parses JSON.
  SettingsReport? get settingsReport =>
      _settingsReport ?? handle.settingsReport;

  final WebViewPlatformPort _port;
  final ZfaContext _context;

  /// The reactive navigation state (ZFC-004): the single source every
  /// navigation binding reads.
  late final ZfaSignal<NavigationState> _navigationState =
      ZfaSignal<NavigationState>(
        this,
        NavigationState.fromTrusted(
          url: null,
          title: null,
          isLoading: false,
          progress: 0,
          canGoBack: false,
          canGoForward: false,
        ),
      );

  /// The latest page snapshot read from the platform, or null before the
  /// first [readPageInfo].
  late final ZfaSignal<PageInfo?> _pageInfo = ZfaSignal<PageInfo?>(this, null);

  /// The cached back-forward list, or null when it is unknown or stale.
  late final ZfaSignal<WebHistory?> _webHistory = ZfaSignal<WebHistory?>(
    this,
    null,
  );

  /// The lifecycle of the latest [dispatch] (ZFC-010).
  late final ZfaSignal<AsyncSlice<NavigationState>> _navigationSlice =
      ZfaSignal<AsyncSlice<NavigationState>>(
        this,
        AsyncSlice<NavigationState>.idle(),
      );

  late final ZfaComputed<bool> _canGoBack = ZfaComputed<bool>(
    this,
    () => _navigationState.value.canGoBack,
  );

  late final ZfaComputed<bool> _canGoForward = ZfaComputed<bool>(
    this,
    () => _navigationState.value.canGoForward,
  );

  late final ZfaComputed<bool> _isLoading = ZfaComputed<bool>(
    this,
    () => _navigationState.value.isLoading,
  );

  /// Distinguishes otherwise identical create requests.
  static int _instanceCounter = 0;
  Stream<WebViewEvent>? _events;
  StreamSubscription<WebViewEvent>? _eventSubscription;
  final StreamController<WebMessage> _webMessages =
      StreamController<WebMessage>.broadcast();
  final Set<String> _openChannels = <String>{};
  final PrintJobManager _printJobs = PrintJobManager();
  MediaCaptureState? _mediaCaptureState;
  FindSession? _findSession;
  bool _disposed = false;

  /// The serial of the latest [dispatch]: an older dispatch that completes
  /// after a newer one started does not overwrite [navigationSlice].
  int _dispatchSerial = 0;

  /// The serial of the latest [readPageInfo]: an older read that completes
  /// last does not overwrite the newer snapshot.
  int _pageInfoSerial = 0;

  /// The serial of the latest [readWebHistory] or cache invalidation: an
  /// older read that completes last does not restore a stale list.
  int _webHistorySerial = 0;

  /// What the platform adapter supports.
  PlatformCapabilities get capabilities => _port.capabilities;

  /// The live navigation state, driven only by engine events.
  ///
  /// A [ZfaSignal], so widget bindings subscribe through `ZfaSignalBuilder`
  /// and any effect reading it re-runs on change.
  ///
  /// The controller owns every write: it is the property of this controller,
  /// not a handle for callers to mutate. [ZfaSignal] has no read-only view, so
  /// its `value` setter is technically reachable from any holder; treat the
  /// exposed signals as read-only and never assign to them.
  ZfaSignal<NavigationState> get navigationState => _navigationState;

  /// The controller's reactive state (the [ZfaController] contract).
  @override
  ZfaSignal<NavigationState> get state => _navigationState;

  /// The latest page snapshot, or null before the first [readPageInfo].
  ///
  /// Read-only by contract, like [navigationState].
  ZfaSignal<PageInfo?> get pageInfo => _pageInfo;

  /// The cached back-forward list, or null when unknown or stale.
  ///
  /// Read-only by contract, like [navigationState].
  ZfaSignal<WebHistory?> get webHistory => _webHistory;

  /// The lifecycle of the latest [dispatch].
  ///
  /// Read-only by contract, like [navigationState].
  ZfaSignal<AsyncSlice<NavigationState>> get navigationSlice =>
      _navigationSlice;

  /// Whether the engine reports a back entry (reactive).
  ///
  /// A convenience projection, not a deduplicating selector: [ZfaComputed]
  /// notifies its subscribers on every navigation-state write, even when the
  /// bool is unchanged (a progress tick re-runs anything bound to it).
  ZfaComputed<bool> get canGoBack => _canGoBack;

  /// Whether the engine reports a forward entry (reactive).
  ///
  /// Like [canGoBack], it does not dedupe.
  ZfaComputed<bool> get canGoForward => _canGoForward;

  /// Whether a load is in flight (reactive).
  ///
  /// Like [canGoBack], it does not dedupe.
  ZfaComputed<bool> get isLoading => _isLoading;

  /// Dispatches a navigation [intent] through this controller.
  ///
  /// The intent is routed to the matching navigation operation and its
  /// outcome is mirrored on [navigationSlice]. The routed set is exactly
  /// [LoadRequestIntent], [ReloadIntent], [ReloadFromOriginIntent],
  /// [GoBackIntent], [GoForwardIntent], [StopLoadingIntent],
  /// [ReadNavigationStateIntent] and [GoToHistoryEntryIntent]. Every other
  /// intent is refused with `webview.invalidRequest`; [ReadWebHistoryIntent]
  /// and [ReadPageInfoIntent] are among them because their typed results are
  /// not a [NavigationState] ([readWebHistory] and [readPageInfo] are the
  /// typed entry points).
  ///
  /// A raw error escaping a routed operation is normalized through
  /// [AppFailure.from] and mirrored as a failed slice; the controller never
  /// rethrows it. The controller owns its [ZfaContext], so [ctx] is the
  /// ambient context the intent was created in, not a replacement for it.
  @override
  Future<Result<NavigationState?, AppFailure>> dispatch(
    ZorphyIntentBase intent,
    ZfaContext ctx,
  ) async {
    // Refuse before touching the slice: a dispatch after disposal is not a
    // transition.
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return refusal;
    final serial = ++_dispatchSerial;
    _navigationSlice.value = AsyncSlice<NavigationState>.loading();
    // Only the newest dispatch may mirror its outcome: an older one that
    // completes last must not overwrite the newer slice.
    void settle(AsyncSlice<NavigationState> slice) {
      if (serial == _dispatchSerial) _navigationSlice.value = slice;
    }

    try {
      final Result<NavigationState, AppFailure> result;
      switch (intent) {
        case LoadRequestIntent(
          :final uri,
          :final loadType,
          :final method,
          :final headersJson,
          :final body,
          :final html,
          :final baseUri,
        ):
          result = await loadRequest(
            uri: uri,
            loadType: loadType,
            method: method,
            headersJson: headersJson,
            body: body,
            html: html,
            baseUri: baseUri,
          );
        case ReloadIntent():
          result = await reload();
        case ReloadFromOriginIntent():
          result = await reloadFromOrigin();
        case GoBackIntent():
          result = await goBack();
        case GoForwardIntent():
          result = await goForward();
        case StopLoadingIntent():
          result = await stopLoading();
        case ReadNavigationStateIntent():
          result = await readNavigationState();
        case GoToHistoryEntryIntent(:final index):
          result = await goToHistoryEntry(index);
        default:
          final failure = AppFailure.unexpected(
            message: 'Unsupported intent: ${intent.runtimeType}',
            code: 'webview.invalidRequest',
          );
          settle(AsyncSlice<NavigationState>.failed(failure: failure));
          return Result.err(failure);
      }
      settle(result.toAsyncSlice());
      return result;
    } on Object catch (error, st) {
      // A raw (non-AppFailure) error escaping a routed operation is
      // normalized here; typed AppFailures never throw.
      final failure = AppFailure.from(error, st);
      settle(AsyncSlice<NavigationState>.failed(failure: failure));
      return Result.err(failure);
    }
  }

  /// The events of this view, in engine order.
  Stream<WebViewEvent> get events => _events ??= _port.eventsOf(handle.id);

  /// Messages posted by the page on an open channel (FR-013).
  ///
  /// The stream closes when the controller is disposed (FR-014).
  Stream<WebMessage> get webMessages => _webMessages.stream;

  /// The print jobs started by this view, in creation order.
  List<PrintJob> get printJobs => _printJobs.jobs;

  /// Every print-job state change (queued, printing, completed, failed).
  Stream<PrintJob> get printJobChanges => _printJobs.changes;

  /// The latest media capture state the page reported.
  MediaCaptureState? get mediaCaptureState => _mediaCaptureState;

  /// The latest find session, or null before the first search.
  FindSession? get findSession => _findSession;

  /// Passkey ceremonies the page asked for, as typed requests (FR-001).
  Stream<PasskeyRequest> get passkeyRequests => events
      .where((event) => event is PasskeyRequested)
      .map((event) => event as PasskeyRequested)
      .map(
        (event) => PasskeyRequest.fromTrusted(
          requestId: event.requestId,
          kind: event.requestKind,
          relyingParty: event.relyingParty,
          challenge: event.challenge,
          userJson: event.userJson,
          optionsJson: event.optionsJson,
        ),
      );

  /// Notification permission requests from the page (FR-004).
  Stream<NotificationPermissionRequested> get notificationPermissionRequests =>
      events.where((event) => event is NotificationPermissionRequested).cast();

  /// HTTP authentication challenges, with host, realm, scheme and the
  /// previous-failure flag (FR-001).
  Stream<HttpAuthRequested> get httpAuthRequests =>
      events.where((event) => event is HttpAuthRequested).cast();

  /// Client-certificate challenges (FR-004).
  Stream<ClientCertRequested> get clientCertRequests =>
      events.where((event) => event is ClientCertRequested).cast();

  /// Server-trust challenges carrying the certificate details (FR-005,
  /// FR-009).
  Stream<ServerTrustRequested> get serverTrustRequests =>
      events.where((event) => event is ServerTrustRequested).cast();

  /// SSL errors the app may proceed past or cancel (FR-006).
  Stream<SslErrorOccurred> get sslErrors =>
      events.where((event) => event is SslErrorOccurred).cast();

  /// Safe-browsing hits the app may allow or block (FR-007).
  Stream<SafeBrowsingHitOccurred> get safeBrowsingHits =>
      events.where((event) => event is SafeBrowsingHitOccurred).cast();

  /// Notification clicks delivered with their payload (FR-006).
  Stream<WebNotification> get notificationClicks => events
      .where((event) => event is NotificationClicked)
      .map((event) => event as NotificationClicked)
      .map(
        (event) => WebNotification.fromTrusted(
          id: event.notificationId,
          title: event.title,
          body: event.body,
          dataJson: event.dataJson,
        ),
      );

  /// Whether [dispose] has run.
  bool get isDisposed => _disposed;

  /// The store key of a profile, or null when its name is empty.
  static String? _storeKey(
    String profileId,
    bool incognito,
    ProfileStoreRegistry? profiles,
  ) {
    if (profileId.isEmpty) return null;
    return (profiles ?? ProfileStoreRegistry.shared).storeKey(
      profileId,
      incognito: incognito,
    );
  }

  static Result<WebViewController, AppFailure> _invalidProfile() => Result.err(
    AppFailure.unexpected(
      message: 'profileId must not be empty',
      code: 'webview.invalidRequest',
    ),
  );

  /// Creates a view and returns its controller, or the typed failure.
  ///
  /// [incognito] resolves the profile to an ephemeral store key: views of the
  /// same profile share it in this process, and nothing survives a restart
  /// (FR-008). A named profile keeps its name as the store key (FR-007).
  static Future<Result<WebViewController, AppFailure>> create({
    required WebViewPlatformPort port,
    String profileId = 'default',
    bool incognito = false,
    ProfileStoreRegistry? profiles,
    String? initialUrl,
    String settingsJson = '{}',
    ZfaContext? context,
  }) async {
    final storeKey = _storeKey(profileId, incognito, profiles);
    if (storeKey == null) return _invalidProfile();
    final result = await CreateWebViewUseCase(port).call(
      CreateWebViewIntent(
        profileId: storeKey,
        initialUrl: initialUrl,
        settingsJson: settingsJson,
        // Each call is a distinct view: the instance id keeps two identical
        // creates from sharing one handle.
        instanceId: 'instance-${_instanceCounter++}',
      ),
      context ?? ZfaContext.root(traceId: 'webview-create'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        context: context,
      ),
    );
  }

  /// Creates a headless view (no widget tree) and returns its controller.
  ///
  /// It exposes the same controller contract as [create]; only the engine
  /// hosting differs (FR-026).
  static Future<Result<WebViewController, AppFailure>> createHeadless({
    required WebViewPlatformPort port,
    String profileId = 'default',
    bool incognito = false,
    ProfileStoreRegistry? profiles,
    String? initialUrl,
    String settingsJson = '{}',
    int? maxLiveInstances,
    ZfaContext? context,
  }) async {
    final storeKey = _storeKey(profileId, incognito, profiles);
    if (storeKey == null) return _invalidProfile();
    final result = await CreateHeadlessWebViewUseCase(port).call(
      CreateHeadlessWebViewIntent(
        profileId: storeKey,
        initialUrl: initialUrl,
        settingsJson: settingsJson,
        maxLiveInstances: maxLiveInstances,
      ),
      context ?? ZfaContext.root(traceId: 'webview-create-headless'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        context: context,
      ),
    );
  }

  /// Opens the in-app browser at [url] and returns its controller.
  ///
  /// The platform adapter checks the URL scheme before any view is created.
  static Future<Result<WebViewController, AppFailure>> openBrowser({
    required WebViewPlatformPort port,
    required String url,
    String? chromeJson,
    ZfaContext? context,
  }) async {
    final result = await OpenBrowserUseCase(port).call(
      OpenBrowserIntent(url: url, chromeJson: chromeJson),
      context ?? ZfaContext.root(traceId: 'webview-open-browser'),
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(
      WebViewController(
        handle: result.valueOrNull!,
        port: port,
        context: context,
      ),
    );
  }

  /// Closes the browser view this controller drives.
  Future<Result<WebViewHandle, AppFailure>> closeBrowser() {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return CloseBrowserUseCase(_port)
        .call(CloseBrowserIntent(webViewId: handle.id), _context);
  }

  /// Loads a request in this view.
  Future<Result<NavigationState, AppFailure>> loadRequest({
    String? uri,
    String loadType = 'remote',
    String method = 'get',
    String headersJson = '{}',
    String? body,
    String? html,
    String? baseUri,
  }) {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return LoadRequestUseCase(_port).call(
      LoadRequestIntent(
        webViewId: handle.id,
        loadType: loadType,
        uri: uri,
        method: method,
        headersJson: headersJson,
        body: body,
        html: html,
        baseUri: baseUri,
      ),
      _context,
    );
  }

  /// Evaluates [script] in the page and returns the typed result.
  ///
  /// The script's completion value is awaited; when it is a function it is
  /// invoked with [arguments]. A thrown error comes back as the typed
  /// exception leaf carrying the JS message and stack (FR-002), never as a
  /// crash.
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript({
    required String script,
    List<Object?> arguments = const <Object?>[],
  }) {
    final refusal = _refuseIfDisposed<JavaScriptResult>();
    if (refusal != null) return Future.value(refusal);
    final String argumentsJson;
    try {
      argumentsJson = jsonEncode(arguments);
    } on JsonUnsupportedObjectError {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'arguments are not JSON-serializable',
            code: 'webview.invalidRequest',
          ),
        ),
      );
    }
    if (utf8.encode(argumentsJson).length > maxEvaluationArgumentBytes) {
      return Future.value(
        Result.err(
          AppFailure.boundaryViolation(
            message: 'The arguments exceed $maxEvaluationArgumentBytes bytes',
            violations: const [],
            code: 'webview.argumentsTooLarge',
          ),
        ),
      );
    }
    return EvaluateJavaScriptUseCase(_port).call(
      EvaluateJavaScriptIntent(
        webViewId: handle.id,
        script: composeJavaScriptEvaluation(
          script,
          argumentsJson: argumentsJson,
        ),
      ),
      _context,
    );
  }

  /// Reads the cookies visible to [url].
  Future<Result<CookieCollection, AppFailure>> readCookies({required Uri url}) {
    final refusal = _refuseIfDisposed<CookieCollection>();
    if (refusal != null) return Future.value(refusal);
    return ReadCookiesUseCase(_port).call(
      ReadCookiesIntent(webViewId: handle.id, url: url.toString()),
      _context,
    );
  }

  /// Removes every cookie in this view's profile.
  Future<Result<void, AppFailure>> clearCookies() {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.clearCookies(handle.id);
  }

  /// Creates or updates the cookie identified by `(name, domain, path)`.
  Future<Result<Cookie, AppFailure>> setCookie({
    required String name,
    required String value,
    required String domain,
    required String path,
    DateTime? expiresAt,
    bool secure = false,
    bool httpOnly = false,
    String sameSite = 'unspecified',
  }) {
    final refusal = _refuseIfDisposed<Cookie>();
    if (refusal != null) return Future.value(refusal);
    return SetCookieUseCase(_port).call(
      SetCookieIntent(
        webViewId: handle.id,
        name: name,
        value: value,
        domain: domain,
        path: path,
        expiresAt: expiresAt?.toUtc().toIso8601String(),
        secure: secure,
        httpOnly: httpOnly,
        sameSite: sameSite,
      ),
      _context,
    );
  }

  /// Deletes the cookie named [name], optionally scoped by domain and path.
  Future<Result<WebViewHandle, AppFailure>> deleteCookie({
    required String name,
    String? domain,
    String? path,
  }) {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return DeleteCookieUseCase(_port).call(
      DeleteCookieIntent(
        webViewId: handle.id,
        name: name,
        domain: domain,
        path: path,
      ),
      _context,
    );
  }

  /// Writes [entries] into [area] of the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> writeStorage({
    required String area,
    required Map<String, String> entries,
    String? origin,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return WriteStorageUseCase(_port).call(
      WriteStorageIntent(
        webViewId: handle.id,
        area: area,
        entriesJson: jsonEncode(entries),
        origin: origin,
      ),
      _context,
    );
  }

  /// Reads [area] of the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> readStorage({
    required String area,
    String? origin,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return ReadStorageUseCase(_port).call(
      ReadStorageIntent(webViewId: handle.id, area: area, origin: origin),
      _context,
    );
  }

  /// Clears [area] of the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> clearStorage({
    required String area,
    String? origin,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return ClearStorageUseCase(_port).call(
      ClearStorageIntent(webViewId: handle.id, area: area, origin: origin),
      _context,
    );
  }

  /// Lists the origins holding storage data in this view's profile.
  ///
  /// A null [area] asks for every area; each origin appears exactly once
  /// (FR-009).
  Future<Result<List<String>, AppFailure>> listStorageOrigins({String? area}) {
    final refusal = _refuseIfDisposed<List<String>>();
    if (refusal != null) return Future.value(refusal);
    return _port.listStorageOrigins(handle.id, area: area);
  }

  /// Reads [area] of [origin] from this view's profile (FR-010).
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage({
    required String origin,
    required String area,
  }) {
    final refusal = _refuseIfDisposed<StorageSnapshot>();
    if (refusal != null) return Future.value(refusal);
    return _port.readOriginStorage(handle.id, origin, area);
  }

  /// Deletes [area] of [origin] (every area when null) from this view's
  /// profile (FR-011).
  Future<Result<void, AppFailure>> deleteOriginStorage({
    required String origin,
    String? area,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.deleteOriginStorage(handle.id, origin, area: area);
  }

  /// Deletes every storage origin of this view's profile (FR-011).
  Future<Result<void, AppFailure>> deleteAllStorage() {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.deleteAllStorage(handle.id);
  }

  /// Registers [onCall] as the page bridge handler named [handler].
  Future<Result<void, AppFailure>> registerBridgeHandler({
    required String handler,
    required Future<String> Function(String payloadJson) onCall,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.registerBridgeHandler(handle.id, handler, onCall);
  }

  /// Removes a previously registered bridge handler.
  Future<Result<void, AppFailure>> unregisterBridgeHandler({
    required String handler,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.unregisterBridgeHandler(handle.id, handler);
  }

  /// Applies a settings change to this view.
  ///
  /// Only the fields that differ from the view's current settings reach the
  /// platform (FR-012).
  Future<Result<WebViewHandle, AppFailure>> applySettings({
    required String settingsJson,
  }) {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return ApplySettingsUseCase(_port)
        .call(
          ApplySettingsIntent(webViewId: handle.id, settingsJson: settingsJson),
          _context,
        )
        .then((result) {
          final updated = result.valueOrNull;
          if (updated != null) _settingsReport = updated.settingsReport;
          return result;
        });
  }

  /// Injects [script] into this view.
  Future<Result<void, AppFailure>> addUserScript(UserScript script) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.addUserScript(handle.id, script);
  }

  /// Removes the injected script [scriptId].
  Future<Result<void, AppFailure>> removeUserScript(String scriptId) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.removeUserScript(handle.id, scriptId);
  }

  /// The scripts currently injected into this view.
  Future<Result<List<UserScript>, AppFailure>> userScripts() {
    final refusal = _refuseIfDisposed<List<UserScript>>();
    if (refusal != null) return Future.value(refusal);
    return _port.userScripts(handle.id);
  }

  /// Posts one bridge message to the page listener.
  Future<Result<void, AppFailure>> sendBridgeMessage({
    required String handler,
    required String payloadJson,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.sendBridgeMessage(handle.id, handler, payloadJson);
  }

  /// Registers [onMessage] as the JavaScript handler named [name].
  ///
  /// The page payload is decoded from JSON before [onMessage] sees it, and its
  /// return value is encoded as the JSON reply the page promise resolves
  /// with (FR-005). A duplicate name is refused with
  /// `webview.bridgeHandlerExists` (FR-006).
  Future<Result<void, AppFailure>> registerJavaScriptHandler({
    required String name,
    required Future<Object?> Function(Object? payload) onMessage,
  }) => registerBridgeHandler(
    handler: name,
    onCall: (payloadJson) async {
      final decoded = payloadJson.isEmpty ? null : jsonDecode(payloadJson);
      final reply = await onMessage(decoded);
      return jsonEncode(reply);
    },
  );

  /// Removes the JavaScript handler named [name] (FR-004).
  Future<Result<void, AppFailure>> unregisterJavaScriptHandler({
    required String name,
  }) => unregisterBridgeHandler(handler: name);

  /// Injects [content] as CSS at [injectionTime] (FR-008).
  Future<Result<void, AppFailure>> injectStyleSheet({
    required InjectionContent content,
    ScriptInjectionTime injectionTime = const DocumentEnd(),
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.injectStyle(handle.id, content, injectionTime: injectionTime);
  }

  /// Injects [content] as JavaScript at [injectionTime] (FR-009).
  Future<Result<void, AppFailure>> injectJavaScript({
    required InjectionContent content,
    ScriptInjectionTime injectionTime = const DocumentEnd(),
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.injectJavaScript(
      handle.id,
      content,
      injectionTime: injectionTime,
    );
  }

  /// Adds every script and style of [group] as one removable unit (FR-011).
  Future<Result<void, AppFailure>> addUserScriptGroup(UserScriptGroup group) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.addUserScriptGroup(handle.id, group);
  }

  /// Removes the whole group [groupId] and everything it injected.
  Future<Result<void, AppFailure>> removeUserScriptGroup(String groupId) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.removeUserScriptGroup(handle.id, groupId);
  }

  /// Opens a message channel to the page (FR-012).
  Future<Result<WebMessageChannel, AppFailure>>
  createWebMessageChannel() async {
    final refusal = _refuseIfDisposed<WebMessageChannel>();
    if (refusal != null) return refusal;
    final created = await _port.createWebMessageChannel(handle.id);
    if (created.isOk) _openChannels.add(created.valueOrNull!.id);
    return created;
  }

  /// Posts [data] to [channelId]; the page must have a channel listener.
  Future<Result<void, AppFailure>> postWebMessage({
    required String channelId,
    required Object? data,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    final String dataJson;
    try {
      dataJson = jsonEncode(data);
    } on JsonUnsupportedObjectError {
      return Future.value(
        Result.err(
          AppFailure.unexpected(
            message: 'data is not JSON-serializable',
            code: 'webview.invalidRequest',
          ),
        ),
      );
    }
    return _port.postWebMessage(handle.id, channelId, dataJson);
  }

  /// Closes [channelId]; nothing is delivered on either side afterwards.
  Future<Result<void, AppFailure>> closeWebMessageChannel({
    required String channelId,
  }) async {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return refusal;
    final closed = await _port.closeWebMessageChannel(handle.id, channelId);
    if (closed.isOk) _openChannels.remove(channelId);
    return closed;
  }

  /// Answers the passkey ceremony [requestId] with [result] (FR-002).
  ///
  /// A cancelled flow answers [PasskeyCancelled]; the page's promise rejects
  /// with a cancellation error instead of hanging (SC-002).
  Future<Result<void, AppFailure>> respondToPasskey({
    required String requestId,
    required PasskeyResult result,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToPasskey(handle.id, requestId, result);
  }

  /// Answers the authentication challenge [challengeId] with [response].
  ///
  /// A challenge that is stale or already answered is refused with
  /// `webview.staleChallenge` (FR-010); a disposed view with
  /// `webview.disposed` (FR-012).
  Future<Result<void, AppFailure>> respondToAuthChallenge({
    required String challengeId,
    required AuthChallengeResponse response,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToAuthChallenge(handle.id, challengeId, response);
  }

  /// Answers the notification permission request [requestId] (FR-004).
  ///
  /// The decision is remembered for the session (SC-003).
  Future<Result<void, AppFailure>> respondToNotificationPermission({
    required String requestId,
    required NotificationPermission permission,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToNotificationPermission(
      handle.id,
      requestId,
      permission,
    );
  }

  /// Answers the JavaScript dialog [requestId] (FR-001).
  ///
  /// A request that was never delivered, or was already answered, is refused
  /// typed by the adapter (FR-013).
  Future<Result<void, AppFailure>> respondToJavaScriptDialog({
    required String requestId,
    required JavaScriptDialogResponse response,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToJavaScriptDialog(handle.id, requestId, response);
  }

  /// Answers the permission request [requestId] (FR-006).
  Future<Result<void, AppFailure>> respondToPermission({
    required String requestId,
    required bool granted,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToPermission(handle.id, requestId, granted);
  }

  /// Answers the new-window request [requestId] (FR-007).
  Future<Result<void, AppFailure>> respondToWindow({
    required String requestId,
    required bool allow,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToWindow(handle.id, requestId, allow);
  }

  /// Answers the file-chooser request [requestId]; empty [paths] cancels
  /// (FR-008).
  Future<Result<void, AppFailure>> respondToFileChooser({
    required String requestId,
    required List<String> paths,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToFileChooser(handle.id, requestId, paths);
  }

  /// Answers the download request [requestId] (FR-010).
  Future<Result<void, AppFailure>> respondToDownload({
    required String requestId,
    required bool allow,
    String? destinationPath,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToDownload(
      handle.id,
      requestId,
      allow,
      destinationPath: destinationPath,
    );
  }

  /// Dismisses the context-menu request [requestId] (FR-011).
  Future<Result<void, AppFailure>> respondToContextMenu({
    required String requestId,
  }) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.respondToContextMenu(handle.id, requestId);
  }

  /// Installs [rules] as content blockers of this view (FR-012).
  Future<Result<void, AppFailure>> addContentBlockerRules(
    List<ContentBlockerRule> rules,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.addContentBlockerRules(handle.id, rules);
  }

  /// Removes the content blocker rules named by [identifiers] (FR-012).
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    List<String> identifiers,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.removeContentBlockerRules(handle.id, identifiers);
  }

  /// Displays [notification]; it must have been granted first (FR-005).
  Future<Result<void, AppFailure>> showNotification(
    WebNotification notification,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.showNotification(handle.id, notification);
  }

  /// Starts capturing this view's traffic.
  Future<Result<CaptureLog, AppFailure>> startCapture({
    int? capacity,
    int? bodyByteLimit,
  }) {
    final refusal = _refuseIfDisposed<CaptureLog>();
    if (refusal != null) return Future.value(refusal);
    return StartCaptureUseCase(_port).call(
      StartCaptureIntent(
        webViewId: handle.id,
        capacity: capacity,
        bodyByteLimit: bodyByteLimit,
      ),
      _context,
    );
  }

  /// Stops capturing and returns what was captured.
  Future<Result<CaptureLog, AppFailure>> stopCapture() {
    final refusal = _refuseIfDisposed<CaptureLog>();
    if (refusal != null) return Future.value(refusal);
    return StopCaptureUseCase(_port)
        .call(StopCaptureIntent(webViewId: handle.id), _context);
  }

  /// Reads the captured exchanges, newest first.
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges({int? limit}) {
    final refusal = _refuseIfDisposed<CaptureLog>();
    if (refusal != null) return Future.value(refusal);
    return ReadCapturedExchangesUseCase(_port).call(
      ReadCapturedExchangesIntent(webViewId: handle.id, limit: limit),
      _context,
    );
  }

  /// Reloads the current document.
  Future<Result<NavigationState, AppFailure>> reload() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReloadUseCase(_port)
        .call(ReloadIntent(webViewId: handle.id), _context);
  }

  /// Stops the in-flight load.
  Future<Result<NavigationState, AppFailure>> stopLoading() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return StopLoadingUseCase(_port)
        .call(StopLoadingIntent(webViewId: handle.id), _context);
  }

  /// Navigates history one entry back.
  Future<Result<NavigationState, AppFailure>> goBack() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    final current = _navigationState.value;
    if (!current.canGoBack) return Future.value(Result.ok(current));
    return GoBackUseCase(_port)
        .call(GoBackIntent(webViewId: handle.id), _context);
  }

  /// Navigates history one entry forward.
  Future<Result<NavigationState, AppFailure>> goForward() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    final current = _navigationState.value;
    if (!current.canGoForward) return Future.value(Result.ok(current));
    return GoForwardUseCase(_port)
        .call(GoForwardIntent(webViewId: handle.id), _context);
  }

  /// Reads the current navigation state.
  Future<Result<NavigationState, AppFailure>> readNavigationState() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReadNavigationStateUseCase(_port)
        .call(ReadNavigationStateIntent(webViewId: handle.id), _context);
  }

  /// Reads the back-forward list and caches it for index validation.
  Future<Result<WebHistory, AppFailure>> readWebHistory() {
    final refusal = _refuseIfDisposed<WebHistory>();
    if (refusal != null) return Future.value(refusal);
    final serial = ++_webHistorySerial;
    return ReadWebHistoryUseCase(_port)
        .call(ReadWebHistoryIntent(webViewId: handle.id), _context)
        .then((result) {
          // A newer read or an invalidation wins over this completion, and a
          // disposed controller drops it: the cache never goes backwards.
          if (serial == _webHistorySerial && !_disposed && result.isOk) {
            _webHistory.value = result.valueOrNull;
          }
          return result;
        });
  }

  /// Navigates to the history entry at [index].
  ///
  /// The index is validated against the cached (or freshly read) history before
  /// any command reaches the platform.
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    int index,
  ) async {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return refusal;
    var history = _webHistory.value;
    if (history == null) {
      final read = await readWebHistory();
      if (read.isErr) return Result.err(read.errorOrNull!);
      history = read.valueOrNull!;
    }
    if (index < 0 || index >= history.entries.length) {
      return Result.err(
        AppFailure.unexpected(
          message: 'History index $index is out of range',
          code: 'webview.invalidRequest',
        ),
      );
    }
    return GoToHistoryEntryUseCase(_port)
        .call(
          GoToHistoryEntryIntent(webViewId: handle.id, index: index),
          _context,
        )
        .then((result) {
          // The back-forward list can change under a navigation (a new
          // navigation truncates the forward entries), so the cached list is
          // no longer trustworthy. Bumping the serial also drops any read
          // still in flight from before the navigation.
          if (result.isOk) {
            _webHistorySerial++;
            if (!_disposed) _webHistory.value = null;
          }
          return result;
        });
  }

  /// Reloads the current page bypassing the cache.
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReloadFromOriginUseCase(_port)
        .call(ReloadFromOriginIntent(webViewId: handle.id), _context);
  }

  /// Reads one atomic page snapshot.
  Future<Result<PageInfo, AppFailure>> readPageInfo() {
    final refusal = _refuseIfDisposed<PageInfo>();
    if (refusal != null) return Future.value(refusal);
    final serial = ++_pageInfoSerial;
    return ReadPageInfoUseCase(_port)
        .call(ReadPageInfoIntent(webViewId: handle.id), _context)
        .then((result) {
          // A newer read wins over this completion, and a disposed controller
          // drops it: the cached snapshot never goes backwards.
          if (serial == _pageInfoSerial && !_disposed && result.isOk) {
            _pageInfo.value = result.valueOrNull;
          }
          return result;
        });
  }

  /// Enables or disables pull-to-refresh on this view.
  Future<Result<void, AppFailure>> setPullToRefresh(bool enabled) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.setPullToRefresh(handle.id, enabled);
  }

  /// Takes the files dropped on this view since the previous call.
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles() {
    final refusal = _refuseIfDisposed<List<DroppedFile>>();
    if (refusal != null) return Future.value(refusal);
    return _port.takeDroppedFiles(handle.id);
  }

  /// Sets the app-defined context-menu entries of this view.
  Future<Result<void, AppFailure>> setContextMenuEntries(
    List<ContextMenuEntry> entries,
  ) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.setContextMenuEntries(handle.id, entries);
  }

  /// Reports the embedded view's logical size to the page.
  Future<Result<void, AppFailure>> reportViewSize(EmbeddedViewSize size) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.reportViewSize(handle.id, size);
  }

  /// Inserts [text] into the focused page element.
  Future<Result<void, AppFailure>> insertText(String text) {
    final refusal = _refuseIfDisposed<void>();
    if (refusal != null) return Future.value(refusal);
    return _port.insertText(handle.id, text);
  }

  /// Prints the page (or [frameName]) as [jobName] with [settings].
  Future<Result<PrintJob, AppFailure>> printPage({
    required String jobName,
    String? frameName,
    required PrintSettings settings,
  }) {
    final refusal = _refuseIfDisposed<PrintJob>();
    if (refusal != null) return Future.value(refusal);
    return PrintPageUseCase(_port)
        .call(
          PrintPageIntent(
            webViewId: handle.id,
            jobName: jobName,
            frameName: frameName,
            pageWidth: settings.options.pageSize.width,
            pageHeight: settings.options.pageSize.height,
            marginTop: settings.options.margins.top,
            marginRight: settings.options.margins.right,
            marginBottom: settings.options.margins.bottom,
            marginLeft: settings.options.margins.left,
            background: settings.options.background,
            copies: settings.copies,
          ),
          _context,
        )
        .then((result) {
          if (result.isOk) {
            final tracked = _printJobs.register(result.valueOrNull!);
            if (tracked.isErr) return Result.err(tracked.errorOrNull!);
          }
          return result;
        });
  }

  /// Creates a PDF of the page with [options].
  Future<Result<PdfDocument, AppFailure>> createPdf(PdfOptions options) {
    final refusal = _refuseIfDisposed<PdfDocument>();
    if (refusal != null) return Future.value(refusal);
    return CreatePdfUseCase(_port).call(
      CreatePdfIntent(
        webViewId: handle.id,
        pageWidth: options.pageSize.width,
        pageHeight: options.pageSize.height,
        marginTop: options.margins.top,
        marginRight: options.margins.right,
        marginBottom: options.margins.bottom,
        marginLeft: options.margins.left,
        background: options.background,
      ),
      _context,
    );
  }

  /// Reads the effective settings and the last apply report.
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings() {
    final refusal = _refuseIfDisposed<EffectiveSettings>();
    if (refusal != null) return Future.value(refusal);
    return ReadEffectiveSettingsUseCase(_port).call(
      ReadEffectiveSettingsIntent(
        webViewId: handle.id,
        requestNonce: 'effective-settings-${_instanceCounter++}',
      ),
      _context,
    );
  }

  /// Captures the viewport, or the [x],[y],[width],[height] region.
  Future<Result<Screenshot, AppFailure>> captureScreenshot({
    int? x,
    int? y,
    int? width,
    int? height,
  }) {
    final refusal = _refuseIfDisposed<Screenshot>();
    if (refusal != null) return Future.value(refusal);
    return CaptureScreenshotUseCase(_port).call(
      CaptureScreenshotIntent(
        webViewId: handle.id,
        x: x,
        y: y,
        width: width,
        height: height,
      ),
      _context,
    );
  }

  /// Saves the page as a web archive.
  Future<Result<WebArchive, AppFailure>> saveWebArchive() {
    final refusal = _refuseIfDisposed<WebArchive>();
    if (refusal != null) return Future.value(refusal);
    return SaveWebArchiveUseCase(_port)
        .call(SaveWebArchiveIntent(webViewId: handle.id), _context);
  }

  /// Opens [archive] in this view without network access.
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(WebArchive archive) {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return OpenWebArchiveUseCase(_port).call(
      OpenWebArchiveIntent(
        webViewId: handle.id,
        data: archive.bytes,
        mimeType: archive.mimeType,
      ),
      _context,
    );
  }

  /// Searches [query] in the page and updates [findSession].
  Future<Result<FindSession, AppFailure>> findInPage(String query) {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      FindInPageUseCase(_port)
          .call(FindInPageIntent(webViewId: handle.id, query: query), _context),
    );
  }

  /// Moves the active find match forward.
  Future<Result<FindSession, AppFailure>> findNext() {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      FindNextUseCase(_port)
          .call(FindNextIntent(webViewId: handle.id), _context),
    );
  }

  /// Moves the active find match back.
  Future<Result<FindSession, AppFailure>> findPrevious() {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      FindPreviousUseCase(_port)
          .call(FindPreviousIntent(webViewId: handle.id), _context),
    );
  }

  /// Clears the find session.
  Future<Result<FindSession, AppFailure>> clearFind() {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      ClearFindUseCase(_port)
          .call(ClearFindIntent(webViewId: handle.id), _context),
    );
  }

  /// Stops the active media capture and updates [mediaCaptureState].
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture() {
    final refusal = _refuseIfDisposed<MediaCaptureState>();
    if (refusal != null) return Future.value(refusal);
    return StopMediaCaptureUseCase(_port)
        .call(StopMediaCaptureIntent(webViewId: handle.id), _context)
        .then((result) {
          if (result.isOk) _mediaCaptureState = result.valueOrNull;
          return result;
        });
  }

  Future<Result<FindSession, AppFailure>> _trackFind(
    Future<Result<FindSession, AppFailure>> pending,
  ) => pending.then((result) {
    if (result.isOk) _findSession = result.valueOrNull;
    return result;
  });

  /// Disposes the view exactly once.
  ///
  /// A second call is a no-op success; every later operation is refused with
  /// `webview.disposed` without touching the platform.
  @override
  Future<Result<WebViewHandle, AppFailure>> dispose() async {
    if (_disposed) return Result.ok(handle);
    _disposed = true;
    await _eventSubscription?.cancel();
    _eventSubscription = null;
    _openChannels.clear();
    await _webMessages.close();
    await _printJobs.dispose();
    return DisposeWebViewUseCase(_port)
        .call(DisposeWebViewIntent(webViewId: handle.id), _context);
  }

  void _onEvent(WebViewEvent event) {
    if (_disposed) return;
    final current = _navigationState.value;
    switch (event) {
      case LoadStarted(:final url):
        _navigationState.value = current.copyWith(
          url: url,
          isLoading: true,
          progress: 0,
        );
      case ProgressChanged(:final progress):
        _navigationState.value = current.copyWith(
          progress: progress,
          isLoading: progress < 1,
        );
      case LoadStopped(:final url, :final title):
        _navigationState.value = current.copyWith(
          url: url ?? current.url,
          title: title,
          isLoading: false,
          progress: 1,
        );
      case LoadFailed():
        _navigationState.value = current.copyWith(isLoading: false);
      case NavigationStateChanged(
        :final url,
        :final title,
        :final progress,
        :final canGoBack,
        :final canGoForward,
      ):
        _navigationState.value = NavigationState.fromTrusted(
          url: url,
          title: title,
          isLoading: progress < 1,
          progress: progress,
          canGoBack: canGoBack,
          canGoForward: canGoForward,
        );
      case Disposed():
        _navigationState.value = current.copyWith(isLoading: false);
      case PageTitleChanged(:final title):
        _navigationState.value = current.copyWith(title: title);
      case PageUrlChanged(:final url):
        _navigationState.value = current.copyWith(url: url);
      case HistoryChanged(:final canGoBack, :final canGoForward):
        // The back-forward list changed, so any cached copy is stale and any
        // read still in flight from before the change is dropped.
        _webHistorySerial++;
        _webHistory.value = null;
        _navigationState.value = current.copyWith(
          canGoBack: canGoBack,
          canGoForward: canGoForward,
        );
      case WebMessageReceived(
        :final channelId,
        :final dataJson,
        :final sourceOrigin,
        :final sourceFrameId,
      ):
        // A message on a closed (or never opened) channel is dropped.
        if (_openChannels.contains(channelId)) {
          _webMessages.add(
            WebMessage.fromTrusted(
              channelId: channelId,
              dataJson: dataJson,
              sourceOrigin: sourceOrigin,
              sourceFrameId: sourceFrameId,
            ),
          );
        }
      case PrintJobStateChanged(:final jobId, :final state):
        _printJobs.transition(jobId, state);
      case MediaCaptureStateChanged(:final state):
        _mediaCaptureState = state;
      case Created() ||
          BridgeMessageReceived() ||
          CaptureRecorded() ||
          PasskeyRequested() ||
          NotificationPermissionRequested() ||
          NotificationClicked() ||
          JavaScriptDialogRequested() ||
          ConsoleMessageLogged() ||
          HttpErrorReceived() ||
          NetworkErrorReceived() ||
          ProcessTerminated() ||
          ProcessUnresponsive() ||
          PermissionRequested() ||
          WindowRequested() ||
          FileChooserRequested() ||
          FullscreenChanged() ||
          DownloadRequested() ||
          DownloadProgressChanged() ||
          ContextMenuRequested() ||
          HttpAuthRequested() ||
          ClientCertRequested() ||
          ServerTrustRequested() ||
          SslErrorOccurred() ||
          SafeBrowsingHitOccurred():
        break;
    }
  }

  Result<T, AppFailure>? _refuseIfDisposed<T>() {
    if (_disposed) {
      return Result.err(
        AppFailure.conflict(
          message: 'The WebView has been disposed',
          code: 'webview.disposed',
        ),
      );
    }
    if (_context.cancellation.isCancelled) {
      return Result.err(
        AppFailure.cancelled(
          message: 'The operation was cancelled',
          code: 'webview.cancelled',
        ),
      );
    }
    return null;
  }
}
