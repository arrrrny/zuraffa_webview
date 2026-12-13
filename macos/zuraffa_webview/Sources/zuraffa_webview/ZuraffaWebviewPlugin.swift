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

/// One navigation that may still need to be (re)issued.
private enum PendingNavigation {
  case request(URLRequest)
  case file(URL)
  case html(String, URL?)
}

/// A `WKWebView` that reports when it enters a real window.
///
/// Views are created headless so automation works without any UI, but WebKit
/// can drop a navigation issued while the view has no window. The host
/// re-issues the pending navigation once the view is attached to a window.
final class WebViewSurface: WKWebView {
  var onAttachedToWindow: (() -> Void)?

  override func viewDidMoveToWindow() {
    super.viewDidMoveToWindow()
    if window != nil { onAttachedToWindow?() }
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
  private var progressObservers: [String: NSKeyValueObservation] = [:]
  private var nextId = 0
  private var userScripts: [String: [String: WKUserScript]] = [:]
  private var bridgeEnabledViews: Set<String> = []
  private var dataStores: [String: WKWebsiteDataStore] = [:]
  private var pendingNavigations: [String: PendingNavigation] = [:]
  private var attachedViews: Set<String> = []
  private var processRecoveries: [String: Int] = [:]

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
    case "disposeView":
      disposeView(payload: payload, result: result)
    case "loadRequest":
      guard let webView = view(payload, result), let raw = payload["uri"] as? String,
        let url = URL(string: raw)
      else { return }
      if url.isFileURL {
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        rememberNavigation(.file(url), webView: webView)
      } else {
        webView.load(URLRequest(url: url))
        rememberNavigation(.request(URLRequest(url: url)), webView: webView)
      }
      result(Self.ok(NSNull()))
    case "loadHtml":
      guard let webView = view(payload, result) else { return }
      let html = payload["html"] as? String ?? ""
      let base = (payload["baseUri"] as? String).flatMap { URL(string: $0) }
      webView.loadHTMLString(html, baseURL: base)
      rememberNavigation(.html(html, base), webView: webView)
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
    let settingsData = Data((payload["settingsJson"] as? String ?? "{}").utf8)
    let settings =
      (try? JSONSerialization.jsonObject(with: settingsData)) as? [String: Any] ?? [:]
    if settings["bridgeEnabled"] as? Bool == true {
      bridgeEnabledViews.insert(id)
      configuration.userContentController.add(self, name: "zuraffaWebview")
      configuration.userContentController.addUserScript(
        WKUserScript(
          source: Self.bridgeShim, injectionTime: .atDocumentStart,
          forMainFrameOnly: true))
    }
    let webView = WebViewSurface(frame: .zero, configuration: configuration)
    webView.navigationDelegate = self
    webView.onAttachedToWindow = { [weak self, weak webView] in
      guard let self = self, let webView = webView else { return }
      self.flushPendingNavigation(id: id, webView: webView)
    }
    webViews[id] = webView
    progressObservers[id] = webView.observe(\.estimatedProgress, options: [.new]) {
      [weak self] view, _ in
      self?.emit(
        id: id, type: "progressChanged",
        payload: ["progress": view.estimatedProgress])
    }
    if let initialUrl = payload["initialUrl"] as? String,
      let url = URL(string: initialUrl)
    {
      let request = URLRequest(url: url)
      pendingNavigations[id] = .request(request)
      webView.load(request)
    }
    emit(id: id, type: "created", payload: [:])
    result(Self.ok(id))
  }

  /// Remembers the last navigation so it can be re-issued on attach.
  private func rememberNavigation(_ navigation: PendingNavigation, webView: WKWebView) {
    guard webView.window == nil, let id = id(of: webView) else { return }
    pendingNavigations[id] = navigation
  }

  /// Re-issues the pending navigation the first time a view is attached.
  ///
  /// WebKit may start a navigation for a view that has no window and then
  /// never report it (no provisional navigation, no finish), which is the
  /// embedded-surface blank-page failure. Once the platform view is in the
  /// window, the same request is issued again so the engine really starts it.
  private func flushPendingNavigation(id: String, webView: WKWebView) {
    guard attachedViews.insert(id).inserted else { return }
    if let pending = pendingNavigations.removeValue(forKey: id) {
      switch pending {
      case .request(let request):
        webView.load(request)
      case .file(let url):
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
      case .html(let html, let baseURL):
        webView.loadHTMLString(html, baseURL: baseURL)
      }
      return
    }
    // Nothing pending: the navigation already reported (or none was issued).
    // Re-issuing a finished load would reload the page and re-emit its events.
    if let url = webView.url, webView.isLoading {
      webView.load(URLRequest(url: url))
    }
  }

  private func disposeView(payload: [String: Any], result: @escaping FlutterResult) {
    guard let id = payload["webViewId"] as? String,
      let webView = webViews.removeValue(forKey: id)
    else {
      // Idempotent: disposing twice is a no-op success.
      result(Self.ok(NSNull()))
      return
    }
    progressObservers.removeValue(forKey: id)?.invalidate()
    userScripts.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    pendingNavigations.removeValue(forKey: id)
    attachedViews.remove(id)
    processRecoveries.removeValue(forKey: id)
    webView.stopLoading()
    webView.configuration.userContentController.removeScriptMessageHandler(
      forName: "zuraffaWebview")
    webView.navigationDelegate = nil
    emit(id: id, type: "disposed", payload: [:])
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
    emit(id: id, type: "loadStarted", payload: ["url": url.absoluteString])
  }

  func webView(_ webView: WKWebView, didFinish: WKNavigation!) {
    guard let id = id(of: webView) else { return }
    // The navigation reported: it must not be re-issued on attach.
    pendingNavigations.removeValue(forKey: id)
    processRecoveries.removeValue(forKey: id)
    emit(
      id: id, type: "loadStopped",
      payload: [
        "url": webView.url?.absoluteString ?? NSNull(),
        "title": webView.title ?? NSNull(),
      ])
  }

  /// Recovers once from a terminated web content process.
  ///
  /// Without this the surface stays blank with no navigation callback at all,
  /// which is indistinguishable from a load that never started.
  func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
    guard let id = id(of: webView) else { return }
    emit(
      id: id, type: "loadFailed",
      payload: [
        "code": "webContentProcessTerminated",
        "message": "The web content process terminated",
      ])
    let recoveries = processRecoveries[id, default: 0]
    guard recoveries < 1 else { return }
    processRecoveries[id] = recoveries + 1
    if let url = webView.url {
      webView.load(URLRequest(url: url))
    } else {
      webView.reload()
    }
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
    guard let webView = host.webView(for: webViewId) else {
      // Same sizing and delegate as a managed view, so an unknown handle still
      // yields a usable, correctly sized surface.
      let fallback = WKWebView(frame: .zero)
      fallback.autoresizingMask = [.width, .height]
      fallback.navigationDelegate = host
      return fallback
    }
    // Flutter sizes the platform view after mounting it; follow that size so
    // the embedded surface never stays at its creation frame of zero.
    webView.autoresizingMask = [.width, .height]
    return webView
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

}
