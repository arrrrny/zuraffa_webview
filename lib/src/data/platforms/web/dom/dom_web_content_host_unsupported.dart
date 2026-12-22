part of '../dom_web_content_host.dart';

/// Every [WebViewContentHost] operation the browser iframe cannot serve.
///
/// Each answers a typed `webview.unsupported` failure, never a silent no-op.
base mixin _DomUnsupportedOperations on _DomHostBase {
  @override
  Future<Result<void, AppFailure>> goToHistoryEntry(
    String webViewId,
    int index,
  ) => Future.value(Result.err(_unsupported('goToHistoryEntry')));

  @override
  Future<Result<Object?, AppFailure>> readWebHistory(String webViewId) =>
      Future.value(Result.err(_unsupported('readWebHistory')));

  @override
  Future<Result<void, AppFailure>> reloadFromOrigin(String webViewId) =>
      Future.value(Result.err(_unsupported('reloadFromOrigin')));

  @override
  Future<Result<Object?, AppFailure>> readPageInfo(String webViewId) =>
      Future.value(Result.err(_unsupported('readPageInfo')));

  @override
  Future<Result<Object?, AppFailure>> readEffectiveSettings(String webViewId) =>
      Future.value(Result.err(_unsupported('readEffectiveSettings')));

  @override
  Future<Result<Object?, AppFailure>> printPage(
    String webViewId,
    String jobName,
    String? frameName,
    String settingsJson,
  ) => Future.value(Result.err(_unsupported('printPage')));

  @override
  Future<Result<Object?, AppFailure>> createPdf(
    String webViewId,
    String optionsJson,
  ) => Future.value(Result.err(_unsupported('createPdf')));

  @override
  Future<Result<Object?, AppFailure>> captureScreenshot(
    String webViewId, {
    int? x,
    int? y,
    int? width,
    int? height,
  }) => Future.value(Result.err(_unsupported('captureScreenshot')));

  @override
  Future<Result<Object?, AppFailure>> saveWebArchive(String webViewId) =>
      Future.value(Result.err(_unsupported('saveWebArchive')));

  @override
  Future<Result<void, AppFailure>> openWebArchive(
    String webViewId,
    String base64Data,
    String mimeType,
  ) => Future.value(Result.err(_unsupported('openWebArchive')));

  @override
  Future<Result<Object?, AppFailure>> findInPage(
    String webViewId,
    String query,
  ) => Future.value(Result.err(_unsupported('findInPage')));

  @override
  Future<Result<Object?, AppFailure>> findNext(String webViewId) =>
      Future.value(Result.err(_unsupported('findNext')));

  @override
  Future<Result<Object?, AppFailure>> findPrevious(String webViewId) =>
      Future.value(Result.err(_unsupported('findPrevious')));

  @override
  Future<Result<Object?, AppFailure>> clearFind(String webViewId) =>
      Future.value(Result.err(_unsupported('clearFind')));

  @override
  Future<Result<Object?, AppFailure>> stopMediaCapture(String webViewId) =>
      Future.value(Result.err(_unsupported('stopMediaCapture')));

  @override
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    Map<String, Object?> result,
  ) => Future.value(Result.err(_unsupported('respondToPasskey')));

  @override
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    String permission,
  ) =>
      Future.value(Result.err(_unsupported('respondToNotificationPermission')));

  @override
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  ) => Future.value(Result.err(_unsupported('showNotification')));

  @override
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    Map<String, Object?> response,
  ) => Future.value(Result.err(_unsupported('respondToAuthChallenge')));

  @override
  Future<Result<Object?, AppFailure>> listStorageOrigins(
    String webViewId,
    String? area,
  ) async => Result.err(_unsupported('listStorageOrigins'));

  @override
  Future<Result<Object?, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  ) async => Result.err(_unsupported('readOriginStorage'));

  @override
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin,
    String? area,
  ) async => Result.err(_unsupported('deleteOriginStorage'));

  @override
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId) async =>
      Result.err(_unsupported('deleteAllStorage'));

  @override
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  ) async => Result.err(_unsupported('setPullToRefresh'));

  @override
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  ) async => Result.err(_unsupported('takeDroppedFiles'));

  @override
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<ContextMenuEntry> entries,
  ) async => Result.err(_unsupported('setContextMenuEntries'));

  @override
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId,
    EmbeddedViewSize size,
  ) async => Result.err(_unsupported('reportViewSize'));

  @override
  Future<Result<void, AppFailure>> insertText(
    String webViewId,
    String text,
  ) async => Result.err(_unsupported('insertText'));

  @override
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  ) async => Result.err(_unsupported('respondToJavaScriptDialog'));

  @override
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  ) async => Result.err(_unsupported('respondToPermission'));

  @override
  Future<Result<String?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  ) async => Result.err(_unsupported('respondToWindow'));

  @override
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  }) async => Result.err(_unsupported('respondToNavigation'));

  @override
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  ) async => Result.err(_unsupported('respondToFileChooser'));

  @override
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow,
    String? destinationPath,
  ) async => Result.err(_unsupported('respondToDownload'));

  @override
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  ) async => Result.err(_unsupported('respondToContextMenu'));

  @override
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  ) async => Result.err(_unsupported('addContentBlockerRules'));

  @override
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  ) async => Result.err(_unsupported('removeContentBlockerRules'));

  @override
  Stream<TraceEvent> get traceEvents => const Stream<TraceEvent>.empty();

  @override
  Future<Result<void, AppFailure>> setProxy(Map<String, Object?> settings) =>
      Future.value(Result.err(_unsupported('setProxy')));

  @override
  Future<Result<void, AppFailure>> clearProxy({String? profileId}) =>
      Future.value(Result.err(_unsupported('clearProxy')));

  @override
  Future<Result<Object?, AppFailure>> readProxy({String? profileId}) =>
      Future.value(Result.err(_unsupported('readProxy')));

  @override
  Future<Result<Object?, AppFailure>> storeCredentials(
    Map<String, Object?> credentials,
  ) => Future.value(Result.err(_unsupported('storeCredentials')));

  @override
  Future<Result<Object?, AppFailure>> readCredentials(
    String host,
    String realm,
  ) => Future.value(Result.err(_unsupported('readCredentials')));

  @override
  Future<Result<void, AppFailure>> deleteCredentials(
    String host,
    String realm,
  ) => Future.value(Result.err(_unsupported('deleteCredentials')));

  @override
  Future<Result<Object?, AppFailure>> startLocalhostServer(
    String root,
    int port,
  ) => Future.value(Result.err(_unsupported('startLocalhostServer')));

  @override
  Future<Result<Object?, AppFailure>> stopLocalhostServer() =>
      Future.value(Result.err(_unsupported('stopLocalhostServer')));

  @override
  Future<Result<Object?, AppFailure>> listServiceWorkers() =>
      Future.value(Result.err(_unsupported('listServiceWorkers')));

  @override
  Future<Result<Object?, AppFailure>> unregisterServiceWorker(String scope) =>
      Future.value(Result.err(_unsupported('unregisterServiceWorker')));

  @override
  Future<Result<void, AppFailure>> configureTracing(
    Map<String, Object?> settings,
  ) => Future.value(Result.err(_unsupported('configureTracing')));

  @override
  Future<Result<Object?, AppFailure>> startTracing() =>
      Future.value(Result.err(_unsupported('startTracing')));

  @override
  Future<Result<Object?, AppFailure>> stopTracing() =>
      Future.value(Result.err(_unsupported('stopTracing')));

  @override
  Future<Result<Object?, AppFailure>> startWebAuthSession(
    String url,
    String callbackScheme,
  ) => Future.value(Result.err(_unsupported('startWebAuthSession')));

  @override
  Future<Result<Object?, AppFailure>> listPrintJobs() =>
      Future.value(Result.err(_unsupported('listPrintJobs')));

  @override
  Future<Result<Object?, AppFailure>> cancelPrintJob(String jobId) =>
      Future.value(Result.err(_unsupported('cancelPrintJob')));

  @override
  Future<Result<Object?, AppFailure>> sweepOrphanedStores(
    List<String> activeProfileIds,
  ) => Future.value(Result.err(_unsupported('sweepOrphanedStores')));
}
