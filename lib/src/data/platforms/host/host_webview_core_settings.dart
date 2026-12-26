part of '../host_webview_adapter.dart';

/// The settings/state forwarders of [HostWebViewAdapter]: responses, content
/// blockers, cookies, storage, capture, interception, user scripts, the
/// message bridge, injection, browser/print/pdf/capture/find/media operations
/// and credentials/proxy/tracing/localhost/service workers — each delegating
/// to its engine implementation in the storage, bridge, services or media
/// parts.
mixin _WebViewSettingsOps {
  /// The concrete adapter this mixin runs against.
  HostWebViewAdapter get _adapter => this as HostWebViewAdapter;
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readEffectiveSettingsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  ) => _adapter._respondToPasskeyImpl(webViewId, requestId, result);
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  ) => _adapter._respondToNotificationPermissionImpl(
    webViewId,
    requestId,
    permission,
  );
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _adapter._respondToJavaScriptDialogImpl(webViewId, requestId, response);
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _adapter._respondToPermissionImpl(webViewId, requestId, granted);
  Future<Result<WebViewHandle?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) => _adapter._respondToWindowImpl(webViewId, requestId, allow);
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) => _adapter._respondToNavigationImpl(
    webViewId,
    requestId,
    allow,
    download: download,
  );
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _adapter._respondToFileChooserImpl(webViewId, requestId, paths);
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  }) => _adapter._respondToDownloadImpl(
    webViewId,
    requestId,
    allow,
    destinationPath: destinationPath,
  );
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _adapter._respondToContextMenuImpl(webViewId, requestId);
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _adapter._addContentBlockerRulesImpl(webViewId, rules);
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => _adapter._removeContentBlockerRulesImpl(webViewId, identifiers);
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  ) => _adapter._respondToAuthChallengeImpl(webViewId, challengeId, response);
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => _adapter._showNotificationImpl(webViewId, notification);
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._evaluateJavaScriptImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._setCookieImpl(intent, requestId: requestId, context: context);
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._readCookiesImpl(intent, requestId: requestId, context: context);
  Future<Result<void, AppFailure>> clearCookies(String webViewId) =>
      _adapter._clearCookiesImpl(webViewId);
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._deleteCookieImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._writeStorageImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._readStorageImpl(intent, requestId: requestId, context: context);
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._clearStorageImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  }) => _adapter._listStorageOriginsImpl(webViewId, area: area);
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) => _adapter._readOriginStorageImpl(webViewId, origin, area);
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  }) => _adapter._deleteOriginStorageImpl(webViewId, origin, area: area);
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) =>
      _adapter._deleteAllStorageImpl(webViewId);
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._startCaptureImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._stopCaptureImpl(intent, requestId: requestId, context: context);
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readCapturedExchangesImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  ) => _adapter._setInterceptionRulesImpl(webViewId, rules);
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._applySettingsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) => _adapter._addUserScriptImpl(webViewId, script);
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) => _adapter._removeUserScriptImpl(webViewId, scriptId);
  Future<Result<List<UserScript>, AppFailure>> userScripts(String webViewId) =>
      _adapter._userScriptsImpl(webViewId);
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  ) => _adapter._registerBridgeHandlerImpl(webViewId, handler, callback);
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  ) => _adapter._unregisterBridgeHandlerImpl(webViewId, handler);
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) => _adapter._sendBridgeMessageImpl(webViewId, handler, payloadJson);
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) => _adapter._injectStyleImpl(
    webViewId,
    content,
    injectionTime: injectionTime,
  );
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) => _adapter._injectJavaScriptImpl(
    webViewId,
    content,
    injectionTime: injectionTime,
  );
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  ) => _adapter._addUserScriptGroupImpl(webViewId, group);
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  ) => _adapter._removeUserScriptGroupImpl(webViewId, groupId);
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  ) => _adapter._createWebMessageChannelImpl(webViewId);
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) => _adapter._postWebMessageImpl(webViewId, channelId, dataJson);
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  ) => _adapter._closeWebMessageChannelImpl(webViewId, channelId);
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._openBrowserImpl(intent, requestId: requestId, context: context);
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._closeBrowserImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._setProxyImpl(intent, requestId: requestId, context: context);
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readProxyImpl(intent, requestId: requestId, context: context);
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._clearProxyImpl(intent, requestId: requestId, context: context);
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._storeCredentialsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readCredentialsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._deleteCredentialsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._startLocalhostServerImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._stopLocalhostServerImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._listServiceWorkersImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._unregisterServiceWorkerImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._configureTracingImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._startTracingImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._stopTracingImpl(intent, requestId: requestId, context: context);
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._startWebAuthSessionImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._listPrintJobsImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._cancelPrintJobImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) => _adapter._setPullToRefreshImpl(webViewId, enabled);
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) => _adapter._takeDroppedFilesImpl(webViewId);
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  ) => _adapter._setContextMenuEntriesImpl(webViewId, entries);
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  }) => _adapter._reportViewSizeImpl(
    webViewId,
    width: width,
    height: height,
    devicePixelRatio: devicePixelRatio,
  );
  Future<Result<void, AppFailure>> insertText(String webViewId, String text) =>
      _adapter._insertTextImpl(webViewId, text);
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._printPageImpl(intent, requestId: requestId, context: context);
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._createPdfImpl(intent, requestId: requestId, context: context);
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._captureScreenshotImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._saveWebArchiveImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._openWebArchiveImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._findInPageImpl(intent, requestId: requestId, context: context);
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._findNextImpl(intent, requestId: requestId, context: context);
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._findPreviousImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._clearFindImpl(intent, requestId: requestId, context: context);
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._stopMediaCaptureImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._sweepOrphanedStoresImpl(
    intent,
    requestId: requestId,
    context: context,
  );
}
