part of '../webview_platform_port.dart';

/// View interaction: navigation, browser/history, headless views, disposal, and answers to platform requests (passkey, auth challenges, dialogs, permissions, windows, navigation, file chooser, download, context menu, content blockers, notifications, dropped files, view size, text insertion).
abstract interface class _InteractionPort {
  /// The event stream of [webViewId], in engine order.
  ///
  /// The stream is closed when the view is disposed and emits nothing after.
  Stream<WebViewEvent> eventsOf(String webViewId);

  /// What this adapter supports, declared by the platform engine.
  PlatformCapabilities get capabilities;

  /// The platform this adapter serves (`android`, `ios`, `macos`, `web`,
  /// `windows`, `linux`).
  String get platform;

  /// The profile store keys this adapter's platform data lives under.
  ProfileStoreKeyResolver get profileStoreKeys;

  /// The navigation state of [webViewId] before any event arrives.
  ///
  /// The adapter decodes it at the boundary, so presentation starts from a
  /// typed value instead of constructing one.
  NavigationState initialNavigationStateOf(String webViewId);

  /// Mints the print-job registry of one view.
  PrintJobRegistry createPrintJobRegistry();

  /// Reads the current navigation state of [ReadNavigationStateIntent.webViewId].
  Future<Result<NavigationState, AppFailure>> readNavigationState(
    ReadNavigationStateIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts loading [LoadRequestIntent]'s request in its target view and
  /// returns the navigation state at dispatch.
  ///
  /// Load progress arrives as events.
  Future<Result<NavigationState, AppFailure>> loadRequest(
    LoadRequestIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reloads the current document of [ReloadIntent.webViewId] and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> reload(
    ReloadIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops the in-flight load of [StopLoadingIntent.webViewId] and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> stopLoading(
    StopLoadingIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Navigates [GoBackIntent.webViewId] one entry back and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> goBack(
    GoBackIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Navigates [GoForwardIntent.webViewId] one entry forward and returns the
  /// navigation state at dispatch.
  Future<Result<NavigationState, AppFailure>> goForward(
    GoForwardIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Disposes [DisposeWebViewIntent.webViewId] and returns its handle.
  ///
  /// Adapters MUST release the engine; the live-view count returns to zero.
  Future<Result<WebViewHandle, AppFailure>> disposeView(
    DisposeWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Creates a view for [CreateWebViewIntent] and returns its handle.
  Future<Result<WebViewHandle, AppFailure>> createView(
    CreateWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Creates a headless view under the process-wide live-instance cap.
  Future<Result<WebViewHandle, AppFailure>> createHeadlessView(
    CreateHeadlessWebViewIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Opens a browser surface at [OpenBrowserIntent.url].
  Future<Result<WebViewHandle, AppFailure>> openBrowser(
    OpenBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Closes the browser of [CloseBrowserIntent.webViewId].
  Future<Result<WebViewHandle, AppFailure>> closeBrowser(
    CloseBrowserIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Navigates [GoToHistoryEntryIntent.webViewId] to a history entry.
  Future<Result<NavigationState, AppFailure>> goToHistoryEntry(
    GoToHistoryEntryIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the back-forward list of [ReadWebHistoryIntent.webViewId].
  Future<Result<WebHistory, AppFailure>> readWebHistory(
    ReadWebHistoryIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reloads [ReloadFromOriginIntent.webViewId] bypassing the cache.
  Future<Result<NavigationState, AppFailure>> reloadFromOrigin(
    ReloadFromOriginIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Answers the passkey ceremony [requestId] of [webViewId] with [result].
  ///
  /// [result] is the credential, a cancellation or a failure the page receives
  /// (FR-002). A request that was never delivered is refused typed (FR-003).
  Future<Result<void, AppFailure>> respondToPasskey(
    String webViewId,
    String requestId,
    PasskeyResult result,
  );

  /// Answers the authentication challenge [challengeId] of [webViewId] with
  /// [response] (FR-002, FR-004..FR-007).
  ///
  /// The response must match the challenge kind; a challenge that is unknown,
  /// superseded or already answered is refused with `webview.staleChallenge`
  /// (FR-010), and a disposed view with `webview.disposed` (FR-012).
  ///
  /// A platform delivers the challenge kinds its engine reports: a host with
  /// no safe-browsing API never emits [SafeBrowsingHitOccurred].
  Future<Result<void, AppFailure>> respondToAuthChallenge(
    String webViewId,
    String challengeId,
    AuthChallengeResponse response,
  );

  /// Answers the notification permission request [requestId] of [webViewId].
  ///
  /// The decision is kept for the session and returned to the page (FR-004,
  /// SC-003).
  Future<Result<void, AppFailure>> respondToNotificationPermission(
    String webViewId,
    String requestId,
    NotificationPermission permission,
  );

  /// Answers the JavaScript dialog [requestId] of [webViewId] (FR-001).
  ///
  /// The response is delivered exactly once; a request that was never
  /// delivered, or was already answered, is refused typed (FR-013).
  Future<Result<void, AppFailure>> respondToJavaScriptDialog(
    String webViewId,
    String requestId,
    JavaScriptDialogResponse response,
  );

  /// Answers the permission request [requestId] of [webViewId] (FR-006).
  Future<Result<void, AppFailure>> respondToPermission(
    String webViewId,
    String requestId,
    bool granted,
  );

  /// Answers the new-window request [requestId] of [webViewId] (FR-007).
  ///
  /// An allowed window returns the handle of the child view the platform
  /// host created for it, or null when the platform has no child to host
  /// (the window then loads in the requesting view, the documented fallback).
  Future<Result<WebViewHandle?, AppFailure>> respondToWindow(
    String webViewId,
    String requestId,
    bool allow,
  );

  /// Answers the navigation decision [requestId] of [webViewId].
  ///
  /// [allow] keeps the navigation and cancels it otherwise; [download] saves
  /// the content instead of loading it. A request that was never delivered,
  /// or was already answered, is refused typed.
  Future<Result<void, AppFailure>> respondToNavigation(
    String webViewId,
    String requestId,
    bool allow, {
    bool download = false,
  });

  /// Answers the file-chooser request [requestId] of [webViewId] (FR-008).
  ///
  /// An empty [paths] list cancels the chooser.
  Future<Result<void, AppFailure>> respondToFileChooser(
    String webViewId,
    String requestId,
    List<String> paths,
  );

  /// Answers the download request [requestId] of [webViewId] (FR-010).
  ///
  /// When [allow] is true and [destinationPath] is given, the download is
  /// written there; otherwise the platform picks its documented destination.
  Future<Result<void, AppFailure>> respondToDownload(
    String webViewId,
    String requestId,
    bool allow, {
    String? destinationPath,
  });

  /// Dismisses the context-menu request [requestId] of [webViewId] (FR-011).
  Future<Result<void, AppFailure>> respondToContextMenu(
    String webViewId,
    String requestId,
  );

  /// Installs [rules] as content blockers of [webViewId] (FR-012).
  Future<Result<void, AppFailure>> addContentBlockerRules(
    String webViewId,
    List<ContentBlockerRule> rules,
  );

  /// Removes the content blocker rules named by [identifiers] (FR-012).
  Future<Result<void, AppFailure>> removeContentBlockerRules(
    String webViewId,
    List<String> identifiers,
  );

  /// Displays [notification] in [webViewId] when its permission is granted.
  ///
  /// A view whose permission is not granted is refused typed (FR-005).
  Future<Result<void, AppFailure>> showNotification(
    String webViewId,
    WebNotification notification,
  );

  /// Enables or disables pull-to-refresh for [webViewId].
  ///
  /// Platforms without a native refresh gesture answer `webview.unsupported`.
  Future<Result<void, AppFailure>> setPullToRefresh(
    String webViewId,
    bool enabled,
  );

  /// Takes the files dropped on [webViewId] since the previous call.
  ///
  /// A platform that cannot accept drops answers `webview.unsupported`; an
  /// unsupported file type is rejected with `webview.unsupportedFileType`.
  Future<Result<List<DroppedFile>, AppFailure>> takeDroppedFiles(
    String webViewId,
  );

  /// Sets the app-defined [entries] of [webViewId]'s context menu.
  ///
  /// They are additive to the standard browser entries (FR-009).
  Future<Result<void, AppFailure>> setContextMenuEntries(
    String webViewId,
    List<({String id, String label})> entries,
  );

  /// Reports the embedded view's logical [size] so the page sees a resize.
  ///
  /// The size crosses as its plain components: the adapter owns the wire
  /// entity, so presentation names layout pixels only.
  Future<Result<void, AppFailure>> reportViewSize(
    String webViewId, {
    required int width,
    required int height,
    required double devicePixelRatio,
  });

  /// Inserts [text] into the focused element of [webViewId]'s page.
  ///
  /// An IME composition is committed exactly once (SC-001).
  Future<Result<void, AppFailure>> insertText(String webViewId, String text);
}
