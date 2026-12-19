part of '../webview_controller.dart';

/// The reactive navigation core of [WebViewController].
///
/// It is the feature's [ZfaController] over [NavigationState]: it owns the
/// navigation signals and the intent transition template, while the
/// Flutter-facing [WebViewController] owns the platform operations the
/// transitions call. Keeping the kernel contract on its own object leaves the
/// facade free to be the plugin's public API without widening the controller
/// contract.
final class _WebViewNavigationController
    extends ZfaController<NavigationState, ZorphyIntentBase, NavigationState> {
  _WebViewNavigationController(this._owner);

  final WebViewController _owner;

  /// The latest navigation state (ZFC-004): the single source every
  /// navigation binding reads.
  late final ZfaSignal<NavigationState> _state = ZfaSignal<NavigationState>(
    this,
    _owner._port.initialNavigationStateOf(_owner.handle.id),
  );

  /// The lifecycle of the latest [dispatch] (ZFC-010).
  late final ZfaSignal<AsyncSlice<NavigationState>> _slice =
      ZfaSignal<AsyncSlice<NavigationState>>(
        this,
        AsyncSlice<NavigationState>.idle(),
      );

  late final ZfaComputed<bool> _canGoBack = ZfaComputed<bool>(
    this,
    () => _state.value.canGoBack,
  );

  late final ZfaComputed<bool> _canGoForward = ZfaComputed<bool>(
    this,
    () => _state.value.canGoForward,
  );

  late final ZfaComputed<bool> _isLoading = ZfaComputed<bool>(
    this,
    () => _state.value.isLoading,
  );

  /// The serial of the latest [dispatch]: an older dispatch that completes
  /// after a newer one started does not overwrite [_slice].
  int _dispatchSerial = 0;

  @override
  ZfaSignal<NavigationState> get state => _state;

  /// Dispatches a navigation [intent] through the facade's typed operations.
  ///
  /// The routed set is exactly [LoadRequestIntent], [ReloadIntent],
  /// [ReloadFromOriginIntent], [GoBackIntent], [GoForwardIntent],
  /// [StopLoadingIntent], [ReadNavigationStateIntent] and
  /// [GoToHistoryEntryIntent]. Every other intent is refused with
  /// `webview.invalidRequest`. A raw error escaping a routed operation is
  /// normalized through [AppFailure.from] and mirrored as a failed slice; the
  /// controller never rethrows it.
  @override
  Future<Result<NavigationState?, AppFailure>> dispatch(
    ZorphyIntentBase intent,
    ZfaContext ctx,
  ) async {
    // Refuse before touching the slice: a dispatch after disposal is not a
    // transition.
    final refusal = _owner._refuseIfDisposed<NavigationState>();
    if (refusal != null) return refusal;
    final serial = ++_dispatchSerial;
    _slice.value = AsyncSlice<NavigationState>.loading();
    // Only the newest dispatch may mirror its outcome: an older one that
    // completes last must not overwrite the newer slice.
    void settle(AsyncSlice<NavigationState> slice) {
      if (serial == _dispatchSerial) _slice.value = slice;
    }

    try {
      final Result<NavigationState, AppFailure> result;
      switch (intent) {
        case LoadRequestIntent(
          :final uri,
          :final loadType,
          :final method,
          :final headersJson,
          :final body,
          :final html,
          :final baseUri,
        ):
          result = await _owner.loadRequest(
            uri: uri,
            loadType: loadType,
            method: method,
            headersJson: headersJson,
            body: body,
            html: html,
            baseUri: baseUri,
          );
        case ReloadIntent():
          result = await _owner.reload();
        case ReloadFromOriginIntent():
          result = await _owner.reloadFromOrigin();
        case GoBackIntent():
          result = await _owner.goBack();
        case GoForwardIntent():
          result = await _owner.goForward();
        case StopLoadingIntent():
          result = await _owner.stopLoading();
        case ReadNavigationStateIntent():
          result = await _owner.readNavigationState();
        case GoToHistoryEntryIntent(:final index):
          result = await _owner.goToHistoryEntry(index);
        default:
          final failure = AppFailure.unexpected(
            message: 'Unsupported intent: ${intent.runtimeType}',
            code: 'webview.invalidRequest',
          );
          settle(AsyncSlice<NavigationState>.failed(failure: failure));
          return Result.err(failure);
      }
      settle(result.toAsyncSlice());
      return result;
    } on Object catch (error, st) {
      // A raw (non-AppFailure) error escaping a routed operation is
      // normalized here; typed AppFailures never throw.
      final failure = AppFailure.from(error, st);
      settle(AsyncSlice<NavigationState>.failed(failure: failure));
      return Result.err(failure);
    }
  }

  @override
  void dispose() {
    // The signals are owner-keyed and released with this controller; the
    // platform teardown belongs to [WebViewController.dispose].
  }
}
