import AuthenticationServices
import Flutter
import Network
import UIKit
import UserNotifications
import WebKit

/// A loopback static-file HTTP server over Network.framework.
///
/// Every listener, connection and file callback runs on `queue`, never on the
/// main thread, so serving a request cannot block the UI. A connection is
/// dropped from `connections` as soon as it closes, a request is bounded by a
/// header cap and a read timeout, and a file is streamed in chunks.
final class LocalhostServer {
  let root: String
  private(set) var port: UInt16
  var listener: NWListener?
  private var connections: [NWConnection] = []
  private var timeouts: [ObjectIdentifier: DispatchWorkItem] = [:]
  private var deadlines: [ObjectIdentifier: DispatchWorkItem] = [:]
  var pending: ((Result<UInt16, Error>) -> Void)?

  private static let maxHeaderBytes = 16 * 1024
  private static let readTimeout = DispatchTimeInterval.seconds(10)
  private static let requestTimeout = DispatchTimeInterval.seconds(30)
  private static let maxConnections = 64
  private static let chunkBytes = 64 * 1024

  private let queue = DispatchQueue(label: "dev.zuraffa.localhost-server")

  init(root: String, port: UInt16) {
    self.root = root
    self.port = port
  }

  /// Starts the listener and answers once it is ready, with the bound port
  /// (an ephemeral request resolves here), or once it has failed to bind.
  /// Network.framework reports both asynchronously through the handler.
  func start(completion: @escaping (Result<UInt16, Error>) -> Void) {
    let parameters = NWParameters.tcp
    parameters.allowLocalEndpointReuse = true
    parameters.requiredInterfaceType = .loopback
    let listener: NWListener
    do {
      listener = try NWListener(
        using: parameters, on: NWEndpoint.Port(rawValue: port) ?? .any)
    } catch {
      completion(.failure(error))
      return
    }
    pending = completion
    listener.newConnectionHandler = { [weak self] connection in
      self?.accept(connection)
    }
    listener.stateUpdateHandler = { [weak self] state in
      guard let self = self else { return }
      switch state {
      case .ready:
        if let actual = self.listener?.port?.rawValue { self.port = actual }
        self.settle(.success(self.port))
      case .failed(let error):
        self.listener?.cancel()
        self.listener = nil
        self.settle(.failure(error))
      default:
        break
      }
    }
    self.listener = listener
    listener.start(queue: queue)
  }

  /// Tears down on `queue`: `listener`, `pending` and every connection are
  /// only ever touched there, so a state change cannot race a double settle.
  func stop() {
    queue.async {
      self.listener?.cancel()
      self.listener = nil
      self.settle(.failure(NWError.posix(.ECANCELED)))
      self.timeouts.values.forEach { $0.cancel() }
      self.timeouts.removeAll()
      self.deadlines.values.forEach { $0.cancel() }
      self.deadlines.removeAll()
      self.connections.forEach { $0.cancel() }
      self.connections.removeAll()
    }
  }

  /// `deinit` runs after weak references are already nil, so it cannot hop
  /// onto `queue`: cancel synchronously instead.
  deinit {
    listener?.cancel()
    connections.forEach { $0.cancel() }
    timeouts.values.forEach { $0.cancel() }
    deadlines.values.forEach { $0.cancel() }
  }

  func settle(_ outcome: Result<UInt16, Error>) {
    guard let completion = pending else { return }
    pending = nil
    completion(outcome)
  }

  private func accept(_ connection: NWConnection) {
    guard connections.count < Self.maxConnections else {
      // Bounded: a flood of peers is refused instead of growing forever.
      connection.cancel()
      return
    }
    connections.append(connection)
    connection.stateUpdateHandler = { [weak self, weak connection] state in
      switch state {
      case .cancelled, .failed:
        if let connection = connection { self?.drop(connection) }
      default:
        break
      }
    }
    connection.start(queue: queue)
    armDeadline(for: connection)
    receive(on: connection, buffer: Data())
  }

  private func drop(_ connection: NWConnection) {
    timeouts.removeValue(forKey: ObjectIdentifier(connection))?.cancel()
    deadlines.removeValue(forKey: ObjectIdentifier(connection))?.cancel()
    connections.removeAll { $0 === connection }
  }

  /// Arms the one-shot deadline for the whole request. Unlike the idle
  /// timeout it is never pushed forward, so a peer that trickles one byte at
  /// a time still loses the connection.
  private func armDeadline(for connection: NWConnection) {
    let identifier = ObjectIdentifier(connection)
    let work = DispatchWorkItem { [weak self, weak connection] in
      guard let self = self, let connection = connection else { return }
      self.deadlines.removeValue(forKey: identifier)
      connection.cancel()
      self.drop(connection)
    }
    deadlines[identifier] = work
    queue.asyncAfter(deadline: .now() + Self.requestTimeout, execute: work)
  }

  /// (Re)arms the idle timeout of one connection: every read and every chunk
  /// send pushes it forward, so only a peer that stops making progress is cut.
  private func armTimeout(for connection: NWConnection) {
    let identifier = ObjectIdentifier(connection)
    timeouts.removeValue(forKey: identifier)?.cancel()
    let work = DispatchWorkItem { [weak self, weak connection] in
      guard let self = self, let connection = connection else { return }
      self.timeouts.removeValue(forKey: identifier)
      connection.cancel()
      self.drop(connection)
    }
    timeouts[identifier] = work
    queue.asyncAfter(deadline: .now() + Self.readTimeout, execute: work)
  }

  private func receive(on connection: NWConnection, buffer: Data) {
    armTimeout(for: connection)
    connection.receive(minimumIncompleteLength: 1, maximumLength: 65536) {
      [weak self] data, _, isComplete, error in
      guard let self = self else { return }
      var buffer = buffer
      if let data = data { buffer.append(data) }
      if buffer.count > Self.maxHeaderBytes {
        self.send(
          on: connection,
          header:
            "HTTP/1.1 431 Request Header Fields Too Large\r\nContent-Type: text/plain\r\nContent-Length: 16\r\nConnection: close\r\n\r\n",
          body: Data("Header Too Large".utf8))
        return
      }
      if let end = buffer.range(of: Data("\r\n\r\n".utf8)) {
        self.respond(on: connection, request: buffer[..<end.lowerBound])
        return
      }
      if isComplete || error != nil {
        connection.cancel()
        self.drop(connection)
        return
      }
      self.receive(on: connection, buffer: buffer)
    }
  }

  private func respond(on connection: NWConnection, request: Data) {
    let line = String(decoding: request, as: UTF8.self)
      .split(separator: "\r\n").first ?? ""
    let parts = line.split(separator: " ")
    let method = parts.count > 0 ? String(parts[0]) : ""
    let target =
      parts.count > 1
      ? String(parts[1]).split(separator: "?").first.map(String.init) ?? "/"
      : "/"
    guard method == "GET" || method == "HEAD" else {
      send(
        on: connection,
        header:
          "HTTP/1.1 405 Method Not Allowed\r\nAllow: GET, HEAD\r\nContent-Type: text/plain\r\nContent-Length: 18\r\nConnection: close\r\n\r\n",
        body: Data("Method Not Allowed".utf8))
      return
    }
    guard
      let relative = String(target.drop(while: { $0 == "/" }))
        .removingPercentEncoding
    else {
      send(
        on: connection,
        header:
          "HTTP/1.1 400 Bad Request\r\nContent-Type: text/plain\r\nContent-Length: 11\r\nConnection: close\r\n\r\n",
        body: Data("Bad Request".utf8))
      return
    }
    let headOnly = method == "HEAD"
    // Containment: `..` segments and symlinks must never escape `root`.
    // Both paths are standardized and symlink-resolved before the prefix
    // check, so neither a traversal nor a link under root can read outside it.
    let base = URL(fileURLWithPath: root).standardizedFileURL
      .resolvingSymlinksInPath()
    let file = base.appendingPathComponent(relative).standardizedFileURL
      .resolvingSymlinksInPath()
    guard file.path == base.path || file.path.hasPrefix(base.path + "/") else {
      send(
        on: connection,
        header:
          "HTTP/1.1 403 Forbidden\r\nContent-Type: text/plain\r\nContent-Length: 9\r\nConnection: close\r\n\r\n",
        body: Data("Forbidden".utf8))
      return
    }
    guard
      FileManager.default.fileExists(atPath: file.path),
      let attributes = try? FileManager.default.attributesOfItem(
        atPath: file.path),
      let size = attributes[.size] as? NSNumber
    else {
      send(
        on: connection,
        header:
          "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain\r\nContent-Length: 9\r\nConnection: close\r\n\r\n",
        body: Data("Not Found".utf8))
      return
    }
    let header =
      "HTTP/1.1 200 OK\r\nContent-Type: \(LocalhostServer.contentType(for: (file.path as NSString).pathExtension))\r\nContent-Length: \(size.intValue)\r\nConnection: close\r\n\r\n"
    if headOnly {
      send(on: connection, header: header)
      return
    }
    guard let handle = FileHandle(forReadingAtPath: file.path) else {
      send(
        on: connection,
        header:
          "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain\r\nContent-Length: 9\r\nConnection: close\r\n\r\n",
        body: Data("Not Found".utf8))
      return
    }
    connection.send(
      content: Data(header.utf8),
      completion: .contentProcessed { [weak self] error in
        guard error == nil else {
          handle.closeFile()
          connection.cancel()
          self?.drop(connection)
          return
        }
        self?.stream(handle, on: connection)
      })
  }

  private func send(
    on connection: NWConnection, header: String, body: Data = Data()
  ) {
    var outbound = Data(header.utf8)
    outbound.append(body)
    connection.send(
      content: outbound,
      completion: .contentProcessed { [weak self] _ in
        connection.cancel()
        self?.drop(connection)
      })
  }

  private func stream(_ handle: FileHandle, on connection: NWConnection) {
    armTimeout(for: connection)
    let chunk = handle.readData(ofLength: Self.chunkBytes)
    if chunk.isEmpty {
      handle.closeFile()
      connection.cancel()
      drop(connection)
      return
    }
    connection.send(
      content: chunk,
      completion: .contentProcessed { [weak self] error in
        guard let self = self, error == nil else {
          handle.closeFile()
          connection.cancel()
          self?.drop(connection)
          return
        }
        self.stream(handle, on: connection)
      })
  }

  static func contentType(for pathExtension: String) -> String {
    switch pathExtension.lowercased() {
    case "html", "htm": return "text/html"
    case "css": return "text/css"
    case "js": return "text/javascript"
    case "json": return "application/json"
    case "png": return "image/png"
    case "jpg", "jpeg": return "image/jpeg"
    case "svg": return "image/svg+xml"
    default: return "application/octet-stream"
    }
  }
}

/// Owns the live `WKWebView` instances of the iOS adapter.
///
/// Views are created headless so automation works without any UI; embedding is a
/// presentation concern. Every failure crosses the channel as a typed envelope.
final class WebViewHost: NSObject, WKNavigationDelegate, WKScriptMessageHandler,
  WKScriptMessageHandlerWithReply, WKUIDelegate, WKDownloadDelegate,
  UNUserNotificationCenterDelegate, UIDropInteractionDelegate
{
  let channel: FlutterMethodChannel
  var webViews: [String: WKWebView] = [:]
  /// The first URL of each view's current navigation (the redirect-chain origin).
  var originalUrls: [String: URL] = [:]
  /// What each view has in effect and the report of its last apply.
  var effectiveSettings: [String: [String: Any]] = [:]
  var settingsReports: [String: [String: Any]] = [:]
  /// The keys applied at creation: a runtime request for one of them is
  /// reported `ignored`, not `unsupported`.
  var creationSettings: [String: Set<String>] = [:]
  /// The app-defined context-menu entries of each view.
  var contextMenuEntries: [String: [(id: String, label: String)]] = [:]
  private var progressObservers: [String: NSKeyValueObservation] = [:]
  private var pageObservers: [String: [NSKeyValueObservation]] = [:]
  private var nextId = 0
  var userScripts: [String: [String: WKUserScript]] = [:]
  /// The user script ids of each view in insertion order, so a reinstall
  /// replays them deterministically.
  var userScriptOrder: [String: [String]] = [:]
  private var bridgeEnabledViews: Set<String> = []
  var dataStores: [String: WKWebsiteDataStore] = [:]
  /// Request id sequence for UI delegate events.
  var nextRequestId = 0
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
  /// The latest main-frame navigation target of each view, so a load
  /// failure can tell a main-document failure from a subresource one.
  var mainFrameTargets: [String: URL] = [:]
  /// File choosers waiting for the app: request id -> the completion.
  var pendingFileChoosers: [String: ([URL]?) -> Void] = [:]
  var fileChooserViews: [String: String] = [:]
  /// Downloads waiting for the app: request id -> (filename, completion).
  var pendingDownloads: [String: (String, (URL?) -> Void)] = [:]
  /// Answers that arrived before the download delegate asked for a destination.
  var downloadAnswers: [String: Bool] = [:]
  var downloadDestinations: [String: URL] = [:]
  /// The request id of each live download object.
  var downloadRequestIds: [ObjectIdentifier: String] = [:]
  var downloadViews: [String: String] = [:]
  var downloadObservers: [String: NSKeyValueObservation] = [:]
  /// The last navigation response of each view: MIME type, filename, URL.
  var lastResponseInfo: [String: (String, String, String)] = [:]
  /// Compiled content blocker lists by identifier.
  var contentRuleLists: [String: WKContentRuleList] = [:]
  /// The content blocker identifiers installed on each view.
  var contentRuleListIds: [String: Set<String>] = [:]
  /// Authentication challenges held for the app's answer, by challenge id.
  var pendingAuthChallenges: [String: PendingAuthChallenge] = [:]
  var authChallengeCounter = 0
  /// The active web-authentication session, if any.
  var webAuthSession: ASWebAuthenticationSession?
  /// Live web-message channels by view.
  var messageChannels: [String: Set<String>] = [:]
  var nextChannelId = 0
  /// Views whose `zuraffaWebview` message handler is installed.
  var messageHandlerViews: Set<String> = []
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
  /// The app's notification-center delegate, chained instead of replaced.
  weak var previousNotificationDelegate:
    UNUserNotificationCenterDelegate?
  /// Files dropped on each view, drained by `takeDroppedFiles`.
  var droppedFiles: [String: [URL]] = [:]

  /// The proxy route of each profile, keyed like [dataStores].
  var proxySettings: [String: [String: Any]] = [:]
  /// The profile each live view belongs to.
  var viewProfiles: [String: String] = [:]
  /// Stored auth credentials keyed `realm@host`.
  var credentialStore: [String: [String: String]] = [:]
  /// The localhost static-file server, while one is running.
  var localhostServer: LocalhostServer?
  /// The categories the tracing collector filters on.
  var tracingCategories: [String] = []
  /// Where collected trace entries go: `console`, a file path, or the channel.
  var tracingDestination: String?
  var tracingActive = false
  /// The defaults key holding the stored credential keys.
  static let credentialKeysDefaultsKey =
    "zuraffa_webview_credential_keys"
  /// The Keychain service every credential item is filed under.
  static let credentialKeychainService =
    "dev.zuraffa.webview.credentials"

  /// One authentication challenge held for the app's answer.
  struct PendingAuthChallenge {
    let viewId: String
    let kind: String
    let challenge: URLAuthenticationChallenge
    let completion: (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
  }

  init(channel: FlutterMethodChannel) {
    self.channel = channel
    super.init()
    loadCredentials()
    // The center's delegate is a process-wide slot the host app may already
    // own: chain it instead of replacing it, and restore it on deinit.
    let center = UNUserNotificationCenter.current()
    previousNotificationDelegate = center.delegate
    center.delegate = self
  }

  deinit {
    let center = UNUserNotificationCenter.current()
    if let current = center.delegate, current === self {
      center.delegate = previousNotificationDelegate
    }
  }

  private func createView(payload: [String: Any], result: @escaping FlutterResult) {
    let id = "ios-\(nextId)"
    nextId += 1
    let profileId = payload["profileId"] as? String ?? "default"
    let configuration = WKWebViewConfiguration()
    configuration.websiteDataStore = dataStore(for: profileId)
    let settings = settingsMap(payload)
    var creationApplied: [String] = []
    configure(configuration, settings, applied: &creationApplied)
    // A view created after setProxy must receive its own profile's route,
    // never the route of whichever profile was set last.
    applyProxy(to: configuration.websiteDataStore, profileId: profileId)
    if settings["bridgeEnabled"] as? Bool == true {
      creationApplied.append("bridgeEnabled")
      bridgeEnabledViews.insert(id)
      configuration.userContentController.add(self, name: "zuraffaWebview")
      messageHandlerViews.insert(id)
      configuration.userContentController.addUserScript(
        WKUserScript(
          source: Self.bridgeShim, injectionTime: .atDocumentStart,
          forMainFrameOnly: true))
    }
    // Injected per document, so the shim survives every navigation.
    configuration.userContentController.addUserScript(
      WKUserScript(
        source: Self.pullToRefreshShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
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
    let webView = WKWebView(frame: .zero, configuration: configuration)
    webView.navigationDelegate = self
    webView.uiDelegate = self
    webView.addInteraction(UIDropInteraction(delegate: self))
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
    mainFrameTargets.removeValue(forKey: id)
    originalUrls.removeValue(forKey: id)
    viewProfiles.removeValue(forKey: id)
    progressObservers.removeValue(forKey: id)?.invalidate()
    pageObservers.removeValue(forKey: id)?.forEach { $0.invalidate() }
    userScripts.removeValue(forKey: id)
    userScriptOrder.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    effectiveSettings.removeValue(forKey: id)
    settingsReports.removeValue(forKey: id)
    creationSettings.removeValue(forKey: id)
    contextMenuEntries.removeValue(forKey: id)
    messageChannels.removeValue(forKey: id)
    messageHandlerViews.remove(id)
    // Every outstanding request is answered with its documented default
    // before the engine goes away (FR-014).
    for requestId in dialogViews.filter({ $0.value == id }).map({ $0.key }) {
      dialogViews.removeValue(forKey: requestId)
      pendingDialogs.removeValue(forKey: requestId)?(false, nil)
    }
    for requestId in permissionDecisionViews
      .filter({ $0.value == id }).map({ $0.key }) {
      permissionDecisionViews.removeValue(forKey: requestId)
      pendingPermissionDecisions.removeValue(forKey: requestId)?(.deny)
    }
    for requestId in fileChooserViews
      .filter({ $0.value == id }).map({ $0.key }) {
      fileChooserViews.removeValue(forKey: requestId)
      pendingFileChoosers.removeValue(forKey: requestId)?(nil)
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
    for requestId in pendingNavigations
      .filter({ $0.value.0 == id }).map({ $0.key }) {
      guard let pending = pendingNavigations.removeValue(forKey: requestId)
      else { continue }
      switch pending.1 {
      case .action(let handler): handler(.allow)
      case .response(let handler): handler(.allow)
      }
    }
    navigationPolicyViews.remove(id)
    for requestId in downloadViews.filter({ $0.value == id }).map({ $0.key }) {
      downloadViews.removeValue(forKey: requestId)
      downloadObservers.removeValue(forKey: requestId)?.invalidate()
      pendingDownloads.removeValue(forKey: requestId)
      downloadAnswers.removeValue(forKey: requestId)
      downloadDestinations.removeValue(forKey: requestId)
    }
    for challengeId in pendingAuthChallenges
      .filter({ $0.value.viewId == id }).map({ $0.key }) {
      // The secure default applies when the view goes away unanswered.
      pendingAuthChallenges.removeValue(forKey: challengeId)?
        .completion(.cancelAuthenticationChallenge, nil)
    }
    passkeyViews.remove(id)
    notificationPermissions.removeValue(forKey: id)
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
    for key in notificationPayloads.filter({ $0.value["webViewId"] == id }).keys {
      notificationPayloads.removeValue(forKey: key)
    }
    for requestId in pendingPermissions
      .filter({ $0.value == id }).map({ $0.key }) {
      pendingPermissions.removeValue(forKey: requestId)
    }
    droppedFiles.removeValue(forKey: id)?.forEach {
      try? FileManager.default.removeItem(at: $0)
    }
    webView.stopLoading()
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaWebview")
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaPasskey")
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaNotifications")
    webView.navigationDelegate = nil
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
          forMainFrameOnly: true))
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
    for scriptId in userScriptOrder[viewId] ?? [] {
      if let script = userScripts[viewId]?[scriptId] {
        controller.addUserScript(script)
      }
    }
  }

  /// Drops the records of a popup that closed itself (`window.close`).
  func retirePopupRecords(_ id: String) {
    mainFrameTargets.removeValue(forKey: id)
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

  func fail(_ webView: WKWebView, _ error: Error) {
    guard let id = id(of: webView) else { return }
    let nsError = error as NSError
    // A main-frame failure names the URL the main frame was loading (the
    // tracked request) or the committed document; a subresource/iframe
    // failure names its own URL instead.
    let failingURL = Self.failingUrl(error)
    // Only a URL matching the committed document or the tracked main-frame
    // target proves a main-frame failure. An unattributable failure leaves
    // the flag absent (unknown) instead of guessing `true` (FR-005).
    let isMainFrame = failingURL.map {
      $0 == webView.url || $0 == mainFrameTargets[id]
    }
    var payload: [String: Any] = [
      "code": "\(nsError.code)", "message": nsError.localizedDescription,
    ]
    if let isMainFrame = isMainFrame { payload["isMainFrame"] = isMainFrame }
    emit(id: id, type: "loadFailed", payload: payload)
  }

  /// The navigation URL a failed load reports, when it carries one.
  static func failingUrl(_ error: Error) -> URL? {
    let userInfo = (error as NSError).userInfo
    if let url = userInfo[NSURLErrorFailingURLErrorKey] as? URL { return url }
    if let raw = userInfo[NSURLErrorFailingURLStringErrorKey] as? String {
      return URL(string: raw)
    }
    return nil
  }

  func webView(_ webView: WKWebView, didFinish: WKNavigation!) {
    guard let id = id(of: webView) else { return }
    if pullToRefreshViews.contains(id) {
      // A new document starts with the shim disabled; restore the state.
      webView.evaluateJavaScript(
        "window.__zuraffaPullToRefresh && window.__zuraffaPullToRefresh.set(true);",
        completionHandler: nil)
    }
    emit(
      id: id, type: "loadStopped",
      payload: [
        "url": webView.url?.absoluteString ?? NSNull(),
        "title": webView.title ?? NSNull(),
      ])
    if tracingActive {
      let categories = tracingCategories
      // The host reads both settings: categories filter the entries and the
      // destination decides where collectTrace sends them.
      let filter =
        categories.isEmpty
        ? "true"
        : categories.map { "e.entryType === \(Self.literal($0))" }
          .joined(separator: " || ")
      webView.evaluateJavaScript(
        "performance.getEntries().filter(function (e) { return \(filter); }).map(function (e) { return {name: e.name, category: e.entryType, timestampMicros: Math.round(e.startTime * 1000)}; })"
      ) { value, _ in
        guard let entries = value as? [[String: Any]] else { return }
        self.collectTrace(entries)
      }
    }
  }

  func handle(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) {
    switch op {
    case "createView":
      createView(payload: payload, result: result)
    case "disposeView":
      disposeView(payload: payload, result: result)
    case "applySettings":
      applySettings(payload: payload, result: result)
    case "loadRequest", "evaluateJavaScript", "goToHistoryEntry":
      handleNavigationOp(op, payload: payload, result: result)
    case "loadHtml":
      guard let webView = view(payload, result) else { return }
      let html = payload["html"] as? String ?? ""
      let base = (payload["baseUri"] as? String).flatMap { URL(string: $0) }
      webView.loadHTMLString(html, baseURL: base)
      result(Self.ok(NSNull()))
    case "sendBridgeMessage", "addUserScript", "removeUserScript", "createMessageChannel", "postWebMessage", "closeMessageChannel", "setPullToRefresh":
      handleBridgeOp(op, payload: payload, result: result)
    case "reload":
      guard let webView = view(payload, result) else { return }
      webView.reload()
      result(Self.ok(NSNull()))
    case "stopLoading":
      guard let webView = view(payload, result) else { return }
      webView.stopLoading()
      result(Self.ok(NSNull()))
    case "goBack":
      guard let webView = view(payload, result) else { return }
      if webView.canGoBack { webView.goBack() }
      result(Self.ok(NSNull()))
    case "goForward":
      guard let webView = view(payload, result) else { return }
      if webView.canGoForward { webView.goForward() }
      result(Self.ok(NSNull()))
    case "setCookie", "readCookies", "deleteCookie", "writeStorage", "readStorage", "clearStorage", "readOriginStorage", "deleteOriginStorage", "readEffectiveSettings":
      handleStorageOp(op, payload: payload, result: result)
    case "clearCookies":
      clearCookies(payload: payload, result: result)
    case "readNavigationState":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.snapshot(webView)))
    case "readWebHistory":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.history(webView)))
    case "reloadFromOrigin":
      guard let webView = view(payload, result) else { return }
      webView.reloadFromOrigin()
      result(Self.ok(NSNull()))
    case "readPageInfo":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(pageInfo(webView)))
    case "respondToJavaScriptDialog", "respondToPermission", "respondToWindow", "respondToNavigation", "respondToFileChooser", "setContextMenuEntries":
      handleInteractiveOp(op, payload: payload, result: result)
    case "listStorageOrigins":
      guard let webView = view(payload, result) else { return }
      listStorageOrigins(
        webView: webView, area: payload["area"] as? String, result: result)
    case "deleteAllStorage":
      guard let webView = view(payload, result) else { return }
      deleteAllStorage(webView: webView, result: result)
    case "respondToDownload":
      handleDownloadOp(op, payload: payload, result: result)
    case "addContentBlockerRules":
      addContentBlockerRules(payload: payload, result: result)
    case "removeContentBlockerRules":
      removeContentBlockerRules(payload: payload, result: result)
    case "respondToAuthChallenge", "startWebAuthSession":
      handleAuthOp(op, payload: payload, result: result)
    case "captureScreenshot", "printPage", "createPdf", "reportViewSize", "insertText", "startLocalhostServer", "listServiceWorkers", "unregisterServiceWorker", "saveWebArchive", "openWebArchive", "stopMediaCapture":
      handlePlatformOp(op, payload: payload, result: result)
    case "findInPage":
      guard let webView = view(payload, result) else { return }
      runFind(webView, query: payload["query"] as? String ?? "", result: result)
    case "findNext":
      guard let webView = view(payload, result) else { return }
      runFind(webView, action: "next", result: result)
    case "findPrevious":
      guard let webView = view(payload, result) else { return }
      runFind(webView, action: "previous", result: result)
    case "clearFind":
      guard let webView = view(payload, result) else { return }
      runFind(webView, action: "clear", result: result)
    case "setProxy", "takeDroppedFiles":
      handleCaptureOp(op, payload: payload, result: result)
    case "readProxy":
      let profileKey = proxyKey(payload["profileId"] as? String)
      result(Self.ok(proxySettings[profileKey] ?? [String: Any]()))
    case "clearProxy":
      let profileId = payload["profileId"] as? String
      proxySettings.removeValue(forKey: proxyKey(profileId))
      applyProxy(nil, profileId: profileId)
      result(Self.ok(["bypassList": [String]()]))
    case "storeCredentials", "readCredentials", "deleteCredentials":
      handleCredentialOp(op, payload: payload, result: result)
    case "stopLocalhostServer":
      let root = localhostServer?.root ?? ""
      localhostServer?.stop()
      localhostServer = nil
      result(Self.ok(["root": root, "port": 0, "running": false]))
    case "configureTracing":
      tracingCategories = payload["categories"] as? [String] ?? []
      tracingDestination = payload["destination"] as? String
      result(Self.ok(tracingSettings()))
    case "startTracing":
      tracingActive = true
      result(Self.ok(tracingSettings()))
    case "stopTracing":
      tracingActive = false
      result(Self.ok(tracingSettings()))
    case "respondToPasskey":
      respondToPasskey(payload: payload, result: result)
    case "respondToNotificationPermission":
      respondToNotificationPermission(payload: payload, result: result)
    case "showNotification":
      showNotification(payload: payload, result: result)
    case "sweepOrphanedStores":
      guard let activeProfileIds = payload["activeProfileIds"] as? [String]
      else {
        result(Self.invalid("sweepOrphanedStores needs activeProfileIds"))
        return
      }
      sweepOrphanedStores(activeProfileIds: activeProfileIds) { removed in
        result(
          Self.ok([
            "sweptCount": removed.count,
            "removedIdentifiers": removed,
          ]))
      }
    default:
      result([
        "ok": false, "code": "unsupported",
        "message": "The iOS host does not support \(op)",
      ])
    }
  }
}

extension WebViewHost {
  /// The live view registered under [id], for the platform-view factory.
  func webView(for id: String) -> WKWebView? { webViews[id] }
}
