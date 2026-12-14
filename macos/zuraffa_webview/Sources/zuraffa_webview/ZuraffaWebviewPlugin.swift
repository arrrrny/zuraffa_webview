import Cocoa
import CryptoKit
import FlutterMacOS
import WebKit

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
  private var dataStores: [String: WKWebsiteDataStore] = [:]

  /// The data store of a profile: `default` is the app default, every other
  /// profile gets its own persistent store (non-persistent before iOS 17 /
  /// macOS 14, which have no per-identifier store).
  private func dataStore(for profileId: String) -> WKWebsiteDataStore {
    if profileId == "default" { return .default() }
    if let existing = dataStores[profileId] { return existing }
    let store: WKWebsiteDataStore
    if #available(macOS 14.0, iOS 17.0, *) {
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
      let userScript = WKUserScript(
        source: source, injectionTime: time, forMainFrameOnly: true)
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
      if bridgeEnabledViews.contains(viewId) {
        controller.addUserScript(
          WKUserScript(
            source: Self.bridgeShim, injectionTime: .atDocumentStart,
            forMainFrameOnly: true))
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
      webView.evaluateJavaScript(script) { value, error in
        if let error = error as NSError? {
          let line = error.userInfo["WKJavaScriptExceptionLineNumber"] ?? ""
          let column = error.userInfo["WKJavaScriptExceptionColumnNumber"] ?? ""
          let source = error.userInfo["WKJavaScriptExceptionSourceURL"] ?? ""
          let jsMessage = error.userInfo["WKJavaScriptExceptionMessage"] as? String
          result([
            "ok": true,
            "value": [
              "__zuraffaException": true,
              "message": jsMessage ?? error.localizedDescription,
              "stack": "\(source):\(line):\(column)",
            ],
          ])
        } else {
          result(["ok": true, "value": value ?? NSNull()])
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
        let matching = cookies.filter { cookie in
          let domainMatch = host == cookie.domain || host.hasSuffix("." + cookie.domain)
          let pathMatch = path == cookie.path || path.hasPrefix(cookie.path)
          return domainMatch && pathMatch
        }.map { cookie -> [String: Any] in
          var map: [String: Any] = [
            "name": cookie.name, "value": cookie.value,
            "domain": cookie.domain, "path": cookie.path,
            "secure": cookie.isSecure, "httpOnly": cookie.isHTTPOnly,
          ]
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
        script += "\(store).setItem('\(Self.escape(key))', '\(Self.escape(value))');"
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
    case "sendBridgeMessage":
      guard let webView = view(payload, result),
        let handler = payload["handler"] as? String,
        let payloadJson = payload["payloadJson"] as? String
      else { return }
      let script =
        "window.dispatchEvent(new CustomEvent('zuraffaWebview.reply', {detail: {handler: '\(Self.escape(handler))', reply: \(payloadJson)}}));"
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
    default:
      result([
        "ok": false, "code": "unsupported",
        "message": "The macOS host does not support \(op)",
      ])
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
      configuration.userContentController.add(self, name: "zuraffaWebview")
      configuration.userContentController.addUserScript(
        WKUserScript(
          source: Self.bridgeShim, injectionTime: .atDocumentStart,
          forMainFrameOnly: true))
    }
    let webView = WKWebView(frame: .zero, configuration: configuration)
    webView.navigationDelegate = self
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
    if let v = s["selectionGranularity"] as? String {
      configuration.selectionGranularity = v == "CHARACTER" ? .character : .dynamic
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
      if let v = s["isFindInteractionEnabled"] as? Bool {
        webView.isFindInteractionEnabled = v
      }
    }
  }

  /// Sets a KVC value only when the receiver implements the setter.
  ///
  /// Private WebKit keys can disappear in an OS update, and
  /// `setValue(_:forKey:)` raises an `NSUnknownKeyException` that Swift cannot
  /// catch.
  private static func setIfAvailable(
    _ object: NSObject, _ value: Any, forKey key: String
  ) {
    let setter = NSSelectorFromString(
      "set\(key.prefix(1).uppercased())\(key.dropFirst()):")
    guard object.responds(to: setter) else { return }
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

  private static func escape(_ value: String) -> String {
    value
      .replacingOccurrences(of: "\\", with: "\\\\")
      .replacingOccurrences(of: "'", with: "\\'")
      .replacingOccurrences(of: "\n", with: "\\n")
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
    function send(message) {
      window.webkit.messageHandlers.zuraffaWebview.postMessage(message);
    }
    window.zuraffaWebview = {
      version: 1,
      callHandler: function (handler, payload) {
        return new Promise(function (resolve) {
          var id = 'p-' + Math.random().toString(36).slice(2) + Date.now();
          pending[id] = resolve;
          send({
            id: id,
            handler: handler,
            payloadJson: JSON.stringify(payload === undefined ? null : payload),
            origin: location.origin
          });
        });
      },
      onMessage: function (listener) {
        window.addEventListener('zuraffaWebview.message', function (event) {
          listener(event.detail);
        });
      }
    };
    window.addEventListener('zuraffaWebview.reply', function (event) {
      var reply = event.detail && event.detail.reply;
      if (!reply) return;
      var resolve = pending[reply.replyTo];
      if (resolve) {
        delete pending[reply.replyTo];
        resolve(reply.payloadJson || reply.error || null);
      }
    });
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
    emit(
      id: id, type: "bridgeMessage",
      payload: [
        "messageId": body["id"] ?? "",
        "handler": body["handler"] ?? "",
        "payloadJson": body["payloadJson"] ?? "{}",
        "origin":
          "\(origin.protocol)://\(origin.host)\(port > 0 ? ":\\(port)" : "")",
      ])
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
