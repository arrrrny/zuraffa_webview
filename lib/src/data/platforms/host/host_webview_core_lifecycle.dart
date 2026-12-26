part of '../host_webview_adapter.dart';

/// The view-lifecycle forwarders of [HostWebViewAdapter]: view creation,
/// headless creation, disposal and the navigation flow, each delegating to its
/// engine implementation in the navigation part.
mixin _WebViewLifecycleOps {
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._createViewImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._createHeadlessViewImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._disposeViewImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._loadRequestImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._reloadImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._stopLoadingImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._goBackImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._goForwardImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._readNavigationStateImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._goToHistoryEntryImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._readWebHistoryImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._reloadFromOriginImpl(
    intent,
    requestId: requestId,
    context: context,
  );
  Future<Result<PageInfo, AppFailure>> readPageInfo(
    ReadPageInfoIntent intent, {
    required String requestId,
    required ZfaContext context,
  }) => (this as HostWebViewAdapter)._readPageInfoImpl(
    intent,
    requestId: requestId,
    context: context,
  );
}
