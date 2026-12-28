import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/context_menu_entry/context_menu_entry.dart';
import '../../domain/entities/content_blocker_rule/content_blocker_rule.dart';
import '../../domain/entities/dropped_file/dropped_file.dart';
import '../../domain/entities/embedded_view_size/embedded_view_size.dart';
import '../../domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import '../../domain/entities/navigation_state/navigation_state.dart';
import '../../domain/entities/platform_capabilities/platform_capabilities.dart';
import '../../domain/entities/trace_event/trace_event.dart';
import '../../domain/entities/user_script/user_script.dart';
import '../../domain/entities/web_notification/web_notification.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';

/// The content-host contract a platform adapter drives the engine through.
///
/// The Web implementation drives a real iframe through `package:web`, the
/// Windows implementation (`WebviewWindowsContentHost`) wraps WebView2, and
/// tests inject a deterministic double. Every method returns a typed result, so
/// the engine exception vocabulary never leaves this seam.
abstract interface class WebViewContentHost {
  /// What the browser engine can do on this page.
  PlatformCapabilities get capabilities;

  /// Creates a browsing context and returns its id.
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
    String profileId = 'default',
  });

  /// Releases the browsing context.
  Future<Result<void, AppFailure>> disposeView(String webViewId);

  /// Navigates to [uri] with [method], [headers] and [body].
  ///
  /// A host that cannot honor one of them answers `webview.unsupported`
  /// instead of silently dropping it.
  Future<Result<void, AppFailure>> navigate(
    String webViewId,
    Uri uri, {
    String method = 'GET',
    Map<String, String> headers = const <String, String>{},
    String? body,
  });

  /// Loads [html] into the view, resolving relative URLs against [baseUri].
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  });

  /// Reloads the current document.
  Future<Result<void, AppFailure>> reload(String webViewId);

  /// Stops loading.
  Future<Result<void, AppFailure>> stop(String webViewId);

  /// Navigates history one entry back.
  Future<Result<void, AppFailure>> goBack(String webViewId);

  /// Navigates history one entry forward.
  Future<Result<void, AppFailure>> goForward(String webViewId);

  /// Evaluates [script] in the page of [webViewId] and returns the raw value.
  ///
  /// The caller maps it into the typed `JavaScriptResult` union.
  Future<Result<Object?, AppFailure>> evaluateJavaScript(
    String webViewId,
    String script,
  );

  /// Applies [changedSettingsJson] (only the changed fields) to [webViewId].
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  );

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

  /// Stores one cookie in the profile of [webViewId].
  Future<Result<void, AppFailure>> setCookie(
    String webViewId,
    Map<String, Object?> cookie,
  );

  /// Reads the cookies visible to [url] from the profile of [webViewId].
  Future<Result<Object?, AppFailure>> readCookies(String webViewId, Uri url);

  /// Removes every cookie stored in the profile of [webViewId].
  Future<Result<void, AppFailure>> clearCookies(String webViewId);

  /// Writes [entries] into [area] of the page of [webViewId].
  Future<Result<void, AppFailure>> writeStorage(
    String webViewId,
    String area,
    Map<String, String> entries,
  );

  /// Reads [area] of the page of [webViewId] as a JSON string or map.
  Future<Result<Object?, AppFailure>> readStorage(
    String webViewId,
    String area,
  );

  /// Clears [area] of the page of [webViewId].
  Future<Result<void, AppFailure>> clearStorage(String webViewId, String area);

  /// Lists the origins holding [area] data in the profile of [webViewId].
  Future<Result<Object?, AppFailure>> listStorageOrigins(
    String webViewId,
    String? area,
  );

  /// Reads [area] of [origin] in the profile of [webViewId].
  Future<Result<Object?, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  );

  /// Deletes [area] of [origin] (every area when null) in the profile.
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin,
    String? area,
  );

  /// Deletes every storage origin of the profile of [webViewId].
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId);

  /// Posts one bridge message to the page of [webViewId].
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  );

  /// Opens a messaging channel and returns its id.
  Future<Result<String, AppFailure>> createMessageChannel(String webViewId);

  /// Posts [dataJson] to the page side of [channelId].
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  );

  /// Closes [channelId] on both sides.
  Future<Result<void, AppFailure>> closeMessageChannel(
    String webViewId,
    String channelId,
  );

  /// Deletes one cookie from the profile of [webViewId].
  Future<Result<void, AppFailure>> deleteCookie(
    String webViewId,
    String name,
    String? domain,
    String? path,
  );

  /// Reads the current navigation state.
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    String webViewId,
  );

  /// Navigates [webViewId] to the history entry at [index].
  Future<Result<void, AppFailure>> goToHistoryEntry(
    String webViewId,
    int index,
  );

  /// Reads the back-forward list of [webViewId] as a raw engine map.
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId);

  /// Reloads [webViewId] bypassing the cache.
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId);

  /// Reads one atomic page snapshot of [webViewId] as a raw engine map.
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId);

  /// Reads the effective settings and the last apply report of [webViewId].
  Future<Result<Object?, AppFailure>> readEffectiveSettings(String webViewId);

  /// Answers passkey ceremony [requestId] with the encoded [result].
  ///
  /// [result] carries `status` (`credential`, `cancelled`, `failed`) and the
  /// status-specific fields the page receives.
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    Map<String, Object?> result,
  );

  /// Answers notification permission request [requestId] with [permission]
  /// (`granted`, `denied` or `default`).
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    String permission,
  );

  /// Answers JavaScript dialog [requestId] with [response].
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  );

  /// Answers permission request [requestId] with [granted].
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  );

  /// Answers new-window request [requestId] with [allow].
  ///
  /// The value is the child view id an allowed window was registered under,
  /// or null when the platform has no child view to host.
  Future<Result<String?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  );

  /// Answers navigation decision [requestId]: [allow] or cancel, and
  /// [download] to save the content instead.
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download,
  });

  /// Answers file-chooser request [requestId] with [paths] (empty cancels).
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  );

  /// Answers download request [requestId]; [destinationPath] is optional.
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  );

  /// Dismisses context-menu request [requestId].
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  );

  /// Installs [rules] as content blockers of [webViewId].
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  );

  /// Removes the content blocker rules named by [identifiers].
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  );

  /// Displays [notification] in [webViewId].
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  );

  /// Answers authentication challenge [challengeId] of [webViewId] with the
  /// encoded [response].
  ///
  /// [response] carries `kind` (`httpAuth`, `clientCert`, `serverTrust`,
  /// `sslError`, `safeBrowsing`), `status` and the status-specific fields.
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    Map<String, Object?> response,
  );

  /// Enables or disables pull-to-refresh for [webViewId].
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  );

  /// Takes the files dropped on [webViewId] since the previous call.
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  );

  /// Sets the app-defined context-menu [entries] of [webViewId].
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<ContextMenuEntry> entries,
  );

  /// Reports the embedded view's logical [size] to [webViewId].
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  );

  /// Inserts [text] into the focused element of [webViewId]'s page.
  Future<Result<void, AppFailure>> insertText(String webViewId, String text);

  /// Prints [webViewId]'s page or [frameName] with [jobName] and
  /// [settingsJson].
  ///
  /// The reply carries the job (`id`, `name`, `state`).
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  );

  /// Creates a PDF of [webViewId]'s page with [optionsJson].
  ///
  /// The reply carries `bytes` (base64) and `pageCount`.
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  );

  /// Captures the viewport of [webViewId], or the [region] when given.
  ///
  /// The reply carries `bytes` (base64), `width` and `height`.
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  });

  /// Saves [webViewId]'s page as a web archive.
  ///
  /// The reply carries `bytes` (base64) and `mimeType`.
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId);

  /// Opens the archive [base64Data] of [mimeType] in [webViewId].
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  );

  /// Starts a find session for [query] in [webViewId].
  ///
  /// The reply carries `matchCount` and `activeIndex`.
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  );

  /// Moves the active find match of [webViewId] forward.
  Future<Result<Object?, AppFailure>> findNext(String webViewId);

  /// Moves the active find match of [webViewId] back.
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId);

  /// Clears the find session of [webViewId].
  Future<Result<Object?, AppFailure>> clearFind(String webViewId);

  /// Stops the active media capture of [webViewId].
  ///
  /// The reply carries the remaining `camera` and `microphone` capture flags.
  Future<Result<Object?, AppFailure>> stopMediaCapture(String webViewId);

  /// The events of one browsing context, in engine order.
  Stream<WebViewEvent> eventsOf(String webViewId);

  /// Sets the proxy of the profile named by `settings['profileId']`.
  ///
  /// A missing profile id addresses the process default profile; the route
  /// of every other profile is left untouched.
  Future<Result<void, AppFailure>> setProxy(Map<String, Object?> settings);

  /// Clears the proxy of [profileId] (the process default when null).
  Future<Result<void, AppFailure>> clearProxy({String? profileId});

  /// Reads the proxy of [profileId] (the process default when null).
  Future<Result<Object?, AppFailure>> readProxy({String? profileId});

  /// Stores one credentials entry and returns it.
  Future<Result<Object?, AppFailure>> storeCredentials(
    Map<String, Object?> credentials,
  );

  /// Reads the credentials of [host] and [realm].
  Future<Result<Object?, AppFailure>> readCredentials(
    String host,
    String realm,
  );

  /// Deletes the credentials of [host] and [realm].
  Future<Result<void, AppFailure>> deleteCredentials(String host, String realm);

  /// Starts the localhost server rooted at [root] on [port].
  Future<Result<Object?, AppFailure>> startLocalhostServer(
    String root,
    int port,
  );

  /// Stops the localhost server.
  Future<Result<Object?, AppFailure>> stopLocalhostServer();

  /// Lists the profile's service workers as a raw engine list.
  Future<Result<Object?, AppFailure>> listServiceWorkers();

  /// Unregisters the service worker at [scope].
  Future<Result<Object?, AppFailure>> unregisterServiceWorker(String scope);

  /// Configures tracing from a raw settings map.
  Future<Result<void, AppFailure>> configureTracing(
    Map<String, Object?> settings,
  );

  /// Starts tracing; the reply carries the host's tracing settings when the
  /// host reports them.
  Future<Result<Object?, AppFailure>> startTracing();

  /// Stops tracing; the reply carries the host's tracing settings.
  Future<Result<Object?, AppFailure>> stopTracing();

  /// The trace events of the running trace.
  Stream<TraceEvent> get traceEvents;

  /// Opens a web authentication session for [url] with [callbackScheme].
  Future<Result<Object?, AppFailure>> startWebAuthSession(
    String url,
    String callbackScheme,
  );

  /// Lists print jobs as a raw engine list.
  Future<Result<Object?, AppFailure>> listPrintJobs();

  /// Cancels [jobId] and returns the remaining jobs.
  Future<Result<Object?, AppFailure>> cancelPrintJob(String jobId);

  /// Removes the OS profile data stores no profile in [activeProfileIds]
  /// owns and returns the raw sweep report (`sweptCount`,
  /// `removedIdentifiers`).
  ///
  /// A host without per-profile OS stores answers `webview.unsupported`.
  Future<Result<Object?, AppFailure>> sweepOrphanedStores(
    List<String> activeProfileIds,
  );
}
