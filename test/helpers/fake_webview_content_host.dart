import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/trace_event/trace_event.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

/// A deterministic [WebViewContentHost] that records calls and lets tests script
/// results and events.
final class FakeWebViewContentHost implements WebViewContentHost {
  FakeWebViewContentHost({this.viewId = 'w1'});

  String viewId;

  @override
  PlatformCapabilities capabilities = PlatformCapabilities.fromTrusted(
    platform: 'web',
    supportedOperations: const [
      'readNavigationState',
      'loadRequest',
      'reload',
      'stopLoading',
      'goBack',
      'goForward',
      'evaluateJavaScript',
      'setCookie',
      'readCookies',
      'deleteCookie',
      'writeStorage',
      'readStorage',
      'clearStorage',
      'listStorageOrigins',
      'readOriginStorage',
      'deleteOriginStorage',
      'deleteAllStorage',
      'applySettings',
      'goToHistoryEntry',
      'readWebHistory',
      'reloadFromOrigin',
      'readPageInfo',
      'createWebMessageChannel',
      'setPullToRefresh',
      'takeDroppedFiles',
      'setContextMenuEntries',
      'reportViewSize',
      'insertText',
    ],
    supportsEmbedded: true,
    supportsHeadless: false,
    supportsBrowser: true,
    supportsBridge: false,
    supportsCapture: false,
    supportsInterception: false,
    supportsFileAccess: false,
    notes: null,
  );

  Result<String, AppFailure>? createResult;
  Result<void, AppFailure> voidResult = Result.ok(null);

  /// Overrides [voidResult] for [removeUserScript] only, when set.
  Result<void, AppFailure>? removeUserScriptResult;
  Result<Object?, AppFailure> javaScriptResult = Result.ok('hello');
  final List<(String, String)> evaluatedScripts = <(String, String)>[];
  final List<(String, Map<String, Object?>)> storedCookies =
      <(String, Map<String, Object?>)>[];
  Result<Object?, AppFailure> cookiesResult = Result.ok(const <Object?>[]);
  final List<(String, Uri)> cookieReads = <(String, Uri)>[];
  final List<(String, String, Map<String, String>)> storageWrites =
      <(String, String, Map<String, String>)>[];
  Result<Object?, AppFailure> storageReadResult = Result.ok('{"k":"v"}');
  final List<(String, String)> storageReads = <(String, String)>[];
  final List<(String, String)> storageClears = <(String, String)>[];
  final List<(String, String, String?, String?)> deletedCookies =
      <(String, String, String?, String?)>[];
  final List<(String, String, String)> bridgeMessages =
      <(String, String, String)>[];
  final List<(String, String, Uri?)> htmlLoads = <(String, String, Uri?)>[];
  Result<NavigationState, AppFailure> stateResult = Result.ok(
    NavigationState.fromTrusted(
      url: Uri.parse('https://a.test/'),
      title: 'A',
      isLoading: false,
      progress: 1,
      canGoBack: false,
      canGoForward: false,
    ),
  );

  final List<int> goToHistoryIndexes = <int>[];
  Result<Object?, AppFailure> historyResult = Result.ok({
    'currentIndex': -1,
    'entries': <Object?>[],
  });
  int reloadFromOriginCalls = 0;
  Result<Object?, AppFailure> pageInfoResult = Result.ok(<String, Object?>{});

  final List<String> calls = <String>[];

  /// The standard capabilities with [operations] removed.
  static PlatformCapabilities capabilitiesWithout(List<String> operations) {
    const all = [
      'createView',
      'disposeView',
      'readNavigationState',
      'loadRequest',
      'reload',
      'stopLoading',
      'goBack',
      'goForward',
      'readWebHistory',
      'goToHistoryEntry',
      'reloadFromOrigin',
      'readPageInfo',
    ];
    return PlatformCapabilities.fromTrusted(
      platform: 'web',
      supportedOperations: all
          .where((operation) => !operations.contains(operation))
          .toList(),
      supportsEmbedded: true,
      supportsHeadless: false,
      supportsBrowser: true,
      supportsBridge: false,
      supportsCapture: false,
      supportsInterception: false,
      supportsFileAccess: false,
      notes: null,
    );
  }

  /// When set, [navigate] waits for it before answering.
  Completer<void>? navigateGate;

  /// When set, [navigate] throws it instead of answering.
  Object? navigateError;
  final StreamController<WebViewEvent> _events =
      StreamController<WebViewEvent>.broadcast();

  String? lastProfileId;

  @override
  Future<Result<String, AppFailure>> createView({
    required String initialUrl,
    required String settingsJson,
    String profileId = 'default',
  }) async {
    lastProfileId = profileId;
    calls.add('create($initialUrl,$settingsJson)');
    return createResult ?? Result.ok(viewId);
  }

  @override
  Future<Result<void, AppFailure>> disposeView(String webViewId) async {
    calls.add('dispose($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> navigate(String webViewId, Uri uri) async {
    calls.add('navigate($webViewId,$uri)');
    await navigateGate?.future;
    final error = navigateError;
    if (error != null) throw error;
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> reload(String webViewId) async {
    calls.add('reload($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> stop(String webViewId) async {
    calls.add('stop($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> goBack(String webViewId) async {
    calls.add('back($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> goForward(String webViewId) async {
    calls.add('forward($webViewId)');
    return voidResult;
  }

  @override
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    String webViewId,
  ) async {
    calls.add('read($webViewId)');
    return stateResult;
  }

  @override
  Future<Result<Object?, AppFailure>> evaluateJavaScript(
    String webViewId,
    String script,
  ) async {
    evaluatedScripts.add((webViewId, script));
    return javaScriptResult;
  }

  @override
  Future<Result<void, AppFailure>> setCookie(
    String webViewId,
    Map<String, Object?> cookie,
  ) async {
    storedCookies.add((webViewId, cookie));
    return voidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readCookies(
    String webViewId,
    Uri url,
  ) async {
    cookieReads.add((webViewId, url));
    return cookiesResult;
  }

  @override
  Future<Result<void, AppFailure>> writeStorage(
    String webViewId,
    String area,
    Map<String, String> entries,
  ) async {
    storageWrites.add((webViewId, area, entries));
    return voidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readStorage(
    String webViewId,
    String area,
  ) async {
    storageReads.add((webViewId, area));
    return storageReadResult;
  }

  @override
  Future<Result<void, AppFailure>> clearStorage(
    String webViewId,
    String area,
  ) async {
    storageClears.add((webViewId, area));
    return voidResult;
  }

  Result<Object?, AppFailure> storageOriginsResult = Result.ok(<Object?>[]);
  final List<(String, String?)> storageOriginLists = <(String, String?)>[];
  Result<Object?, AppFailure> originStorageReadResult = Result.ok('{"k":"v"}');
  final List<(String, String, String)> originStorageReads =
      <(String, String, String)>[];
  final List<(String, String, String?)> originStorageDeletes =
      <(String, String, String?)>[];
  int deleteAllStorageCalls = 0;

  @override
  Future<Result<Object?, AppFailure>> listStorageOrigins(
    String webViewId,
    String? area,
  ) async {
    storageOriginLists.add((webViewId, area));
    return storageOriginsResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) async {
    originStorageReads.add((webViewId, origin, area));
    return originStorageReadResult;
  }

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin,
    String? area,
  ) async {
    originStorageDeletes.add((webViewId, origin, area));
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) async {
    deleteAllStorageCalls++;
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  ) async {
    bridgeMessages.add((webViewId, handler, payloadJson));
    return voidResult;
  }

  Result<String, AppFailure> messageChannelResult = Result.ok('channel-1');
  final List<String> createdChannels = <String>[];
  final List<(String, String, String)> postedWebMessages =
      <(String, String, String)>[];
  final List<(String, String)> closedChannels = <(String, String)>[];

  @override
  Future<Result<String, AppFailure>> createMessageChannel(
    String webViewId,
  ) async {
    createdChannels.add(webViewId);
    return messageChannelResult;
  }

  @override
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  ) async {
    postedWebMessages.add((webViewId, channelId, dataJson));
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> closeMessageChannel(
    String webViewId,
    String channelId,
  ) async {
    closedChannels.add((webViewId, channelId));
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> deleteCookie(
    String webViewId,
    String name,
    String? domain,
    String? path,
  ) async {
    deletedCookies.add((webViewId, name, domain, path));
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> loadHtml(
    String webViewId,
    String html, {
    Uri? baseUri,
  }) async {
    htmlLoads.add((webViewId, html, baseUri));
    return voidResult;
  }

  int clearCookiesCalls = 0;
  final List<(String, String)> appliedSettings = <(String, String)>[];

  @override
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  ) async {
    appliedSettings.add((webViewId, changedSettingsJson));
    return voidResult;
  }

  final List<UserScript> addedUserScripts = <UserScript>[];
  final List<(String, String)> removedUserScripts = <(String, String)>[];

  @override
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  ) async {
    addedUserScripts.add(script);
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  ) async {
    removedUserScripts.add((webViewId, scriptId));
    return removeUserScriptResult ?? voidResult;
  }

  @override
  Future<Result<void, AppFailure>> clearCookies(String webViewId) async {
    clearCookiesCalls++;
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> goToHistoryEntry(
    String webViewId,
    int index,
  ) async {
    goToHistoryIndexes.add(index);
    return voidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId) async =>
      historyResult;

  @override
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId) async {
    reloadFromOriginCalls++;
    return voidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId) async =>
      pageInfoResult;

  final List<(String, String, Map<String, Object?>)> passkeyResponses =
      <(String, String, Map<String, Object?>)>[];
  final List<(String, String, String)> permissionResponses =
      <(String, String, String)>[];
  final List<WebNotification> shownNotifications = <WebNotification>[];

  /// Request ids the native host has recorded as answerable, mirroring the
  /// macOS pending maps: a successful answer consumes an id, a failed one keeps
  /// it answerable for a retry.
  final Set<String> pendingPasskeys = <String>{};
  final Set<String> pendingPermissions = <String>{};

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    Map<String, Object?> result,
  ) async {
    if (!pendingPasskeys.contains(requestId)) {
      return Result.err(
        AppFailure.unexpected(
          message: 'Unknown passkey request',
          code: 'webview.invalidRequest',
        ),
      );
    }
    passkeyResponses.add((webViewId, requestId, result));
    if (voidResult.isOk) pendingPasskeys.remove(requestId);
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    String permission,
  ) async {
    if (!pendingPermissions.contains(requestId)) {
      return Result.err(
        AppFailure.unexpected(
          message: 'Unknown notification request',
          code: 'webview.invalidRequest',
        ),
      );
    }
    permissionResponses.add((webViewId, requestId, permission));
    if (voidResult.isOk) pendingPermissions.remove(requestId);
    return voidResult;
  }

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) async {
    shownNotifications.add(notification);
    return voidResult;
  }

  Result<void, AppFailure> setPullToRefreshResult = Result.ok(null);
  final List<(String, bool)> pullToRefreshCalls = <(String, bool)>[];
  Result<List<DroppedFile>, AppFailure> takeDroppedFilesResult = Result.ok(
    const <DroppedFile>[],
  );
  int takeDroppedFilesCalls = 0;
  Result<void, AppFailure> setContextMenuEntriesResult = Result.ok(null);
  final List<(String, List<ContextMenuEntry>)> contextMenuCalls =
      <(String, List<ContextMenuEntry>)>[];
  Result<void, AppFailure> reportViewSizeResult = Result.ok(null);
  final List<(String, EmbeddedViewSize)> reportedViewSizes =
      <(String, EmbeddedViewSize)>[];
  Result<void, AppFailure> insertTextResult = Result.ok(null);
  final List<(String, String)> insertedTexts = <(String, String)>[];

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
    List<ContextMenuEntry> entries,
  ) async {
    contextMenuCalls.add((webViewId, entries));
    return setContextMenuEntriesResult;
  }

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  ) async {
    reportedViewSizes.add((webViewId, size));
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

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  // ---- Platform services ----

  Result<void, AppFailure> serviceVoidResult = Result.ok(null);
  Result<Object?, AppFailure> serviceReadResult = Result.ok(
    const <Object?, Object?>{},
  );
  final Map<String, Object?> appliedProxy = <String, Object?>{};
  int clearProxyCalls = 0;
  final List<Map<String, Object?>> storedCredentials = <Map<String, Object?>>[];
  final List<(String, String)> readCredentialQueries = <(String, String)>[];
  final List<(String, String)> deletedCredentialQueries = <(String, String)>[];
  final List<(String, int)> startedServers = <(String, int)>[];
  int stopServerCalls = 0;
  int listServiceWorkerCalls = 0;
  final List<String> unregisteredScopes = <String>[];
  final List<Map<String, Object?>> tracingConfigs = <Map<String, Object?>>[];
  int startTracingCalls = 0;
  int stopTracingCalls = 0;
  Result<Object?, AppFailure> startTracingResult = Result.ok(null);
  Result<Object?, AppFailure> stopTracingResult = Result.ok(null);
  final List<(String, String)> webAuthCalls = <(String, String)>[];
  int listPrintJobCalls = 0;
  final List<String> cancelledJobs = <String>[];
  final StreamController<TraceEvent> _traceEvents =
      StreamController<TraceEvent>.broadcast();

  /// Emits [event] on the trace stream.
  void emitTrace(TraceEvent event) => _traceEvents.add(event);

  @override
  Stream<TraceEvent> get traceEvents => _traceEvents.stream;

  @override
  Future<Result<void, AppFailure>> setProxy(
    Map<String, Object?> settings,
  ) async {
    appliedProxy
      ..clear()
      ..addAll(settings);
    return serviceVoidResult;
  }

  @override
  Future<Result<void, AppFailure>> clearProxy() async {
    clearProxyCalls++;
    appliedProxy.clear();
    return serviceVoidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readProxy() async => serviceReadResult;

  @override
  Future<Result<Object?, AppFailure>> storeCredentials(
    Map<String, Object?> credentials,
  ) async {
    storedCredentials.add(credentials);
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readCredentials(
    String host,
    String realm,
  ) async {
    readCredentialQueries.add((host, realm));
    return serviceReadResult;
  }

  @override
  Future<Result<void, AppFailure>> deleteCredentials(
    String host,
    String realm,
  ) async {
    deletedCredentialQueries.add((host, realm));
    return serviceVoidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> startLocalhostServer(
    String root,
    int port,
  ) async {
    startedServers.add((root, port));
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> stopLocalhostServer() async {
    stopServerCalls++;
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> listServiceWorkers() async {
    listServiceWorkerCalls++;
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> unregisterServiceWorker(
    String scope,
  ) async {
    unregisteredScopes.add(scope);
    return serviceReadResult;
  }

  @override
  Future<Result<void, AppFailure>> configureTracing(
    Map<String, Object?> settings,
  ) async {
    tracingConfigs.add(settings);
    return serviceVoidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> startTracing() async {
    startTracingCalls++;
    return startTracingResult;
  }

  @override
  Future<Result<Object?, AppFailure>> stopTracing() async {
    stopTracingCalls++;
    return stopTracingResult;
  }

  @override
  Future<Result<Object?, AppFailure>> startWebAuthSession(
    String url,
    String callbackScheme,
  ) async {
    webAuthCalls.add((url, callbackScheme));
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> listPrintJobs() async {
    listPrintJobCalls++;
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> cancelPrintJob(String jobId) async {
    cancelledJobs.add(jobId);
    return serviceReadResult;
  }

  /// Emits [event] on the host event stream.
  void emit(WebViewEvent event) {
    switch (event) {
      case PasskeyRequested(:final requestId):
        pendingPasskeys.add(requestId);
      case NotificationPermissionRequested(:final requestId):
        pendingPermissions.add(requestId);
      default:
        break;
    }
    _events.add(event);
  }

  /// Closes the host event stream.
  Future<void> close() async {
    await _events.close();
    await _traceEvents.close();
  }
}
