import 'dart:async';
import 'dart:collection';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/trace_event/trace_event.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

import 'port_operations.dart';

/// The media, print and capture operations spec 008 adds to the port.
const List<String> mediaOperations = [
  'printPage',
  'createPdf',
  'captureScreenshot',
  'saveWebArchive',
  'openWebArchive',
  'findInPage',
  'findNext',
  'findPrevious',
  'clearFind',
  'stopMediaCapture',
];

/// A deterministic [WebViewContentHost] that records calls and lets tests script
/// results and events.
///
/// Its default descriptor declares every port operation: it is a generic
/// double, and a test that wants a platform's real descriptor passes it in.
final class FakeWebViewContentHost implements WebViewContentHost {
  FakeWebViewContentHost({
    this.viewId = 'w1',
    PlatformCapabilities? capabilities,
  }) : capabilities = capabilities ?? _permissiveCapabilities();

  static PlatformCapabilities _permissiveCapabilities() =>
      PlatformCapabilities.fromTrusted(
        platform: 'web',
        supportedOperations: [...portOperations, ...mediaOperations],
        supportsEmbedded: true,
        supportsHeadless: true,
        supportsBrowser: true,
        supportsBridge: true,
        supportsCapture: true,
        supportsInterception: true,
        supportsFileAccess: true,
        notes: null,
      );

  String viewId;

  @override
  PlatformCapabilities capabilities;

  Result<String, AppFailure>? createResult;
  Result<void, AppFailure> voidResult = Result.ok(null);

  /// Overrides [voidResult] for [removeUserScript] only, when set.
  Result<void, AppFailure>? removeUserScriptResult;
  Result<Object?, AppFailure> javaScriptResult = Result.ok('hello');
  late final evaluatedScripts = _Recorded<(String, String)>(_record);
  late final storedCookies = _Recorded<(String, Map<String, Object?>)>(_record);
  Result<Object?, AppFailure> cookiesResult = Result.ok(const <Object?>[]);
  late final cookieReads = _Recorded<(String, Uri)>(_record);
  late final storageWrites = _Recorded<(String, String, Map<String, String>)>(
    _record,
  );
  Result<Object?, AppFailure> storageReadResult = Result.ok('{"k":"v"}');
  late final storageReads = _Recorded<(String, String)>(_record);
  late final storageClears = _Recorded<(String, String)>(_record);
  late final deletedCookies = _Recorded<(String, String, String?, String?)>(
    _record,
  );
  late final bridgeMessages = _Recorded<(String, String, String)>(_record);
  late final htmlLoads = _Recorded<(String, String, Uri?)>(_record);
  late final navigations =
      _Recorded<
        ({
          String webViewId,
          Uri uri,
          String method,
          Map<String, String> headers,
          String? body,
        })
      >(_record);

  /// Thrown synchronously by [loadHtml] when set, to exercise the adapter's
  /// guard around a host that throws before returning a future.
  Object? loadHtmlSyncThrow;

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

  late final goToHistoryIndexes = _Recorded<int>(_record);
  Result<Object?, AppFailure> historyResult = Result.ok({
    'currentIndex': -1,
    'entries': <Object?>[],
  });
  late final List<void> _reloadFromOriginCallsRecords = _Recorded<void>(
    _record,
  );
  int get reloadFromOriginCalls => _reloadFromOriginCallsRecords.length;
  Result<Object?, AppFailure> pageInfoResult = Result.ok(<String, Object?>{});

  late final calls = _Recorded<String>(_record);

  late final List<void> _readWebHistoryCallsRecords = _Recorded<void>(_record);
  int get readWebHistoryCalls => _readWebHistoryCallsRecords.length;
  late final List<void> _readPageInfoCallsRecords = _Recorded<void>(_record);
  int get readPageInfoCalls => _readPageInfoCallsRecords.length;

  /// The number of calls that reached this host, across every recorded effect.
  ///
  /// Every recording below goes through [_Recorded], which increments this
  /// counter, so a newly recorded effect cannot silently escape the count.
  int get platformCalls => _platformCalls;

  int _platformCalls = 0;

  void _record() => _platformCalls++;

  /// The standard capabilities with [operations] removed.
  static PlatformCapabilities capabilitiesWithout(List<String> operations) {
    return PlatformCapabilities.fromTrusted(
      platform: 'web',
      supportedOperations: [
        ...portOperations,
        ...mediaOperations,
      ].where((operation) => !operations.contains(operation)).toList(),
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
  Future<Result<void, AppFailure>> navigate(
    String webViewId,
    Uri uri, {
    String method = 'GET',
    Map<String, String> headers = const <String, String>{},
    String? body,
  }) async {
    calls.add('navigate($webViewId,$uri)');
    navigations.add((
      webViewId: webViewId,
      uri: uri,
      method: method,
      headers: headers,
      body: body,
    ));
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
  late final storageOriginLists = _Recorded<(String, String?)>(_record);
  Result<Object?, AppFailure> originStorageReadResult = Result.ok('{"k":"v"}');
  late final originStorageReads = _Recorded<(String, String, String)>(_record);
  late final originStorageDeletes = _Recorded<(String, String, String?)>(
    _record,
  );
  late final List<void> _deleteAllStorageCallsRecords = _Recorded<void>(
    _record,
  );
  int get deleteAllStorageCalls => _deleteAllStorageCallsRecords.length;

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
    _deleteAllStorageCallsRecords.add(null);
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
  late final createdChannels = _Recorded<String>(_record);
  late final postedWebMessages = _Recorded<(String, String, String)>(_record);
  late final closedChannels = _Recorded<(String, String)>(_record);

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
  }) {
    final error = loadHtmlSyncThrow;
    if (error != null) throw error;
    htmlLoads.add((webViewId, html, baseUri));
    return Future.value(voidResult);
  }

  late final List<void> _clearCookiesCallsRecords = _Recorded<void>(_record);
  int get clearCookiesCalls => _clearCookiesCallsRecords.length;
  late final appliedSettings = _Recorded<(String, String)>(_record);

  @override
  Future<Result<void, AppFailure>> applySettings(
    String webViewId,
    String changedSettingsJson,
  ) async {
    appliedSettings.add((webViewId, changedSettingsJson));
    return voidResult;
  }

  late final addedUserScripts = _Recorded<UserScript>(_record);
  late final removedUserScripts = _Recorded<(String, String)>(_record);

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
    _clearCookiesCallsRecords.add(null);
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
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId) async {
    _readWebHistoryCallsRecords.add(null);
    return historyResult;
  }

  @override
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId) async {
    _reloadFromOriginCallsRecords.add(null);
    return voidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId) async {
    _readPageInfoCallsRecords.add(null);
    return pageInfoResult;
  }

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

  /// UI-delegate requests the host has recorded as answerable, by kind.
  final Map<String, Set<String>> pendingEventRequests = <String, Set<String>>{};

  /// Every answer the adapter sent, as (view, request, kind, answer).
  final List<(String, String, String, Map<String, Object?>)> eventResponses =
      <(String, String, String, Map<String, Object?>)>[];

  /// Overrides the answer of every UI-delegate response, when set.
  Result<void, AppFailure> eventResponseResult = Result.ok(null);

  /// The child view id an allowed window is answered with, when set.
  String? windowChildViewId;

  /// Content blocker rules added per view.
  final List<(String, List<ContentBlockerRule>)> addedContentBlockers =
      <(String, List<ContentBlockerRule>)>[];

  /// Content blocker identifiers removed per view.
  final List<(String, List<String>)> removedContentBlockers =
      <(String, List<String>)>[];

  /// Overrides the answer of the content blocker calls, when set.
  Result<void, AppFailure> contentBlockerResult = Result.ok(null);

  Future<Result<void, AppFailure>> _respondEvent(
    String webViewId,
    String requestId,
    String kind,
    Map<String, Object?> answer,
  ) async {
    final pending = pendingEventRequests[kind];
    if (pending == null || !pending.contains(requestId)) {
      return Result.err(
        AppFailure.unexpected(
          message: 'Unknown $kind request',
          code: 'webview.invalidRequest',
        ),
      );
    }
    eventResponses.add((webViewId, requestId, kind, answer));
    if (eventResponseResult.isOk) pending.remove(requestId);
    return eventResponseResult;
  }

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) => _respondEvent(webViewId, requestId, 'dialog', <String, Object?>{
    'accepted': response.accepted,
    'text': response.text,
  });

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) => _respondEvent(webViewId, requestId, 'permission', <String, Object?>{
    'granted': granted,
  });

  @override
  Future<Result<String?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) async {
    final result = await _respondEvent(
      webViewId,
      requestId,
      'window',
      <String, Object?>{'allow': allow},
    );
    if (result.isErr) return Result.err(result.errorOrNull!);
    return Result.ok(allow ? windowChildViewId : null);
  }

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) => _respondEvent(webViewId, requestId, 'navigation', <String, Object?>{
    'allow': allow,
    'download': download,
  });

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) => _respondEvent(webViewId, requestId, 'fileChooser', <String, Object?>{
    'paths': paths,
  });

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  ) => _respondEvent(webViewId, requestId, 'download', <String, Object?>{
    'allow': allow,
    'destinationPath': destinationPath,
  });

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) => _respondEvent(webViewId, requestId, 'contextMenu', <String, Object?>{});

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

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) async {
    shownNotifications.add(notification);
    return voidResult;
  }

  final List<(String, String, Map<String, Object?>)> authResponses =
      <(String, String, Map<String, Object?>)>[];

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    Map<String, Object?> response,
  ) async {
    authResponses.add((webViewId, challengeId, response));
    return voidResult;
  }

  Result<void, AppFailure> setPullToRefreshResult = Result.ok(null);
  late final pullToRefreshCalls = _Recorded<(String, bool)>(_record);
  Result<List<DroppedFile>, AppFailure> takeDroppedFilesResult = Result.ok(
    const <DroppedFile>[],
  );
  late final List<void> _takeDroppedFilesCallsRecords = _Recorded<void>(
    _record,
  );
  int get takeDroppedFilesCalls => _takeDroppedFilesCallsRecords.length;
  Result<void, AppFailure> setContextMenuEntriesResult = Result.ok(null);
  late final contextMenuCalls = _Recorded<(String, List<ContextMenuEntry>)>(
    _record,
  );
  Result<void, AppFailure> reportViewSizeResult = Result.ok(null);
  late final reportedViewSizes = _Recorded<(String, EmbeddedViewSize)>(_record);
  Result<void, AppFailure> insertTextResult = Result.ok(null);
  late final insertedTexts = _Recorded<(String, String)>(_record);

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
    _takeDroppedFilesCallsRecords.add(null);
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

  Result<Object?, AppFailure> printPageResult = Result.ok(<String, Object?>{
    'id': 'job-1',
    'name': 'job',
    'state': 'queued',
  });
  (String, String, String?, String)? printPageArgs;

  @override
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  ) async {
    printPageArgs = (webViewId, jobName, frameName, settingsJson);
    return printPageResult;
  }

  Result<Object?, AppFailure> createPdfResult = Result.ok(<String, Object?>{
    'bytes': <int>[1, 2, 3],
    'pageCount': 2,
  });
  (String, String)? createPdfArgs;

  @override
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  ) async {
    createPdfArgs = (webViewId, optionsJson);
    return createPdfResult;
  }

  Result<Object?, AppFailure> captureScreenshotResult = Result.ok(
    <String, Object?>{
      'bytes': <int>[1, 2, 3],
      'width': 10,
      'height': 20,
    },
  );
  (String, int?, int?, int?, int?)? captureScreenshotArgs;

  @override
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  }) async {
    captureScreenshotArgs = (webViewId, x, y, width, height);
    return captureScreenshotResult;
  }

  Result<Object?, AppFailure> saveWebArchiveResult = Result.ok(
    <String, Object?>{
      'bytes': <int>[1, 2, 3],
      'mimeType': 'application/x-webarchive',
    },
  );
  int saveWebArchiveCalls = 0;

  @override
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId) async {
    saveWebArchiveCalls++;
    return saveWebArchiveResult;
  }

  Result<void, AppFailure> openWebArchiveResult = Result.ok(null);
  (String, String, String)? openWebArchiveArgs;

  @override
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  ) async {
    openWebArchiveArgs = (webViewId, base64Data, mimeType);
    return openWebArchiveResult;
  }

  Result<Object?, AppFailure> findInPageResult = Result.ok(<String, Object?>{
    'query': 'needle',
    'matchCount': 2,
    'activeIndex': 0,
  });
  (String, String)? findInPageArgs;

  @override
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  ) async {
    findInPageArgs = (webViewId, query);
    return findInPageResult;
  }

  Result<Object?, AppFailure> findNextResult = Result.ok(<String, Object?>{
    'query': 'needle',
    'matchCount': 2,
    'activeIndex': 1,
  });
  Result<Object?, AppFailure> findPreviousResult = Result.ok(<String, Object?>{
    'query': 'needle',
    'matchCount': 2,
    'activeIndex': 0,
  });
  Result<Object?, AppFailure> clearFindResult = Result.ok(<String, Object?>{
    'query': '',
    'matchCount': 0,
    'activeIndex': -1,
  });
  int findNextCalls = 0;
  int findPreviousCalls = 0;
  int clearFindCalls = 0;

  @override
  Future<Result<Object?, AppFailure>> findNext(String webViewId) async {
    findNextCalls++;
    return findNextResult;
  }

  @override
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId) async {
    findPreviousCalls++;
    return findPreviousResult;
  }

  @override
  Future<Result<Object?, AppFailure>> clearFind(String webViewId) async {
    clearFindCalls++;
    return clearFindResult;
  }

  Result<Object?, AppFailure> stopMediaCaptureResult = Result.ok(
    <String, Object?>{'camera': false, 'microphone': false},
  );
  int stopMediaCaptureCalls = 0;

  @override
  Future<Result<Object?, AppFailure>> stopMediaCapture(String webViewId) async {
    stopMediaCaptureCalls++;
    return stopMediaCaptureResult;
  }

  Result<Object?, AppFailure> effectiveSettingsResult = Result.ok(
    <String, Object?>{},
  );
  final List<String> effectiveSettingsReads = <String>[];

  @override
  Future<Result<Object?, AppFailure>> readEffectiveSettings(
    String webViewId,
  ) async {
    effectiveSettingsReads.add(webViewId);
    return effectiveSettingsResult;
  }

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  // ---- Platform services ----

  Result<void, AppFailure> serviceVoidResult = Result.ok(null);
  Result<Object?, AppFailure> serviceReadResult = Result.ok(
    const <Object?, Object?>{},
  );
  Result<Object?, AppFailure> sweepOrphanedStoresResult = Result.ok(
    const <Object?, Object?>{
      'sweptCount': 1,
      'removedIdentifiers': <String>['store-orphan'],
    },
  );
  final List<List<String>> sweptActiveProfileIds = <List<String>>[];
  final Map<String, Object?> appliedProxy = <String, Object?>{};
  final Map<String, Map<String, Object?>> appliedProxyByProfile =
      <String, Map<String, Object?>>{};
  final List<String?> proxyReadProfileIds = <String?>[];
  final List<String?> proxyClearedProfileIds = <String?>[];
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
    final profileId = settings['profileId'];
    appliedProxyByProfile[profileId is String ? profileId : 'default'] =
        Map<String, Object?>.of(settings);
    return serviceVoidResult;
  }

  @override
  Future<Result<void, AppFailure>> clearProxy({String? profileId}) async {
    clearProxyCalls++;
    proxyClearedProfileIds.add(profileId);
    appliedProxy.clear();
    appliedProxyByProfile.remove(profileId ?? 'default');
    return serviceVoidResult;
  }

  @override
  Future<Result<Object?, AppFailure>> readProxy({String? profileId}) async {
    proxyReadProfileIds.add(profileId);
    return serviceReadResult;
  }

  @override
  Future<Result<Object?, AppFailure>> sweepOrphanedStores(
    List<String> activeProfileIds,
  ) async {
    sweptActiveProfileIds.add(activeProfileIds);
    return sweepOrphanedStoresResult;
  }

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
      case PasskeyRequested(:final request):
        pendingPasskeys.add(request.requestId);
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

/// A list that reports every recorded effect to the host's single call
/// counter.
///
/// Recording and counting are fused: an effect added to the fake host cannot
/// be left out of [FakeWebViewContentHost.platformCalls] by forgetting a term.
final class _Recorded<E> extends ListBase<E> {
  _Recorded(this._onRecord);

  final void Function() _onRecord;
  final List<E> _items = <E>[];

  @override
  int get length => _items.length;

  @override
  set length(int value) => _items.length = value;

  @override
  E operator [](int index) => _items[index];

  @override
  void operator []=(int index, E value) => _items[index] = value;

  @override
  void add(E element) {
    _onRecord();
    _items.add(element);
  }
}
