part of '../host_webview_adapter.dart';

/// The view-lifecycle forwarders of [HostWebViewAdapter]: view creation,
/// headless creation, disposal and the navigation flow, each delegating to its
/// engine implementation in the navigation part.
mixin _WebViewLifecycleOps {
  /// The concrete adapter this mixin runs against.
  HostWebViewAdapter get _adapter => this as HostWebViewAdapter;
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._createViewImpl(intent, requestId: requestId, context: context);
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._createHeadlessViewImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._disposeViewImpl(intent, requestId: requestId, context: context);
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._loadRequestImpl(intent, requestId: requestId, context: context);
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._reloadImpl(intent, requestId: requestId, context: context);
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) =>
      _adapter._stopLoadingImpl(intent, requestId: requestId, context: context);
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._goBackImpl(intent, requestId: requestId, context: context);
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._goForwardImpl(intent, requestId: requestId, context: context);
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readNavigationStateImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._goToHistoryEntryImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readWebHistoryImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._reloadFromOriginImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => _adapter._readPageInfoImpl(
    intent,
    requestId: requestId,
    context: context,
  );
}
