import AuthenticationServices
import Cocoa
import CryptoKit
import FlutterMacOS
import Network
import UserNotifications
import ObjectiveC
import Security
import WebKit
import UniformTypeIdentifiers

/// Owns the live `WKWebView` instances of the macOS adapter.
///
/// Views are created headless (not attached to a widget) so automation works
/// without any UI; embedding is a presentation concern added later. Every
/// failure crosses the channel as a typed envelope, never as a raw error.
final class WebViewHost: NSObject, WKNavigationDelegate, WKScriptMessageHandler,
  WKScriptMessageHandlerWithReply, UNUserNotificationCenterDelegate, WKUIDelegate,
  WKDownloadDelegate
{
  let channel: FlutterMethodChannel
  var webViews: [String: WKWebView] = [:]
  /// The first URL of each view's current navigation (the redirect-chain origin).
  var originalUrls: [String: URL] = [:]
  private var progressObservers: [String: NSKeyValueObservation] = [:]
  private var pageObservers: [String: [NSKeyValueObservation]] = [:]
  private var nextId = 0
  var userScripts: [String: [String: WKUserScript]] = [:]
  /// The user script ids of each view in insertion order, so a reinstall
  /// replays them deterministically.
  var userScriptOrder: [String: [String]] = [:]
  var bridgeEnabledViews: Set<String> = []
  var messageHandlerViews: Set<String> = []
  var messageChannels: [String: Set<String>] = [:]
  var nextChannelId = 0
  var dataStores: [String: WKWebsiteDataStore] = [:]
  /// What each view has in effect and the report of its last apply.
  var effectiveSettings: [String: [String: Any]] = [:]
  var settingsReports: [String: [String: Any]] = [:]
  /// The keys applied at creation: a runtime request for one of them is
  /// reported `ignored`, not `unsupported`.
  var creationSettings: [String: Set<String>] = [:]
  /// The proxy route of each profile, keyed like [dataStores].
  var proxySettings: [String: [String: Any]] = [:]
  /// The profile each live view belongs to.
  var viewProfiles: [String: String] = [:]
  /// The persistent HTTP-auth credentials database, keyed `realm@host`.
  var credentialStore: [String: [String: String]] = [:]
  var localhostServer: LocalhostServer?
  var tracingCategories: [String] = []
  var tracingDestination: String?
  var tracingActive = false
  var webAuthSession: ASWebAuthenticationSession?
  /// Views carrying the passkey/notification page shim.
  var passkeyViews: Set<String> = []
  /// Passkey ceremonies waiting for the app's answer: request id -> view id.
  var pendingPasskeys: [String: String] = [:]
  /// The page reply of each outstanding passkey request: request id -> reply.
  var passkeyReplies: [String: (Any?, String?) -> Void] = [:]
  /// The native ceremonies in flight, by request id.
  var passkeyCeremonies: [String: PasskeyCeremony] = [:]
  /// The passkey owner of each view: `NONE`/`FOR_APP` delegate to the app,
  /// `FOR_BROWSER` runs the native ceremony.
  var webAuthModes: [String: String] = [:]
  /// Notification permission requests waiting for the app: request id -> view.
  var pendingPermissions: [String: String] = [:]
  /// The session permission decision of a view (`granted`/`denied`/`default`).
  var notificationPermissions: [String: String] = [:]
  /// Displayed notifications by identifier, for the click payload.
  var notificationPayloads: [String: [String: String]] = [:]
  /// Files dropped on each view, drained by `takeDroppedFiles`.
  var droppedFiles: [String: [URL]] = [:]
  /// Views whose JS pull-to-refresh shim is enabled.
  var pullToRefreshViews: Set<String> = []
  /// JavaScript dialogs waiting for the app: request id -> the completion.
  var pendingDialogs: [String: (Bool, String?) -> Void] = [:]
  /// The view of each pending dialog.
  var dialogViews: [String: String] = [:]
  /// Media-capture permission decisions waiting for the app.
  var pendingPermissionDecisions: [String: (WKPermissionDecision) -> Void] = [:]
  var permissionDecisionViews: [String: String] = [:]
  /// New-window requests waiting for the app, keyed by request id.
  var pendingWindows: [String: PendingWindow] = [:]

  /// One popup held until the app answers its window request.
  ///
  /// The child is created and returned to WebKit synchronously: only a
  /// returned view keeps `window.opener`, `postMessage` and `popup.closed`
  /// working. It joins the host's registered views when the app allows it.
  struct PendingWindow {
    let openerViewId: String
    let url: URL
    let childViewId: String
    let child: WKWebView
  }
  /// Navigation decisions waiting for the app: request id -> (view, held
  /// WebKit decision).
  var pendingNavigations: [String: (String, PendingNavigationDecision)] = [:]
  /// Views whose owner asked to decide navigations
  /// (`useShouldOverrideUrlLoading`). Everything else keeps WebKit's own
  /// decision, which is today's behavior.
  var navigationPolicyViews: Set<String> = []
  /// File choosers waiting for the app: request id -> the completion.
  var pendingFileChoosers: [String: ([URL]?) -> Void] = [:]
  var fileChooserViews: [String: String] = [:]
  /// Downloads waiting for the app: request id -> (suggested filename, destination completion).
  var pendingDownloads: [String: (String, (URL?) -> Void)] = [:]
  /// Answers that arrived before the download delegate asked for a destination.
  var downloadAnswers: [String: Bool] = [:]
  var downloadDestinations: [String: URL] = [:]
  /// The request id of each live download object.
  var downloadRequestIds: [ObjectIdentifier: String] = [:]
  /// The last navigation response of each view: MIME type, filename, URL.
  var lastResponseInfo: [String: (String, String, String)] = [:]
  var downloadObservers: [String: NSKeyValueObservation] = [:]
  var downloadViews: [String: String] = [:]
  /// Context menu requests waiting for the app's dismissal.
  var pendingContextMenus: [String: String] = [:]
  /// Compiled content blocker lists by identifier.
  var contentRuleLists: [String: WKContentRuleList] = [:]
  /// The content blocker identifiers installed on each view.
  var contentRuleListIds: [String: Set<String>] = [:]
  /// Request id sequence for UI delegate events.
  var nextRequestId = 0
  /// Last page heartbeat of each view, and the views already reported
  /// unresponsive (FR-005).
  var heartbeats: [String: Date] = [:]
  var reportedUnresponsive: Set<String> = []
  var watchdog: Timer?

  /// Authentication challenges held for the app's answer, by challenge id.
  var pendingAuthChallenges: [String: PendingAuthChallenge] = [:]
  /// SSL errors the app may proceed past, by challenge id.
  var pendingSslErrors: [String: PendingSslError] = [:]
  /// The hosts each view the app chose to trust once after an SSL error,
  /// keyed by view: a proceed in one view never weakens trust evaluation for
  /// another, and the grant is dropped once its navigation settles.
  var trustedHostsOnce: [String: Set<String>] = [:]
  /// The latest main-frame request of each view, re-issued after an SSL error.
  var lastRequests: [String: URLRequest] = [:]
  private var authChallengeCounter = 0

  /// One authentication challenge held for the app's answer.
  struct PendingAuthChallenge {
    let viewId: String
    let kind: String
    let challenge: URLAuthenticationChallenge
    let completion: (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
  }

  /// One SSL error held for the app's proceed/cancel answer.
  struct PendingSslError {
    let viewId: String
    let webView: WKWebView
    let request: URLRequest
  }

  init(channel: FlutterMethodChannel) {
    self.channel = channel
    super.init()
    loadCredentials()
    UNUserNotificationCenter.current().delegate = self
  }

  func handle(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) {
    if routeCore(op: op, payload: payload, id: id, result: result) { return }
    if routeProfiles(op: op, payload: payload, id: id, result: result) { return }
    if routeNavigation(op: op, payload: payload, id: id, result: result) { return }
    if routeBridge(op: op, payload: payload, id: id, result: result) { return }
    if routePasskeys(op: op, payload: payload, id: id, result: result) { return }
    if routeServices(op: op, payload: payload, id: id, result: result) { return }
    if routeDrop(op: op, payload: payload, id: id, result: result) { return }
    result([
      "ok": false, "code": "unsupported",
      "message": "The macOS host does not support \(op)",
    ])
  }
  private func createView(payload: [String: Any], result: @escaping FlutterResult) {
    let id = "macos-\(nextId)"
    nextId += 1
    let profileId = payload["profileId"] as? String ?? "default"
    let configuration = WKWebViewConfiguration()
    configuration.websiteDataStore = dataStore(for: profileId)
    let settings = settingsMap(payload)
    var creationApplied: [String] = []
    configure(configuration, settings, applied: &creationApplied)
    // A view created after setProxy must receive its own profile's route,
    // never the route of whichever profile was set last.
    applyProxy(
      to: configuration.websiteDataStore, profileId: profileId)
    if settings["bridgeEnabled"] as? Bool == true {
      bridgeEnabledViews.insert(id)
      creationApplied.append("bridgeEnabled")
      ensureMessageHandler(
        on: configuration.userContentController, viewId: id)
    }
    installPasskeyShim(
      on: configuration.userContentController, viewId: id,
      webAuthenticationSupport: settings["webAuthenticationSupport"] as? String
        ?? "NONE")
    if settings["webAuthenticationSupport"] != nil {
      creationApplied.append("webAuthenticationSupport")
    }
    // The adapter enforces these two (origin allow-list in BridgeProtocol and
    // the capture orchestration), so they are part of the applied configuration
    // even though the native host does not read them directly (issue 254).
    if settings["bridgeAllowedOrigins"] != nil {
      creationApplied.append("bridgeAllowedOrigins")
    }
    if settings["captureEnabled"] != nil {
      creationApplied.append("captureEnabled")
    }
    // Injected per document, so the shim survives every navigation instead of
    // living only in the first document.
    configuration.userContentController.addUserScript(
      WKUserScript(
        source: Self.pullToRefreshShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    // The UI delegate surface: fullscreen and context-menu details come from
    // the page, so they travel on their own message handler.
    configuration.userContentController.add(self, name: "zuraffaUiEvents")
    configuration.userContentController.addUserScript(
      WKUserScript(
        source: Self.uiEventsShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    let webView = DropWebView(frame: .zero, configuration: configuration)
    webView.navigationDelegate = self
    webView.uiDelegate = self
    startWatchdog()
    webView.onFilesDropped = { [weak self] urls in
      self?.droppedFiles[id, default: []].append(contentsOf: urls)
    }
    // The view must be registered before applyLive: applyLive resolves the
    // view id through id(of:) to honor useShouldOverrideUrlLoading.
    webViews[id] = webView
    viewProfiles[id] = profileId
    var liveApplied: [String] = []
    applyLive(webView, settings, applied: &liveApplied)
    creationSettings[id] = Set(creationApplied + liveApplied)
    recordSettings(
      id: id, requested: settings, applied: creationApplied + liveApplied,
      ignored: [], merge: false)
    webView.onContextMenuEntrySelected = { [weak self] entryId in
      self?.emit(
        id: id, type: "contextMenuEntrySelected",
        payload: ["entryId": entryId])
    }
    progressObservers[id] = webView.observe(\.estimatedProgress, options: [.new]) {
      [weak self] view, _ in
      self?.emit(
        id: id, type: "progressChanged",
        payload: ["progress": view.estimatedProgress])
    }
    pageObservers[id] = [
      webView.observe(\.title, options: [.new]) { [weak self] view, _ in
        guard let self, let id = self.id(of: view) else { return }
        self.emit(
          id: id, type: "pageTitleChanged",
          payload: ["title": view.title ?? ""])
      },
      webView.observe(\.url, options: [.new]) { [weak self] view, _ in
        guard let self, let id = self.id(of: view), let url = view.url else {
          return
        }
        self.emit(
          id: id, type: "pageUrlChanged",
          payload: ["url": url.absoluteString])
      },
    ]
    if let initialUrl = payload["initialUrl"] as? String,
      let url = URL(string: initialUrl)
    {
      webView.load(URLRequest(url: url))
    }
    emit(id: id, type: "created", payload: [:])
    result(Self.ok(id))
  }

  private func disposeView(payload: [String: Any], result: @escaping FlutterResult) {
    guard let id = payload["webViewId"] as? String,
      let webView = webViews.removeValue(forKey: id)
    else {
      // Idempotent: disposing twice is a no-op success.
      result(Self.ok(NSNull()))
      return
    }
    originalUrls.removeValue(forKey: id)
    viewProfiles.removeValue(forKey: id)
    progressObservers.removeValue(forKey: id)?.invalidate()
    pageObservers.removeValue(forKey: id)?.forEach { $0.invalidate() }
    userScripts.removeValue(forKey: id)
    userScriptOrder.removeValue(forKey: id)
    effectiveSettings.removeValue(forKey: id)
    settingsReports.removeValue(forKey: id)
    creationSettings.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    messageHandlerViews.remove(id)
    messageChannels.removeValue(forKey: id)
    passkeyViews.remove(id)
    for requestId in Array(pendingPasskeys.filter { $0.value == id }.keys) {
      if let ceremony = passkeyCeremonies.removeValue(forKey: requestId) {
        ceremony.cancel(
          PasskeyCeremonyFailure(
            code: "webview.disposed", message: "The web view was disposed"))
      } else {
        settlePasskey(
          requestId: requestId,
          result: [
            "status": "failed", "code": "webview.disposed",
            "message": "The web view was disposed",
          ])
      }
    }
    webAuthModes.removeValue(forKey: id)
    pendingPermissions = pendingPermissions.filter { $0.value != id }
    notificationPermissions.removeValue(forKey: id)
    for key in notificationPayloads.filter({ $0.value["webViewId"] == id }).keys {
      notificationPayloads.removeValue(forKey: key)
    }
    droppedFiles.removeValue(forKey: id)
    pullToRefreshViews.remove(id)
    // Every outstanding request is answered with its documented default
    // before the engine goes away (FR-014).
    for (requestId, owner) in Array(dialogViews) where owner == id {
      pendingDialogs.removeValue(forKey: requestId)?(false, nil)
      dialogViews.removeValue(forKey: requestId)
    }
    for (requestId, owner) in Array(permissionDecisionViews)
    where owner == id {
      pendingPermissionDecisions.removeValue(forKey: requestId)?(.deny)
      permissionDecisionViews.removeValue(forKey: requestId)
    }
    for (requestId, owner) in Array(fileChooserViews) where owner == id {
      pendingFileChoosers.removeValue(forKey: requestId)?(nil)
      fileChooserViews.removeValue(forKey: requestId)
    }
    for (requestId, pending) in Array(pendingWindows)
    where pending.openerViewId == id {
      pendingWindows.removeValue(forKey: requestId)
      pending.child.stopLoading()
      pending.child.navigationDelegate = nil
      pending.child.uiDelegate = nil
    }
    // A held navigation decision is answered with allow before the engine
    // goes away, exactly like the other pending requests.
    for (requestId, pending) in Array(pendingNavigations) where pending.0 == id {
      pendingNavigations.removeValue(forKey: requestId)
      switch pending.1 {
      case .action(let handler): handler(.allow)
      case .response(let handler): handler(.allow)
      }
    }
    navigationPolicyViews.remove(id)
    for (requestId, owner) in Array(pendingContextMenus) where owner == id {
      pendingContextMenus.removeValue(forKey: requestId)
    }
    contentRuleListIds.removeValue(forKey: id)
    heartbeats.removeValue(forKey: id)
    reportedUnresponsive.remove(id)
    if webViews.isEmpty {
      watchdog?.invalidate()
      watchdog = nil
    }
    let staleChallengeIds = pendingAuthChallenges
      .filter { $0.value.viewId == id }.map(\.key)
    for challengeId in staleChallengeIds {
      // The secure default applies when the view goes away unanswered.
      pendingAuthChallenges.removeValue(forKey: challengeId)?
        .completion(.cancelAuthenticationChallenge, nil)
    }
    pendingSslErrors = pendingSslErrors.filter { $0.value.viewId != id }
    trustedHostsOnce.removeValue(forKey: id)
    lastRequests.removeValue(forKey: id)
    webView.stopLoading()
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaWebview")
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaPasskey")
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaNotifications")
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaUiEvents")
    webView.navigationDelegate = nil
    webView.uiDelegate = nil
    emit(id: id, type: "disposed", payload: [:])
    result(Self.ok(NSNull()))
  }

  func view(_ payload: [String: Any], _ result: @escaping FlutterResult)
    -> WKWebView?
  {
    guard let id = payload["webViewId"] as? String, let webView = webViews[id] else {
      result([
        "ok": false, "code": "disposed", "message": "Unknown WebView",
      ])
      return nil
    }
    return webView
  }

  /// The live view registered under [id], for the platform-view factory.
  func webView(for id: String) -> WKWebView? { webViews[id] }

  func id(of webView: WKWebView) -> String? {
    webViews.first(where: { $0.value === webView })?.key
  }

  func emit(id: String, type: String, payload: [String: Any]) {
    channel.invokeMethod(
      "event", arguments: ["webViewId": id, "type": type, "payload": payload])
  }

  /// Records a popup inherits from its opener once the app allows it: the
  /// child shares the opener's configuration, so the opener's settings,
  /// bridge flags and progress observer apply under the child's own id.
  func inheritPopupRecords(
    from openerId: String, to id: String, webView: WKWebView
  ) {
    // The popup belongs to its opener's profile.
    viewProfiles[id] = viewProfiles[openerId] ?? "default"
    if let settings = effectiveSettings[openerId] {
      effectiveSettings[id] = settings
    }
    if let report = settingsReports[openerId] {
      settingsReports[id] = report
    }
    if let creation = creationSettings[openerId] {
      creationSettings[id] = creation
    }
    if bridgeEnabledViews.contains(openerId) {
      bridgeEnabledViews.insert(id)
      messageHandlerViews.insert(id)
    }
    if passkeyViews.contains(openerId) {
      // The popup shares the opener's user content controller, so it already
      // carries the shim and the message handler: only the per-view records
      // are inherited.
      passkeyViews.insert(id)
      webAuthModes[id] = webAuthModes[openerId] ?? "NONE"
    }
    progressObservers[id] = webView.observe(\.estimatedProgress, options: [.new]) {
      [weak self] view, _ in
      self?.emit(
        id: id, type: "progressChanged",
        payload: ["progress": view.estimatedProgress])
    }
    pageObservers[id] = [
      webView.observe(\.title, options: [.new]) { [weak self] view, _ in
        guard let self, let id = self.id(of: view) else { return }
        self.emit(
          id: id, type: "pageTitleChanged",
          payload: ["title": view.title ?? ""])
      },
      webView.observe(\.url, options: [.new]) { [weak self] view, _ in
        guard let self, let id = self.id(of: view), let url = view.url else {
          return
        }
        self.emit(
          id: id, type: "pageUrlChanged",
          payload: ["url": url.absoluteString])
      },
    ]
    if let dropView = webView as? DropWebView {
      dropView.onFilesDropped = { [weak self] urls in
        self?.droppedFiles[id, default: []].append(contentsOf: urls)
      }
      dropView.onContextMenuEntrySelected = { [weak self] entryId in
        self?.emit(
          id: id, type: "contextMenuEntrySelected",
          payload: ["entryId": entryId])
      }
    }
  }

  /// Replaces the view's user scripts with its host shims and its own
  /// scripts replayed in insertion order.
  func reinstallUserScripts(
    on controller: WKUserContentController, viewId: String
  ) {
    controller.removeAllUserScripts()
    if messageHandlerViews.contains(viewId) {
      controller.addUserScript(
        WKUserScript(
          source: Self.bridgeShim, injectionTime: .atDocumentStart,
          forMainFrameOnly: false))
      controller.addUserScript(
        WKUserScript(
          source: Self.mediaCaptureShim, injectionTime: .atDocumentStart,
          forMainFrameOnly: false))
    }
    if passkeyViews.contains(viewId) {
      controller.addUserScript(
        WKUserScript(
          source: Self.passkeyShim, injectionTime: .atDocumentStart,
          forMainFrameOnly: false))
    }
    controller.addUserScript(
      WKUserScript(
        source: Self.pullToRefreshShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    controller.addUserScript(
      WKUserScript(
        source: Self.uiEventsShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    for scriptId in userScriptOrder[viewId] ?? [] {
      if let script = userScripts[viewId]?[scriptId] {
        controller.addUserScript(script)
      }
    }
  }

  /// Drops the records of a popup that closed itself (`window.close`).
  func retirePopupRecords(_ id: String) {
    viewProfiles.removeValue(forKey: id)
    progressObservers.removeValue(forKey: id)?.invalidate()
    pageObservers.removeValue(forKey: id)?.forEach { $0.invalidate() }
    effectiveSettings.removeValue(forKey: id)
    settingsReports.removeValue(forKey: id)
    creationSettings.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    messageHandlerViews.remove(id)
    passkeyViews.remove(id)
    // A popup that closed itself owns in-flight passkey work exactly like a
    // disposed view: its ceremony is ended and its pending replies settle,
    // instead of keeping the system sheet and the reply closures alive.
    for requestId in Array(pendingPasskeys.filter { $0.value == id }.keys) {
      if let ceremony = passkeyCeremonies.removeValue(forKey: requestId) {
        ceremony.cancel(
          PasskeyCeremonyFailure(
            code: "webview.disposed", message: "The popup was closed"))
      } else {
        settlePasskey(
          requestId: requestId,
          result: [
            "status": "failed", "code": "webview.disposed",
            "message": "The popup was closed",
          ])
      }
    }
    webAuthModes.removeValue(forKey: id)
  }

  /// Parses a JSON object payload, or `nil` when it is absent or malformed.
  static func json(_ raw: Any?) -> [String: Any]? {
    guard let text = raw as? String, let data = text.data(using: .utf8),
      let map = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
    else { return nil }
    return map
  }

  /// The session history with absolute indices and exactly one current entry.
  static func history(_ webView: WKWebView) -> [String: Any] {
    let list = webView.backForwardList
    var entries: [[String: Any]] = []
    for item in list.backList {
      entries.append([
        "index": entries.count, "url": item.url.absoluteString,
        "title": item.title ?? NSNull(), "isCurrent": false,
      ])
    }
    let currentIndex: Int
    if let current = list.currentItem {
      currentIndex = entries.count
      entries.append([
        "index": currentIndex,
        "url": current.url.absoluteString,
        "title": current.title ?? NSNull(), "isCurrent": true,
      ])
    } else {
      // Before the first load (or after a content-process crash) there is no
      // current item; an empty history is currentIndex -1, not a fabricated 0.
      currentIndex = -1
    }
    for item in list.forwardList {
      entries.append([
        "index": entries.count, "url": item.url.absoluteString,
        "title": item.title ?? NSNull(), "isCurrent": false,
      ])
    }
    return ["currentIndex": currentIndex, "entries": entries]
  }

  /// One atomic page snapshot read from the same `WKWebView`.
  func pageInfo(_ webView: WKWebView) -> [String: Any] {
    let id = self.id(of: webView)
    return [
      "url": webView.url?.absoluteString ?? NSNull(),
      "originalUrl": (id.flatMap { originalUrls[$0] } ?? webView.url)?
        .absoluteString ?? NSNull(),
      "title": webView.title ?? NSNull(),
      "progress": webView.estimatedProgress,
      "isLoading": webView.isLoading,
      "hasOnlySecureContent": webView.hasOnlySecureContent,
    ]
  }

  static func snapshot(_ webView: WKWebView) -> [String: Any] {
    [
      "url": webView.url?.absoluteString ?? NSNull(),
      "title": webView.title ?? NSNull(),
      "isLoading": webView.isLoading,
      "progress": webView.estimatedProgress,
      "canGoBack": webView.canGoBack,
      "canGoForward": webView.canGoForward,
    ]
  }

  func fail(_ webView: WKWebView, _ error: Error) {
    guard let id = id(of: webView) else { return }
    let nsError = error as NSError
    // A main-frame failure names the URL the main frame was loading (the
    // tracked request) or the committed document; a subresource/iframe
    // failure names its own URL instead.
    let failingURL = Self.failingUrl(error)
    // Only a URL matching the committed document or the tracked main-frame
    // request proves a main-frame failure. An unattributable failure leaves
    // the flag absent (unknown) instead of guessing `true` (FR-005).
    let isMainFrame = failingURL.map {
      $0 == webView.url || $0 == lastRequests[id]?.url
    }
    var payload: [String: Any] = [
      "code": "\(nsError.code)", "message": nsError.localizedDescription,
    ]
    if let isMainFrame = isMainFrame { payload["isMainFrame"] = isMainFrame }
    emit(id: id, type: "loadFailed", payload: payload)
    emit(
      id: id, type: "networkError",
      payload: [
        "url": webView.url?.absoluteString ?? NSNull(),
        "code": "\(nsError.code)",
        "description": nsError.localizedDescription,
      ])
  }

  func nextAuthChallengeId() -> String {
    authChallengeCounter += 1
    return "auth-\(authChallengeCounter)"
  }

  static func protectedSpace(of space: URLProtectionSpace) -> String {
    let scheme = space.protocol ?? "https"
    return "\(scheme)://\(space.host):\(space.port)"
  }

  static func schemeName(_ method: String) -> String {
    switch method {
    case NSURLAuthenticationMethodHTTPBasic: return "basic"
    case NSURLAuthenticationMethodHTTPDigest: return "digest"
    case NSURLAuthenticationMethodNTLM: return "ntlm"
    case NSURLAuthenticationMethodNegotiate: return "negotiate"
    default: return method
    }
  }

  /// The redacted certificate details of a trust: the chain summaries and the
  /// trust error, never any credential.
  static func certificateJson(_ trust: SecTrust) -> String {
    let certificates = SecTrustCopyCertificateChain(trust) as? [SecCertificate]
      ?? []
    var result: [String: Any] = [
      "chain": certificates.map { certificateJson($0) },
    ]
    var trustError: CFError?
    if !SecTrustEvaluateWithError(trust, &trustError), let trustError = trustError {
      result["trustError"] = CFErrorCopyDescription(trustError) as String? ?? ""
    }
    return jsonString(result)
  }

  static func certificateJson(_ certificate: SecCertificate) -> [String: Any] {
    [
      "subject": SecCertificateCopySubjectSummary(certificate) as String? ?? "",
      "sha256": fingerprint(certificate),
    ]
  }

  /// The certificate details an SSL error carries, when it carries a trust.
  static func certificateJson(_ error: Error) -> String {
    let nsError = error as NSError
    if let raw = nsError.userInfo[NSURLErrorFailingURLPeerTrustErrorKey],
      CFGetTypeID(raw as CFTypeRef) == SecTrustGetTypeID()
    {
      // The type id above already proved the value is a SecTrust.
      return certificateJson(raw as! SecTrust)
    }
    return jsonString([
      "code": nsError.code,
      "message": nsError.localizedDescription,
    ])
  }

  private static func fingerprint(_ certificate: SecCertificate) -> String {
    let der = SecCertificateCopyData(certificate) as Data
    return SHA256.hash(data: der).map { String(format: "%02x", $0) }.joined()
  }

  static func authoritiesJson(_ names: [Data]?) -> String {
    jsonString((names ?? []).map { $0.base64EncodedString() })
  }

  private static func jsonString(_ object: Any) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: object),
      let text = String(data: data, encoding: .utf8)
    else { return "{}" }
    return text
  }

  /// The identity a client-certificate response names.
  ///
  /// `certificateChainJson` is a JSON array of PEM certificates and
  /// `keyJson` an object with the PEM private key (`pem`) and an optional
  /// `password` used when the key material is encrypted.
  static func clientIdentity(_ response: [String: Any]) -> SecIdentity? {
    guard let chainJson = response["certificateChainJson"] as? String,
      let chain = try? JSONSerialization.jsonObject(with: Data(chainJson.utf8))
        as? [String]
    else { return nil }
    var pem = chain.joined(separator: "\n")
    var keyPassword: String?
    if let keyJson = response["keyJson"] as? String,
      let key = try? JSONSerialization.jsonObject(with: Data(keyJson.utf8))
        as? [String: Any],
      let keyPem = key["pem"] as? String
    {
      pem += "\n" + keyPem
      keyPassword = key["password"] as? String
    }
    let data = Data(pem.utf8) as CFData
    var items: CFArray?
    var format = SecExternalFormat.formatUnknown
    var type = SecExternalItemType.itemTypeUnknown
    var keyParams = SecItemImportExportKeyParameters(
      version: UInt32(SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION),
      flags: [],
      passphrase: nil,
      alertTitle: nil,
      alertPrompt: nil,
      accessRef: nil,
      keyUsage: nil,
      keyAttributes: nil)
    if let password = keyPassword, !password.isEmpty {
      keyParams.passphrase = Unmanaged.passUnretained(password as CFString)
    }
    let status = SecItemImport(
      data, nil, &format, &type, [], &keyParams, nil, &items)
    guard status == errSecSuccess, let imported = items as? [Any] else {
      return nil
    }
    for item in imported
    where CFGetTypeID(item as CFTypeRef) == SecIdentityGetTypeID() {
      // The where clause above already proved the value is a SecIdentity.
      return item as! SecIdentity
    }
    return nil
  }
}
extension WebViewHost {

  func routeCore(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "createView": opCreateView(payload: payload, id: id, result: result)
    case "applySettings": opApplySettings(payload: payload, id: id, result: result)
    case "disposeView": opDisposeView(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opCreateView(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      createView(payload: payload, result: result)
  }

  func opApplySettings(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      applySettings(payload: payload, result: result)
  }

  func opDisposeView(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      disposeView(payload: payload, result: result)
  }
}

extension WebViewHost {
  static func ok(_ value: Any) -> [String: Any] {
    ["ok": true, "value": value]
  }

  static func invalid(_ message: String) -> [String: Any] {
    ["ok": false, "code": "invalidRequest", "message": message]
  }

  static func unsupported(_ message: String) -> [String: Any] {
    ["ok": false, "code": "unsupported", "message": message]
  }

  static func platformFailure(_ code: String, _ error: Error) -> [String: Any] {
    ["ok": false, "code": code, "message": error.localizedDescription]
  }

  /// A JavaScript string literal for [value], quoted by the JSON encoder.
  static func literal(_ value: String) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: [value]),
      let array = String(data: data, encoding: .utf8)
    else { return "\"\"" }
    return String(array.dropFirst().dropLast())
  }
}
