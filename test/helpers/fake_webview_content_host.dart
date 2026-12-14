import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/navigation_state/navigation_state.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/dropped_file/dropped_file.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/user_script/user_script.dart';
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

  @override
  Stream<WebViewEvent> eventsOf(String webViewId) => _events.stream;

  /// Emits [event] on the host event stream.
  void emit(WebViewEvent event) => _events.add(event);

  /// Closes the host event stream.
  Future<void> close() => _events.close();
}
