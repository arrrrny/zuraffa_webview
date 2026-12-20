import 'package:zuraffa_core/zuraffa_core.dart';

import '../entities/effective_settings/effective_settings.dart';
import '../entities/auth_challenge_response/auth_challenge_response.dart';
import '../entities/auth_credentials/auth_credentials.dart';
import '../entities/capture_log/capture_log.dart';
import '../entities/cookie/cookie.dart';
import '../entities/localhost_server/localhost_server.dart';
import '../entities/print_job_list/print_job_list.dart';
import '../entities/proxy_settings/proxy_settings.dart';
import '../entities/service_worker_list/service_worker_list.dart';
import '../entities/trace_event/trace_event.dart';
import '../entities/tracing_settings/tracing_settings.dart';
import '../entities/web_auth_session_result/web_auth_session_result.dart';
import '../entities/content_blocker_rule/content_blocker_rule.dart';
import '../entities/injection_content/injection_content.dart';
import '../entities/interception_rule/interception_rule.dart';
import '../entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../entities/script_injection_time/script_injection_time.dart';
import '../entities/user_script/user_script.dart';
import '../entities/user_script_group/user_script_group.dart';
import '../entities/web_message/web_message.dart';
import '../entities/web_message_channel/web_message_channel.dart';
import '../entities/cookie_collection/cookie_collection.dart';
import '../entities/find_session/find_session.dart';
import '../entities/media_capture_state/media_capture_state.dart';
import '../entities/print_job/print_job.dart';
import '../entities/screenshot/screenshot.dart';
import '../entities/web_archive/web_archive.dart';
import '../entities/dropped_file/dropped_file.dart';
import '../entities/java_script_result/java_script_result.dart';
import '../entities/navigation_state/navigation_state.dart';
import '../entities/pdf_document/pdf_document.dart';
import '../entities/notification_permission/notification_permission.dart';
import '../entities/page_info/page_info.dart';
import '../entities/passkey_result/passkey_result.dart';
import '../entities/storage_snapshot/storage_snapshot.dart';
import '../entities/swept_stores_result/swept_stores_result.dart';
import '../entities/web_history/web_history.dart';
import '../entities/platform_capabilities/platform_capabilities.dart';
import '../entities/web_notification/web_notification.dart';
import '../entities/web_view_event/web_view_event.dart';
import '../entities/web_view_handle/web_view_handle.dart';
import '../intents/read_effective_settings_intent.dart';
import '../intents/apply_settings_intent.dart';
import '../intents/capture_screenshot_intent.dart';
import '../intents/clear_find_intent.dart';
import '../intents/clear_storage_intent.dart';
import '../intents/close_browser_intent.dart';
import '../intents/create_headless_webview_intent.dart';
import '../intents/create_pdf_intent.dart';
import '../intents/create_webview_intent.dart';
import '../intents/delete_cookie_intent.dart';
import '../intents/dispose_webview_intent.dart';
import '../intents/evaluate_javascript_intent.dart';
import '../intents/find_in_page_intent.dart';
import '../intents/find_next_intent.dart';
import '../intents/find_previous_intent.dart';
import '../intents/go_back_intent.dart';
import '../intents/go_forward_intent.dart';
import '../intents/go_to_history_entry_intent.dart';
import '../intents/open_web_archive_intent.dart';
import '../intents/print_page_intent.dart';
import '../intents/read_page_info_intent.dart';
import '../intents/read_web_history_intent.dart';
import '../intents/reload_from_origin_intent.dart';
import '../intents/load_request_intent.dart';
import '../intents/open_browser_intent.dart';
import '../intents/read_captured_exchanges_intent.dart';
import '../intents/read_cookies_intent.dart';
import '../intents/read_navigation_state_intent.dart';
import '../intents/read_storage_intent.dart';
import '../intents/save_web_archive_intent.dart';
import '../intents/set_cookie_intent.dart';
import '../intents/start_capture_intent.dart';
import '../intents/stop_capture_intent.dart';
import '../intents/stop_media_capture_intent.dart';
import '../intents/sweep_orphaned_stores_intent.dart';
import '../intents/write_storage_intent.dart';
import '../intents/reload_intent.dart';
import '../intents/stop_loading_intent.dart';
import '../intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import '../intents/clear_proxy_intent/clear_proxy_intent.dart';
import '../intents/configure_tracing_intent/configure_tracing_intent.dart';
import '../intents/delete_credentials_intent/delete_credentials_intent.dart';
import '../intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import '../intents/list_service_workers_intent/list_service_workers_intent.dart';
import '../intents/read_credentials_intent/read_credentials_intent.dart';
import '../intents/read_proxy_intent/read_proxy_intent.dart';
import '../intents/set_proxy_intent/set_proxy_intent.dart';
import '../intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import '../intents/start_tracing_intent/start_tracing_intent.dart';
import '../intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import '../intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import '../intents/stop_tracing_intent/stop_tracing_intent.dart';
import '../intents/store_credentials_intent/store_credentials_intent.dart';
import '../intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
import 'print_job_registry.dart';
import 'profile_store_key_resolver.dart';

/// The single seam between the Dart core and every platform engine.
///
/// This interface is an inward-facing abstraction owned by the domain: the
/// generated use cases depend on it, and the data-layer adapters implement it
/// over an injected transport. Adapters never add policy
/// (contracts/platform-port.md).
///
/// Request events (a JavaScript dialog, permission, new window, file chooser,
/// download or context menu) stay answerable until the app answers them. An
/// unanswered request is answered with its documented default when the
/// adapter's response timeout elapses, and every pending request is answered
/// before a dispose: a dialog is dismissed, a permission and a window are
/// denied, a file chooser and a download are cancelled, and a context menu is
/// dismissed. Each request is answered exactly once.
///
/// Every operation returns its outcome as a [Result] and MUST NOT throw: a
/// platform error is mapped to `AppFailure.from(error, stackTrace)`, so the
/// generated use cases can rely on the result contract.
///
/// `requestId` is a correlation id, not an idempotency key. One [ZfaContext]
/// is shared by every call on a controller, so distinct operations may carry
/// the same value; adapters MUST NOT deduplicate or collapse requests on it.
abstract interface class WebViewPlatformPort {
  /// The event stream of [webViewId], in engine order.
  ///
  /// The stream is closed when the view is disposed and emits nothing after.
  Stream<WebViewEvent> eventsOf(String webViewId);

  /// What this adapter supports, declared by the platform engine.
  PlatformCapabilities get capabilities;

  /// The platform this adapter serves (`android`, `ios`, `macos`, `web`,
  /// `windows`, `linux`).
  String get platform;

  /// The profile store keys this adapter's platform data lives under.
  ProfileStoreKeyResolver get profileStoreKeys;

  /// The navigation state of [webViewId] before any event arrives.
  ///
  /// The adapter decodes it at the boundary, so presentation starts from a
  /// typed value instead of constructing one.
  NavigationState initialNavigationStateOf(String webViewId);

  /// Mints the print-job registry of one view.
  PrintJobRegistry createPrintJobRegistry();

  /// Reads the current navigation state of [ReadNavigationStateIntent.webViewId].
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts loading [LoadRequestIntent]'s request in its target view and
  /// returns the navigation state at dispatch.
  ///
  /// Load progress arrives as events.
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reloads the current document of [ReloadIntent.webViewId] and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops the in-flight load of [StopLoadingIntent.webViewId] and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Navigates [GoBackIntent.webViewId] one entry back and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Navigates [GoForwardIntent.webViewId] one entry forward and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Disposes [DisposeWebViewIntent.webViewId] and returns its handle.
  ///
  /// Adapters MUST release the engine; the live-view count returns to zero.
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Creates a view for [CreateWebViewIntent] and returns its handle.
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Evaluates [EvaluateJavaScriptIntent.script] in its view.
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stores [SetCookieIntent] in its view's profile and returns the cookie.
  /// Installs the ordered [rules] that decide how [webViewId] handles its
  /// requests. An empty list disables interception.
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  );

  /// Applies a settings change to [ApplySettingsIntent.webViewId].
  ///
  /// Only the fields that changed are sent to the host (FR-012).
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Injects [script] into the page of [webViewId].
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  );

  /// Removes the injected script [scriptId] from [webViewId].
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  );

  /// The scripts currently injected into [webViewId].
  Future<Result<List<UserScript>, AppFailure>> userScripts(String webViewId);

  /// Creates or updates the cookie described by [SetCookieIntent].
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the cookies visible to [ReadCookiesIntent.url].
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Writes [WriteStorageIntent] entries into the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the web storage of [ReadStorageIntent.area] for its page.
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Clears [ClearStorageIntent.area] for its page.
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Lists the origins holding [area] data in the profile of [webViewId].
  ///
  /// A null [area] asks for every area; each origin appears once (FR-009).
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  });

  /// Reads [area] of [origin] from the profile of [webViewId] (FR-010).
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  );

  /// Deletes [area] of [origin] (every area when null) from the profile
  /// (FR-011).
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  });

  /// Deletes every storage origin of the profile of [webViewId] (FR-011).
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId);

  /// Creates a headless view under the process-wide live-instance cap.
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Removes every cookie in the profile of [webViewId].
  Future<Result<void, AppFailure>> clearCookies(String webViewId);

  /// Deletes a cookie and returns the view handle.
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts capture for a view and returns the current log.
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops capture for a view and returns the final log.
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the capture log of a view.
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Registers [handler] on the page bridge of [webViewId].
  ///
  /// [callback] receives the page's JSON payload and returns the JSON reply.
  /// A duplicate name is refused with `webview.bridgeHandlerExists`.
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  );

  /// Removes a previously registered bridge [handler].
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  );

  /// Posts one bridge message to the page listener of [webViewId].
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  );

  /// Injects [content] as CSS into [webViewId] at [injectionTime] (FR-008).
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  });

  /// Injects [content] as JavaScript into [webViewId] at [injectionTime]
  /// (FR-009).
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  });

  /// Adds every script and style of [group] as one removable unit (FR-011).
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  );

  /// Removes the whole group [groupId] from [webViewId].
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  );

  /// Opens a messaging channel on [webViewId] (FR-012).
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  );

  /// Posts [dataJson] to [channelId]; a closed channel refuses typed.
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  );

  /// Closes [channelId]; no message is delivered on either side afterwards.
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  );

  /// Messages posted by the page of [webViewId] (FR-013).
  ///
  /// The stream closes when the view is disposed (FR-014).
  Stream<WebMessage> webMessagesOf(String webViewId);

  /// Opens a browser surface at [OpenBrowserIntent.url].
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Closes the browser of [CloseBrowserIntent.webViewId].
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Navigates [GoToHistoryEntryIntent.webViewId] to a history entry.
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the back-forward list of [ReadWebHistoryIntent.webViewId].
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reloads [ReloadFromOriginIntent.webViewId] bypassing the cache.
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads one atomic page snapshot of [ReadPageInfoIntent.webViewId].
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the effective settings and the last apply report of
  /// [ReadEffectiveSettingsIntent.webViewId].
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Sets the proxy route of the profile named by
  /// [SetProxyIntent.profileId] (the process default profile when null) and
  /// returns it.
  ///
  /// A missing host clears that profile's proxy; an out-of-range port is a
  /// typed validation failure (FR-001, FR-009).
  ///
  /// Routes are kept per profile: setting one profile's route never
  /// overwrites another profile's route, and a tab created for a background
  /// profile receives that profile's route. A host that cannot keep routes
  /// apart answers with a typed `webview.unsupported` failure instead of
  /// reporting a route as applied.
  ///
  /// The Darwin hosts (macOS, iOS) honor only a plaintext HTTP CONNECT
  /// endpoint described by a bare [SetProxyIntent.host] and port. WebKit's
  /// `ProxyConfiguration` carries no proxy credentials, bypass list or TLS
  /// proxy leg, so a configuration carrying any of those (or a URL-shaped
  /// host with a scheme or userinfo) is refused with a typed
  /// `webview.unsupported` failure instead of being silently applied as a
  /// different route. Route such traffic through your own loopback proxy.
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the proxy configuration of [ReadProxyIntent.profileId] (the
  /// process default profile when null) (FR-001).
  ///
  /// It never reports a configuration the engine could not honor: an
  /// unhonorable [setProxy] was refused, not stored.
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Clears the proxy of [ClearProxyIntent.profileId] (the process default
  /// profile when null) and returns the empty configuration (FR-001).
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stores [StoreCredentialsIntent] in the persistent credentials database
  /// (FR-003).
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the credentials of a host and realm (FR-003).
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Deletes the credentials of a host and realm (FR-003).
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts the localhost server rooted at a directory and port (FR-004).
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops the localhost server and releases its port (FR-004, FR-011).
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Lists the profile's service workers (FR-005).
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Unregisters the service worker registered at a scope (FR-005).
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Configures the tracing categories and destination (FR-006).
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts tracing and returns the active settings (FR-006).
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops tracing; the trace event stream ends (FR-006, FR-011).
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// The trace events of the running trace (FR-006).
  Stream<TraceEvent> get traceEvents;

  /// Opens a web authentication session and resolves with its callback
  /// result (FR-007).
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Lists the print jobs of the platform (FR-008).
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Cancels one print job and returns the remaining jobs (FR-008).
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Answers the passkey ceremony [requestId] of [webViewId] with [result].
  ///
  /// [result] is the credential, a cancellation or a failure the page receives
  /// (FR-002). A request that was never delivered is refused typed (FR-003).
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  );

  /// Answers the authentication challenge [challengeId] of [webViewId] with
  /// [response] (FR-002, FR-004..FR-007).
  ///
  /// The response must match the challenge kind; a challenge that is unknown,
  /// superseded or already answered is refused with `webview.staleChallenge`
  /// (FR-010), and a disposed view with `webview.disposed` (FR-012).
  ///
  /// A platform delivers the challenge kinds its engine reports: a host with
  /// no safe-browsing API never emits [SafeBrowsingHitOccurred].
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  );

  /// Answers the notification permission request [requestId] of [webViewId].
  ///
  /// The decision is kept for the session and returned to the page (FR-004,
  /// SC-003).
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  );

  /// Answers the JavaScript dialog [requestId] of [webViewId] (FR-001).
  ///
  /// The response is delivered exactly once; a request that was never
  /// delivered, or was already answered, is refused typed (FR-013).
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  );

  /// Answers the permission request [requestId] of [webViewId] (FR-006).
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  );

  /// Answers the new-window request [requestId] of [webViewId] (FR-007).
  ///
  /// An allowed window returns the handle of the child view the platform
  /// host created for it, or null when the platform has no child to host
  /// (the window then loads in the requesting view, the documented fallback).
  Future<Result<WebViewHandle?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  );

  /// Answers the navigation decision [requestId] of [webViewId].
  ///
  /// [allow] keeps the navigation and cancels it otherwise; [download] saves
  /// the content instead of loading it. A request that was never delivered,
  /// or was already answered, is refused typed.
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  });

  /// Answers the file-chooser request [requestId] of [webViewId] (FR-008).
  ///
  /// An empty [paths] list cancels the chooser.
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  );

  /// Answers the download request [requestId] of [webViewId] (FR-010).
  ///
  /// When [allow] is true and [destinationPath] is given, the download is
  /// written there; otherwise the platform picks its documented destination.
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  });

  /// Dismisses the context-menu request [requestId] of [webViewId] (FR-011).
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  );

  /// Installs [rules] as content blockers of [webViewId] (FR-012).
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  );

  /// Removes the content blocker rules named by [identifiers] (FR-012).
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  );

  /// Displays [notification] in [webViewId] when its permission is granted.
  ///
  /// A view whose permission is not granted is refused typed (FR-005).
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  );

  /// Enables or disables pull-to-refresh for [webViewId].
  ///
  /// Platforms without a native refresh gesture answer `webview.unsupported`.
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  );

  /// Takes the files dropped on [webViewId] since the previous call.
  ///
  /// A platform that cannot accept drops answers `webview.unsupported`; an
  /// unsupported file type is rejected with `webview.unsupportedFileType`.
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  );

  /// Sets the app-defined [entries] of [webViewId]'s context menu.
  ///
  /// They are additive to the standard browser entries (FR-009).
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  );

  /// Reports the embedded view's logical [size] so the page sees a resize.
  ///
  /// The size crosses as its plain components: the adapter owns the wire
  /// entity, so presentation names layout pixels only.
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  });

  /// Inserts [text] into the focused element of [webViewId]'s page.
  ///
  /// An IME composition is committed exactly once (SC-001).
  Future<Result<void, AppFailure>> insertText(String webViewId, String text);

  /// Prints [PrintPageIntent.webViewId]'s page (or its named frame) with
  /// [PrintPageIntent.jobName] and [PrintPageIntent] settings.
  ///
  /// The returned job is observed through [WebViewEvent] `printJobStateChanged`
  /// leaves until it reaches a terminal state.
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Creates a PDF of [CreatePdfIntent.webViewId]'s page.
  ///
  /// The bytes of every page are returned in document order. The platform
  /// decides how many pages a very long document produces and reports it in
  /// [PdfDocument.pageCount].
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Captures the visible viewport of [CaptureScreenshotIntent.webViewId],
  /// or its requested region.
  ///
  /// The capture is of the current rendered content: an in-flight load is not
  /// awaited, so the behavior is the same whether or not a load is running.
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Saves [SaveWebArchiveIntent.webViewId]'s page as a web archive.
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Opens [OpenWebArchiveIntent.data] in its view without network access
  /// and returns the view's handle.
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Finds [FindInPageIntent.query] in its page and returns the session.
  ///
  /// An empty query clears the session.
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Moves the active find match of [FindNextIntent.webViewId] forward.
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Moves the active find match of [FindPreviousIntent.webViewId] back.
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Clears the find session of [ClearFindIntent.webViewId].
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops the active media capture of [StopMediaCaptureIntent.webViewId].
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Removes the OS profile data stores that no profile in
  /// [SweepOrphanedStoresIntent.activeProfileIds] owns.
  ///
  /// The store of `default` and of every active profile survives; a platform
  /// without per-profile OS stores answers `webview.unsupported`.
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  });
}
