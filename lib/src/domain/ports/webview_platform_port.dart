import 'package:zuraffa_core/zuraffa_core.dart';

import '../entities/capture_log/capture_log.dart';
import '../entities/cookie/cookie.dart';
import '../entities/injection_content/injection_content.dart';
import '../entities/interception_rule/interception_rule.dart';
import '../entities/script_injection_time/script_injection_time.dart';
import '../entities/user_script/user_script.dart';
import '../entities/user_script_group/user_script_group.dart';
import '../entities/web_message/web_message.dart';
import '../entities/web_message_channel/web_message_channel.dart';
import '../entities/cookie_collection/cookie_collection.dart';
import '../entities/context_menu_entry/context_menu_entry.dart';
import '../entities/find_session/find_session.dart';
import '../entities/media_capture_state/media_capture_state.dart';
import '../entities/print_job/print_job.dart';
import '../entities/screenshot/screenshot.dart';
import '../entities/web_archive/web_archive.dart';
import '../entities/dropped_file/dropped_file.dart';
import '../entities/embedded_view_size/embedded_view_size.dart';
import '../entities/java_script_result/java_script_result.dart';
import '../entities/navigation_state/navigation_state.dart';
import '../entities/pdf_document/pdf_document.dart';
import '../entities/page_info/page_info.dart';
import '../entities/storage_snapshot/storage_snapshot.dart';
import '../entities/web_history/web_history.dart';
import '../entities/platform_capabilities/platform_capabilities.dart';
import '../entities/web_view_event/web_view_event.dart';
import '../entities/web_view_handle/web_view_handle.dart';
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
import '../intents/write_storage_intent.dart';
import '../intents/reload_intent.dart';
import '../intents/stop_loading_intent.dart';

/// The single seam between the Dart core and every platform engine.
///
/// This interface is an inward-facing abstraction owned by the domain: the
/// generated use cases depend on it, and the data-layer adapters implement it
/// over an injected transport. Adapters never add policy
/// (contracts/platform-port.md).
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
    List<ContextMenuEntry> entries,
  );

  /// Reports the embedded view's logical [size] so the page sees a resize.
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  );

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
}
