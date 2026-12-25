part of '../webview_platform_port.dart';

/// Page content: scripting, interception rules, bridge handlers, messaging channels, cookies, web storage and capture/media.
abstract interface class _ContentPort {
  /// Evaluates [EvaluateJavaScriptIntent.script] in its view.
  Future<Result<JavaScriptResult, AppFailure>> evaluateJavaScript(
    EvaluateJavaScriptIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stores [SetCookieIntent] in its view's profile and returns the cookie.
  /// Installs the ordered [rules] that decide how [webViewId] handles its
  /// requests. An empty list disables interception.
  Future<Result<void, AppFailure>> setInterceptionRules(
    String webViewId,
    List<InterceptionRule> rules,
  );

  /// Injects [script] into the page of [webViewId].
  Future<Result<void, AppFailure>> addUserScript(
    String webViewId,
    UserScript script,
  );

  /// Removes the injected script [scriptId] from [webViewId].
  Future<Result<void, AppFailure>> removeUserScript(
    String webViewId,
    String scriptId,
  );

  /// The scripts currently injected into [webViewId].
  Future<Result<List<UserScript>, AppFailure>> userScripts(String webViewId);

  /// Creates or updates the cookie described by [SetCookieIntent].
  Future<Result<Cookie, AppFailure>> setCookie(
    SetCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the cookies visible to [ReadCookiesIntent.url].
  Future<Result<CookieCollection, AppFailure>> readCookies(
    ReadCookiesIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Writes [WriteStorageIntent] entries into the page's web storage.
  Future<Result<StorageSnapshot, AppFailure>> writeStorage(
    WriteStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the web storage of [ReadStorageIntent.area] for its page.
  Future<Result<StorageSnapshot, AppFailure>> readStorage(
    ReadStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Clears [ClearStorageIntent.area] for its page.
  Future<Result<StorageSnapshot, AppFailure>> clearStorage(
    ClearStorageIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Lists the origins holding [area] data in the profile of [webViewId].
  ///
  /// A null [area] asks for every area; each origin appears once (FR-009).
  Future<Result<List<String>, AppFailure>> listStorageOrigins(
    String webViewId, {
    String? area,
  });

  /// Reads [area] of [origin] from the profile of [webViewId] (FR-010).
  Future<Result<StorageSnapshot, AppFailure>> readOriginStorage(
    String webViewId,
    String origin,
    String area,
  );

  /// Deletes [area] of [origin] (every area when null) from the profile
  /// (FR-011).
  Future<Result<void, AppFailure>> deleteOriginStorage(
    String webViewId,
    String origin, {
    String? area,
  });

  /// Deletes every storage origin of the profile of [webViewId] (FR-011).
  Future<Result<void, AppFailure>> deleteAllStorage(String webViewId);

  /// Removes every cookie in the profile of [webViewId].
  Future<Result<void, AppFailure>> clearCookies(String webViewId);

  /// Deletes a cookie and returns the view handle.
  Future<Result<WebViewHandle, AppFailure>> deleteCookie(
    DeleteCookieIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Starts capture for a view and returns the current log.
  Future<Result<CaptureLog, AppFailure>> startCapture(
    StartCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Stops capture for a view and returns the final log.
  Future<Result<CaptureLog, AppFailure>> stopCapture(
    StopCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Reads the capture log of a view.
  Future<Result<CaptureLog, AppFailure>> readCapturedExchanges(
    ReadCapturedExchangesIntent intent, {
    required String requestId,
    required ZfaContext context,
  });

  /// Registers [handler] on the page bridge of [webViewId].
  ///
  /// [callback] receives the page's JSON payload and returns the JSON reply.
  /// A duplicate name is refused with `webview.bridgeHandlerExists`.
  Future<Result<void, AppFailure>> registerBridgeHandler(
    String webViewId,
    String handler,
    Future<String> Function(String payloadJson) callback,
  );

  /// Removes a previously registered bridge [handler].
  Future<Result<void, AppFailure>> unregisterBridgeHandler(
    String webViewId,
    String handler,
  );

  /// Posts one bridge message to the page listener of [webViewId].
  Future<Result<void, AppFailure>> sendBridgeMessage(
    String webViewId,
    String handler,
    String payloadJson,
  );

  /// Injects [content] as CSS into [webViewId] at [injectionTime] (FR-008).
  Future<Result<void, AppFailure>> injectStyle(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  });

  /// Injects [content] as JavaScript into [webViewId] at [injectionTime]
  /// (FR-009).
  Future<Result<void, AppFailure>> injectJavaScript(
    String webViewId,
    InjectionContent content, {
    required ScriptInjectionTime injectionTime,
  });

  /// Adds every script and style of [group] as one removable unit (FR-011).
  Future<Result<void, AppFailure>> addUserScriptGroup(
    String webViewId,
    UserScriptGroup group,
  );

  /// Removes the whole group [groupId] from [webViewId].
  Future<Result<void, AppFailure>> removeUserScriptGroup(
    String webViewId,
    String groupId,
  );

  /// Opens a messaging channel on [webViewId] (FR-012).
  Future<Result<WebMessageChannel, AppFailure>> createWebMessageChannel(
    String webViewId,
  );

  /// Posts [dataJson] to [channelId]; a closed channel refuses typed.
  Future<Result<void, AppFailure>> postWebMessage(
    String webViewId,
    String channelId,
    String dataJson,
  );

  /// Closes [channelId]; no message is delivered on either side afterwards.
  Future<Result<void, AppFailure>> closeWebMessageChannel(
    String webViewId,
    String channelId,
  );

  /// Messages posted by the page of [webViewId] (FR-013).
  ///
  /// The stream closes when the view is disposed (FR-014).
  Stream<WebMessage> webMessagesOf(String webViewId);

  /// Stops the active media capture of [StopMediaCaptureIntent.webViewId].
  Future<Result<MediaCaptureState, AppFailure>> stopMediaCapture(
    StopMediaCaptureIntent intent, {
    required String requestId,
    required ZfaContext context,
  });
}
