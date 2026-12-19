part of '../webview_controller.dart';

/// Browsing facet: loads, history, page info, archives and find-in-page.
base mixin _WebViewControllerBrowsing {
  WebViewHandle get handle;
  WebViewPlatformPort get _port;
  ZfaContext get _context;
  bool get _disposed;
  _WebViewNavigationController get _navigation;
  ZfaSignal<WebHistory?> get _webHistory;
  ZfaSignal<PageInfo?> get _pageInfo;
  FindSession? get _findSession;
  set _findSession(FindSession? value);

  /// The serial of the latest [readPageInfo]: an older read that completes
  /// last does not overwrite the newer snapshot.
  int _pageInfoSerial = 0;

  /// The serial of the latest [readWebHistory] or cache invalidation: an
  /// older read that completes last does not restore a stale list.
  int _webHistorySerial = 0;

  /// Dispatches a navigation [intent] through the reactive controller.
  ///
  /// The routed set and the failure normalization live on
  /// [_WebViewNavigationController.dispatch]; the outcome is mirrored on
  /// [navigationSlice].
  Future<Result<NavigationState?, AppFailure>> dispatch(
    ZorphyIntentBase intent,
    ZfaContext ctx,
  ) => _navigation.dispatch(intent, ctx);

  /// The latest find session, or null before the first search.
  FindSession? get findSession => _findSession;

  /// Closes the browser view this controller drives.
  Future<Result<WebViewHandle, AppFailure>> closeBrowser() {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return CloseBrowserUseCase(_port)
        .call(CloseBrowserIntent(webViewId: handle.id), _context);
  }

  /// Loads a request in this view.
  Future<Result<NavigationState, AppFailure>> loadRequest({
    String? uri,
    String loadType = 'remote',
    String method = 'get',
    String headersJson = '{}',
    String? body,
    String? html,
    String? baseUri,
  }) {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return LoadRequestUseCase(_port).call(
      LoadRequestIntent(
        webViewId: handle.id,
        loadType: loadType,
        uri: uri,
        method: method,
        headersJson: headersJson,
        body: body,
        html: html,
        baseUri: baseUri,
      ),
      _context,
    );
  }

  /// Reloads the current document.
  Future<Result<NavigationState, AppFailure>> reload() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReloadUseCase(_port)
        .call(ReloadIntent(webViewId: handle.id), _context);
  }

  /// Stops the in-flight load.
  Future<Result<NavigationState, AppFailure>> stopLoading() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return StopLoadingUseCase(_port)
        .call(StopLoadingIntent(webViewId: handle.id), _context);
  }

  /// Navigates history one entry back.
  Future<Result<NavigationState, AppFailure>> goBack() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    final current = _navigation._state.value;
    if (!current.canGoBack) return Future.value(Result.ok(current));
    return GoBackUseCase(_port)
        .call(GoBackIntent(webViewId: handle.id), _context);
  }

  /// Navigates history one entry forward.
  Future<Result<NavigationState, AppFailure>> goForward() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    final current = _navigation._state.value;
    if (!current.canGoForward) return Future.value(Result.ok(current));
    return GoForwardUseCase(_port)
        .call(GoForwardIntent(webViewId: handle.id), _context);
  }

  /// Reads the current navigation state.
  Future<Result<NavigationState, AppFailure>> readNavigationState() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReadNavigationStateUseCase(_port)
        .call(ReadNavigationStateIntent(webViewId: handle.id), _context);
  }

  /// Reads the back-forward list and caches it for index validation.
  Future<Result<WebHistory, AppFailure>> readWebHistory() {
    final refusal = _refuseIfDisposed<WebHistory>();
    if (refusal != null) return Future.value(refusal);
    final serial = ++_webHistorySerial;
    return ReadWebHistoryUseCase(_port)
        .call(ReadWebHistoryIntent(webViewId: handle.id), _context)
        .then((result) {
          // A newer read or an invalidation wins over this completion, and a
          // disposed controller drops it: the cache never goes backwards.
          if (serial == _webHistorySerial && !_disposed && result.isOk) {
            _webHistory.value = result.valueOrNull;
          }
          return result;
        });
  }

  /// Navigates to the history entry at [index].
  ///
  /// The index is validated against the cached (or freshly read) history before
  /// any command reaches the platform.
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    int index,
  ) async {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return refusal;
    var history = _webHistory.value;
    if (history == null) {
      final read = await readWebHistory();
      if (read.isErr) return Result.err(read.errorOrNull!);
      history = read.valueOrNull!;
    }
    if (index < 0 || index >= history.entries.length) {
      return Result.err(
        AppFailure.unexpected(
          message: 'History index $index is out of range',
          code: 'webview.invalidRequest',
        ),
      );
    }
    return GoToHistoryEntryUseCase(_port)
        .call(
          GoToHistoryEntryIntent(webViewId: handle.id, index: index),
          _context,
        )
        .then((result) {
          // The back-forward list can change under a navigation (a new
          // navigation truncates the forward entries), so the cached list is
          // no longer trustworthy. Bumping the serial also drops any read
          // still in flight from before the navigation.
          if (result.isOk) {
            _webHistorySerial++;
            if (!_disposed) _webHistory.value = null;
          }
          return result;
        });
  }

  /// Reloads the current page bypassing the cache.
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin() {
    final refusal = _refuseIfDisposed<NavigationState>();
    if (refusal != null) return Future.value(refusal);
    return ReloadFromOriginUseCase(_port)
        .call(ReloadFromOriginIntent(webViewId: handle.id), _context);
  }

  /// Reads one atomic page snapshot.
  Future<Result<PageInfo, AppFailure>> readPageInfo() {
    final refusal = _refuseIfDisposed<PageInfo>();
    if (refusal != null) return Future.value(refusal);
    final serial = ++_pageInfoSerial;
    return ReadPageInfoUseCase(_port)
        .call(ReadPageInfoIntent(webViewId: handle.id), _context)
        .then((result) {
          // A newer read wins over this completion, and a disposed controller
          // drops it: the cached snapshot never goes backwards.
          if (serial == _pageInfoSerial && !_disposed && result.isOk) {
            _pageInfo.value = result.valueOrNull;
          }
          return result;
        });
  }

  /// Saves the page as a web archive.
  Future<Result<WebArchive, AppFailure>> saveWebArchive() {
    final refusal = _refuseIfDisposed<WebArchive>();
    if (refusal != null) return Future.value(refusal);
    return SaveWebArchiveUseCase(_port)
        .call(SaveWebArchiveIntent(webViewId: handle.id), _context);
  }

  /// Opens [archive] in this view without network access.
  Future<Result<WebViewHandle, AppFailure>> openWebArchive(WebArchive archive) {
    final refusal = _refuseIfDisposed<WebViewHandle>();
    if (refusal != null) return Future.value(refusal);
    return OpenWebArchiveUseCase(_port).call(
      OpenWebArchiveIntent(
        webViewId: handle.id,
        data: archive.bytes,
        mimeType: archive.mimeType,
      ),
      _context,
    );
  }

  /// Searches [query] in the page and updates [findSession].
  Future<Result<FindSession, AppFailure>> findInPage(String query) {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      FindInPageUseCase(_port)
          .call(FindInPageIntent(webViewId: handle.id, query: query), _context),
    );
  }

  /// Moves the active find match forward.
  Future<Result<FindSession, AppFailure>> findNext() {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      FindNextUseCase(_port)
          .call(FindNextIntent(webViewId: handle.id), _context),
    );
  }

  /// Moves the active find match back.
  Future<Result<FindSession, AppFailure>> findPrevious() {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      FindPreviousUseCase(_port)
          .call(FindPreviousIntent(webViewId: handle.id), _context),
    );
  }

  /// Clears the find session.
  Future<Result<FindSession, AppFailure>> clearFind() {
    final refusal = _refuseIfDisposed<FindSession>();
    if (refusal != null) return Future.value(refusal);
    return _trackFind(
      ClearFindUseCase(_port)
          .call(ClearFindIntent(webViewId: handle.id), _context),
    );
  }

  Future<Result<FindSession, AppFailure>> _trackFind(
    Future<Result<FindSession, AppFailure>> pending,
  ) => pending.then((result) {
    if (result.isOk) _findSession = result.valueOrNull;
    return result;
  });

  Result<T, AppFailure>? _refuseIfDisposed<T>() {
    if (_disposed) {
      return Result.err(
        AppFailure.conflict(
          message: 'The WebView has been disposed',
          code: 'webview.disposed',
        ),
      );
    }
    if (_context.cancellation.isCancelled) {
      return Result.err(
        AppFailure.cancelled(
          message: 'The operation was cancelled',
          code: 'webview.cancelled',
        ),
      );
    }
    return null;
  }
}
