import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/intents/read_effective_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/entities/effective_settings/effective_settings.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_challenge_response/auth_challenge_response.dart';
import 'package:zuraffa_webview/src/domain/entities/capture_log/capture_log.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie_collection/cookie_collection.dart';
import 'package:zuraffa_webview/src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import 'package:zuraffa_webview/src/domain/entities/find_session/find_session.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_document/pdf_document.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job/print_job.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/screenshot/screenshot.dart';
import 'package:zuraffa_webview/src/domain/entities/web_archive/web_archive.dart';
import 'package:zuraffa_webview/src/domain/entities/interception_rule/interception_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/injection_content/injection_content.dart';
import 'package:zuraffa_webview/src/domain/entities/script_injection_time/script_injection_time.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script_group/user_script_group.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message/web_message.dart';
import 'package:zuraffa_webview/src/domain/entities/web_message_channel/web_message_channel.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_result/java_script_result.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/notification_permission/notification_permission.dart';
import 'package:zuraffa_webview/src/domain/entities/page_info/page_info.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';
import 'package:zuraffa_webview/src/domain/entities/web_history/web_history.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';
import 'package:zuraffa_webview/src/domain/entities/storage_snapshot/storage_snapshot.dart';
import 'package:zuraffa_webview/src/domain/entities/swept_stores_result/swept_stores_result.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_handle/web_view_handle.dart';
import 'package:zuraffa_webview/src/domain/intents/capture_screenshot_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_find_intent.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/intents/create_headless_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_pdf_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_in_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_next_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_previous_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/print_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/save_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_media_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/sweep_orphaned_stores_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/close_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_browser_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/apply_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/evaluate_javascript_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_captured_exchanges_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_cookies_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_cookie_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_capture_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/write_storage_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_back_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_forward_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/go_to_history_entry_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_page_info_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_web_history_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_from_origin_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/load_request_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_navigation_state_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/reload_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_loading_intent.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_credentials/auth_credentials.dart';
import 'package:zuraffa_webview/src/domain/entities/localhost_server/localhost_server.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_list/print_job_list.dart';
import 'package:zuraffa_webview/src/domain/entities/proxy_settings/proxy_settings.dart';
import 'package:zuraffa_webview/src/domain/entities/service_worker_list/service_worker_list.dart';
import 'package:zuraffa_webview/src/domain/entities/trace_event/trace_event.dart';
import 'package:zuraffa_webview/src/domain/entities/tracing_settings/tracing_settings.dart';
import 'package:zuraffa_webview/src/domain/entities/web_auth_session_result/web_auth_session_result.dart';
import 'package:zuraffa_webview/src/domain/intents/cancel_print_job_intent/cancel_print_job_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_proxy_intent/clear_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/configure_tracing_intent/configure_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/delete_credentials_intent/delete_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_print_jobs_intent/list_print_jobs_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/list_service_workers_intent/list_service_workers_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_credentials_intent/read_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/read_proxy_intent/read_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/set_proxy_intent/set_proxy_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_localhost_server_intent/start_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_tracing_intent/start_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_localhost_server_intent/stop_localhost_server_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_tracing_intent/stop_tracing_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/store_credentials_intent/store_credentials_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/unregister_service_worker_intent/unregister_service_worker_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';
import 'package:zuraffa_webview/src/data/datasources/print_job_manager.dart';
import 'package:zuraffa_webview/src/data/datasources/profile_store_registry.dart';
import 'package:zuraffa_webview/src/domain/ports/print_job_registry.dart';
import 'package:zuraffa_webview/src/domain/ports/profile_store_key_resolver.dart';

/// A deterministic [NavigationState] for assertions.
NavigationState sampleNavigationState({
  bool isLoading = false,
  double progress = 1,
  Uri? url,
}) => NavigationState.fromTrusted(
  url: url ?? Uri.parse('https://example.com/'),
  title: 'Example',
  isLoading: isLoading,
  progress: progress,
  canGoBack: false,
  canGoForward: false,
);

/// Records every call made through the platform port and answers with
/// configurable results.
final class RecordingWebViewPort implements WebViewPlatformPort {
  /// The profile store keys this recording port resolves.
  final ProfileStoreRegistry profileStoreRegistry = ProfileStoreRegistry();

  @override
  ProfileStoreKeyResolver get profileStoreKeys => profileStoreRegistry;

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

  RecordingWebViewPort({
    Result<NavigationState, AppFailure>? readResult,
    Result<NavigationState, AppFailure>? loadResult,
    Result<NavigationState, AppFailure>? reloadResult,
    Result<NavigationState, AppFailure>? stopResult,
    Result<NavigationState, AppFailure>? goBackResult,
    Result<NavigationState, AppFailure>? goForwardResult,
    Result<WebViewHandle, AppFailure>? disposeResult,
    Result<WebViewHandle, AppFailure>? createResult,
    Result<NavigationState, AppFailure>? goToHistoryEntryResult,
    Result<WebHistory, AppFailure>? readWebHistoryResult,
    Result<NavigationState, AppFailure>? reloadFromOriginResult,
    Result<PageInfo, AppFailure>? readPageInfoResult,
  }) : goToHistoryEntryResult =
           goToHistoryEntryResult ?? Result.ok(sampleNavigationState()),
       readWebHistoryResult =
           readWebHistoryResult ??
           Result.ok(
             WebHistory.fromTrusted(currentIndex: -1, entries: const []),
           ),
       reloadFromOriginResult =
           reloadFromOriginResult ?? Result.ok(sampleNavigationState()),
       readPageInfoResult =
           readPageInfoResult ??
           Result.ok(
             PageInfo.fromTrusted(
               url: null,
               originalUrl: null,
               title: null,
               progress: 0,
               isLoading: false,
               hasOnlySecureContent: false,
             ),
           ),
       readResult = readResult ?? Result.ok(sampleNavigationState()),
       loadResult = loadResult ?? Result.ok(sampleNavigationState()),
       reloadResult = reloadResult ?? Result.ok(sampleNavigationState()),
       stopResult = stopResult ?? Result.ok(sampleNavigationState()),
       goBackResult = goBackResult ?? Result.ok(sampleNavigationState()),
       goForwardResult = goForwardResult ?? Result.ok(sampleNavigationState()),
       disposeResult =
           disposeResult ?? Result.ok(WebViewHandle.fromTrusted(id: 'w1')),
       createResult =
           createResult ?? Result.ok(WebViewHandle.fromTrusted(id: 'w1'));

  Result<NavigationState, AppFailure> readResult;
  Result<NavigationState, AppFailure> loadResult;
  Result<NavigationState, AppFailure> reloadResult;
  Result<NavigationState, AppFailure> stopResult;
  Result<NavigationState, AppFailure> goBackResult;
  Result<NavigationState, AppFailure> goForwardResult;
  Result<WebViewHandle, AppFailure> disposeResult;
  Result<WebViewHandle, AppFailure> createResult;
  Result<NavigationState, AppFailure> goToHistoryEntryResult;
  GoToHistoryEntryIntent? goToHistoryEntryIntent;
  int goToHistoryEntryCalls = 0;
  Result<WebHistory, AppFailure> readWebHistoryResult;
  ReadWebHistoryIntent? readWebHistoryIntent;
  int readWebHistoryCalls = 0;
  Result<NavigationState, AppFailure> reloadFromOriginResult;
  ReloadFromOriginIntent? reloadFromOriginIntent;
  int reloadFromOriginCalls = 0;
  Result<PageInfo, AppFailure> readPageInfoResult;
  ReadPageInfoIntent? readPageInfoIntent;
  int readPageInfoCalls = 0;
  Result<void, AppFailure> setPullToRefreshResult = Result.ok(null);
  final List<(String, bool)> pullToRefreshCalls = <(String, bool)>[];
  Result<List<DroppedFile>, AppFailure> takeDroppedFilesResult = Result.ok(
    const <DroppedFile>[],
  );
  int takeDroppedFilesCalls = 0;
  Result<void, AppFailure> setContextMenuEntriesResult = Result.ok(null);
  final List<(String, List<({String id, String label})>)> contextMenuCalls =
      <(String, List<({String id, String label})>)>[];
  Result<void, AppFailure> reportViewSizeResult = Result.ok(null);
  final List<
    ({String webViewId, int width, int height, double devicePixelRatio})
  >
  reportedViewSizes =
      <({String webViewId, int width, int height, double devicePixelRatio})>[];
  Result<void, AppFailure> insertTextResult = Result.ok(null);
  final List<(String, String)> insertedTexts = <(String, String)>[];

  int readCalls = 0;
  int loadCalls = 0;
  int reloadCalls = 0;
  int stopCalls = 0;
  int goBackCalls = 0;
  int goForwardCalls = 0;
  int disposeCalls = 0;
  int createCalls = 0;
  int createHeadlessCalls = 0;
  int openBrowserCalls = 0;
  int closeBrowserCalls = 0;
  OpenBrowserIntent? openBrowserIntent;
  CloseBrowserIntent? closeBrowserIntent;
  CreateHeadlessWebViewIntent? createHeadlessIntent;
  Result<WebViewHandle, AppFailure> createHeadlessResult = Result.ok(
    WebViewHandle.fromTrusted(id: 'w2'),
  );
  Completer<void>? createGate;
  int evaluateCalls = 0;
  int setCookieCalls = 0;
  int deleteCookieCalls = 0;
  int startCaptureCalls = 0;
  int stopCaptureCalls = 0;
  int readCapturedExchangesCalls = 0;
  ReadCapturedExchangesIntent? readCapturedExchangesIntent;
  StopCaptureIntent? stopCaptureIntent;
  StartCaptureIntent? startCaptureIntent;
  Result<CaptureLog, AppFailure> startCaptureResult = Result.ok(
    CaptureLog.fromTrusted(exchanges: const []),
  );
  DeleteCookieIntent? deleteCookieIntent;
  Result<WebViewHandle, AppFailure> deleteCookieResult = Result.ok(
    WebViewHandle.fromTrusted(id: 'w1'),
  );
  int readCookiesCalls = 0;
  int writeStorageCalls = 0;
  int readStorageCalls = 0;
  int clearStorageCalls = 0;
  ReadNavigationStateIntent? readIntent;
  LoadRequestIntent? loadIntent;
  ReloadIntent? reloadIntent;
  StopLoadingIntent? stopIntent;
  GoBackIntent? goBackIntent;
  GoForwardIntent? goForwardIntent;
  DisposeWebViewIntent? disposeIntent;
  CreateWebViewIntent? createIntent;
  EvaluateJavaScriptIntent? evaluateIntent;
  SetCookieIntent? setCookieIntent;
  ReadCookiesIntent? readCookiesIntent;
  WriteStorageIntent? writeStorageIntent;
  ReadStorageIntent? readStorageIntent;
  ClearStorageIntent? clearStorageIntent;
  Result<StorageSnapshot, AppFailure> clearStorageResult = Result.ok(
    StorageSnapshot.fromTrusted(area: 'local', entries: const {}),
  );
  Result<StorageSnapshot, AppFailure> readStorageResult = Result.ok(
    StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
  );
  Result<StorageSnapshot, AppFailure> writeStorageResult = Result.ok(
    StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
  );
  Result<CookieCollection, AppFailure> readCookiesResult = Result.ok(
    CookieCollection.fromTrusted(cookies: const []),
  );
  Result<Cookie, AppFailure> setCookieResult = Result.ok(
    Cookie.fromTrusted(
      name: 'session',
      value: 'v1',
      domain: 'example.com',
      path: '/',
      expiresAt: null,
      secure: false,
      httpOnly: false,
      sameSite: const UnspecifiedPolicy(),
    ),
  );
  Result<JavaScriptResult, AppFailure> evaluateResult = Result.ok(
    const JavaScriptNull(),
  );
  final List<String> requestIds = <String>[];
  ZfaContext? lastContext;

  final StreamController<WebViewEvent> _events =
      StreamController<WebViewEvent>.broadcast();

  @override
  PlatformCapabilities capabilities = PlatformCapabilities.fromTrusted(
    platform: 'fake',
    supportedOperations: const [
      'readNavigationState',
      'loadRequest',
      'reload',
      'stopLoading',
      'goBack',
      'goForward',
      'createView',
      'disposeView',
    ],
    supportsEmbedded: true,
    supportsHeadless: true,
    supportsBrowser: true,
    supportsBridge: true,
    supportsCapture: true,
    supportsInterception: true,
    supportsFileAccess: true,
    notes: null,
  );

  @override
  String get platform => 'fake';

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  /// Emits [event] on the recorded event stream.
  void emit(WebViewEvent event) => _events.add(event);

  /// Closes the recorded event stream.
  Future<void> closeEvents() => _events.close();

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    readCalls++;
    readIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return readResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    loadCalls++;
    loadIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    if (loadError != null) throw loadError!;
    if (loadGate != null) return loadGate!.future;
    return loadResult;
  }

  /// When set, [loadRequest] throws it instead of answering: a raw error
  /// escaping a use case.
  Object? loadError;

  /// When set, [loadRequest] waits for it: lets a test order two dispatches.
  Completer<Result<NavigationState, AppFailure>>? loadGate;

  @override
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    reloadCalls++;
    reloadIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return reloadResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    stopCalls++;
    stopIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return stopResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    goBackCalls++;
    goBackIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return goBackResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    goForwardCalls++;
    goForwardIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return goForwardResult;
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    disposeCalls++;
    disposeIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return disposeResult;
  }

  @override
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    evaluateCalls++;
    evaluateIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return evaluateResult;
  }

  @override
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    setCookieCalls++;
    setCookieIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return setCookieResult;
  }

  @override
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    readCookiesCalls++;
    readCookiesIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return readCookiesResult;
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    writeStorageCalls++;
    writeStorageIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return writeStorageResult;
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    readStorageCalls++;
    readStorageIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return readStorageResult;
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    clearStorageCalls++;
    clearStorageIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return clearStorageResult;
  }

  int listStorageOriginsCalls = 0;
  int readOriginStorageCalls = 0;
  int deleteOriginStorageCalls = 0;
  int deleteAllStorageCalls = 0;
  (String, String?)? listStorageOriginsArgs;
  (String, String, String)? readOriginStorageArgs;
  (String, String, String?)? deleteOriginStorageArgs;
  Result<List<String>, AppFailure> listStorageOriginsResult = Result.ok(
    <String>[],
  );
  Result<StorageSnapshot, AppFailure> readOriginStorageResult = Result.ok(
    StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
  );
  Result<void, AppFailure> deleteOriginStorageResult = Result.ok(null);
  Result<void, AppFailure> deleteAllStorageResult = Result.ok(null);

  @override
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  }) async {
    listStorageOriginsCalls++;
    listStorageOriginsArgs = (webViewId, area);
    return listStorageOriginsResult;
  }

  @override
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) async {
    readOriginStorageCalls++;
    readOriginStorageArgs = (webViewId, origin, area);
    return readOriginStorageResult;
  }

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  }) async {
    deleteOriginStorageCalls++;
    deleteOriginStorageArgs = (webViewId, origin, area);
    return deleteOriginStorageResult;
  }

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) async {
    deleteAllStorageCalls++;
    return deleteAllStorageResult;
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    createHeadlessCalls++;
    createHeadlessIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return createHeadlessResult;
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    deleteCookieCalls++;
    deleteCookieIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return deleteCookieResult;
  }

  int registerBridgeHandlerCalls = 0;
  int unregisterBridgeHandlerCalls = 0;
  String? registeredBridgeHandler;
  String? unregisteredBridgeHandler;
  Future<String> Function(String payloadJson)? bridgeCallback;

  @override
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  ) async {
    registerBridgeHandlerCalls++;
    registeredBridgeHandler = handler;
    bridgeCallback = callback;
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  ) async {
    unregisterBridgeHandlerCalls++;
    unregisteredBridgeHandler = handler;
    return Result.ok(null);
  }

  int sendBridgeMessageCalls = 0;
  (String, String, String)? sentBridgeMessage;

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    sendBridgeMessageCalls++;
    sentBridgeMessage = (webViewId, handler, payloadJson);
    return Result.ok(null);
  }

  int injectStyleCalls = 0;
  (String, InjectionContent, ScriptInjectionTime)? injectedStyle;
  Result<void, AppFailure> injectStyleResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) async {
    injectStyleCalls++;
    injectedStyle = (webViewId, content, injectionTime);
    return injectStyleResult;
  }

  int injectJavaScriptCalls = 0;
  (String, InjectionContent, ScriptInjectionTime)? injectedJavaScript;
  Result<void, AppFailure> injectJavaScriptResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) async {
    injectJavaScriptCalls++;
    injectedJavaScript = (webViewId, content, injectionTime);
    return injectJavaScriptResult;
  }

  int addUserScriptGroupCalls = 0;
  UserScriptGroup? addedUserScriptGroup;
  Result<void, AppFailure> addUserScriptGroupResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  ) async {
    addUserScriptGroupCalls++;
    addedUserScriptGroup = group;
    return addUserScriptGroupResult;
  }

  int removeUserScriptGroupCalls = 0;
  String? removedUserScriptGroup;
  Result<void, AppFailure> removeUserScriptGroupResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  ) async {
    removeUserScriptGroupCalls++;
    removedUserScriptGroup = groupId;
    return removeUserScriptGroupResult;
  }

  int createWebMessageChannelCalls = 0;
  Result<WebMessageChannel, AppFailure> createWebMessageChannelResult =
      Result.ok(
        WebMessageChannel.fromTrusted(id: 'channel-1', webViewId: 'w1'),
      );

  @override
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  ) async {
    createWebMessageChannelCalls++;
    return createWebMessageChannelResult;
  }

  int postWebMessageCalls = 0;
  (String, String, String)? postedWebMessage;
  Result<void, AppFailure> postWebMessageResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) async {
    postWebMessageCalls++;
    postedWebMessage = (webViewId, channelId, dataJson);
    return postWebMessageResult;
  }

  int closeWebMessageChannelCalls = 0;
  (String, String)? closedWebMessageChannel;
  Result<void, AppFailure> closeWebMessageChannelResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  ) async {
    closeWebMessageChannelCalls++;
    closedWebMessageChannel = (webViewId, channelId);
    return closeWebMessageChannelResult;
  }

  @override
  Stream<WebMessage> webMessagesOf(String webViewId) => _events.stream
      .where((event) => event is WebMessageReceived)
      .map((event) => (event as WebMessageReceived).message);

  int clearCookiesCalls = 0;

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) async {
    clearCookiesCalls++;
    return Result.ok(null);
  }

  int setInterceptionRulesCalls = 0;
  List<InterceptionRule>? interceptionRules;

  @override
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  ) async {
    setInterceptionRulesCalls++;
    interceptionRules = rules;
    return Result.ok(null);
  }

  int applySettingsCalls = 0;
  ApplySettingsIntent? applySettingsIntent;

  @override
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    applySettingsCalls++;
    applySettingsIntent = intent;
    return Result.ok(WebViewHandle.fromTrusted(id: intent.webViewId));
  }

  int addUserScriptCalls = 0;
  int removeUserScriptCalls = 0;
  UserScript? addedUserScript;
  (String, String)? removedUserScript;
  List<UserScript> userScriptList = const <UserScript>[];

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    addUserScriptCalls++;
    addedUserScript = script;
    return Result.ok(null);
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    removeUserScriptCalls++;
    removedUserScript = (webViewId, scriptId);
    return Result.ok(null);
  }

  @override
  Future<Result<List<UserScript>, AppFailure>> userScripts(
    String webViewId,
  ) async => Result.ok(userScriptList);

  @override
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    startCaptureCalls++;
    startCaptureIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return startCaptureResult;
  }

  @override
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    stopCaptureCalls++;
    stopCaptureIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return startCaptureResult;
  }

  @override
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    readCapturedExchangesCalls++;
    readCapturedExchangesIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return startCaptureResult;
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    openBrowserCalls++;
    openBrowserIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return createHeadlessResult;
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    closeBrowserCalls++;
    closeBrowserIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return disposeResult;
  }

  @override
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    createCalls++;
    createIntent = intent;
    if (createGate != null) await createGate!.future;
    requestIds.add(requestId);
    lastContext = context;
    return createResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    goToHistoryEntryCalls++;
    goToHistoryEntryIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return goToHistoryEntryResult;
  }

  @override
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    readWebHistoryCalls++;
    readWebHistoryIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    if (readWebHistoryGate != null) return readWebHistoryGate!.future;
    return readWebHistoryResult;
  }

  /// When set, [readWebHistory] waits for it: lets a test order two reads.
  Completer<Result<WebHistory, AppFailure>>? readWebHistoryGate;

  @override
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    reloadFromOriginCalls++;
    reloadFromOriginIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    return reloadFromOriginResult;
  }

  @override
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    readPageInfoCalls++;
    readPageInfoIntent = intent;
    requestIds.add(requestId);
    lastContext = context;
    if (readPageInfoGate != null) return readPageInfoGate!.future;
    return readPageInfoResult;
  }

  /// When set, [readPageInfo] waits for it: lets a test order two reads.
  Completer<Result<PageInfo, AppFailure>>? readPageInfoGate;

  Result<EffectiveSettings, AppFailure> readEffectiveSettingsResult =
      Result.err(
        AppFailure.unexpected(
          message: 'readEffectiveSettings not stubbed',
          code: 'test.notStubbed',
        ),
      );

  @override
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    requestIds.add(requestId);
    lastContext = context;
    return readEffectiveSettingsResult;
  }

  /// Every platform-service intent received, in call order.
  final List<Object> serviceIntents = <Object>[];

  Future<Result<T, AppFailure>> _service<T>(Object intent, T value) async {
    serviceIntents.add(intent);
    return Result.ok(value);
  }

  @override
  Stream<TraceEvent> get traceEvents => const Stream<TraceEvent>.empty();

  @override
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    ProxySettings.fromTrusted(
      host: intent.host,
      port: intent.port,
      username: intent.username,
      password: intent.password,
      bypassList: intent.bypassList,
    ),
  );

  @override
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, ProxySettings.fromTrusted(bypassList: const []));

  @override
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, ProxySettings.fromTrusted(bypassList: const []));

  @override
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    AuthCredentials.fromTrusted(
      host: intent.host,
      realm: intent.realm,
      username: intent.username,
      password: intent.password,
    ),
  );

  @override
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    AuthCredentials.fromTrusted(
      host: intent.host,
      realm: intent.realm,
      username: '',
      password: '',
    ),
  );

  @override
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    AuthCredentials.fromTrusted(
      host: intent.host,
      realm: intent.realm,
      username: '',
      password: '',
    ),
  );

  @override
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    LocalhostServer.fromTrusted(
      root: intent.root,
      port: intent.port,
      running: true,
    ),
  );

  @override
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    LocalhostServer.fromTrusted(root: '', port: 0, running: false),
  );

  @override
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, ServiceWorkerList.fromTrusted(workers: const []));

  @override
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, ServiceWorkerList.fromTrusted(workers: const []));

  @override
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    TracingSettings.fromTrusted(
      categories: intent.categories,
      destination: intent.destination,
    ),
  );

  @override
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    TracingSettings.fromTrusted(categories: const [], destination: null),
  );

  @override
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(
    intent,
    TracingSettings.fromTrusted(categories: const [], destination: null),
  );

  @override
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, WebAuthSessionResult.fromTrusted(cancelled: false));

  @override
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, PrintJobList.fromTrusted(jobs: const []));

  @override
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _service(intent, PrintJobList.fromTrusted(jobs: const []));

  int respondToPasskeyCalls = 0;
  String? passkeyRequestId;
  PasskeyResult? passkeyResult;
  Result<void, AppFailure> respondToPasskeyResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  ) async {
    respondToPasskeyCalls++;
    passkeyRequestId = requestId;
    passkeyResult = result;
    return respondToPasskeyResult;
  }

  int respondToAuthChallengeCalls = 0;
  String? authChallengeId;
  AuthChallengeResponse? authChallengeResponse;
  Result<void, AppFailure> respondToAuthChallengeResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  ) async {
    respondToAuthChallengeCalls++;
    authChallengeId = challengeId;
    authChallengeResponse = response;
    return respondToAuthChallengeResult;
  }

  int respondToNotificationPermissionCalls = 0;
  String? permissionRequestId;
  NotificationPermission? permission;
  Result<void, AppFailure> respondToNotificationPermissionResult = Result.ok(
    null,
  );

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  ) async {
    respondToNotificationPermissionCalls++;
    permissionRequestId = requestId;
    this.permission = permission;
    return respondToNotificationPermissionResult;
  }

  final List<(String, String, String, Object?)> uiDelegateResponses =
      <(String, String, String, Object?)>[];
  Result<void, AppFailure> uiDelegateResponseResult = Result.ok(null);

  /// The child view id an allowed window is answered with, when set.
  String? windowChildViewId;

  Future<Result<void, AppFailure>> _recordUiResponse(
    String webViewId,
    String requestId,
    String kind,
    Object? answer,
  ) async {
    uiDelegateResponses.add((webViewId, requestId, kind, answer));
    return uiDelegateResponseResult;
  }

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _recordUiResponse(webViewId, requestId, 'dialog', response);

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _recordUiResponse(webViewId, requestId, 'permission', granted);

  @override
  Future<Result<WebViewHandle?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) async {
    final recorded = await _recordUiResponse(
      webViewId,
      requestId,
      'window',
      allow,
    );
    if (recorded.isErr) return Result.err(recorded.errorOrNull!);
    final childId = allow ? windowChildViewId : null;
    return Result.ok(
      childId == null ? null : WebViewHandle.fromTrusted(id: childId),
    );
  }

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) =>
      _recordUiResponse(webViewId, requestId, 'navigation', (allow, download));

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _recordUiResponse(webViewId, requestId, 'fileChooser', paths);

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  }) => _recordUiResponse(webViewId, requestId, 'download', (
    allow,
    destinationPath,
  ));

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _recordUiResponse(webViewId, requestId, 'contextMenu', null);

  final List<(String, List<ContentBlockerRule>)> addedContentBlockers =
      <(String, List<ContentBlockerRule>)>[];
  final List<(String, List<String>)> removedContentBlockers =
      <(String, List<String>)>[];
  Result<void, AppFailure> contentBlockerResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) async {
    addedContentBlockers.add((webViewId, rules));
    return contentBlockerResult;
  }

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) async {
    removedContentBlockers.add((webViewId, identifiers));
    return contentBlockerResult;
  }

  int showNotificationCalls = 0;
  WebNotification? shownNotification;
  Result<void, AppFailure> showNotificationResult = Result.ok(null);

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) async {
    showNotificationCalls++;
    shownNotification = notification;
    return showNotificationResult;
  }

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) async {
    pullToRefreshCalls.add((webViewId, enabled));
    return setPullToRefreshResult;
  }

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) async {
    takeDroppedFilesCalls++;
    return takeDroppedFilesResult;
  }

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  ) async {
    contextMenuCalls.add((webViewId, entries));
    return setContextMenuEntriesResult;
  }

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  }) async {
    reportedViewSizes.add((
      webViewId: webViewId,
      width: width,
      height: height,
      devicePixelRatio: devicePixelRatio,
    ));
    return reportViewSizeResult;
  }

  @override
  Future<Result<void, AppFailure>> insertText(
    String webViewId,
    String text,
  ) async {
    insertedTexts.add((webViewId, text));
    return insertTextResult;
  }

  Result<PrintJob, AppFailure> printPageResult = Result.ok(
    PrintJob.fromTrusted(
      webViewId: 'w1',
      id: 'job-1',
      name: 'job',
      state: PrintJobQueued(),
    ),
  );
  PrintPageIntent? printPageIntent;

  @override
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    printPageIntent = intent;
    return printPageResult;
  }

  Result<PdfDocument, AppFailure> createPdfResult = Result.ok(
    PdfDocument.fromTrusted(bytes: const <int>[1, 2, 3], pageCount: 1),
  );
  CreatePdfIntent? createPdfIntent;

  @override
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    createPdfIntent = intent;
    return createPdfResult;
  }

  Result<Screenshot, AppFailure> captureScreenshotResult = Result.ok(
    Screenshot.fromTrusted(bytes: const <int>[1, 2, 3], width: 10, height: 20),
  );
  CaptureScreenshotIntent? captureScreenshotIntent;

  @override
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    captureScreenshotIntent = intent;
    return captureScreenshotResult;
  }

  Result<WebArchive, AppFailure> saveWebArchiveResult = Result.ok(
    WebArchive.fromTrusted(
      bytes: const <int>[1, 2, 3],
      mimeType: 'application/x-webarchive',
    ),
  );
  SaveWebArchiveIntent? saveWebArchiveIntent;

  @override
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    saveWebArchiveIntent = intent;
    return saveWebArchiveResult;
  }

  OpenWebArchiveIntent? openWebArchiveIntent;

  @override
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    openWebArchiveIntent = intent;
    return Result.ok(WebViewHandle.fromTrusted(id: intent.webViewId));
  }

  Result<FindSession, AppFailure> findInPageResult = Result.ok(
    FindSession.fromTrusted(query: 'needle', matchCount: 0, activeIndex: -1),
  );
  FindInPageIntent? findInPageIntent;
  FindNextIntent? findNextIntent;
  FindPreviousIntent? findPreviousIntent;
  ClearFindIntent? clearFindIntent;
  int findNextCalls = 0;
  int findPreviousCalls = 0;
  int clearFindCalls = 0;

  @override
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    findInPageIntent = intent;
    return findInPageResult;
  }

  @override
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    findNextCalls++;
    findNextIntent = intent;
    return findInPageResult;
  }

  @override
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    findPreviousCalls++;
    findPreviousIntent = intent;
    return findInPageResult;
  }

  @override
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    clearFindCalls++;
    clearFindIntent = intent;
    return findInPageResult;
  }

  Result<MediaCaptureState, AppFailure> stopMediaCaptureResult = Result.ok(
    MediaCaptureStopped.fromTrusted(camera: false, microphone: false),
  );
  StopMediaCaptureIntent? stopMediaCaptureIntent;

  @override
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    stopMediaCaptureIntent = intent;
    return stopMediaCaptureResult;
  }

  Result<SweptStoresResult, AppFailure> sweepOrphanedStoresResult = Result.ok(
    SweptStoresResult.fromTrusted(
      sweptCount: 1,
      removedIdentifiers: const <String>['store-orphan'],
    ),
  );
  SweepOrphanedStoresIntent? sweepOrphanedStoresIntent;

  @override
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) async {
    sweepOrphanedStoresIntent = intent;
    return sweepOrphanedStoresResult;
  }
}

CreateHeadlessWebViewIntent headlessIntent() => CreateHeadlessWebViewIntent(
  profileId: 'default',
  initialUrl: 'https://a.test/',
  settingsJson: '{}',
  maxLiveInstances: null,
);
