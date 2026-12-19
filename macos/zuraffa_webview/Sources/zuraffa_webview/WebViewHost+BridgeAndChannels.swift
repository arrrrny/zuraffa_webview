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

/// A minimal localhost HTTP file server backed by Network.framework.
///
/// It serves files under `root` with a content type derived from the
/// extension, answers 404 for a missing file, and releases its port on stop.
/// Every callback runs on `queue`, never on the main thread; a connection is
/// dropped once it closes, a request is bounded by a header cap and an idle
/// timeout, and a file is streamed in chunks.
final class LocalhostServer {
  let root: String
  private(set) var port: UInt16
  private var listener: NWListener?
  private var connections: [NWConnection] = []
  private var timeouts: [ObjectIdentifier: DispatchWorkItem] = []
  private var deadlines: [ObjectIdentifier: DispatchWorkItem] = [:]
  private var pending: ((Result<UInt16, Error>) -> Void)?

  private static let maxHeaderBytes = 16 * 1024
  private static let readTimeout = DispatchTimeInterval.seconds(10)
  private static let requestTimeout = DispatchTimeInterval.seconds(30)
  private static let maxConnections = 64
  private static let chunkBytes = 64 * 1024
  private static let requestTimeout = DispatchTimeInterval.seconds(30)
  private static let maxConnections = 64

  private let queue = DispatchQueue(label: "dev.zuraffa.localhost-server")

  init(root: String, port: UInt16) {
    self.root = root
    self.port = port
  }

  /// Starts the listener and answers once it is ready, with the bound port
  /// (an ephemeral request resolves here), or once it has failed to bind.
  /// Network.framework reports both asynchronously through the handler, so
  /// `port` is never read before the listener actually owns one.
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

  private func settle(_ outcome: Result<UInt16, Error>) {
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
extension WebViewHost {
  /// The `scheme://host[:port]` origin of the view's current page.
  func origin(of webView: WKWebView) -> String? {
    guard let url = webView.url, let scheme = url.scheme, let host = url.host else {
      return nil
    }
    let port = url.port.map { ":\($0)" } ?? ""
    return "\(scheme)://\(host)\(port)"
  }

  /// The JS storage object of [area].
  private static func storageObject(_ area: String) -> String {
    area == "session" ? "sessionStorage" : "localStorage"
  }

  /// The `scheme://host` origin WebKit attributes a storage record to.
  ///
  /// `WKWebsiteDataRecord.displayName` is the host/domain WebKit groups the
  /// record under (e.g. `example.com`), not a full origin, so canonicalize it
  /// to the default-scheme origin the Dart port validates.
  private static func storageOrigin(_ record: WKWebsiteDataRecord) -> String {
    let name = record.displayName
    return name.contains("://") ? name : "https://\(name)"
  }

  /// Lists the origins holding [area] data in the view's profile.
  func listStorageOrigins(
    webView: WKWebView, area: String?, result: @escaping FlutterResult
  ) {
    let store = webView.configuration.websiteDataStore
    store.fetchDataRecords(ofTypes: [WKWebsiteDataTypeLocalStorage]) { records in
      var origins = Set<String>()
      if area == nil || area == "local" {
        for record in records
        where record.dataTypes.contains(WKWebsiteDataTypeLocalStorage) {
          origins.insert(Self.storageOrigin(record))
        }
      }
      if area == nil || area == "session", let current = self.origin(of: webView) {
        origins.insert(current)
      }
      DispatchQueue.main.async {
        result(["ok": true, "value": Array(origins).sorted()])
      }
    }
  }

  /// Reads [area] of [origin] in the view's profile.
  func readOriginStorage(
    webView: WKWebView, origin: String, area: String,
    result: @escaping FlutterResult
  ) {
    // Session storage is per-page: a temporary page can never see another
    // origin's session area, so refuse instead of returning an empty snapshot.
    if area == "session", self.origin(of: webView) != origin {
      DispatchQueue.main.async {
        result([
          "ok": false, "code": "storage",
          "message": "Session storage is only readable from the view's current origin",
        ])
      }
      return
    }
    let script =
      "JSON.stringify(Object.fromEntries(Object.entries(\(Self.storageObject(area)))))"
    withStoragePage(webView: webView, origin: origin) { page, error in
      guard let page = page else {
        DispatchQueue.main.async {
          result([
            "ok": false, "code": "storage",
            "message": error ?? "Origin unavailable",
          ])
        }
        return
      }
      page.evaluateJavaScript(script) { value, error in
        if let error = error {
          DispatchQueue.main.async {
            result([
              "ok": false, "code": "storage",
              "message": error.localizedDescription,
            ])
          }
        } else {
          DispatchQueue.main.async { result(["ok": true, "value": value ?? "{}"]) }
        }
      }
    }
  }

  /// Runs [body] on a page of [origin]: the view itself when it is already
  /// there, otherwise a temporary view sharing the profile's data store.
  func withStoragePage(
    webView: WKWebView,
    origin: String,
    body: @escaping (WKWebView?, String?) -> Void
  ) {
    if self.origin(of: webView) == origin {
      body(webView, nil)
      return
    }
    guard let url = URL(string: origin) else {
      body(nil, "Invalid origin")
      return
    }
    let configuration = WKWebViewConfiguration()
    configuration.websiteDataStore = webView.configuration.websiteDataStore
    let page = WKWebView(frame: .zero, configuration: configuration)
    var settled = false
    let settle: (WKWebView?, String?) -> Void = { page, error in
      guard !settled else { return }
      settled = true
      body(page, error)
    }
    var delegate: NavigationOnce?
    delegate = NavigationOnce { error in
      // Break the delegate -> closure -> delegate cycle once the load settles.
      let kept = delegate
      delegate = nil
      _ = kept
      if let error = error {
        settle(nil, error.localizedDescription)
        return
      }
      settle(page, nil)
    }
    page.navigationDelegate = delegate
    page.load(URLRequest(url: url))
    // A load that never settles (unreachable host, stalled server) would leak
    // the page and leave the Dart future hanging: enforce a deadline.
    DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
      guard !settled else { return }
      page.stopLoading()
      page.navigationDelegate = nil
      delegate = nil
      settle(nil, "Timed out loading \(origin)")
    }
  }

  /// Deletes [area] of [origin] (every area when null) from the view's profile.
  func deleteOriginStorage(
    webView: WKWebView, origin: String, area: String?,
    result: @escaping FlutterResult
  ) {
    // The live page's session area is per-page: a foreign origin cannot be
    // cleared from here, so refuse instead of reporting a no-op as success.
    if area == "session", self.origin(of: webView) != origin {
      DispatchQueue.main.async {
        result([
          "ok": false, "code": "storage",
          "message": "Session storage is only deletable from the view's current origin",
        ])
      }
      return
    }
    let store = webView.configuration.websiteDataStore
    var types = Set<String>()
    if area == nil || area == "local" {
      types.insert(WKWebsiteDataTypeLocalStorage)
    }
    if area == nil || area == "session" {
      types.insert(WKWebsiteDataTypeSessionStorage)
    }
    store.fetchDataRecords(ofTypes: types) { records in
      let matching = records.filter {
        Self.storageOrigin($0) == origin && !$0.dataTypes.isDisjoint(with: types)
      }
      store.removeData(ofTypes: types, for: matching) {
        // Session storage of a live view is not a data record: clear it there.
        if (area == nil || area == "session"), self.origin(of: webView) == origin {
          webView.evaluateJavaScript("sessionStorage.clear()") { _, _ in
            DispatchQueue.main.async { result(["ok": true, "value": NSNull()]) }
          }
        } else {
          DispatchQueue.main.async { result(["ok": true, "value": NSNull()]) }
        }
      }
    }
  }

  /// Deletes every storage origin of the view's profile.
  func deleteAllStorage(
    webView: WKWebView, result: @escaping FlutterResult
  ) {
    let store = webView.configuration.websiteDataStore
    let types: Set<String> = [
      WKWebsiteDataTypeLocalStorage, WKWebsiteDataTypeSessionStorage,
    ]
    store.removeData(ofTypes: types, modifiedSince: .distantPast) {
      webView.evaluateJavaScript("localStorage.clear(); sessionStorage.clear()") {
        _, _ in
        DispatchQueue.main.async { result(["ok": true, "value": NSNull()]) }
      }
    }
  }

  /// Installs the page shim and its message handler once per view.
  func ensureMessageHandler(
    on controller: WKUserContentController, viewId: String
  ) {
    guard !messageHandlerViews.contains(viewId) else { return }
    controller.add(self, name: "zuraffaWebview")
    controller.addUserScript(
      WKUserScript(
        source: Self.bridgeShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    controller.addUserScript(
      WKUserScript(
        source: Self.mediaCaptureShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    messageHandlerViews.insert(viewId)
  }

  func userContentController(
    _ userContentController: WKUserContentController,
    didReceive message: WKScriptMessage
  ) {
    if message.name == "zuraffaPasskey" {
      handlePasskeyMessage(message)
      return
    }
    if message.name == "zuraffaNotifications" {
      handleNotificationMessage(message)
      return
    }
    if message.name == "zuraffaUiEvents" {
      handleUiEventMessage(message)
      return
    }
    guard message.name == "zuraffaWebview",
      let body = message.body as? [String: Any],
      let webView = message.webView,
      let id = id(of: webView)
    else { return }
    let origin = message.frameInfo.securityOrigin
    let port = origin.port
    let sourceOrigin =
      "\(origin.protocol)://\(origin.host)\(port > 0 ? ":\\(port)" : "")"
    if body["kind"] as? String == "mediaCapture" {
      let state = body["state"] as? String ?? ""
      var payload: [String: Any] = [
        "state": state,
        "camera": body["camera"] as? Bool ?? false,
        "microphone": body["microphone"] as? Bool ?? false,
      ]
      if state == "failed" {
        payload["code"] = body["code"] as? String ?? "webview.unknown"
        payload["message"] = body["message"] as? String ?? "The capture failed"
      }
      emit(id: id, type: "mediaCaptureStateChanged", payload: payload)
      return
    }
    if body["kind"] as? String == "channel" {
      guard let channelId = body["channelId"] as? String,
        messageChannels[id]?.contains(channelId) == true
      else { return }
      emit(
        id: id, type: "webMessage",
        payload: [
          "channelId": channelId,
          "dataJson": body["dataJson"] as? String ?? "null",
          "sourceOrigin": sourceOrigin,
          "sourceFrameId": message.frameInfo.isMainFrame ? "main" : "sub",
        ])
      return
    }
    // A page callHandler on a bridge-disabled view must reject with the typed
    // error: no BridgeProtocol is attached there, so without this reply the
    // caller's promise would stay pending forever.
    guard bridgeEnabledViews.contains(id) else {
      let messageId = body["id"] as? String ?? ""
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.reply', \
        {detail: {reply: {replyTo: \(Self.literal(messageId)), \
        error: {code: 'webview.bridgeDisabled', \
        message: 'The page bridge is disabled'}}}}));
        """
      webView.evaluateJavaScript(script, completionHandler: nil)
      return
    }
    emit(
      id: id, type: "bridgeMessage",
      payload: [
        "messageId": body["id"] ?? "",
        "handler": body["handler"] ?? "",
        "payloadJson": body["payloadJson"] ?? "{}",
        "origin": sourceOrigin,
      ])
  }

  // MARK: - UI delegate bookkeeping

  /// Handles the page-side half of the UI delegate surface: fullscreen
  /// transitions, context-menu targets and the liveness heartbeat (FR-005,
  /// FR-009, FR-011).
  private func handleUiEventMessage(_ message: WKScriptMessage) {
    guard let body = message.body as? [String: Any],
      let webView = message.webView,
      let viewId = id(of: webView)
    else { return }
    switch body["type"] as? String {
    case "heartbeat":
      heartbeats[viewId] = Date()
      reportedUnresponsive.remove(viewId)
    case "fullscreenEntered", "fullscreenExited":
      emit(
        id: viewId, type: "fullscreenChanged",
        payload: [
          "isFullscreen": body["type"] as? String == "fullscreenEntered"
        ])
    case "contextMenu":
      nextRequestId += 1
      let requestId = "contextMenu-\(nextRequestId)"
      pendingContextMenus[requestId] = viewId
      emit(
        id: viewId, type: "contextMenuRequested",
        payload: [
          "requestId": requestId,
          "linkUrl": body["linkUrl"] as? String ?? "",
          "imageUrl": body["imageUrl"] as? String ?? "",
          "selectionText": body["selectionText"] as? String ?? "",
          "isEditable": body["isEditable"] as? Bool ?? false,
          "pageUrl": body["pageUrl"] as? String ?? "",
        ])
    default:
      return
    }
  }

}
extension WebViewHost {

  func routeBridge(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "sendBridgeMessage": opSendBridgeMessage(payload: payload, id: id, result: result)
    case "createMessageChannel": opCreateMessageChannel(payload: payload, id: id, result: result)
    case "postWebMessage": opPostWebMessage(payload: payload, id: id, result: result)
    case "closeMessageChannel": opCloseMessageChannel(payload: payload, id: id, result: result)
    case "insertText": opInsertText(payload: payload, id: id, result: result)
    case "reportViewSize": opReportViewSize(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opSendBridgeMessage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result),
        let handler = payload["handler"] as? String,
        let payloadJson = payload["payloadJson"] as? String
      else { return }
      let script =
        "window.dispatchEvent(new CustomEvent('zuraffaWebview.reply', {detail: {handler: \(Self.literal(handler)), reply: \(payloadJson)}}));"
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result([
            "ok": false, "code": "bridge",
            "message": error.localizedDescription,
          ])
        } else {
          result(["ok": true, "value": NSNull()])
        }
      }
  }

  func opCreateMessageChannel(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      ensureMessageHandler(
        on: webView.configuration.userContentController, viewId: viewId)
      let channelId = "channel-\(nextChannelId)"
      nextChannelId += 1
      messageChannels[viewId, default: []].insert(channelId)
      result(Self.ok(channelId))
  }

  func opPostWebMessage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result), let viewId = self.id(of: webView),
        let channelId = payload["channelId"] as? String,
        let dataJson = payload["dataJson"] as? String
      else { return }
      guard messageChannels[viewId]?.contains(channelId) == true else {
        result([
          "ok": false, "code": "channelClosed",
          "message": "The message channel is closed",
        ])
        return
      }
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.channelMessage', \
        {detail: {channelId: \(Self.literal(channelId)), \
        dataJson: \(Self.literal(dataJson))}}));
        """
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result([
            "ok": false, "code": "bridge",
            "message": error.localizedDescription,
          ])
        } else {
          result(Self.ok(NSNull()))
        }
      }
  }

  func opCloseMessageChannel(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result), let viewId = self.id(of: webView),
        let channelId = payload["channelId"] as? String
      else { return }
      messageChannels[viewId]?.remove(channelId)
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.channelClosed', \
        {detail: {channelId: \(Self.literal(channelId))}}));
        """
      webView.evaluateJavaScript(script) { _, _ in
        result(Self.ok(NSNull()))
      }
  }

  func opInsertText(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      guard let text = payload["text"] as? String else {
        result([
          "ok": false, "code": "invalidRequest", "message": "Missing text",
        ])
        return
      }
      let script =
        "document.execCommand('insertText', false, \(Self.literal(text)));"
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result([
            "ok": false, "code": "javascriptException",
            "message": error.localizedDescription,
          ])
        } else {
          result(Self.ok(NSNull()))
        }
      }
  }

  func opReportViewSize(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      let width = (payload["width"] as? NSNumber)?.intValue ?? 0
      let height = (payload["height"] as? NSNumber)?.intValue ?? 0
      let ratio = (payload["devicePixelRatio"] as? NSNumber)?.doubleValue ?? 1
      // The page reads the embedded size from the global (or the resize
      // event's detail), so apply the values before nudging the layout.
      let script = """
        window.__zuraffaViewSize = {width: \(width), height: \(height), \
        devicePixelRatio: \(ratio)};
        window.dispatchEvent(new Event('resize'));
        """
      webView.evaluateJavaScript(script) { _, _ in
        result(Self.ok(NSNull()))
      }
  }
}
