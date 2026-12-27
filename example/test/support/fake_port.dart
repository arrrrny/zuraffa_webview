import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';

// WORKAROUND(arrrrny/zuraffa_webview#287): https://github.com/arrrrny/zuraffa_webview/issues/287 — .workarounds/zuraffa-webview-287/workaround.md — the public port interface names
// these non-exported types, so implementing it needs the source libraries
// until the barrel completion decision lands.
import 'package:zuraffa_webview/src/domain/entities/swept_stores_result/swept_stores_result.dart';
import 'package:zuraffa_webview/src/domain/intents/apply_settings_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/sweep_orphaned_stores_intent.dart';

/// A deterministic in-memory [WebViewPlatformPort] for offline verification.
///
/// Every call answers a typed `Result.ok` with representative domain values,
/// and records its name in [calls]. When [failure] is set every call answers
/// `Result.err(failure)` so use cases can be verified on the error path too.
final class FakeWebViewPlatform implements WebViewPlatformPort {
  final List<String> calls = <String>[];
  final List<Object> intents = <Object>[];
  final List<String> evaluatedScripts = <String>[];
  final List<String> insertedTexts = <String>[];
  final List<({int width, int height, double devicePixelRatio})>
  reportedViewSizes = <({int width, int height, double devicePixelRatio})>[];
  AppFailure? failure;
  JavaScriptResult evaluateResult = const JavaScriptNull();

  final StreamController<WebViewEvent> _events =
      StreamController<WebViewEvent>.broadcast();
  final StreamController<WebMessage> _webMessages =
      StreamController<WebMessage>.broadcast();
  final StreamController<TraceEvent> _traceEvents =
      StreamController<TraceEvent>.broadcast();
  final StreamController<String> resumed = StreamController<String>.broadcast();

  Future<Result<T, AppFailure>> _ok<T>(String name, T value, [Object? intent]) {
    calls.add(name);
    if (intent != null) {
      intents.add(intent);
    }
    final current = failure;
    if (current != null) {
      return Future<Result<T, AppFailure>>.value(Result.err(current));
    }
    return Future<Result<T, AppFailure>>.value(Result.ok(value));
  }

  void emit(WebViewEvent event) => _events.add(event);

  Future<void> close() async {
    await _events.close();
    await _webMessages.close();
    await _traceEvents.close();
    await resumed.close();
  }

  NavigationState get _navigation => NavigationState.fromTrusted(
    url: Uri.parse('https://example.test/'),
    title: 'Example',
    isLoading: false,
    progress: 1,
    canGoBack: false,
    canGoForward: false,
  );

  WebViewHandle get _handle => WebViewHandle.fromTrusted(id: 'w1');

  Cookie get _cookie => Cookie.fromTrusted(
    name: 'session',
    value: 'v1',
    domain: 'example.com',
    path: '/',
    expiresAt: null,
    secure: false,
    httpOnly: false,
    sameSite: const UnspecifiedPolicy(),
  );

  @override
  PlatformCapabilities get capabilities => PlatformCapabilities.fromTrusted(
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
  ProfileStoreRegistry get profileStoreKeys => ProfileStoreRegistry();

  @override
  PrintJobManager createPrintJobRegistry() => PrintJobManager();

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
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  @override
  Stream<WebMessage> webMessagesOf(String webViewId) => _webMessages.stream;

  @override
  Stream<TraceEvent> get traceEvents => _traceEvents.stream;

  // Interaction port.

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('readNavigationState', _navigation, intent);

  @override
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('loadRequest', _navigation, intent);

  @override
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('reload', _navigation, intent);

  @override
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('stopLoading', _navigation, intent);

  @override
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('goBack', _navigation, intent);

  @override
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('goForward', _navigation, intent);

  @override
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('goToHistoryEntry', _navigation, intent);

  @override
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readWebHistory',
    WebHistory.fromTrusted(currentIndex: -1, entries: const []),
    intent,
  );

  @override
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('reloadFromOrigin', _navigation, intent);

  @override
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('disposeView', _handle, intent);

  @override
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('createView', _handle, intent);

  @override
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('createHeadlessView', _handle, intent);

  @override
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('openBrowser', _handle, intent);

  @override
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('closeBrowser', _handle, intent);

  @override
  Future<Result<WebViewHandle?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) => _ok('respondToWindow', WebViewHandle.fromTrusted(id: 'child-1'));

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  ) => _ok<void>('respondToPasskey', null);

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  ) => _ok<void>('respondToAuthChallenge', null);

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  ) => _ok<void>('respondToNotificationPermission', null);

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _ok<void>('respondToJavaScriptDialog', null);

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _ok<void>('respondToPermission', null);

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) => _ok<void>('respondToNavigation', null);

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _ok<void>('respondToFileChooser', null);

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  }) => _ok<void>('respondToDownload', null);

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _ok<void>('respondToContextMenu', null);

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) => _ok<void>('addContentBlockerRules', null);

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) => _ok<void>('removeContentBlockerRules', null);

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => _ok<void>('showNotification', null);

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) => _ok<void>('setPullToRefresh', null);

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) => _ok('takeDroppedFiles', const <DroppedFile>[]);

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  ) => _ok<void>('setContextMenuEntries', null);

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  }) {
    reportedViewSizes.add((
      width: width,
      height: height,
      devicePixelRatio: devicePixelRatio,
    ));
    return _ok<void>('reportViewSize', null);
  }

  @override
  Future<Result<void, AppFailure>> insertText(String webViewId, String text) {
    insertedTexts.add(text);
    return _ok<void>('insertText', null);
  }

  // Content port.

  @override
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) {
    evaluatedScripts.add(intent.script);
    return _ok('evaluateJavaScript', evaluateResult, intent);
  }

  @override
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  ) => _ok<void>('setInterceptionRules', null);

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) => _ok<void>('addUserScript', null);

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) => _ok<void>('removeUserScript', null);

  @override
  Future<Result<List<UserScript>, AppFailure>> userScripts(String webViewId) =>
      _ok('userScripts', const <UserScript>[]);

  @override
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('setCookie', _cookie, intent);

  @override
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readCookies',
    CookieCollection.fromTrusted(cookies: <Cookie>[_cookie]),
    intent,
  );

  @override
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'writeStorage',
    StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
    intent,
  );

  @override
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readStorage',
    StorageSnapshot.fromTrusted(area: 'local', entries: const {'k': 'v'}),
    intent,
  );

  @override
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'clearStorage',
    StorageSnapshot.fromTrusted(area: 'local', entries: const {}),
    intent,
  );

  @override
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  }) => _ok('listStorageOrigins', const <String>['https://example.test']);

  @override
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) => _ok(
    'readOriginStorage',
    StorageSnapshot.fromTrusted(area: area, entries: const {'k': 'v'}),
  );

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  }) => _ok<void>('deleteOriginStorage', null);

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) =>
      _ok<void>('deleteAllStorage', null);

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) =>
      _ok<void>('clearCookies', null);

  @override
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('deleteCookie', _handle, intent);

  @override
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'startCapture',
    CaptureLog.fromTrusted(exchanges: const <CapturedExchange>[]),
    intent,
  );

  @override
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'stopCapture',
    CaptureLog.fromTrusted(exchanges: const <CapturedExchange>[]),
    intent,
  );

  @override
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readCapturedExchanges',
    CaptureLog.fromTrusted(exchanges: const <CapturedExchange>[]),
    intent,
  );

  @override
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  ) => _ok<void>('registerBridgeHandler', null);

  @override
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  ) => _ok<void>('unregisterBridgeHandler', null);

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) => _ok<void>('sendBridgeMessage', null);

  @override
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) => _ok<void>('injectStyle', null);

  @override
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  }) => _ok<void>('injectJavaScript', null);

  @override
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  ) => _ok<void>('addUserScriptGroup', null);

  @override
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  ) => _ok<void>('removeUserScriptGroup', null);

  @override
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  ) => _ok(
    'createWebMessageChannel',
    WebMessageChannel.fromTrusted(id: 'channel-1', webViewId: webViewId),
  );

  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) => _ok<void>('postWebMessage', null);

  @override
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  ) => _ok<void>('closeWebMessageChannel', null);

  @override
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'stopMediaCapture',
    MediaCaptureStopped.fromTrusted(camera: false, microphone: false),
    intent,
  );

  // Services port.

  @override
  Future<Result<WebViewHandle, AppFailure>> applySettings(
    ApplySettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('applySettings', _handle, intent);

  @override
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readPageInfo',
    PageInfo.fromTrusted(
      url: Uri.parse('https://example.test/'),
      originalUrl: null,
      title: 'Example',
      progress: 1,
      isLoading: false,
      hasOnlySecureContent: true,
    ),
    intent,
  );

  @override
  Future<Result<EffectiveSettings, AppFailure>> readEffectiveSettings(
    ReadEffectiveSettingsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readEffectiveSettings',
    EffectiveSettingsMockData.single(seed: 1),
    intent,
  );

  @override
  Future<Result<ProxySettings, AppFailure>> setProxy(
    SetProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'setProxy',
    ProxySettings.fromTrusted(
      host: intent.host,
      port: intent.port,
      username: intent.username,
      password: intent.password,
      bypassList: intent.bypassList,
    ),
    intent,
  );

  @override
  Future<Result<ProxySettings, AppFailure>> readProxy(
    ReadProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readProxy',
    ProxySettings.fromTrusted(bypassList: const <String>[]),
    intent,
  );

  @override
  Future<Result<ProxySettings, AppFailure>> clearProxy(
    ClearProxyIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'clearProxy',
    ProxySettings.fromTrusted(bypassList: const <String>[]),
    intent,
  );

  @override
  Future<Result<AuthCredentials, AppFailure>> storeCredentials(
    StoreCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'storeCredentials',
    AuthCredentials.fromTrusted(
      host: intent.host,
      realm: intent.realm,
      username: intent.username,
      password: intent.password,
    ),
    intent,
  );

  @override
  Future<Result<AuthCredentials, AppFailure>> readCredentials(
    ReadCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'readCredentials',
    AuthCredentials.fromTrusted(
      host: intent.host,
      realm: intent.realm,
      username: 'user',
      password: 'secret',
    ),
    intent,
  );

  @override
  Future<Result<AuthCredentials, AppFailure>> deleteCredentials(
    DeleteCredentialsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'deleteCredentials',
    AuthCredentials.fromTrusted(
      host: intent.host,
      realm: intent.realm,
      username: 'user',
      password: 'secret',
    ),
    intent,
  );

  @override
  Future<Result<LocalhostServer, AppFailure>> startLocalhostServer(
    StartLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'startLocalhostServer',
    LocalhostServer.fromTrusted(
      root: intent.root,
      port: intent.port,
      running: true,
    ),
    intent,
  );

  @override
  Future<Result<LocalhostServer, AppFailure>> stopLocalhostServer(
    StopLocalhostServerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'stopLocalhostServer',
    LocalhostServer.fromTrusted(root: '/tmp/root', port: 8080, running: false),
    intent,
  );

  @override
  Future<Result<ServiceWorkerList, AppFailure>> listServiceWorkers(
    ListServiceWorkersIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'listServiceWorkers',
    ServiceWorkerList.fromTrusted(workers: const []),
    intent,
  );

  @override
  Future<Result<ServiceWorkerList, AppFailure>> unregisterServiceWorker(
    UnregisterServiceWorkerIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'unregisterServiceWorker',
    ServiceWorkerList.fromTrusted(workers: const []),
    intent,
  );

  @override
  Future<Result<TracingSettings, AppFailure>> configureTracing(
    ConfigureTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'configureTracing',
    TracingSettings.fromTrusted(
      categories: intent.categories,
      destination: intent.destination,
    ),
    intent,
  );

  @override
  Future<Result<TracingSettings, AppFailure>> startTracing(
    StartTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'startTracing',
    TracingSettings.fromTrusted(categories: const ['net'], destination: null),
    intent,
  );

  @override
  Future<Result<TracingSettings, AppFailure>> stopTracing(
    StopTracingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'stopTracing',
    TracingSettings.fromTrusted(categories: const [], destination: null),
    intent,
  );

  @override
  Future<Result<WebAuthSessionResult, AppFailure>> startWebAuthSession(
    StartWebAuthSessionIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'startWebAuthSession',
    WebAuthSessionResult.fromTrusted(
      cancelled: false,
      callbackUrl: 'app://callback',
    ),
    intent,
  );

  @override
  Future<Result<PrintJobList, AppFailure>> listPrintJobs(
    ListPrintJobsIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('listPrintJobs', PrintJobList.fromTrusted(jobs: const []), intent);

  @override
  Future<Result<PrintJobList, AppFailure>> cancelPrintJob(
    CancelPrintJobIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('cancelPrintJob', PrintJobList.fromTrusted(jobs: const []), intent);

  @override
  Future<Result<PrintJob, AppFailure>> printPage(
    PrintPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'printPage',
    PrintJob.fromTrusted(
      webViewId: 'w1',
      id: 'job-1',
      name: 'job',
      state: PrintJobQueued(),
    ),
    intent,
  );

  @override
  Future<Result<PdfDocument, AppFailure>> createPdf(
    CreatePdfIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'createPdf',
    PdfDocument.fromTrusted(bytes: const [1, 2, 3], pageCount: 1),
    intent,
  );

  @override
  Future<Result<Screenshot, AppFailure>> captureScreenshot(
    CaptureScreenshotIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'captureScreenshot',
    Screenshot.fromTrusted(bytes: const [1, 2, 3], width: 10, height: 20),
    intent,
  );

  @override
  Future<Result<WebArchive, AppFailure>> saveWebArchive(
    SaveWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'saveWebArchive',
    WebArchive.fromTrusted(
      bytes: const [1, 2, 3],
      mimeType: 'application/x-webarchive',
    ),
    intent,
  );

  @override
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(
    OpenWebArchiveIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok('openWebArchive', _handle, intent);

  @override
  Future<Result<FindSession, AppFailure>> findInPage(
    FindInPageIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'findInPage',
    FindSession.fromTrusted(
      query: intent.query,
      matchCount: 0,
      activeIndex: -1,
    ),
    intent,
  );

  @override
  Future<Result<FindSession, AppFailure>> findNext(
    FindNextIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'findNext',
    FindSession.fromTrusted(query: 'needle', matchCount: 1, activeIndex: 0),
    intent,
  );

  @override
  Future<Result<FindSession, AppFailure>> findPrevious(
    FindPreviousIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'findPrevious',
    FindSession.fromTrusted(query: 'needle', matchCount: 1, activeIndex: 0),
    intent,
  );

  @override
  Future<Result<FindSession, AppFailure>> clearFind(
    ClearFindIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'clearFind',
    FindSession.fromTrusted(query: '', matchCount: 0, activeIndex: -1),
    intent,
  );

  @override
  Future<Result<SweptStoresResult, AppFailure>> sweepOrphanedStores(
    SweepOrphanedStoresIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _ok(
    'sweepOrphanedStores',
    SweptStoresResult.fromTrusted(
      sweptCount: 1,
      removedIdentifiers: const <String>['store-orphan'],
    ),
    intent,
  );
}
