import Cocoa
import CryptoKit
import FlutterMacOS
import ObjectiveC
import WebKit
import UniformTypeIdentifiers

/// Registers the `dev.zuraffa.webview/macos` channel.
///
/// One channel carries commands as versioned envelopes and forwards engine
/// events back to Dart. The Dart side is `MethodChannelWebViewContentHost`.
public class ZuraffaWebviewPlugin: NSObject, FlutterPlugin {
  let host: WebViewHost

  init(channel: FlutterMethodChannel) {
    host = WebViewHost(channel: channel)
    super.init()
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "dev.zuraffa.webview/macos",
      binaryMessenger: registrar.messenger)
    let instance = ZuraffaWebviewPlugin(channel: channel)
    registrar.addMethodCallDelegate(instance, channel: channel)
    registrar.register(
      WebViewFactory(host: instance.host),
      withId: "dev.zuraffa.webview/wkwebview")
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "invoke" else {
      result(FlutterMethodNotImplemented)
      return
    }
    guard let envelope = call.arguments as? [String: Any],
      let id = envelope["id"] as? String,
      let op = envelope["op"] as? String
    else {
      result([
        "ok": false, "code": "invalidRequest",
        "message": "Malformed command envelope",
      ])
      return
    }
    let payload = envelope["payload"] as? [String: Any] ?? [:]
    host.handle(op: op, payload: payload, id: id, result: result)
  }
}

/// Owns the live `WKWebView` instances of the macOS adapter.
///
/// Views are created headless (not attached to a widget) so automation works
/// without any UI; embedding is a presentation concern added later. Every
/// failure crosses the channel as a typed envelope, never as a raw error.
final class WebViewHost: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
  private let channel: FlutterMethodChannel
  private var webViews: [String: WKWebView] = [:]
  /// The first URL of each view's current navigation (the redirect-chain origin).
  private var originalUrls: [String: URL] = [:]
  private var progressObservers: [String: NSKeyValueObservation] = [:]
  private var pageObservers: [String: [NSKeyValueObservation]] = [:]
  private var nextId = 0
  private var userScripts: [String: [String: WKUserScript]] = [:]
  private var bridgeEnabledViews: Set<String> = []
  private var messageHandlerViews: Set<String> = []
  private var messageChannels: [String: Set<String>] = [:]
  private var nextChannelId = 0
  private var dataStores: [String: WKWebsiteDataStore] = [:]
  /// Files dropped on each view, drained by `takeDroppedFiles`.
  private var droppedFiles: [String: [URL]] = [:]
  /// Views whose JS pull-to-refresh shim is enabled.
  private var pullToRefreshViews: Set<String> = []

  /// The data store of a profile: `default` is the app default, every other
  /// profile gets its own persistent store (non-persistent before iOS 17 /
  /// macOS 14, which have no per-identifier store). A key starting with
  /// `incognito:` is a per-process ephemeral profile: it shares one
  /// non-persistent store within the process and nothing survives a restart.
  private func dataStore(for profileId: String) -> WKWebsiteDataStore {
    if profileId == "default" { return .default() }
    if let existing = dataStores[profileId] { return existing }
    let store: WKWebsiteDataStore
    if profileId.hasPrefix("incognito:") {
      store = .nonPersistent()
    } else if #available(macOS 14.0, iOS 17.0, *) {
      store = WKWebsiteDataStore(forIdentifier: Self.identifier(for: profileId))
    } else {
      store = .nonPersistent()
    }
    dataStores[profileId] = store
    return store
  }

  /// A stable UUID derived from a profile name.
  private static func identifier(for profileId: String) -> UUID {
    var bytes = [UInt8](SHA256.hash(data: Data(profileId.utf8)))
    bytes[6] = (bytes[6] & 0x0F) | 0x40
    bytes[8] = (bytes[8] & 0x3F) | 0x80
    return UUID(
      uuid: (
        bytes[0], bytes[1], bytes[2], bytes[3], bytes[4], bytes[5], bytes[6],
        bytes[7], bytes[8], bytes[9], bytes[10], bytes[11], bytes[12], bytes[13],
        bytes[14], bytes[15]
      ))
  }

  /// The cookie store of the view named by the payload, or a typed refusal.
  private func cookieStore(
    _ payload: [String: Any], _ result: @escaping FlutterResult
  ) -> WKHTTPCookieStore? {
    guard let webView = view(payload, result) else { return nil }
    return webView.configuration.websiteDataStore.httpCookieStore
  }

  init(channel: FlutterMethodChannel) {
    self.channel = channel
    super.init()
  }

  func handle(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) {
    switch op {
    case "createView":
      createView(payload: payload, result: result)
    case "applySettings":
      applySettings(payload: payload, result: result)
    case "disposeView":
      disposeView(payload: payload, result: result)
    case "loadRequest":
      guard let webView = view(payload, result), let raw = payload["uri"] as? String,
        let url = URL(string: raw)
      else { return }
      if url.isFileURL {
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
      } else {
        webView.load(URLRequest(url: url))
      }
      result(Self.ok(NSNull()))
    case "loadHtml":
      guard let webView = view(payload, result) else { return }
      let html = payload["html"] as? String ?? ""
      let base = (payload["baseUri"] as? String).flatMap { URL(string: $0) }
      webView.loadHTMLString(html, baseURL: base)
      result(Self.ok(NSNull()))
    case "addUserScript":
      guard let webView = view(payload, result),
        let script = payload["script"] as? [String: Any],
        let scriptId = script["id"] as? String,
        let source = script["source"] as? String
      else { return }
      let time: WKUserScriptInjectionTime =
        (script["injectionTime"] as? String) == "documentStart"
        ? .atDocumentStart : .atDocumentEnd
      let forMainFrameOnly = script["forMainFrameOnly"] as? Bool ?? true
      let userScript = WKUserScript(
        source: source, injectionTime: time,
        forMainFrameOnly: forMainFrameOnly)
      guard let viewId = self.id(of: webView) else {
        result(Self.ok(NSNull()))
        return
      }
      userScripts[viewId, default: [:]][scriptId] = userScript
      webView.configuration.userContentController.addUserScript(userScript)
      result(Self.ok(NSNull()))
    case "removeUserScript":
      guard let webView = view(payload, result),
        let scriptId = payload["scriptId"] as? String,
        let viewId = self.id(of: webView)
      else { return }
      userScripts[viewId]?.removeValue(forKey: scriptId)
      let controller = webView.configuration.userContentController
      controller.removeAllUserScripts()
      if messageHandlerViews.contains(viewId) {
        controller.addUserScript(
          WKUserScript(
            source: Self.bridgeShim, injectionTime: .atDocumentStart,
            forMainFrameOnly: false))
      }
      for script in (userScripts[viewId] ?? [:]).values {
        controller.addUserScript(script)
      }
      result(Self.ok(NSNull()))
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
    case "evaluateJavaScript":
      guard let webView = view(payload, result),
        let script = payload["script"] as? String
      else { return }
      // The Dart side composes the script into one async expression that
      // catches its own errors; callAsyncJavaScript awaits its completion
      // value (a returned promise included) and supports arguments.
      let handle: (Result<Any, Error>) -> Void = { outcome in
        switch outcome {
        case .success(let value):
          result(["ok": true, "value": value is NSNull ? NSNull() : value])
        case .failure(let error):
          result(Self.javascriptFailure(error))
        }
      }
      if #available(macOS 11.0, iOS 14.0, *) {
        webView.callAsyncJavaScript(
          "return await \(script)", arguments: [:], in: nil, in: .page,
          completionHandler: handle)
      } else {
        webView.evaluateJavaScript(script) { value, error in
          if let error = error {
            handle(.failure(error))
          } else {
            handle(.success(value ?? NSNull()))
          }
        }
      }
    case "setCookie":
      guard let store = cookieStore(payload, result),
        let cookieFields = payload["cookie"] as? [String: Any]
      else { return }
      var properties: [HTTPCookiePropertyKey: Any] = [
        .name: cookieFields["name"] ?? "",
        .value: cookieFields["value"] ?? "",
        .domain: cookieFields["domain"] ?? "",
        .path: cookieFields["path"] ?? "/",
      ]
      if let expires = cookieFields["expiresAt"] as? String,
        let date = ISO8601DateFormatter().date(from: expires)
      {
        properties[.expires] = date
      }
      if cookieFields["secure"] as? Bool == true { properties[.secure] = "TRUE" }
      if cookieFields["httpOnly"] as? Bool == true {
        // NSHTTPCookie has no public property key for HTTP-only.
        properties[HTTPCookiePropertyKey(rawValue: "HttpOnly")] = "TRUE"
      }
      if #available(macOS 10.15, iOS 13.0, *) {
        switch (cookieFields["sameSite"] as? String)?.lowercased() {
        case "lax": properties[.sameSitePolicy] = HTTPCookieStringPolicy.sameSiteLax
        case "strict": properties[.sameSitePolicy] = HTTPCookieStringPolicy.sameSiteStrict
        // HTTPCookieStringPolicy declares no `sameSiteNone` member on Apple SDKs;
        // the raw value is how SameSite=None is expressed (WebKit maps any
        // non-lax/strict policy to SameSite::None).
        case "none":
          properties[.sameSitePolicy] = HTTPCookieStringPolicy(rawValue: "None")
        default: break
        }
      }
      guard let cookie = HTTPCookie(properties: properties) else {
        result(["ok": false, "code": "invalidRequest", "message": "Invalid cookie"])
        return
      }
      store.setCookie(cookie) {
        result(["ok": true, "value": NSNull()])
      }
    case "clearCookies":
      guard let store = cookieStore(payload, result) else { return }
      store.getAllCookies { cookies in
        for cookie in cookies { store.delete(cookie) }
        DispatchQueue.main.async { result(Self.ok(NSNull())) }
      }
    case "readCookies":
      guard let store = cookieStore(payload, result) else { return }
      guard let raw = payload["url"] as? String, let url = URL(string: raw) else {
        result(["ok": false, "code": "invalidRequest", "message": "Missing url"])
        return
      }
      store.getAllCookies { cookies in
        let host = url.host ?? ""
        let path = url.path.isEmpty ? "/" : url.path
        let now = Date()
        let matching = cookies.filter { cookie in
          if let expires = cookie.expiresDate, expires <= now { return false }
          let domainMatch = host == cookie.domain || host.hasSuffix("." + cookie.domain)
          let pathMatch = path == cookie.path || path.hasPrefix(cookie.path)
          return domainMatch && pathMatch
        }.map { cookie -> [String: Any] in
          var map: [String: Any] = [
            "name": cookie.name, "value": cookie.value,
            "domain": cookie.domain, "path": cookie.path,
            "secure": cookie.isSecure, "httpOnly": cookie.isHTTPOnly,
          ]
          if #available(macOS 10.15, iOS 13.0, *) {
            switch cookie.sameSitePolicy {
            case HTTPCookieStringPolicy.sameSiteLax: map["sameSite"] = "lax"
            case HTTPCookieStringPolicy.sameSiteStrict: map["sameSite"] = "strict"
            case let policy? where policy.rawValue.lowercased() == "none":
              map["sameSite"] = "none"
            default: map["sameSite"] = "unspecified"
            }
          } else {
            map["sameSite"] = "unspecified"
          }
          if let expires = cookie.expiresDate {
            map["expiresAt"] = ISO8601DateFormatter().string(from: expires)
          }
          return map
        }
        DispatchQueue.main.async { result(["ok": true, "value": matching]) }
      }
    case "writeStorage":
      guard let webView = view(payload, result),
        let area = payload["area"] as? String,
        let entries = payload["entries"] as? [String: String]
      else { return }
      let store = area == "session" ? "sessionStorage" : "localStorage"
      var script = ""
      for (key, value) in entries {
        script += "\(store).setItem(\(Self.literal(key)), \(Self.literal(value)));"
      }
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result(["ok": false, "code": "storage", "message": error.localizedDescription])
        } else {
          result(["ok": true, "value": NSNull()])
        }
      }
    case "readStorage":
      guard let webView = view(payload, result),
        let area = payload["area"] as? String
      else { return }
      let store = area == "session" ? "sessionStorage" : "localStorage"
      webView.evaluateJavaScript(
        "JSON.stringify(Object.fromEntries(Object.entries(\(store))))"
      ) { value, error in
        if let error = error {
          result(["ok": false, "code": "storage", "message": error.localizedDescription])
        } else {
          result(["ok": true, "value": value ?? "{}"])
        }
      }
    case "clearStorage":
      guard let webView = view(payload, result),
        let area = payload["area"] as? String
      else { return }
      let store = area == "session" ? "sessionStorage" : "localStorage"
      webView.evaluateJavaScript("\(store).clear()") { _, error in
        if let error = error {
          result(["ok": false, "code": "storage", "message": error.localizedDescription])
        } else {
          result(["ok": true, "value": NSNull()])
        }
      }
    case "listStorageOrigins":
      guard let webView = view(payload, result) else { return }
      listStorageOrigins(
        webView: webView, area: payload["area"] as? String, result: result)
    case "readOriginStorage":
      guard let webView = view(payload, result),
        let origin = payload["origin"] as? String,
        let area = payload["area"] as? String
      else { return }
      readOriginStorage(
        webView: webView, origin: origin, area: area, result: result)
    case "deleteOriginStorage":
      guard let webView = view(payload, result),
        let origin = payload["origin"] as? String
      else { return }
      deleteOriginStorage(
        webView: webView, origin: origin, area: payload["area"] as? String,
        result: result)
    case "deleteAllStorage":
      guard let webView = view(payload, result) else { return }
      deleteAllStorage(webView: webView, result: result)
    case "sendBridgeMessage":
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
    case "createMessageChannel":
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      ensureMessageHandler(
        on: webView.configuration.userContentController, viewId: viewId)
      let channelId = "channel-\(nextChannelId)"
      nextChannelId += 1
      messageChannels[viewId, default: []].insert(channelId)
      result(Self.ok(channelId))
    case "postWebMessage":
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
    case "closeMessageChannel":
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
    case "deleteCookie":
      guard let store = cookieStore(payload, result),
        let name = payload["name"] as? String
      else { return }
      let domain = payload["domain"] as? String
      let path = payload["path"] as? String
      store.getAllCookies { cookies in
        let matching = cookies.filter { cookie in
          cookie.name == name
            && (domain == nil || cookie.domain == domain)
            && (path == nil || cookie.path == path)
        }
        let group = DispatchGroup()
        for cookie in matching {
          group.enter()
          store.delete(cookie) {
            group.leave()
          }
        }
        group.notify(queue: .main) {
          result(["ok": true, "value": NSNull()])
        }
      }
    case "insertText":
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
    case "reportViewSize":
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
    case "takeDroppedFiles":
      guard let id = payload["webViewId"] as? String else {
        result([
          "ok": false, "code": "invalidRequest", "message": "Missing webViewId",
        ])
        return
      }
      let urls = droppedFiles.removeValue(forKey: id) ?? []
      result(
        Self.ok(
          urls.map { url -> [String: Any] in
            let type =
              (try? url.resourceValues(forKeys: [.contentTypeKey]).contentType)
              ?? UTType(filenameExtension: url.pathExtension)
            return [
              "path": url.path, "mimeType": type?.preferredMIMEType ?? "",
            ]
          }))
    case "setPullToRefresh":
      guard let id = payload["webViewId"] as? String,
        webViews[id] != nil
      else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      let enabled = payload["enabled"] as? Bool ?? false
      if enabled { pullToRefreshViews.insert(id) } else {
        pullToRefreshViews.remove(id)
      }
      webViews[id]?.evaluateJavaScript(
        "window.__zuraffaPullToRefresh && window.__zuraffaPullToRefresh.set(\(enabled));"
      ) { _, _ in
        result(Self.ok(NSNull()))
      }
    case "readNavigationState":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.snapshot(webView)))
    case "goToHistoryEntry":
      guard let webView = view(payload, result) else { return }
      guard let index = payload["index"] as? Int,
        let item = webView.backForwardList.item(at: index)
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "History index is out of range",
        ])
        return
      }
      webView.go(to: item)
      // The navigation is asynchronous: its state is delivered as events (and
      // read back by the adapter), so no half-applied snapshot is returned.
      result(Self.ok(NSNull()))
    case "readWebHistory":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.history(webView)))
    case "reloadFromOrigin":
      guard let webView = view(payload, result) else { return }
      webView.reloadFromOrigin()
      // As above: the reload commits later, so report no stale snapshot.
      result(Self.ok(NSNull()))
    case "readPageInfo":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(pageInfo(webView)))
    case "printPage":
      guard let webView = view(payload, result) else { return }
      guard let jobName = payload["jobName"] as? String, !jobName.isEmpty else {
        result([
          "ok": false, "code": "invalidRequest", "message": "Missing job name",
        ])
        return
      }
      let printInfo = (NSPrintInfo.shared.copy() as? NSPrintInfo) ?? NSPrintInfo()
      printInfo.jobDisposition = .spool
      if let options = Self.json(payload["settingsJson"]),
        let page = options["options"] as? [String: Any],
        let size = page["pageSize"] as? [String: Any],
        let width = (size["width"] as? NSNumber)?.doubleValue,
        let height = (size["height"] as? NSNumber)?.doubleValue
      {
        printInfo.paperSize = NSSize(width: width, height: height)
      }
      let operation = webView.printOperation(with: printInfo)
      Self.setIfAvailable(operation, jobName, forKey: "jobTitle")
      operation.showsPrintPanel = false
      operation.showsProgressPanel = false
      let jobId = "print-\(UUID().uuidString)"
      let webViewId = id(webView) ?? ""
      if operation.run() {
        emit(
          id: webViewId, type: "printJobStateChanged",
          payload: ["jobId": jobId, "state": "completed"])
        result(Self.ok(["id": jobId, "name": jobName, "state": "completed"]))
      } else {
        let failure: [String: Any] = [
          "state": "failed", "code": "printFailed",
          "message": "The print operation failed",
        ]
        emit(
          id: webViewId, type: "printJobStateChanged",
          payload: ["jobId": jobId, "state": failure])
        result(Self.ok(["id": jobId, "name": jobName, "state": failure]))
      }
    case "createPdf":
      guard let webView = view(payload, result) else { return }
      let options = Self.json(payload["optionsJson"])
      let configuration = WKPDFConfiguration()
      configuration.rect = webView.bounds
      if #available(macOS 14.0, *) {
        configuration.allowTransparentBackground =
          (options?["background"] as? Bool) == false
      }
      webView.evaluateJavaScript(Self.pageStyle(options)) { _, _ in
        webView.createPDF(configuration: configuration) { pdfResult in
          webView.evaluateJavaScript(
            "document.getElementById('zuraffa-pdf-page')?.remove();"
          ) { _, _ in }
          switch pdfResult {
          case .success(let data):
            result(
              Self.ok([
                "bytes": data.base64EncodedString(),
                "pageCount": Self.pdfPageCount(data),
              ]))
          case .failure(let error):
            result([
              "ok": false, "code": "unknown",
              "message": error.localizedDescription,
            ])
          }
        }
      }
    case "captureScreenshot":
      guard let webView = view(payload, result) else { return }
      let configuration = WKSnapshotConfiguration()
      if let x = payload["x"] as? NSNumber,
        let y = payload["y"] as? NSNumber,
        let width = payload["width"] as? NSNumber,
        let height = payload["height"] as? NSNumber
      {
        configuration.rect = CGRect(
          x: x.doubleValue, y: y.doubleValue,
          width: width.doubleValue, height: height.doubleValue)
      }
      webView.takeSnapshot(with: configuration) { image, error in
        if let error = error {
          result([
            "ok": false, "code": "unknown",
            "message": error.localizedDescription,
          ])
          return
        }
        guard let image = image,
          let tiff = image.tiffRepresentation,
          let bitmap = NSBitmapImageRep(data: tiff),
          let png = bitmap.representation(using: .png, properties: [:])
        else {
          result([
            "ok": false, "code": "unknown",
            "message": "The snapshot produced no image",
          ])
          return
        }
        result(
          Self.ok([
            "bytes": png.base64EncodedString(),
            "width": Int(image.size.width),
            "height": Int(image.size.height),
          ]))
      }
    case "saveWebArchive":
      guard let webView = view(payload, result) else { return }
      webView.createWebArchiveData { archiveResult in
        switch archiveResult {
        case .success(let data):
          result(
            Self.ok([
              "bytes": data.base64EncodedString(),
              "mimeType": "application/x-webarchive",
            ]))
        case .failure(let error):
          result([
            "ok": false, "code": "unknown",
            "message": error.localizedDescription,
          ])
        }
      }
    case "openWebArchive":
      guard let webView = view(payload, result) else { return }
      guard let encoded = payload["data"] as? String,
        let data = Data(base64Encoded: encoded), !data.isEmpty
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Missing archive data",
        ])
        return
      }
      let mimeType =
        payload["mimeType"] as? String ?? "application/x-webarchive"
      webView.load(
        data, mimeType: mimeType, characterEncodingName: "UTF-8",
        baseURL: URL(string: "about:blank")!)
      result(Self.ok(NSNull()))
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
    case "stopMediaCapture":
      guard let webView = view(payload, result) else { return }
      webView.evaluateJavaScript(Self.stopMediaScript) { value, error in
        if let error = error {
          result([
            "ok": false, "code": "javascriptException",
            "message": error.localizedDescription,
          ])
          return
        }
        result(Self.ok(value ?? ["camera": false, "microphone": false]))
      }
    default:
      result([
        "ok": false, "code": "unsupported",
        "message": "The macOS host does not support \(op)",
      ])
    }
  }

  // MARK: - Storage origins

  /// The `scheme://host[:port]` origin of the view's current page.
  private func origin(of webView: WKWebView) -> String? {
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
  private func listStorageOrigins(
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
  private func readOriginStorage(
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
  private func withStoragePage(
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
  private func deleteOriginStorage(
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
  private func deleteAllStorage(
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

  private func createView(payload: [String: Any], result: @escaping FlutterResult) {
    let id = "macos-\(nextId)"
    nextId += 1
    let configuration = WKWebViewConfiguration()
    configuration.websiteDataStore = dataStore(
      for: payload["profileId"] as? String ?? "default")
    let settings = settingsMap(payload)
    configure(configuration, settings)
    if settings["bridgeEnabled"] as? Bool == true {
      bridgeEnabledViews.insert(id)
      ensureMessageHandler(
        on: configuration.userContentController, viewId: id)
    }
    // Injected per document, so the shim survives every navigation instead of
    // living only in the first document.
    configuration.userContentController.addUserScript(
      WKUserScript(
        source: Self.pullToRefreshShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    let webView = DropWebView(frame: .zero, configuration: configuration)
    webView.navigationDelegate = self
    webView.onFilesDropped = { [weak self] urls in
      self?.droppedFiles[id, default: []].append(contentsOf: urls)
    }
    applyLive(webView, settings)
    webViews[id] = webView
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
    progressObservers.removeValue(forKey: id)?.invalidate()
    pageObservers.removeValue(forKey: id)?.forEach { $0.invalidate() }
    userScripts.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    messageHandlerViews.remove(id)
    messageChannels.removeValue(forKey: id)
    droppedFiles.removeValue(forKey: id)
    pullToRefreshViews.remove(id)
    webView.stopLoading()
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaWebview")
    webView.navigationDelegate = nil
    emit(id: id, type: "disposed", payload: [:])
    result(Self.ok(NSNull()))
  }

  /// The settings map carried by a payload.
  private func settingsMap(_ payload: [String: Any]) -> [String: Any] {
    let data = Data((payload["settingsJson"] as? String ?? "{}").utf8)
    return
      (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
  }

  /// Applies the settings `WKWebViewConfiguration` accepts before the view
  /// exists. The Dart settings plan decides what is honored or reported.
  private func configure(
    _ configuration: WKWebViewConfiguration, _ s: [String: Any]
  ) {
    if let v = s["javaScriptEnabled"] as? Bool {
      configuration.defaultWebpagePreferences.allowsContentJavaScript = v
    }
    if let v = s["javaScriptCanOpenWindowsAutomatically"] as? Bool {
      configuration.preferences.javaScriptCanOpenWindowsAutomatically = v
    }
    if let v = s["mediaPlaybackRequiresUserGesture"] as? Bool {
      configuration.mediaTypesRequiringUserActionForPlayback = v ? .all : []
    }
    if let v = s["allowsAirPlayForMediaPlayback"] as? Bool {
      configuration.allowsAirPlayForMediaPlayback = v
    }
    if let v = s["suppressesIncrementalRendering"] as? Bool {
      configuration.suppressesIncrementalRendering = v
    }
    if let v = s["minimumFontSize"] as? Int {
      configuration.preferences.minimumFontSize = CGFloat(v)
    }
    if let v = s["applicationNameForUserAgent"] as? String, !v.isEmpty {
      configuration.applicationNameForUserAgent = v
    }
    if let v = s["allowUniversalAccessFromFileURLs"] as? Bool {
      Self.setIfAvailable(
        configuration, v, forKey: "allowUniversalAccessFromFileURLs")
    }
    if let v = s["allowFileAccessFromFileURLs"] as? Bool {
      Self.setIfAvailable(
        configuration.preferences, v, forKey: "allowFileAccessFromFileURLs")
    }
    if let v = s["incognito"] as? Bool, v {
      configuration.websiteDataStore = .nonPersistent()
    }
    if #available(macOS 11.0, *) {
      if let v = s["limitsNavigationsToAppBoundDomains"] as? Bool {
        configuration.limitsNavigationsToAppBoundDomains = v
      }
    }
    if #available(macOS 13.3, *) {
      if let v = s["isTextInteractionEnabled"] as? Bool {
        configuration.preferences.isTextInteractionEnabled = v
      }
      if let v = s["upgradeKnownHostsToHTTPS"] as? Bool {
        configuration.upgradeKnownHostsToHTTPS = v
      }
    }
    if #available(macOS 14.0, *) {
      if let v = s["shouldPrintBackgrounds"] as? Bool {
        configuration.preferences.shouldPrintBackgrounds = v
      }
    }
  }

  /// Applies the settings a live `WKWebView` accepts.
  private func applyLive(_ webView: WKWebView, _ s: [String: Any]) {
    if let v = s["userAgent"] as? String, !v.isEmpty {
      webView.customUserAgent = v
    }
    if let v = s["allowsBackForwardNavigationGestures"] as? Bool {
      webView.allowsBackForwardNavigationGestures = v
    }
    if let v = s["allowsLinkPreview"] as? Bool {
      webView.allowsLinkPreview = v
    }
    if let v = s["transparentBackground"] as? Bool {
      Self.setIfAvailable(webView, !v, forKey: "drawsBackground")
      webView.layer?.backgroundColor = v ? NSColor.clear.cgColor : nil
    }
    if let v = s["underPageBackgroundColor"] as? Int {
      if #available(macOS 13.3, *) {
        webView.underPageBackgroundColor = Self.color(argb: v)
      }
    }
    if #available(macOS 11.0, *) {
      if let v = s["pageZoom"] as? Double {
        webView.pageZoom = CGFloat(v)
      }
      if let v = s["mediaType"] as? String {
        webView.mediaType = v
      }
    }
    if #available(macOS 14.0, *) {
      if let v = s["isInspectable"] as? Bool {
        webView.isInspectable = v
      }
    }
  }

  /// Sets a KVC value only when the receiver can store it.
  ///
  /// These keys (`allowUniversalAccessFromFileURLs`,
  /// `allowFileAccessFromFileURLs`, `drawsBackground`) are private WebKit API
  /// with no public route on `WKWebViewConfiguration`, `WKPreferences` or
  /// `WKWebView`. They are set through KVC on purpose, which carries the App
  /// Store-review risk noted in the PR; the runtime risk is that the ivar or
  /// setter disappears in an OS update, and `setValue(_:forKey:)` raises an
  /// `NSUnknownKeyException` that Swift cannot catch. Check both the setter
  /// and the backing ivar before writing.
  private static func setIfAvailable(
    _ object: NSObject, _ value: Any, forKey key: String
  ) {
    let setter = NSSelectorFromString(
      "set\(key.prefix(1).uppercased())\(key.dropFirst()):")
    let ivar = class_getInstanceVariable(type(of: object), "_\(key)")
    guard object.responds(to: setter) || ivar != nil else { return }
    object.setValue(value, forKey: key)
  }

  /// An sRGB color from a 32-bit ARGB value.
  private static func color(argb: Int) -> NSColor {
    let a = CGFloat((argb >> 24) & 0xFF) / 255
    let r = CGFloat((argb >> 16) & 0xFF) / 255
    let g = CGFloat((argb >> 8) & 0xFF) / 255
    let b = CGFloat(argb & 0xFF) / 255
    return NSColor(srgbRed: r, green: g, blue: b, alpha: a)
  }

  /// Applies a runtime settings change to a live view.
  private func applySettings(
    payload: [String: Any], result: @escaping FlutterResult
  ) {
    guard let webView = view(payload, result) else { return }
    applyLive(webView, settingsMap(payload))
    result(Self.ok(NSNull()))
  }

  private func view(_ payload: [String: Any], _ result: @escaping FlutterResult)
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

  private func id(of webView: WKWebView) -> String? {
    webViews.first(where: { $0.value === webView })?.key
  }

  private func emit(id: String, type: String, payload: [String: Any]) {
    channel.invokeMethod(
      "event", arguments: ["webViewId": id, "type": type, "payload": payload])
  }

  private static func ok(_ value: Any) -> [String: Any] {
    ["ok": true, "value": value]
  }

  /// A JavaScript string literal for [value], quoted by the JSON encoder.
  private static func literal(_ value: String) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: [value]),
      let array = String(data: data, encoding: .utf8)
    else { return "\"\"" }
    return String(array.dropFirst().dropLast())
  }

  /// Maps a WebKit JavaScript error to the typed exception envelope.
  private static func javascriptFailure(_ error: Error) -> [String: Any] {
    let nsError = error as NSError
    let line = nsError.userInfo["WKJavaScriptExceptionLineNumber"] ?? ""
    let column = nsError.userInfo["WKJavaScriptExceptionColumnNumber"] ?? ""
    let source = nsError.userInfo["WKJavaScriptExceptionSourceURL"] ?? ""
    let jsMessage = nsError.userInfo["WKJavaScriptExceptionMessage"] as? String
    return [
      "ok": true,
      "value": [
        "__zuraffaException": true,
        "message": jsMessage ?? nsError.localizedDescription,
        "stack": "\(source):\(line):\(column)",
      ],
    ]
  }

  /// Parses a JSON object payload, or `nil` when it is absent or malformed.
  private static func json(_ raw: Any?) -> [String: Any]? {
    guard let text = raw as? String, let data = text.data(using: .utf8),
      let map = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
    else { return nil }
    return map
  }

  /// The `@page` style applied while a PDF is generated.
  private static func pageStyle(_ options: [String: Any]?) -> String {
    let size = options?["pageSize"] as? [String: Any] ?? [:]
    let margins = options?["margins"] as? [String: Any] ?? [:]
    let width = (size["width"] as? NSNumber)?.doubleValue ?? 612
    let height = (size["height"] as? NSNumber)?.doubleValue ?? 792
    let top = (margins["top"] as? NSNumber)?.doubleValue ?? 0
    let right = (margins["right"] as? NSNumber)?.doubleValue ?? 0
    let bottom = (margins["bottom"] as? NSNumber)?.doubleValue ?? 0
    let left = (margins["left"] as? NSNumber)?.doubleValue ?? 0
    return """
      (function () {
        var old = document.getElementById('zuraffa-pdf-page');
        if (old) old.remove();
        var style = document.createElement('style');
        style.id = 'zuraffa-pdf-page';
        style.textContent = '@page { size: \(width)pt \(height)pt; \
        margin: \(top)pt \(right)pt \(bottom)pt \(left)pt; }';
        document.head.appendChild(style);
      })();
      """
  }

  /// The page count of one PDF document.
  private static func pdfPageCount(_ data: Data) -> Int {
    guard let text = String(data: data, encoding: .isoLatin1),
      let pattern = try? NSRegularExpression(pattern: "/Type\\s*/Page[^s]")
    else { return 1 }
    return max(
      1,
      pattern.numberOfMatches(
        in: text, range: NSRange(text.startIndex..., in: text)))
  }

  /// Runs one find-session step in the page and returns its state.
  private func runFind(
    _ webView: WKWebView, query: String? = nil, action: String = "find",
    result: @escaping FlutterResult
  ) {
    let script = """
      (function () {
        var state = window.__zuraffaFind ||
          (window.__zuraffaFind = {query: '', count: 0, active: -1});
        var action = \(Self.literal(action));
        var query = \(query.map(Self.literal) ?? "null");
        if (action === 'find') {
          if (query !== state.query) {
            state.query = query;
            state.count = query
              ? document.body.innerText.split(query).length - 1 : 0;
            state.active = state.count > 0 ? 0 : -1;
            if (query) window.find(query, false, false, true);
          }
        } else if (action === 'next') {
          if (state.count > 0) {
            state.active = (state.active + 1) % state.count;
            window.find(state.query, false, false, true);
          }
        } else if (action === 'previous') {
          if (state.count > 0) {
            state.active = (state.active - 1 + state.count) % state.count;
            window.find(state.query, false, true, true);
          }
        } else {
          state.query = '';
          state.count = 0;
          state.active = -1;
          window.getSelection().removeAllRanges();
        }
        return {
          query: state.query,
          matchCount: state.count,
          activeIndex: state.active
        };
      })();
      """
    webView.evaluateJavaScript(script) { value, error in
      if let error = error {
        result([
          "ok": false, "code": "javascriptException",
          "message": error.localizedDescription,
        ])
        return
      }
      result(Self.ok(value ?? NSNull()))
    }
  }

  /// Stops every active page media stream and reports what was capturing.
  static let stopMediaScript = """
    (function () {
      var streams = (window.__zuraffaMedia && window.__zuraffaMedia.streams) \
    || [];
      var camera = false, microphone = false;
      streams.forEach(function (stream) {
        stream.getTracks().forEach(function (track) {
          if (track.kind === 'video') camera = true;
          if (track.kind === 'audio') microphone = true;
          track.stop();
        });
      });
      if (window.__zuraffaMedia) window.__zuraffaMedia.streams = [];
      return {camera: camera, microphone: microphone};
    })();
    """

  /// The page shim reporting media capture state to the host.
  static let mediaCaptureShim = #"""
  (function () {
    if (window.__zuraffaMedia) return;
    if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) return;
    var state = window.__zuraffaMedia = { streams: [] };
    function send(payload) {
      window.webkit.messageHandlers.zuraffaWebview.postMessage(
        Object.assign({kind: 'mediaCapture'}, payload));
    }
    var original = navigator.mediaDevices.getUserMedia.bind(
      navigator.mediaDevices);
    navigator.mediaDevices.getUserMedia = function (constraints) {
      return original(constraints).then(function (stream) {
        state.streams.push(stream);
        send({
          state: 'started',
          camera: !!(constraints && constraints.video),
          microphone: !!(constraints && constraints.audio)
        });
        stream.getTracks().forEach(function (track) {
          track.addEventListener('ended', function () {
            state.streams = state.streams.filter(function (item) {
              return item !== stream;
            });
            send({
              state: 'stopped',
              camera: stream.getVideoTracks().length > 0,
              microphone: stream.getAudioTracks().length > 0
            });
          });
        });
        return stream;
      }).catch(function (error) {
        send({
          state: 'failed',
          code: error.name || 'captureFailed',
          message: error.message || 'The capture failed'
        });
        throw error;
      });
    };
  })();
  """#

  /// Installs the page shim and its message handler once per view.
  private func ensureMessageHandler(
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

  /// The session history with absolute indices and exactly one current entry.
  private static func history(_ webView: WKWebView) -> [String: Any] {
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
  private func pageInfo(_ webView: WKWebView) -> [String: Any] {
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

  private static func snapshot(_ webView: WKWebView) -> [String: Any] {
    [
      "url": webView.url?.absoluteString ?? NSNull(),
      "title": webView.title ?? NSNull(),
      "isLoading": webView.isLoading,
      "progress": webView.estimatedProgress,
      "canGoBack": webView.canGoBack,
      "canGoForward": webView.canGoForward,
    ]
  }

  private func fail(_ webView: WKWebView, _ error: Error) {
    guard let id = id(of: webView) else { return }
    let nsError = error as NSError
    emit(
      id: id, type: "loadFailed",
      payload: [
        "code": "\(nsError.code)", "message": nsError.localizedDescription,
      ])
  }

  func webView(_ webView: WKWebView, didStartProvisionalNavigation: WKNavigation!)
  {
    guard let id = id(of: webView), let url = webView.url else { return }
    originalUrls[id] = url
    emit(id: id, type: "loadStarted", payload: ["url": url.absoluteString])
  }

  func webView(_ webView: WKWebView, didCommit: WKNavigation!) {
    guard let id = id(of: webView) else { return }
    // A real navigation delegate callback: the back-forward list has just
    // changed, so this is a live source for the history event.
    emit(
      id: id, type: "historyChanged",
      payload: [
        "canGoBack": webView.canGoBack, "canGoForward": webView.canGoForward,
      ])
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
  }

  func webView(
    _ webView: WKWebView, didFail: WKNavigation!, withError error: Error
  ) {
    fail(webView, error)
  }

  func webView(
    _ webView: WKWebView, didFailProvisionalNavigation: WKNavigation!,
    withError error: Error
  ) {
    fail(webView, error)
  }
  static let bridgeShim = #"""
  (function () {
    if (window.zuraffaWebview) return;
    var pending = {};
    var listeners = {};
    function send(message) {
      window.webkit.messageHandlers.zuraffaWebview.postMessage(message);
    }
    function parse(json, fallback) {
      try { return JSON.parse(json); } catch (_) { return fallback; }
    }
    window.zuraffaWebview = {
      version: 2,
      callHandler: function (handler, payload) {
        return new Promise(function (resolve, reject) {
          var id = 'p-' + Math.random().toString(36).slice(2) + Date.now();
          pending[id] = { resolve: resolve, reject: reject };
          send({
            id: id,
            handler: handler,
            payloadJson: JSON.stringify(payload === undefined ? null : payload),
            origin: location.origin
          });
        });
      },
      onMessage: function (channelId, listener) {
        (listeners[channelId] || (listeners[channelId] = [])).push(listener);
      },
      postMessage: function (channelId, data) {
        send({
          kind: 'channel',
          channelId: channelId,
          dataJson: JSON.stringify(data === undefined ? null : data)
        });
      }
    };
    window.addEventListener('zuraffaWebview.reply', function (event) {
      var reply = event.detail && event.detail.reply;
      if (!reply) return;
      var entry = pending[reply.replyTo];
      if (!entry) return;
      delete pending[reply.replyTo];
      if (reply.error) {
        entry.reject(new Error(reply.error.code || 'webview.bridgeError'));
        return;
      }
      entry.resolve(parse(reply.payloadJson, reply.payloadJson));
    });
    window.addEventListener('zuraffaWebview.channelMessage', function (event) {
      var detail = event.detail || {};
      var data = parse(detail.dataJson, detail.dataJson);
      (listeners[detail.channelId] || []).forEach(function (listener) {
        try { listener(data); } catch (_) {}
      });
    });
    window.addEventListener('zuraffaWebview.channelClosed', function (event) {
      delete listeners[(event.detail || {}).channelId];
    });
  })();
  """#

  /// A page-side pull-to-refresh: a downward wheel at the top reloads once.
  static let pullToRefreshShim = #"""
  (function () {
    if (window.__zuraffaPullToRefresh) return;
    var enabled = false;
    var pulled = 0;
    window.__zuraffaPullToRefresh = {
      set: function (value) { enabled = value; pulled = 0; }
    };
    window.addEventListener('wheel', function (event) {
      if (!enabled || window.scrollY > 0) { pulled = 0; return; }
      if (event.deltaY > 0) { pulled = 0; return; }
      pulled += -event.deltaY;
      if (pulled < 80) return;
      pulled = 0;
      location.reload();
    }, { passive: true });
  })();
  """#

  func userContentController(
    _ userContentController: WKUserContentController,
    didReceive message: WKScriptMessage
  ) {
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
}


/// A [WKWebView] that accepts file drops and reports them to its owner.
final class DropWebView: WKWebView {
  var onFilesDropped: (([URL]) -> Void)?

  override init(frame: CGRect, configuration: WKWebViewConfiguration) {
    super.init(frame: frame, configuration: configuration)
    registerForDraggedTypes([.fileURL])
  }

  required init?(coder: NSCoder) {
    super.init(coder: coder)
    registerForDraggedTypes([.fileURL])
  }

  private func fileURLs(_ info: NSDraggingInfo) -> [URL] {
    let objects = info.draggingPasteboard.readObjects(
      forClasses: [NSURL.self],
      options: [.urlReadingFileURLsOnly: true])
    return objects as? [URL] ?? []
  }

  override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
    fileURLs(sender).isEmpty ? [] : .copy
  }

  override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
    let urls = fileURLs(sender)
    guard !urls.isEmpty else { return false }
    onFilesDropped?(urls)
    return true
  }
}

/// Embeds an existing [WKWebView] in the Flutter widget tree.
///
/// The Dart widget passes `{"webViewId": <handle>}`; the factory returns the
/// SAME instance the command channel manages, so rendering and commands share
/// one engine.
final class WebViewFactory: NSObject, FlutterPlatformViewFactory {
  init(host: WebViewHost) {
    self.host = host
    super.init()
  }

  private let host: WebViewHost

  func create(withViewIdentifier viewId: Int64, arguments args: Any?) -> NSView {
    let params = args as? [String: Any] ?? [:]
    let webViewId = params["webViewId"] as? String ?? ""
    return host.webView(for: webViewId) ?? WKWebView(frame: .zero)
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

}

/// Fires one callback when a page finishes or fails its first load.
///
/// `WKWebView.navigationDelegate` is weak, so `withStoragePage` keeps this
/// alive through the closure until the load settles.
final class NavigationOnce: NSObject, WKNavigationDelegate {
  init(_ completion: @escaping (Error?) -> Void) {
    self.completion = completion
  }

  private let completion: (Error?) -> Void
  private var fired = false

  func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
    finish(nil)
  }

  func webView(
    _ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error
  ) {
    finish(error)
  }

  func webView(
    _ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!,
    withError error: Error
  ) {
    finish(error)
  }

  private func finish(_ error: Error?) {
    if fired { return }
    fired = true
    completion(error)
  }
}
