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

  /// The persistent-store identifier of [profileId].
  ///
  /// The same deterministic mapping the data stores use, exposed so an app
  /// passing `activeProfileIds` to `sweepOrphanedStores` can name the store
  /// it expects without duplicating the derivation.
  public static func storeIdentifier(for profileId: String) -> UUID {
    WebViewHost.identifier(for: profileId)
  }
}

/// Owns the live `WKWebView` instances of the macOS adapter.
///
/// Views are created headless (not attached to a widget) so automation works
/// without any UI; embedding is a presentation concern added later. Every
/// failure crosses the channel as a typed envelope, never as a raw error.
final class WebViewHost: NSObject, WKNavigationDelegate, WKScriptMessageHandler,
  UNUserNotificationCenterDelegate, WKUIDelegate, WKDownloadDelegate
{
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
  /// What each view has in effect and the report of its last apply.
  private var effectiveSettings: [String: [String: Any]] = [:]
  private var settingsReports: [String: [String: Any]] = [:]
  /// The keys applied at creation: a runtime request for one of them is
  /// reported `ignored`, not `unsupported`.
  private var creationSettings: [String: Set<String>] = [:]
  /// The process-wide proxy configuration, mirrored to every data store.
  private var proxySettings: [String: Any] = [:]
  /// The persistent HTTP-auth credentials database, keyed `realm@host`.
  private var credentialStore: [String: [String: String]] = [:]
  private var localhostServer: LocalhostServer?
  private var tracingCategories: [String] = []
  private var tracingDestination: String?
  private var tracingActive = false
  private var webAuthSession: ASWebAuthenticationSession?
  /// Views carrying the passkey/notification page shim.
  private var passkeyViews: Set<String> = []
  /// Passkey ceremonies waiting for the app's answer: request id -> view id.
  private var pendingPasskeys: [String: String] = [:]
  /// Notification permission requests waiting for the app: request id -> view.
  private var pendingPermissions: [String: String] = [:]
  /// The session permission decision of a view (`granted`/`denied`/`default`).
  private var notificationPermissions: [String: String] = [:]
  /// Displayed notifications by identifier, for the click payload.
  private var notificationPayloads: [String: [String: String]] = [:]
  /// Files dropped on each view, drained by `takeDroppedFiles`.
  private var droppedFiles: [String: [URL]] = [:]
  /// Views whose JS pull-to-refresh shim is enabled.
  private var pullToRefreshViews: Set<String> = []
  /// JavaScript dialogs waiting for the app: request id -> the completion.
  private var pendingDialogs: [String: (Bool, String?) -> Void] = [:]
  /// The view of each pending dialog.
  private var dialogViews: [String: String] = [:]
  /// Media-capture permission decisions waiting for the app.
  private var pendingPermissionDecisions: [String: (WKPermissionDecision) -> Void] = [:]
  private var permissionDecisionViews: [String: String] = [:]
  /// New-window requests waiting for the app: request id -> (view, url).
  private var pendingWindows: [String: (String, URL)] = [:]
  /// File choosers waiting for the app: request id -> the completion.
  private var pendingFileChoosers: [String: ([URL]?) -> Void] = [:]
  private var fileChooserViews: [String: String] = [:]
  /// Downloads waiting for the app: request id -> (suggested filename, destination completion).
  private var pendingDownloads: [String: (String, (URL?) -> Void)] = [:]
  /// Answers that arrived before the download delegate asked for a destination.
  private var downloadAnswers: [String: Bool] = [:]
  private var downloadDestinations: [String: URL] = [:]
  /// The request id of each live download object.
  private var downloadRequestIds: [ObjectIdentifier: String] = [:]
  /// The last navigation response of each view: MIME type, filename, URL.
  private var lastResponseInfo: [String: (String, String, String)] = [:]
  private var downloadObservers: [String: NSKeyValueObservation] = [:]
  private var downloadViews: [String: String] = [:]
  /// Context menu requests waiting for the app's dismissal.
  private var pendingContextMenus: [String: String] = [:]
  /// Compiled content blocker lists by identifier.
  private var contentRuleLists: [String: WKContentRuleList] = [:]
  /// The content blocker identifiers installed on each view.
  private var contentRuleListIds: [String: Set<String>] = [:]
  /// Request id sequence for UI delegate events.
  private var nextRequestId = 0
  /// Last page heartbeat of each view, and the views already reported
  /// unresponsive (FR-005).
  private var heartbeats: [String: Date] = [:]
  private var reportedUnresponsive: Set<String> = []
  private var watchdog: Timer?

  /// Authentication challenges held for the app's answer, by challenge id.
  private var pendingAuthChallenges: [String: PendingAuthChallenge] = [:]
  /// SSL errors the app may proceed past, by challenge id.
  private var pendingSslErrors: [String: PendingSslError] = [:]
  /// The hosts each view the app chose to trust once after an SSL error,
  /// keyed by view: a proceed in one view never weakens trust evaluation for
  /// another, and the grant is dropped once its navigation settles.
  private var trustedHostsOnce: [String: Set<String>] = [:]
  /// The latest main-frame request of each view, re-issued after an SSL error.
  private var lastRequests: [String: URLRequest] = [:]
  private var authChallengeCounter = 0

  /// One authentication challenge held for the app's answer.
  private struct PendingAuthChallenge {
    let viewId: String
    let kind: String
    let challenge: URLAuthenticationChallenge
    let completion: (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
  }

  /// One SSL error held for the app's proceed/cancel answer.
  private struct PendingSslError {
    let viewId: String
    let webView: WKWebView
    let request: URLRequest
  }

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
  static func identifier(for profileId: String) -> UUID {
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

  /// Removes the persistent profile data stores that no profile in
  /// [activeProfileIds] owns and reports the removed store identifiers.
  ///
  /// The default store carries no identifier, so the OS never lists it and it
  /// is never a sweep candidate; the store of every active profile survives by
  /// matching its deterministic identifier. Before iOS 17 / macOS 14 there are
  /// no per-identifier stores, so the sweep reports nothing. Internal so the
  /// example app's integration test drives the real OS store APIs.
  func sweepOrphanedStores(
    activeProfileIds: [String], completion: @escaping ([String]) -> Void
  ) {
    if #available(macOS 14.0, iOS 17.0, *) {
      let active = Set(activeProfileIds.map { Self.identifier(for: $0) })
      WKWebsiteDataStore.fetchAllDataStoreIdentifiers { identifiers in
        let orphaned = identifiers.filter { !active.contains($0) }
        let removedLock = NSLock()
        var removed: [String] = []
        let group = DispatchGroup()
        for identifier in orphaned {
          group.enter()
          WKWebsiteDataStore.remove(forIdentifier: identifier) { error in
            if error == nil {
              removedLock.lock()
              removed.append(identifier.uuidString)
              removedLock.unlock()
            }
            group.leave()
          }
        }
        group.notify(queue: .main) {
          let removedIds = Set(removed)
          let sweptProfileIds = self.dataStores.keys.filter {
            removedIds.contains(Self.identifier(for: $0).uuidString)
          }
          for profileId in sweptProfileIds {
            self.dataStores.removeValue(forKey: profileId)
          }
          completion(removed.sorted())
        }
      }
    } else {
      completion([String]())
    }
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
    loadCredentials()
    UNUserNotificationCenter.current().delegate = self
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
      if passkeyViews.contains(viewId) {
        controller.addUserScript(
          WKUserScript(
            source: Self.passkeyShim, injectionTime: .atDocumentStart,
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
    case "readEffectiveSettings":
      guard let id = payload["webViewId"] as? String, webViews[id] != nil else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      result(Self.ok([
        "settings": effectiveSettings[id] ?? [:],
        "report": settingsReports[id] ?? [
          "platform": "macos", "applied": [String](),
          "unsupported": [String](), "ignored": [String](),
          "conflicts": [String](), "effectiveJson": "{}",
        ],
      ]))
    case "setContextMenuEntries":
      guard let webView = view(payload, result) else { return }
      guard let dropView = webView as? DropWebView else {
        result([
          "ok": false, "code": "unsupported",
          "message": "This view does not carry a context menu",
        ])
        return
      }
      let entries = (payload["entries"] as? [[String: Any]] ?? []).compactMap {
        entry -> (id: String, label: String)? in
        guard let id = entry["id"] as? String,
          let label = entry["label"] as? String
        else { return nil }
        return (id: id, label: label)
      }
      dropView.contextMenuEntries = entries
      result(Self.ok(NSNull()))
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
      if let options = Self.json(payload["settingsJson"]) {
        if let copies = (options["copies"] as? NSNumber)?.intValue,
          copies > 0
        {
          printInfo.dictionary()[NSPrintInfo.AttributeKey.copies] =
            NSNumber(value: copies)
        }
        if let page = options["options"] as? [String: Any] {
          if let size = page["pageSize"] as? [String: Any],
            let width = (size["width"] as? NSNumber)?.doubleValue,
            let height = (size["height"] as? NSNumber)?.doubleValue
          {
            printInfo.paperSize = NSSize(width: width, height: height)
          }
          if let margins = page["margins"] as? [String: Any] {
            if let top = (margins["top"] as? NSNumber)?.doubleValue {
              printInfo.topMargin = CGFloat(top)
            }
            if let right = (margins["right"] as? NSNumber)?.doubleValue {
              printInfo.rightMargin = CGFloat(right)
            }
            if let bottom = (margins["bottom"] as? NSNumber)?.doubleValue {
              printInfo.bottomMargin = CGFloat(bottom)
            }
            if let left = (margins["left"] as? NSNumber)?.doubleValue {
              printInfo.leftMargin = CGFloat(left)
            }
          }
        }
      }
      let operation = webView.printOperation(with: printInfo)
      Self.setIfAvailable(operation, jobName, forKey: "jobTitle")
      operation.showsPrintPanel = false
      operation.showsProgressPanel = false
      let jobId = "print-\(UUID().uuidString)"
      let webViewId = self.id(of: webView) ?? ""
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
    // Merge repair: master carried crossed code here (the success lines lived
    // in the web-auth closure); arrrrny/zuraffa_webview#39.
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
    case "setProxy":
      guard let host = payload["host"] as? String, let port = payload["port"] as? Int else {
        proxySettings = [:]
        applyProxy(nil)
        result(Self.ok(["bypassList": [String]()]))
        return
      }
      var settings: [String: Any] = ["host": host, "port": port]
      if let username = payload["username"] as? String { settings["username"] = username }
      if let password = payload["password"] as? String { settings["password"] = password }
      settings["bypassList"] = payload["bypassList"] as? [String] ?? []
      proxySettings = settings
      applyProxy(settings)
      result(Self.ok(settings))
    case "readProxy":
      result(Self.ok(proxySettings))
    case "clearProxy":
      proxySettings = [:]
      applyProxy(nil)
      result(Self.ok(["bypassList": [String]()]))
    case "storeCredentials":
      guard let host = payload["host"] as? String,
        let realm = payload["realm"] as? String,
        let username = payload["username"] as? String,
        let password = payload["password"] as? String
      else {
        result(Self.invalid("Credentials need host, realm, username and password"))
        return
      }
      let entry = [
        "host": host, "realm": realm, "username": username, "password": password,
      ]
      let key = "\(realm)@\(host)"
      credentialStore[key] = entry
      persistCredential(entry, key: key)
      result(Self.ok(entry))
    case "readCredentials":
      guard let host = payload["host"] as? String,
        let realm = payload["realm"] as? String
      else {
        result(Self.invalid("Credentials need host and realm"))
        return
      }
      result(
        Self.ok(
          credentialStore["\(realm)@\(host)"]
            ?? ["host": host, "realm": realm, "username": "", "password": ""]))
    case "deleteCredentials":
      guard let host = payload["host"] as? String,
        let realm = payload["realm"] as? String
      else {
        result(Self.invalid("Credentials need host and realm"))
        return
      }
      let key = "\(realm)@\(host)"
      credentialStore.removeValue(forKey: key)
      persistCredential(nil, key: key)
      result(Self.ok(NSNull()))
    case "startLocalhostServer":
      guard let root = payload["root"] as? String,
        let port = payload["port"] as? Int,
        let rawPort = UInt16(exactly: port)
      else {
        result(Self.invalid("The server needs a root and a port 1..65535"))
        return
      }
      // The old listener releases the port before the new one binds.
      localhostServer?.stop()
      localhostServer = nil
      let server = LocalhostServer(root: root, port: rawPort)
      localhostServer = server
      server.start { [weak self, weak server] outcome in
        switch outcome {
        case .success(let boundPort):
          result(
            Self.ok([
              "root": root, "port": Int(boundPort), "running": true,
            ]))
        case .failure(let error):
          if let server = server, self?.localhostServer === server {
            self?.localhostServer = nil
          }
          result(Self.platformFailure("server", error))
        }
      }
    case "stopLocalhostServer":
      let root = localhostServer?.root ?? ""
      localhostServer?.stop()
      localhostServer = nil
      result(Self.ok(["root": root, "port": 0, "running": false]))
    case "listServiceWorkers":
      WKWebsiteDataStore.default().fetchDataRecords(
        ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]
      ) { records in
        result(
          Self.ok(
            records.map {
              ["scope": $0.displayName, "state": "registered", "origin": $0.displayName]
            }))
      }
    case "unregisterServiceWorker":
      guard let scope = payload["scope"] as? String else {
        result(Self.invalid("A service-worker scope is required"))
        return
      }
      let store = WKWebsiteDataStore.default()
      store.fetchDataRecords(ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]) {
        records in
        let matching = records.filter { $0.displayName == scope }
        store.removeData(
          ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations], for: matching
        ) {
          // Dart decodes the remaining workers as a list, never a map.
          result(
            Self.ok(
              records.filter { $0.displayName != scope }.map {
                [
                  "scope": $0.displayName, "state": "registered",
                  "origin": $0.displayName,
                ]
              }))
        }
      }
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
    case "startWebAuthSession":
      guard let urlString = payload["url"] as? String,
        let callbackScheme = payload["callbackScheme"] as? String,
        let url = URL(string: urlString)
      else {
        result(Self.invalid("The session needs an http(s) URL and callback scheme"))
        return
      }
      let session = ASWebAuthenticationSession(
        url: url, callbackURLScheme: callbackScheme
      ) { [weak self] callbackURL, error in
        self?.webAuthSession = nil
        if let error = error {
          if (error as NSError).code == ASWebAuthenticationSessionError.canceledLogin.rawValue {
            result(Self.ok(["cancelled": true]))
          } else {
            result(
              Self.ok([
                "cancelled": false, "errorMessage": error.localizedDescription,
              ]))
          }
          return
        }
        result(
          Self.ok([
            "cancelled": false,
            "callbackUrl": callbackURL?.absoluteString as Any? ?? NSNull(),
          ]))
      }
      session.presentationContextProvider = self
      session.prefersEphemeralWebBrowserSession = true
      webAuthSession = session
      session.start()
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
    case "listPrintJobs":
      // lpstat blocks until it exits: run it off the main thread and answer
      // on the main thread.
      DispatchQueue.global(qos: .userInitiated).async {
        let jobs = Self.printJobs()
        DispatchQueue.main.async { result(Self.ok(jobs)) }
      }
    case "cancelPrintJob":
      guard let jobId = payload["jobId"] as? String else {
        result(Self.invalid("A print job id is required"))
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        Self.cancelPrintJob(jobId)
        let jobs = Self.printJobs()
        DispatchQueue.main.async { result(Self.ok(jobs)) }
      }
    case "respondToPasskey":
      guard let webView = view(payload, result),
        let viewId = self.id(of: webView),
        let requestId = payload["requestId"] as? String,
        let encoded = payload["result"] as? [String: Any]
      else { return }
      guard pendingPasskeys[requestId] == viewId else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown passkey request",
        ])
        return
      }
      let status = encoded["status"] as? String ?? "failed"
      let script: String
      if status == "credential" {
        let credentialJson = encoded["credentialJson"] as? String ?? "{}"
        script =
          "window.__zuraffaPasskeyResolve(\(Self.literal(requestId)), \(credentialJson));"
      } else {
        let code =
          status == "cancelled"
          ? "cancelled" : (encoded["code"] as? String ?? "failed")
        let message =
          encoded["message"] as? String
          ?? (status == "cancelled"
            ? "The user cancelled" : "The passkey ceremony failed")
        script =
          "window.__zuraffaPasskeyReject(\(Self.literal(requestId)), \(Self.literal(code)), \(Self.literal(message)));"
      }
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          // The page is still waiting: the request stays answerable.
          result([
            "ok": false, "code": "unknown",
            "message": error.localizedDescription,
          ])
        } else {
          self.pendingPasskeys.removeValue(forKey: requestId)
          result(Self.ok(NSNull()))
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
      // A saved webarchive is a binary plist: the text loader would mangle it,
      // so it is written out and reopened as a file URL (FR-005).
      let archiveURL = FileManager.default.temporaryDirectory
        .appendingPathComponent("zuraffa-archive-\(UUID().uuidString).webarchive")
      do {
        try data.write(to: archiveURL, options: .atomic)
      } catch {
        result([
          "ok": false, "code": "unknown",
          "message": error.localizedDescription,
        ])
        return
      }
      webView.loadFileURL(
        archiveURL, allowingReadAccessTo: archiveURL.deletingLastPathComponent())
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
    // Merge repair: respondToPasskey's success branch was crossed into this
    // case; arrrrny/zuraffa_webview#39.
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
    case "respondToNotificationPermission":
      guard let webView = view(payload, result),
        let viewId = self.id(of: webView),
        let requestId = payload["requestId"] as? String,
        let permission = payload["permission"] as? String
      else { return }
      guard pendingPermissions[requestId] == viewId else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown notification request",
        ])
        return
      }
      let script =
        "window.__zuraffaNotificationPermission(\(Self.literal(requestId)), \(Self.literal(permission)));"
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          // The page is still waiting: the request stays answerable and the
          // decision is not recorded.
          result([
            "ok": false, "code": "unknown",
            "message": error.localizedDescription,
          ])
        } else {
          self.pendingPermissions.removeValue(forKey: requestId)
          self.notificationPermissions[viewId] = permission
          result(Self.ok(NSNull()))
        }
      }
    case "respondToJavaScriptDialog":
      guard let requestId = payload["requestId"] as? String,
        let answer = pendingDialogs.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown dialog request"))
        return
      }
      dialogViews.removeValue(forKey: requestId)
      answer(payload["accepted"] as? Bool ?? false, payload["text"] as? String)
      result(Self.ok(NSNull()))
    case "respondToPermission":
      guard let requestId = payload["requestId"] as? String,
        let decision = pendingPermissionDecisions.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown permission request"))
        return
      }
      permissionDecisionViews.removeValue(forKey: requestId)
      decision((payload["granted"] as? Bool ?? false) ? .grant : .deny)
      result(Self.ok(NSNull()))
    case "respondToWindow":
      guard let requestId = payload["requestId"] as? String,
        let pending = pendingWindows.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown window request"))
        return
      }
      if payload["allow"] as? Bool == true, let webView = webViews[pending.0] {
        // Documented fallback: the app allowed the window and the target
        // opens in the requesting view.
        webView.load(URLRequest(url: pending.1))
      }
      result(Self.ok(NSNull()))
    case "respondToFileChooser":
      guard let requestId = payload["requestId"] as? String,
        let answer = pendingFileChoosers.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown file chooser request"))
        return
      }
      fileChooserViews.removeValue(forKey: requestId)
      let paths = payload["paths"] as? [String] ?? []
      answer(paths.isEmpty ? nil : paths.map { URL(fileURLWithPath: $0) })
      result(Self.ok(NSNull()))
    case "respondToDownload":
      guard let requestId = payload["requestId"] as? String else {
        result(Self.invalid("Unknown download request"))
        return
      }
      let allow = payload["allow"] as? Bool ?? false
      let requested = (payload["destinationPath"] as? String).flatMap {
        $0.isEmpty ? nil : URL(fileURLWithPath: $0)
      }
      if let (suggestedFilename, answer) = pendingDownloads.removeValue(
        forKey: requestId)
      {
        if !allow {
          answer(nil)
        } else if let requested = requested {
          answer(
            requested.hasDirectoryPath
              ? requested.appendingPathComponent(suggestedFilename)
              : requested)
        } else {
          answer(
            FileManager.default.urls(
              for: .downloadsDirectory, in: .userDomainMask
            )[0].appendingPathComponent(suggestedFilename))
        }
      } else {
        // The delegate has not asked for a destination yet; remember the
        // answer for it.
        downloadAnswers[requestId] = allow
        if let requested = requested {
          downloadDestinations[requestId] = requested
        }
      }
      result(Self.ok(NSNull()))
    case "respondToContextMenu":
      guard let requestId = payload["requestId"] as? String,
        pendingContextMenus.removeValue(forKey: requestId) != nil
      else {
        result(Self.invalid("Unknown context menu request"))
        return
      }
      result(Self.ok(NSNull()))
    case "addContentBlockerRules":
      addContentBlockerRules(payload: payload, result: result)
    case "removeContentBlockerRules":
      removeContentBlockerRules(payload: payload, result: result)
    case "showNotification":
      guard let webView = view(payload, result),
        let viewId = self.id(of: webView),
        let notification = payload["notification"] as? [String: Any],
        let notificationId = notification["id"] as? String
      else { return }
      guard notificationPermissions[viewId] == "granted" else {
        result([
          "ok": false, "code": "notificationDenied",
          "message": "Notification permission is not granted",
        ])
        return
      }
      displayNotification(
        identifier: notificationId, viewId: viewId,
        title: notification["title"] as? String ?? "",
        body: notification["body"] as? String ?? "",
        dataJson: notification["dataJson"] as? String ?? "{}"
      ) { error in
        if let error = error {
          result([
            "ok": false, "code": "unknown",
            "message": error.localizedDescription,
          ])
        } else {
          result(Self.ok(NSNull()))
        }
      }
    case "respondToAuthChallenge":
      guard let viewId = payload["webViewId"] as? String,
        let challengeId = payload["challengeId"] as? String,
        let response = payload["response"] as? [String: Any]
      else {
        result(Self.invalid("A view, challenge and response are required"))
        return
      }
      guard webViews[viewId] != nil else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      let status = response["status"] as? String ?? ""
      if let pending = pendingAuthChallenges[challengeId] {
        guard pending.viewId == viewId else {
          result(Self.invalid("The challenge belongs to another WebView"))
          return
        }
        let answered = answer(pending, status: status, response: response)
        pendingAuthChallenges.removeValue(forKey: challengeId)
        result(
          answered
            ? Self.ok(NSNull())
            : Self.invalid("The response did not answer the \(pending.kind) challenge"))
        return
      }
      if let pending = pendingSslErrors[challengeId] {
        guard pending.viewId == viewId else {
          result(Self.invalid("The challenge belongs to another WebView"))
          return
        }
        switch status {
        case "proceeded":
          pendingSslErrors.removeValue(forKey: challengeId)
          trustedHostsOnce[pending.viewId, default: []].insert(
            pending.request.url?.host ?? "")
          pending.webView.load(pending.request)
        case "cancelled":
          pendingSslErrors.removeValue(forKey: challengeId)
          emit(
            id: viewId, type: "loadFailed",
            payload: [
              "code": "webview.cancelled",
              "message": "The SSL error was not overridden",
            ])
        default:
          result(Self.invalid("The response did not answer the sslError challenge"))
          return
        }
        result(Self.ok(NSNull()))
        return
      }
      result([
        "ok": false, "code": "staleChallenge",
        "message": "The challenge is stale or already answered",
      ])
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
        "message": "The macOS host does not support \(op)",
      ])
    }
  }

  /// Answers one held authentication challenge, securely when the app's
  /// response is not usable. Returns whether the response was applied; the
  /// challenge is answered either way, never left held.
  private func answer(
    _ pending: PendingAuthChallenge, status: String, response: [String: Any]
  ) -> Bool {
    switch pending.kind {
    case "httpAuth":
      if status == "provided", let username = response["username"] as? String,
        let password = response["password"] as? String
      {
        pending.completion(
          .useCredential,
          URLCredential(user: username, password: password, persistence: .none))
        return true
      }
      if status == "cancelled" {
        pending.completion(.cancelAuthenticationChallenge, nil)
        return true
      }
    case "serverTrust":
      if status == "accepted",
        let trust = pending.challenge.protectionSpace.serverTrust
      {
        pending.completion(.useCredential, URLCredential(trust: trust))
        return true
      }
      if status == "rejected" {
        pending.completion(.cancelAuthenticationChallenge, nil)
        return true
      }
    case "clientCert":
      if status == "provided", let identity = Self.clientIdentity(response) {
        pending.completion(
          .useCredential,
          URLCredential(identity: identity, certificates: nil, persistence: .none))
        return true
      }
      if status == "cancelled" {
        pending.completion(.cancelAuthenticationChallenge, nil)
        return true
      }
    default:
      break
    }
    pending.completion(.cancelAuthenticationChallenge, nil)
    return false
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
    // A view created after setProxy must still receive the proxy.
    applyProxy(to: configuration.websiteDataStore)
    let settings = settingsMap(payload)
    var creationApplied: [String] = []
    configure(configuration, settings, applied: &creationApplied)
    if settings["bridgeEnabled"] as? Bool == true {
      bridgeEnabledViews.insert(id)
      creationApplied.append("bridgeEnabled")
      ensureMessageHandler(
        on: configuration.userContentController, viewId: id)
    }
    installPasskeyShim(
      on: configuration.userContentController, viewId: id)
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
    effectiveSettings.removeValue(forKey: id)
    settingsReports.removeValue(forKey: id)
    creationSettings.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    messageHandlerViews.remove(id)
    messageChannels.removeValue(forKey: id)
    passkeyViews.remove(id)
    pendingPasskeys = pendingPasskeys.filter { $0.value != id }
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
    for (requestId, pending) in Array(pendingWindows) where pending.0 == id {
      pendingWindows.removeValue(forKey: requestId)
    }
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

  /// The settings map carried by a payload.
  private func settingsMap(_ payload: [String: Any]) -> [String: Any] {
    let data = Data((payload["settingsJson"] as? String ?? "{}").utf8)
    return
      (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
  }

  /// Applies the settings `WKWebViewConfiguration` accepts before the view
  /// exists. The Dart settings plan decides what is honored or reported.
  private func configure(
    _ configuration: WKWebViewConfiguration, _ s: [String: Any],
    applied: inout [String]
  ) {
    if let v = s["javaScriptEnabled"] as? Bool {
      configuration.defaultWebpagePreferences.allowsContentJavaScript = v
      applied.append("javaScriptEnabled")
    }
    if let v = s["javaScriptCanOpenWindowsAutomatically"] as? Bool {
      configuration.preferences.javaScriptCanOpenWindowsAutomatically = v
      applied.append("javaScriptCanOpenWindowsAutomatically")
    }
    if let v = s["mediaPlaybackRequiresUserGesture"] as? Bool {
      configuration.mediaTypesRequiringUserActionForPlayback = v ? .all : []
      applied.append("mediaPlaybackRequiresUserGesture")
    }
    if let v = s["allowsAirPlayForMediaPlayback"] as? Bool {
      configuration.allowsAirPlayForMediaPlayback = v
      applied.append("allowsAirPlayForMediaPlayback")
    }
    if let v = s["suppressesIncrementalRendering"] as? Bool {
      configuration.suppressesIncrementalRendering = v
      applied.append("suppressesIncrementalRendering")
    }
    if let v = s["minimumFontSize"] as? Int {
      configuration.preferences.minimumFontSize = CGFloat(v)
      applied.append("minimumFontSize")
    }
    if let v = s["applicationNameForUserAgent"] as? String, !v.isEmpty {
      configuration.applicationNameForUserAgent = v
      applied.append("applicationNameForUserAgent")
    }
    if let v = s["allowUniversalAccessFromFileURLs"] as? Bool,
      Self.setIfAvailable(
        configuration, v, forKey: "allowUniversalAccessFromFileURLs")
    {
      applied.append("allowUniversalAccessFromFileURLs")
    }
    if let v = s["allowFileAccessFromFileURLs"] as? Bool,
      Self.setIfAvailable(
        configuration.preferences, v, forKey: "allowFileAccessFromFileURLs")
    {
      applied.append("allowFileAccessFromFileURLs")
    }
    if let v = s["incognito"] as? Bool, v {
      configuration.websiteDataStore = .nonPersistent()
      applied.append("incognito")
    }
    if #available(macOS 11.0, *) {
      if let v = s["limitsNavigationsToAppBoundDomains"] as? Bool {
        configuration.limitsNavigationsToAppBoundDomains = v
        applied.append("limitsNavigationsToAppBoundDomains")
      }
    }
    if #available(macOS 13.3, *) {
      if let v = s["isTextInteractionEnabled"] as? Bool {
        configuration.preferences.isTextInteractionEnabled = v
        applied.append("isTextInteractionEnabled")
      }
      if let v = s["upgradeKnownHostsToHTTPS"] as? Bool {
        configuration.upgradeKnownHostsToHTTPS = v
        applied.append("upgradeKnownHostsToHTTPS")
      }
    }
    if #available(macOS 14.0, *) {
      if let v = s["shouldPrintBackgrounds"] as? Bool {
        configuration.preferences.shouldPrintBackgrounds = v
        applied.append("shouldPrintBackgrounds")
      }
    }
  }

  /// Applies the settings a live `WKWebView` accepts.
  private func applyLive(
    _ webView: WKWebView, _ s: [String: Any], applied: inout [String]
  ) {
    if let v = s["userAgent"] as? String, !v.isEmpty {
      webView.customUserAgent = v
      applied.append("userAgent")
    }
    if let v = s["allowsBackForwardNavigationGestures"] as? Bool {
      webView.allowsBackForwardNavigationGestures = v
      applied.append("allowsBackForwardNavigationGestures")
    }
    if let v = s["allowsLinkPreview"] as? Bool {
      webView.allowsLinkPreview = v
      applied.append("allowsLinkPreview")
    }
    if let v = s["transparentBackground"] as? Bool {
      Self.setIfAvailable(webView, !v, forKey: "drawsBackground")
      webView.layer?.backgroundColor = v ? NSColor.clear.cgColor : nil
      applied.append("transparentBackground")
    }
    if let v = s["underPageBackgroundColor"] as? Int {
      if #available(macOS 13.3, *) {
        webView.underPageBackgroundColor = Self.color(argb: v)
        applied.append("underPageBackgroundColor")
      }
    }
    if #available(macOS 11.0, *) {
      if let v = s["pageZoom"] as? Double {
        webView.pageZoom = CGFloat(v)
        applied.append("pageZoom")
      }
      if let v = s["mediaType"] as? String {
        webView.mediaType = v
        applied.append("mediaType")
      }
    }
    if #available(macOS 14.0, *) {
      if let v = s["isInspectable"] as? Bool {
        webView.isInspectable = v
        applied.append("isInspectable")
      }
    }
  }

  /// Records the settings a view has in effect and the report of this apply.
  ///
  /// [applied] is what the host actually honored, so a requested field the
  /// platform cannot honor is reported instead of silently pretending.
  private func recordSettings(
    id: String, requested: [String: Any], applied: [String],
    ignored: [String], merge: Bool
  ) {
    var effective = merge ? (effectiveSettings[id] ?? [:]) : [:]
    for key in applied {
      if let value = requested[key] { effective[key] = value }
    }
    effectiveSettings[id] = effective
    let wanted = requested.keys.sorted()
    let unsupported = wanted.filter {
      !applied.contains($0) && !ignored.contains($0)
    }
    let data =
      (try? JSONSerialization.data(
        withJSONObject: effective, options: [.sortedKeys]))
      ?? Data("{}".utf8)
    settingsReports[id] = [
      "platform": "macos",
      "applied": Array(Set(applied)).sorted(),
      "unsupported": unsupported,
      "ignored": ignored.sorted(),
      "conflicts": [String](),
      "effectiveJson": String(data: data, encoding: .utf8) ?? "{}",
    ]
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
  @discardableResult
  private static func setIfAvailable(
    _ object: NSObject, _ value: Any, forKey key: String
  ) -> Bool {
    let setter = NSSelectorFromString(
      "set\(key.prefix(1).uppercased())\(key.dropFirst()):")
    let ivar = class_getInstanceVariable(type(of: object), "_\(key)")
    guard object.responds(to: setter) || ivar != nil else { return false }
    object.setValue(value, forKey: key)
    return true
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
    guard let webView = view(payload, result),
      let id = payload["webViewId"] as? String
    else { return }
    let settings = settingsMap(payload)
    var applied: [String] = []
    applyLive(webView, settings, applied: &applied)
    let creationOnly = creationSettings[id] ?? []
    let ignored = settings.keys.sorted().filter {
      !applied.contains($0) && creationOnly.contains($0)
    }
    recordSettings(
      id: id, requested: settings, applied: applied, ignored: ignored,
      merge: true)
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

  private static func invalid(_ message: String) -> [String: Any] {
    ["ok": false, "code": "invalidRequest", "message": message]
  }

  private static func platformFailure(_ code: String, _ error: Error) -> [String: Any] {
    ["ok": false, "code": code, "message": error.localizedDescription]
  }

  /// The defaults key holding only the non-secret index of stored credentials.
  private static let credentialKeysDefaultsKey = "zuraffa_webview_credential_keys"
  /// The Keychain service every credential item is filed under.
  private static let credentialKeychainService = "dev.zuraffa.webview.credentials"

  /// The Keychain query of one credential, keyed `realm@host`.
  private static func credentialQuery(_ key: String) -> [String: Any] {
    [
      kSecClass as String: kSecClassInternetPassword,
      kSecAttrServer as String: key,
      kSecAttrAccount as String: credentialKeychainService,
    ]
  }

  /// Loads the credentials index from defaults and each secret from Keychain.
  private func loadCredentials() {
    let keys =
      UserDefaults.standard.stringArray(forKey: Self.credentialKeysDefaultsKey)
      ?? []
    for key in keys {
      var query = Self.credentialQuery(key)
      query[kSecReturnData as String] = true
      query[kSecMatchLimit as String] = kSecMatchLimitOne
      var item: CFTypeRef?
      guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
        let data = item as? Data,
        let object = try? JSONSerialization.jsonObject(with: data),
        let entry = object as? [String: String]
      else { continue }
      credentialStore[key] = entry
    }
  }

  /// Writes one credential to Keychain (or removes it when [entry] is nil) and
  /// keeps only its key in defaults.
  private func persistCredential(_ entry: [String: String]?, key: String) {
    var keys = Set(
      UserDefaults.standard.stringArray(forKey: Self.credentialKeysDefaultsKey)
        ?? [])
    SecItemDelete(Self.credentialQuery(key) as CFDictionary)
    if let entry = entry,
      let data = try? JSONSerialization.data(withJSONObject: entry)
    {
      var add = Self.credentialQuery(key)
      add[kSecValueData as String] = data
      if SecItemAdd(add as CFDictionary, nil) == errSecSuccess {
        keys.insert(key)
      }
    } else {
      keys.remove(key)
    }
    UserDefaults.standard.set(
      Array(keys), forKey: Self.credentialKeysDefaultsKey)
  }

  /// The tracing settings as the host currently knows them.
  private func tracingSettings() -> [String: Any] {
    [
      "categories": tracingCategories,
      "destination": tracingDestination ?? NSNull(),
    ]
  }

  /// Forwards the page's performance entries while tracing is active.
  ///
  /// Entries are filtered by `tracingCategories` (all entries when empty). A
  /// `tracingDestination` of `console` logs them, any other value appends JSON
  /// lines to that file, and no destination streams them to the Dart channel.
  private func collectTrace(_ entries: [[String: Any]]) {
    guard tracingActive else { return }
    let filtered =
      tracingCategories.isEmpty
      ? entries
      : entries.filter {
        tracingCategories.contains($0["category"] as? String ?? "")
      }
    guard !filtered.isEmpty else { return }
    if let destination = tracingDestination, !destination.isEmpty {
      if destination == "console" {
        for entry in filtered {
          NSLog("trace: %@", entry.description as NSString)
        }
      } else {
        appendTrace(filtered, to: destination)
      }
      return
    }
    for entry in filtered {
      channel.invokeMethod(
        "event", arguments: ["type": "traceEvent", "payload": entry])
    }
  }

  /// Appends [entries] as JSON lines to the file at [path].
  private func appendTrace(_ entries: [[String: Any]], to path: String) {
    var lines: [String] = []
    for entry in entries {
      guard let data = try? JSONSerialization.data(withJSONObject: entry),
        let line = String(data: data, encoding: .utf8)
      else { continue }
      lines.append(line)
    }
    guard !lines.isEmpty else { return }
    let text = lines.joined(separator: "\n") + "\n"
    let url = URL(fileURLWithPath: path)
    if let handle = try? FileHandle(forWritingTo: url) {
      defer { try? handle.close() }
      _ = try? handle.seekToEnd()
      try? handle.write(contentsOf: Data(text.utf8))
    } else {
      try? text.write(to: url, atomically: true, encoding: .utf8)
    }
  }

  /// Applies [settings] (or clears the proxy when nil) to every live view.
  ///
  /// `WKWebsiteDataStore.proxyConfigurations` is the process-wide WebKit proxy
  /// API and needs macOS 14; older systems keep the stored configuration only.
  /// WebKit's `ProxyConfiguration` carries only the CONNECT endpoint, so a
  /// username, password or bypass list is kept for `readProxy` but cannot be
  /// honored by the engine.
  private func applyProxy(_ settings: [String: Any]?) {
    guard #available(macOS 14.0, *) else { return }
    let configurations = proxyConfigurations(settings)
    for webView in webViews.values {
      webView.configuration.websiteDataStore.proxyConfigurations = configurations
    }
  }

  /// Applies the currently stored proxy to a data store created after the last
  /// `setProxy` call (a new view or profile).
  private func applyProxy(to store: WKWebsiteDataStore) {
    guard #available(macOS 14.0, *) else { return }
    store.proxyConfigurations = proxyConfigurations(proxySettings)
  }

  @available(macOS 14.0, *)
  private func proxyConfigurations(
    _ settings: [String: Any]?
  ) -> [ProxyConfiguration] {
    var configurations: [ProxyConfiguration] = []
    if let settings = settings,
      let host = settings["host"] as? String,
      let port = settings["port"] as? Int,
      let rawPort = UInt16(exactly: port)
    {
      let endpoint = NWEndpoint.hostPort(
        host: NWEndpoint.Host(host), port: NWEndpoint.Port(rawValue: rawPort)!)
      configurations = [ProxyConfiguration(httpCONNECTProxy: endpoint)]
    }
    return configurations
  }

  /// The platform's print queue as `id`/`name`/`state` entries.
  private static func printJobs() -> [[String: Any]] {
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/lpstat")
    process.arguments = ["-o"]
    let pipe = Pipe()
    process.standardOutput = pipe
    guard (try? process.run()) != nil else { return [] }
    process.waitUntilExit()
    let output =
      String(data: pipe.fileHandleForReading.readDataToEndOfFile(), encoding: .utf8) ?? ""
    return output.split(separator: "\n").map { line in
      let parts = line.split(separator: " ")
      let id = parts.first.map(String.init) ?? ""
      return [
        "id": id,
        "name": parts.count > 2 ? String(parts[2]) : id,
        "state": "pending",
      ]
    }
  }

  /// Cancels one queued print job.
  private static func cancelPrintJob(_ jobId: String) {
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/cancel")
    process.arguments = [jobId]
    guard (try? process.run()) != nil else { return }
    process.waitUntilExit()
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
          var haystack = document.body.innerText.toLowerCase();
          var needle = query ? query.toLowerCase() : '';
          var count = 0, index = 0;
          while (needle && (index = haystack.indexOf(needle, index)) !== -1) {
            count += 1;
            index += needle.length;
          }
          if (query !== state.query) {
            state.query = query;
            state.active = count > 0 ? 0 : -1;
            if (query) window.find(query, false, false, true);
          } else if (state.active >= count) {
            state.active = count > 0 ? 0 : -1;
          }
          state.count = count;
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

  /// Stops every active page media stream and reports what still captures.
  static let stopMediaScript = """
    (function () {
      var streams = (window.__zuraffaMedia && window.__zuraffaMedia.streams) \
    || [];
      streams.forEach(function (stream) {
        stream.getTracks().forEach(function (track) { track.stop(); });
      });
      var camera = false, microphone = false;
      streams.forEach(function (stream) {
        stream.getTracks().forEach(function (track) {
          if (track.readyState !== 'live') return;
          if (track.kind === 'video') camera = true;
          if (track.kind === 'audio') microphone = true;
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
              camera: stream.getVideoTracks().some(function (track) {
                return track.readyState === 'live';
              }),
              microphone: stream.getAudioTracks().some(function (track) {
                return track.readyState === 'live';
              })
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
    emit(
      id: id, type: "networkError",
      payload: [
        "url": webView.url?.absoluteString ?? NSNull(),
        "code": "\(nsError.code)",
        "description": nsError.localizedDescription,
      ])
  }

  func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
    guard let id = id(of: webView) else { return }
    emit(id: id, type: "processTerminated", payload: ["reason": "crash"])
  }

  func webView(
    _ webView: WKWebView,
    decidePolicyFor navigationResponse: WKNavigationResponse,
    decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void
  ) {
    if let id = id(of: webView) {
      lastResponseInfo[id] = (
        navigationResponse.response.mimeType ?? "",
        navigationResponse.response.suggestedFilename ?? "",
        navigationResponse.response.url?.absoluteString ?? ""
      )
      if let http = navigationResponse.response as? HTTPURLResponse,
        http.statusCode >= 400
      {
        emit(
          id: id, type: "httpError",
          payload: [
            "url": http.url?.absoluteString ?? "",
            "statusCode": http.statusCode,
          ])
      }
    }
    decisionHandler(navigationResponse.canShowMIMEType ? .allow : .download)
  }

  func webView(
    _ webView: WKWebView,
    decidePolicyFor navigationAction: WKNavigationAction,
    decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
  ) {
    // The SSL-error proceed path re-issues the request verbatim (method,
    // body and headers), so the latest main-frame request is kept per view.
    if navigationAction.targetFrame?.isMainFrame == true,
      let id = id(of: webView)
    {
      lastRequests[id] = navigationAction.request
    }
    decisionHandler(.allow)
  }

  func webView(_ webView: WKWebView, didStartProvisionalNavigation: WKNavigation!)
  {
    guard let id = id(of: webView), let url = webView.url else { return }
    // A new navigation makes the previous page's challenges stale: they are
    // answered with the secure default and a later response is refused.
    let staleChallengeIds = pendingAuthChallenges
      .filter { $0.value.viewId == id }.map(\.key)
    for challengeId in staleChallengeIds {
      pendingAuthChallenges.removeValue(forKey: challengeId)?
        .completion(.cancelAuthenticationChallenge, nil)
    }
    pendingSslErrors = pendingSslErrors.filter { $0.value.viewId != id }
    originalUrls[id] = url
    emit(id: id, type: "loadStarted", payload: ["url": url.absoluteString])
  }

  func webView(_ webView: WKWebView, didCommit: WKNavigation!) {
    guard let id = id(of: webView) else { return }
    // The navigation settled: any trust grant it did not consume is dropped.
    trustedHostsOnce.removeValue(forKey: id)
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
    if passkeyViews.contains(id) {
      // The page shim is re-created per document: restore the session decision
      // so `Notification.permission` does not read `default` after a reload.
      let permission = notificationPermissions[id] ?? "default"
      webView.evaluateJavaScript(
        "window.__zuraffaSeedNotificationPermission && window.__zuraffaSeedNotificationPermission(\(Self.literal(permission)));",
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

  func webView(
    _ webView: WKWebView, didFail: WKNavigation!, withError error: Error
  ) {
    fail(webView, error)
  }

  func webView(
    _ webView: WKWebView, didFailProvisionalNavigation: WKNavigation!,
    withError error: Error
  ) {
    let nsError = error as NSError
    let viewId = id(of: webView)
    if let viewId = viewId {
      // A failed navigation drops the one-shot trust grant it never used.
      trustedHostsOnce.removeValue(forKey: viewId)
    }
    // Certificate failures are recoverable through the app's answer; every
    // other failure keeps the plain loadFailed report.
    if Self.certificateErrorCodes.contains(nsError.code),
      let viewId = viewId,
      let url = Self.failingUrl(error) ?? webView.url
    {
      let challengeId = nextAuthChallengeId()
      pendingSslErrors[challengeId] = PendingSslError(
        viewId: viewId, webView: webView,
        request: lastRequests[viewId] ?? URLRequest(url: url))
      emit(
        id: viewId, type: "sslErrorOccurred",
        payload: [
          "challengeId": challengeId,
          "url": url.absoluteString,
          "certificateJson": Self.certificateJson(error),
        ])
      return
    }
    fail(webView, error)
  }

  /// The URL certificates in this code range are reported for.
  private static let certificateErrorCodes: Set<Int> = [
    NSURLErrorSecureConnectionFailed,
    NSURLErrorServerCertificateHasBadDate,
    NSURLErrorServerCertificateUntrusted,
    NSURLErrorServerCertificateHasUnknownRoot,
    NSURLErrorServerCertificateNotYetValid,
    NSURLErrorClientCertificateRejected,
    NSURLErrorClientCertificateRequired,
  ]

  /// The navigation URL a failed load reports, when it carries one.
  private static func failingUrl(_ error: Error) -> URL? {
    let userInfo = (error as NSError).userInfo
    if let url = userInfo[NSURLErrorFailingURLErrorKey] as? URL { return url }
    if let raw = userInfo[NSURLErrorFailingURLStringErrorKey] as? String {
      return URL(string: raw)
    }
    return nil
  }

  /// Delivers authentication challenges to the app instead of letting the
  /// system answer them.
  ///
  /// A valid server trust is left to the system (the secure default). A
  /// failed trust, an HTTP auth demand and a client-certificate request are
  /// held for the app's answer; a view that goes away unanswered is cancelled
  /// (FR-008).
  func webView(
    _ webView: WKWebView,
    didReceive challenge: URLAuthenticationChallenge,
    completionHandler: @escaping (
      URLSession.AuthChallengeDisposition, URLCredential?
    ) -> Void
  ) {
    guard let viewId = id(of: webView) else {
      completionHandler(.performDefaultHandling, nil)
      return
    }
    let space = challenge.protectionSpace
    switch space.authenticationMethod {
    case NSURLAuthenticationMethodHTTPBasic,
      NSURLAuthenticationMethodHTTPDigest,
      NSURLAuthenticationMethodNTLM,
      NSURLAuthenticationMethodNegotiate:
      let challengeId = nextAuthChallengeId()
      pendingAuthChallenges[challengeId] = PendingAuthChallenge(
        viewId: viewId, kind: "httpAuth", challenge: challenge,
        completion: completionHandler)
      emit(
        id: viewId, type: "httpAuthRequested",
        payload: [
          "challengeId": challengeId,
          "host": space.host,
          "realm": space.realm ?? "",
          "scheme": Self.schemeName(space.authenticationMethod),
          "previousFailure": challenge.previousFailureCount > 0,
        ])
    case NSURLAuthenticationMethodServerTrust:
      guard let trust = space.serverTrust else {
        completionHandler(.performDefaultHandling, nil)
        return
      }
      if trustedHostsOnce[viewId]?.remove(space.host) != nil {
        completionHandler(.useCredential, URLCredential(trust: trust))
        return
      }
      var trustError: CFError?
      if SecTrustEvaluateWithError(trust, &trustError) {
        completionHandler(.performDefaultHandling, nil)
        return
      }
      let challengeId = nextAuthChallengeId()
      pendingAuthChallenges[challengeId] = PendingAuthChallenge(
        viewId: viewId, kind: "serverTrust", challenge: challenge,
        completion: completionHandler)
      emit(
        id: viewId, type: "serverTrustRequested",
        payload: [
          "challengeId": challengeId,
          "protectedSpace": Self.protectedSpace(of: space),
          "certificateJson": Self.certificateJson(trust),
        ])
    case NSURLAuthenticationMethodClientCertificate:
      let challengeId = nextAuthChallengeId()
      pendingAuthChallenges[challengeId] = PendingAuthChallenge(
        viewId: viewId, kind: "clientCert", challenge: challenge,
        completion: completionHandler)
      emit(
        id: viewId, type: "clientCertRequested",
        payload: [
          "challengeId": challengeId,
          "protectedSpace": Self.protectedSpace(of: space),
          "certificateAuthoritiesJson": Self.authoritiesJson(
            space.distinguishedNames),
        ])
    default:
      completionHandler(.performDefaultHandling, nil)
    }
  }

  private func nextAuthChallengeId() -> String {
    authChallengeCounter += 1
    return "auth-\(authChallengeCounter)"
  }

  private static func protectedSpace(of space: URLProtectionSpace) -> String {
    let scheme = space.protocol ?? "https"
    return "\(scheme)://\(space.host):\(space.port)"
  }

  private static func schemeName(_ method: String) -> String {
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
  private static func certificateJson(_ trust: SecTrust) -> String {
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

  private static func certificateJson(_ certificate: SecCertificate) -> [String: Any] {
    [
      "subject": SecCertificateCopySubjectSummary(certificate) as String? ?? "",
      "sha256": fingerprint(certificate),
    ]
  }

  /// The certificate details an SSL error carries, when it carries a trust.
  private static func certificateJson(_ error: Error) -> String {
    let nsError = error as NSError
    if let raw = nsError.userInfo[NSURLErrorFailingURLPeerTrustErrorKey],
      CFGetTypeID(raw as CFTypeRef) == SecTrustGetTypeID()
    {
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

  private static func authoritiesJson(_ names: [Data]?) -> String {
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
  private static func clientIdentity(_ response: [String: Any]) -> SecIdentity? {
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
      return (item as! SecIdentity)
    }
    return nil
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

  /// The passkey and notification page shim.
  ///
  /// It wraps `navigator.credentials.create/get` and `Notification`, validates
  /// a request before forwarding it (FR-003), and exposes the resolve/reject
  /// hooks the native side drives when the app answers (FR-002, FR-004).
  static let passkeyShim = #"""
  (function () {
    if (window.__zuraffaPasskeyBridge) return;
    window.__zuraffaPasskeyBridge = true;

    var passkeys = {};
    var permissionRequests = {};
    var shownNotifications = {};
    var notificationObjects = {};
    var sessionPermission = 'default';

    function newId(prefix) {
      return prefix + '-' + Math.random().toString(36).slice(2) + '-' + Date.now();
    }

    function toBase64(buffer) {
      var bytes = new Uint8Array(buffer);
      var binary = '';
      for (var i = 0; i < bytes.length; i++) {
        binary += String.fromCharCode(bytes[i]);
      }
      return btoa(binary).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
    }

    function fromBase64(value) {
      var padded = String(value || '').replace(/-/g, '+').replace(/_/g, '/');
      while (padded.length % 4) padded += '=';
      var binary = atob(padded);
      var bytes = new Uint8Array(binary.length);
      for (var i = 0; i < binary.length; i++) {
        bytes[i] = binary.charCodeAt(i);
      }
      return bytes.buffer;
    }

    function encode(value) {
      if (value === null || value === undefined) return value;
      if (value instanceof ArrayBuffer) return { __buffer: toBase64(value) };
      if (ArrayBuffer.isView(value)) {
        return {
          __buffer: toBase64(
            value.buffer.slice(value.byteOffset, value.byteOffset + value.byteLength))
        };
      }
      if (Array.isArray(value)) return value.map(encode);
      if (typeof value === 'object') {
        var out = {};
        Object.keys(value).forEach(function (key) { out[key] = encode(value[key]); });
        return out;
      }
      return value;
    }

    function post(message) {
      window.webkit.messageHandlers.zuraffaPasskey.postMessage(message);
    }

    function postNotification(message) {
      window.webkit.messageHandlers.zuraffaNotifications.postMessage(message);
    }

    function ceremony(kind) {
      return function (options) {
        return new Promise(function (resolve, reject) {
          var publicKey = options && options.publicKey;
          try {
            if (!publicKey || typeof publicKey !== 'object') {
              throw new TypeError('The options are malformed');
            }
            if (!publicKey.challenge) throw new TypeError('The challenge is missing');
            if (kind === 'create' && (!publicKey.rp || !publicKey.user)) {
              throw new TypeError('The relying party or user is missing');
            }
          } catch (error) {
            reject(error);
            return;
          }
          var requestId = newId('pk');
          passkeys[requestId] = { resolve: resolve, reject: reject };
          var relyingParty =
            (publicKey.rp && publicKey.rp.id) || publicKey.rpId ||
            window.location.hostname;
          var user = kind === 'create' ? publicKey.user : null;
          post({
            kind: 'passkey',
            ceremony: kind,
            requestId: requestId,
            relyingParty: relyingParty,
            challenge: toBase64(publicKey.challenge),
            userJson: user ? JSON.stringify(encode(user)) : null,
            optionsJson: JSON.stringify(encode(publicKey))
          });
        });
      };
    }

    if (navigator.credentials) {
      var originalCreate = navigator.credentials.create
        ? navigator.credentials.create.bind(navigator.credentials) : null;
      var originalGet = navigator.credentials.get
        ? navigator.credentials.get.bind(navigator.credentials) : null;
      var createCeremony = ceremony('create');
      var getCeremony = ceremony('get');
      navigator.credentials.create = function (options) {
        if (options && options.publicKey) return createCeremony(options);
        return originalCreate
          ? originalCreate(options)
          : Promise.reject(new TypeError('Unsupported credential type'));
      };
      navigator.credentials.get = function (options) {
        if (options && options.publicKey) return getCeremony(options);
        return originalGet
          ? originalGet(options)
          : Promise.reject(new TypeError('Unsupported credential type'));
      };
    }

    window.__zuraffaPasskeyResolve = function (requestId, credentialJson) {
      var entry = passkeys[requestId];
      if (!entry) return;
      delete passkeys[requestId];
      try {
        var raw =
          typeof credentialJson === 'string'
            ? JSON.parse(credentialJson) : credentialJson;
        var response = raw.response || {};
        var credential = {
          id: raw.id || '',
          rawId: fromBase64(raw.rawId || raw.id || ''),
          type: raw.type || 'public-key',
          authenticatorAttachment: raw.authenticatorAttachment || 'platform',
          getClientExtensionResults: function () { return {}; }
        };
        if (response.attestationObject) {
          credential.response = {
            clientDataJSON: fromBase64(response.clientDataJSON || ''),
            attestationObject: fromBase64(response.attestationObject || ''),
            transports: response.transports || [],
            getTransports: function () { return response.transports || []; },
            getPublicKey: function () { return null; },
            getPublicKeyAlgorithm: function () {
              return response.publicKeyAlgorithm || -7;
            },
            getAuthenticatorData: function () {
              return fromBase64(response.authenticatorData || '');
            }
          };
        } else {
          credential.response = {
            clientDataJSON: fromBase64(response.clientDataJSON || ''),
            authenticatorData: fromBase64(response.authenticatorData || ''),
            signature: fromBase64(response.signature || ''),
            userHandle: response.userHandle
              ? fromBase64(response.userHandle) : null
          };
        }
        entry.resolve(credential);
      } catch (error) {
        entry.reject(error);
      }
    };

    window.__zuraffaPasskeyReject = function (requestId, code, message) {
      var entry = passkeys[requestId];
      if (!entry) return;
      delete passkeys[requestId];
      var name = code === 'cancelled' ? 'AbortError' : 'NotAllowedError';
      entry.reject(
        new DOMException(message || code || 'The passkey ceremony failed', name));
    };

    window.__zuraffaSeedNotificationPermission = function (status) {
      sessionPermission = status || 'default';
      if (window.Notification) window.Notification.permission = sessionPermission;
    };

    window.__zuraffaNotificationPermission = function (requestId, status) {
      var entry = permissionRequests[requestId];
      if (!entry) return;
      delete permissionRequests[requestId];
      sessionPermission = status;
      if (window.Notification) window.Notification.permission = status;
      if (typeof entry.callback === 'function') {
        try { entry.callback(status); } catch (error) {}
      }
      entry.resolve(status);
    };

    window.__zuraffaNotificationShown = function (requestId) {
      var entry = shownNotifications[requestId];
      if (!entry) return;
      delete shownNotifications[requestId];
      entry.resolve();
    };

    window.__zuraffaNotificationRejected = function (requestId, message) {
      var entry = shownNotifications[requestId];
      if (!entry) return;
      delete shownNotifications[requestId];
      delete notificationObjects[requestId];
      entry.reject(new TypeError(message || 'Permission denied'));
    };

    window.__zuraffaNotificationClick = function (notificationId) {
      var target = notificationObjects[notificationId];
      delete notificationObjects[notificationId];
      if (target) target.dispatchEvent('click');
    };

    if (window.Notification) {
      function ZuraffaNotification(title, options) {
        options = options || {};
        var self = this;
        var requestId = newId('nt');
        self.__id = requestId;
        self.__listeners = {};
        self.title = String(title);
        self.body = options.body || '';
        self.data = options.data;
        self.tag = options.tag || '';
        self.onclick = null;
        self.onclose = null;
        self.onerror = null;
        self.onshow = null;
        notificationObjects[requestId] = self;
        shownNotifications[requestId] = {
          resolve: function () { self.dispatchEvent('show'); },
          reject: function (error) { self.dispatchEvent('error'); }
        };
        postNotification({
          kind: 'show',
          requestId: requestId,
          title: self.title,
          body: self.body,
          dataJson: JSON.stringify(options.data === undefined ? null : options.data)
        });
      }
      ZuraffaNotification.prototype.close = function () {
        delete notificationObjects[this.__id];
        delete shownNotifications[this.__id];
      };
      ZuraffaNotification.prototype.addEventListener = function (type, listener) {
        (this.__listeners[type] || (this.__listeners[type] = [])).push(listener);
      };
      ZuraffaNotification.prototype.removeEventListener = function (type, listener) {
        this.__listeners[type] = (this.__listeners[type] || []).filter(
          function (item) { return item !== listener; });
      };
      ZuraffaNotification.prototype.dispatchEvent = function (type) {
        var event = { type: type, target: this };
        this.__listeners = this.__listeners || {};
        (this.__listeners[type] || []).forEach(function (listener) {
          try { listener.call(this, event); } catch (error) {}
        }, this);
        var handler = this['on' + type];
        if (typeof handler === 'function') {
          try { handler.call(this, event); } catch (error) {}
        }
        return true;
      };
      ZuraffaNotification.requestPermission = function (callback) {
        return new Promise(function (resolve, reject) {
          var requestId = newId('perm');
          permissionRequests[requestId] = {
            resolve: resolve, reject: reject, callback: callback
          };
          postNotification({ kind: 'permission', requestId: requestId });
        });
      };
      ZuraffaNotification.permission = sessionPermission;
      if (window.Notification.maxActions) {
        ZuraffaNotification.maxActions = window.Notification.maxActions;
      }
      window.Notification = ZuraffaNotification;
    }
  })();
  """#

  // MARK: - Passkeys and notifications

  /// Installs the passkey/notification page shim and its message handlers.
  private func installPasskeyShim(
    on controller: WKUserContentController, viewId: String
  ) {
    guard !passkeyViews.contains(viewId) else { return }
    controller.add(self, name: "zuraffaPasskey")
    controller.add(self, name: "zuraffaNotifications")
    controller.addUserScript(
      WKUserScript(
        source: Self.passkeyShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: true))
    passkeyViews.insert(viewId)
  }

  /// The page asked for a WebAuthn ceremony: validate it, then hand it to the app.
  private func handlePasskeyMessage(_ message: WKScriptMessage) {
    guard message.frameInfo.isMainFrame,
      let body = message.body as? [String: Any],
      let webView = message.webView,
      let viewId = id(of: webView)
    else { return }
    let requestId = body["requestId"] as? String ?? ""
    // Validation happens before any UI: a malformed request is rejected in
    // the page and never reaches the app (FR-003).
    func reject(_ reason: String) {
      guard !requestId.isEmpty else { return }
      let script =
        "window.__zuraffaPasskeyReject(\(Self.literal(requestId)), 'invalidRequest', \(Self.literal(reason)));"
      webView.evaluateJavaScript(script, completionHandler: nil)
    }
    guard body["kind"] as? String == "passkey",
      !requestId.isEmpty,
      let ceremony = body["ceremony"] as? String,
      ceremony == "create" || ceremony == "get",
      let relyingParty = body["relyingParty"] as? String,
      !relyingParty.isEmpty,
      let challenge = body["challenge"] as? String,
      !challenge.isEmpty,
      let optionsJson = body["optionsJson"] as? String,
      let optionsObject = try? JSONSerialization.jsonObject(
        with: Data(optionsJson.utf8)),
      optionsObject is [String: Any]
    else {
      reject("The passkey request is malformed")
      return
    }
    pendingPasskeys[requestId] = viewId
    emit(
      id: viewId, type: "passkeyRequested",
      payload: [
        "requestId": requestId,
        "kind": ceremony,
        "relyingParty": relyingParty,
        "challenge": challenge,
        "userJson": body["userJson"] ?? NSNull(),
        "optionsJson": optionsJson,
      ])
  }

  /// The page asked for notification permission or to show a notification.
  private func handleNotificationMessage(_ message: WKScriptMessage) {
    guard message.frameInfo.isMainFrame,
      let body = message.body as? [String: Any],
      let webView = message.webView,
      let viewId = id(of: webView),
      let requestId = body["requestId"] as? String,
      !requestId.isEmpty
    else { return }
    switch body["kind"] as? String {
    case "permission":
      // A decision already made this session is answered without the app
      // (SC-003).
      if let decided = notificationPermissions[viewId] {
        let script =
          "window.__zuraffaNotificationPermission(\(Self.literal(requestId)), \(Self.literal(decided)));"
        webView.evaluateJavaScript(script, completionHandler: nil)
        return
      }
      pendingPermissions[requestId] = viewId
      emit(
        id: viewId, type: "notificationPermissionRequested",
        payload: ["requestId": requestId])
    case "show":
      guard notificationPermissions[viewId] == "granted" else {
        let script =
          "window.__zuraffaNotificationRejected(\(Self.literal(requestId)), 'Permission denied');"
        webView.evaluateJavaScript(script, completionHandler: nil)
        return
      }
      displayNotification(
        identifier: requestId, viewId: viewId,
        title: body["title"] as? String ?? "",
        body: body["body"] as? String ?? "",
        dataJson: body["dataJson"] as? String ?? "null"
      ) { error in
        let script: String
        if let error = error {
          script =
            "window.__zuraffaNotificationRejected(\(Self.literal(requestId)), \(Self.literal(error.localizedDescription)));"
        } else {
          script =
            "window.__zuraffaNotificationShown(\(Self.literal(requestId)));"
        }
        webView.evaluateJavaScript(script, completionHandler: nil)
      }
    default:
      return
    }
  }

  /// Schedules one local notification; [completion] runs on the main queue.
  private func displayNotification(
    identifier: String, viewId: String, title: String, body: String,
    dataJson: String, completion: @escaping (Error?) -> Void
  ) {
    let center = UNUserNotificationCenter.current()
    center.requestAuthorization(options: [.alert, .sound]) { granted, error in
      if let error = error {
        DispatchQueue.main.async { completion(error) }
        return
      }
      guard granted else {
        DispatchQueue.main.async {
          completion(
            NSError(
              domain: "dev.zuraffa.webview", code: 1,
              userInfo: [
                NSLocalizedDescriptionKey: "Notifications are not authorized"
              ]))
        }
        return
      }
      let content = UNMutableNotificationContent()
      content.title = title
      content.body = body
      content.sound = .default
      content.userInfo = [
        "webViewId": viewId, "title": title, "body": body,
        "dataJson": dataJson,
      ]
      let request = UNNotificationRequest(
        identifier: identifier, content: content, trigger: nil)
      center.add(request) { error in
        DispatchQueue.main.async {
          if error == nil {
            self.notificationPayloads[identifier] = [
              "webViewId": viewId, "title": title, "body": body,
              "dataJson": dataJson,
            ]
          }
          completion(error)
        }
      }
    }
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler:
      @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    completionHandler([.banner, .sound])
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let identifier = response.notification.request.identifier
    DispatchQueue.main.async {
      if let payload = self.notificationPayloads.removeValue(
        forKey: identifier),
        let viewId = payload["webViewId"]
      {
        self.emit(
          id: viewId, type: "notificationClicked",
          payload: [
            "notificationId": identifier,
            "title": payload["title"] ?? "",
            "body": payload["body"] ?? "",
            "dataJson": payload["dataJson"] ?? "{}",
          ])
        self.webViews[viewId]?.evaluateJavaScript(
          "window.__zuraffaNotificationClick && window.__zuraffaNotificationClick(\(Self.literal(identifier)));",
          completionHandler: nil)
      }
      completionHandler()
    }
  }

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

  static let uiEventsShim = #"""
  (function () {
    function post(message) {
      try { window.webkit.messageHandlers.zuraffaUiEvents.postMessage(message); }
      catch (_) {}
    }
    function postFullscreen() {
      var active = !!(document.fullscreenElement ||
        document.webkitFullscreenElement);
      post({type: active ? 'fullscreenEntered' : 'fullscreenExited'});
    }
    document.addEventListener('fullscreenchange', postFullscreen);
    document.addEventListener('webkitfullscreenchange', postFullscreen);
    document.addEventListener('contextmenu', function (event) {
      var target = event.target || {};
      var link = target.closest ? target.closest('a[href]') : null;
      var image = target.tagName === 'IMG' ? target : null;
      var selection = window.getSelection ? String(window.getSelection()) : '';
      var editable = !!(target.isContentEditable ||
        /^(INPUT|TEXTAREA)$/.test(target.tagName || ''));
      post({
        type: 'contextMenu',
        linkUrl: link ? link.href : '',
        imageUrl: image ? image.src : '',
        selectionText: selection,
        isEditable: editable,
        pageUrl: location.href
      });
    }, true);
    setInterval(function () { post({type: 'heartbeat'}); }, 2000);
  })();
  """#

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

  /// Starts the liveness watchdog once the first view exists.
  private func startWatchdog() {
    guard watchdog == nil else { return }
    watchdog = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) {
      [weak self] _ in
      self?.checkHeartbeats()
    }
  }

  /// Reports a view whose page stopped heartbeating as unresponsive, once
  /// per stall (FR-005).
  private func checkHeartbeats() {
    let now = Date()
    for (viewId, last) in heartbeats {
      // WebKit suspends page timers while the view is hidden or offscreen, so
      // a stale heartbeat there is not evidence of an unresponsive process.
      guard let webView = webViews[viewId], webView.window != nil,
        !webView.isHidden,
        !reportedUnresponsive.contains(viewId)
      else { continue }
      if now.timeIntervalSince(last) > 15 {
        reportedUnresponsive.insert(viewId)
        emit(id: viewId, type: "processUnresponsive", payload: [:])
      }
    }
  }

  /// Compiles and installs content blocker rules (FR-012).
  private func addContentBlockerRules(
    payload: [String: Any], result: @escaping FlutterResult
  ) {
    guard let webView = view(payload, result),
      let viewId = id(of: webView),
      let rules = payload["rules"] as? [[String: Any]]
    else { return }
    let group = DispatchGroup()
    var failure: String?
    var installed: [String] = []
    guard let store = WKContentRuleListStore.default() else {
      result(["ok": false, "code": "unknown", "message": "No content rule list store"])
      return
    }
    for rule in rules {
      guard let identifier = rule["identifier"] as? String, !identifier.isEmpty,
        let triggerJson = rule["triggerJson"] as? String,
        let actionJson = rule["actionJson"] as? String
      else {
        result(Self.invalid("A content blocker rule needs an identifier and JSON"))
        return
      }
      let encoded = "[{\"trigger\": \(triggerJson), \"action\": \(actionJson)}]"
      group.enter()
      store.compileContentRuleList(
        forIdentifier: identifier, encodedContentRuleList: encoded
      ) { list, error in
        DispatchQueue.main.async {
          if let error = error {
            failure = error.localizedDescription
          } else if let list = list {
            self.contentRuleLists[identifier] = list
            installed.append(identifier)
          }
          group.leave()
        }
      }
    }
    group.notify(queue: .main) {
      if let failure = failure {
        result(["ok": false, "code": "unknown", "message": failure])
        return
      }
      let controller = webView.configuration.userContentController
      for identifier in installed {
        if let list = self.contentRuleLists[identifier] {
          controller.add(list)
        }
        self.contentRuleListIds[viewId, default: []].insert(identifier)
      }
      result(Self.ok(NSNull()))
    }
  }

  /// Removes content blocker rules from the view and the store (FR-012).
  private func removeContentBlockerRules(
    payload: [String: Any], result: @escaping FlutterResult
  ) {
    guard let webView = view(payload, result),
      let viewId = id(of: webView),
      let identifiers = payload["identifiers"] as? [String]
    else { return }
    var installed = contentRuleListIds[viewId] ?? []
    let controller = webView.configuration.userContentController
    controller.removeAllContentRuleLists()
    for identifier in identifiers {
      installed.remove(identifier)
    }
    for identifier in installed {
      if let list = contentRuleLists[identifier] {
        controller.add(list)
      }
    }
    contentRuleListIds[viewId] = installed
    guard let store = WKContentRuleListStore.default() else {
      result(["ok": false, "code": "unknown", "message": "No content rule list store"])
      return
    }
    for identifier in identifiers {
      contentRuleLists.removeValue(forKey: identifier)
      store.removeContentRuleList(forIdentifier: identifier) { _ in }
    }
    result(Self.ok(NSNull()))
  }
}


/// A [WKWebView] that accepts file drops and reports them to its owner.
final class DropWebView: WKWebView {
  var onFilesDropped: (([URL]) -> Void)?
  /// The app-defined context-menu entries, additive to the system entries.
  var contextMenuEntries: [(id: String, label: String)] = []
  var onContextMenuEntrySelected: ((String) -> Void)?

  /// Appends the app-defined entries to the menu the page opened.
  override func willOpenMenu(_ menu: NSMenu, with event: NSEvent) {
    super.willOpenMenu(menu, with: event)
    menu.items.removeAll { $0.target === self }
    for entry in contextMenuEntries {
      let item = NSMenuItem(
        title: entry.label, action: #selector(pickContextMenuEntry(_:)),
        keyEquivalent: "")
      item.target = self
      item.representedObject = entry.id
      menu.addItem(item)
    }
  }

  @objc private func pickContextMenuEntry(_ sender: NSMenuItem) {
    guard let id = sender.representedObject as? String else { return }
    onContextMenuEntrySelected?(id)
  }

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

  func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol)? {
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


extension WebViewHost: ASWebAuthenticationPresentationContextProviding {
  public func presentationAnchor(for session: ASWebAuthenticationSession)
    -> ASPresentationAnchor
  {
    NSApplication.shared.keyWindow ?? NSApplication.shared.windows.first ?? NSWindow()
  }
}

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
  private var pending: ((Result<UInt16, Error>) -> Void)?

  private static let maxHeaderBytes = 16 * 1024
  private static let readTimeout = DispatchTimeInterval.seconds(10)
  private static let chunkBytes = 64 * 1024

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

  func stop() {
    listener?.cancel()
    listener = nil
    settle(.failure(NWError.posix(.ECANCELED)))
    queue.async { [weak self] in
      guard let self = self else { return }
      self.timeouts.values.forEach { $0.cancel() }
      self.timeouts.removeAll()
      self.connections.forEach { $0.cancel() }
      self.connections.removeAll()
    }
  }

  deinit { stop() }

  private func settle(_ outcome: Result<UInt16, Error>) {
    guard let completion = pending else { return }
    pending = nil
    completion(outcome)
  }

  private func accept(_ connection: NWConnection) {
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
    receive(on: connection, buffer: Data())
  }

  private func drop(_ connection: NWConnection) {
    timeouts.removeValue(forKey: ObjectIdentifier(connection))?.cancel()
    connections.removeAll { $0 === connection }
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

// MARK: - UI delegate surface (spec 006)

extension WebViewHost {
  // MARK: JavaScript dialogs (FR-001)

  func webView(
    _ webView: WKWebView,
    runJavaScriptAlertPanelWithMessage message: String,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping () -> Void
  ) {
    enqueueDialog(
      webView, kind: "alert", message: message, defaultText: ""
    ) { _, _ in completionHandler() }
  }

  func webView(
    _ webView: WKWebView,
    runJavaScriptConfirmPanelWithMessage message: String,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping (Bool) -> Void
  ) {
    enqueueDialog(
      webView, kind: "confirm", message: message, defaultText: ""
    ) { accepted, _ in completionHandler(accepted) }
  }

  func webView(
    _ webView: WKWebView,
    runJavaScriptTextInputPanelWithPrompt prompt: String,
    defaultText: String?,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping (String?) -> Void
  ) {
    enqueueDialog(
      webView, kind: "prompt", message: prompt, defaultText: defaultText ?? ""
    ) { accepted, text in completionHandler(accepted ? text : nil) }
  }

  /// Registers one dialog and tells the app. The documented default (dismiss)
  /// is applied by the Dart adapter when the app does not answer.
  private func enqueueDialog(
    _ webView: WKWebView,
    kind: String,
    message: String,
    defaultText: String,
    answer: @escaping (Bool, String?) -> Void
  ) {
    guard let viewId = id(of: webView) else {
      answer(false, nil)
      return
    }
    nextRequestId += 1
    let requestId = "dialog-\(nextRequestId)"
    pendingDialogs[requestId] = answer
    dialogViews[requestId] = viewId
    emit(
      id: viewId, type: "javaScriptDialog",
      payload: [
        "requestId": requestId, "dialogKind": kind,
        "message": message, "defaultText": defaultText,
      ])
  }

  // MARK: New windows (FR-007)

  func webView(
    _ webView: WKWebView,
    createWebViewWith configuration: WKWebViewConfiguration,
    for navigationAction: WKNavigationAction,
    windowFeatures: WKWindowFeatures
  ) -> WKWebView? {
    guard let viewId = id(of: webView),
      let url = navigationAction.request.url
    else { return nil }
    nextRequestId += 1
    let requestId = "window-\(nextRequestId)"
    pendingWindows[requestId] = (viewId, url)
    emit(
      id: viewId, type: "windowRequested",
      payload: [
        "requestId": requestId,
        "targetUrl": url.absoluteString,
        "windowFeaturesJson": Self.windowFeaturesJson(windowFeatures),
      ])
    // The host opens nothing by itself: an allowed window loads in the
    // requesting view (the documented fallback).
    return nil
  }

  private static func windowFeaturesJson(_ features: WKWindowFeatures) -> String {
    var map: [String: Any] = [:]
    if let value = features.x { map["x"] = value }
    if let value = features.y { map["y"] = value }
    if let value = features.width { map["width"] = value }
    if let value = features.height { map["height"] = value }
    if let value = features.menuBarVisibility { map["menuBarVisibility"] = value }
    if let value = features.statusBarVisibility {
      map["statusBarVisibility"] = value
    }
    if let value = features.toolbarsVisibility {
      map["toolbarsVisibility"] = value
    }
    if let value = features.allowsResizing { map["allowsResizing"] = value }
    guard let data = try? JSONSerialization.data(withJSONObject: map),
      let text = String(data: data, encoding: .utf8)
    else { return "{}" }
    return text
  }

  // MARK: File chooser (FR-008)

  func webView(
    _ webView: WKWebView,
    runOpenPanelWith parameters: WKOpenPanelParameters,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping ([URL]?) -> Void
  ) {
    guard let viewId = id(of: webView) else {
      completionHandler(nil)
      return
    }
    nextRequestId += 1
    let requestId = "fileChooser-\(nextRequestId)"
    pendingFileChoosers[requestId] = completionHandler
    fileChooserViews[requestId] = viewId
    let acceptTypes: [String] = []
    let acceptTypesJson =
      (try? JSONSerialization.data(withJSONObject: acceptTypes))
      .flatMap { String(data: $0, encoding: .utf8) } ?? "[]"
    emit(
      id: viewId, type: "fileChooserRequested",
      payload: [
        "requestId": requestId,
        "acceptTypesJson": acceptTypesJson,
        "allowsMultiple": parameters.allowsMultipleSelection,
      ])
  }

  // MARK: Permission requests (FR-006)

  /// Asks the app before the page gets camera or microphone access.
  ///
  /// Geolocation has no WKUIDelegate hook on macOS: WebKit defers to the
  /// platform's own permission UI, which is the spec's documented assumption
  /// when the app does not answer. Notification permission is served by the
  /// notification shim (spec 011).
  func webView(
    _ webView: WKWebView,
    requestMediaCapturePermissionFor origin: WKSecurityOrigin,
    initiatedByFrame frame: WKFrameInfo,
    type: WKMediaCaptureType,
    decisionHandler: @escaping (WKPermissionDecision) -> Void
  ) {
    guard let viewId = id(of: webView) else {
      decisionHandler(.prompt)
      return
    }
    nextRequestId += 1
    let requestId = "permission-\(nextRequestId)"
    pendingPermissionDecisions[requestId] = decisionHandler
    permissionDecisionViews[requestId] = viewId
    let resource: String
    switch type {
    case .camera: resource = "camera"
    case .microphone: resource = "microphone"
    case .cameraAndMicrophone: resource = "cameraAndMicrophone"
    @unknown default: resource = "unknown"
    }
    let port = origin.port
    let originText =
      "\(origin.protocol)://\(origin.host)\(port > 0 ? ":\(port)" : "")"
    emit(
      id: viewId, type: "permissionRequested",
      payload: [
        "requestId": requestId, "resource": resource, "origin": originText,
      ])
  }

  // MARK: Downloads (FR-010)

  func webView(
    _ webView: WKWebView,
    navigationAction: WKNavigationAction,
    didBecome download: WKDownload
  ) {
    beginDownload(download, in: webView)
  }

  func webView(
    _ webView: WKWebView,
    navigationResponse: WKNavigationResponse,
    didBecome download: WKDownload
  ) {
    beginDownload(download, in: webView)
  }

  private func beginDownload(_ download: WKDownload, in webView: WKWebView) {
    guard let viewId = id(of: webView) else {
      download.cancel(nil)
      return
    }
    nextRequestId += 1
    let requestId = "download-\(nextRequestId)"
    download.delegate = self
    downloadRequestIds[ObjectIdentifier(download)] = requestId
    downloadViews[requestId] = viewId
    let info = lastResponseInfo[viewId]
    emit(
      id: viewId, type: "downloadRequested",
      payload: [
        "requestId": requestId,
        "url": info?.2 ?? "",
        "mimeType": info?.0 ?? "",
        "filename": info?.1 ?? "",
        "disposition": "attachment",
      ])
    downloadObservers[requestId] = download.progress.observe(
      \.completedUnitCount, options: [.new]
    ) { [weak self] progress, _ in
      guard let self, let viewId = self.downloadViews[requestId] else { return }
      self.emit(
        id: viewId, type: "downloadProgress",
        payload: [
          "downloadId": requestId,
          "receivedBytes": progress.completedUnitCount,
          "totalBytes": progress.totalUnitCount,
          "done": progress.isFinished,
        ])
    }
  }

  func download(
    _ download: WKDownload,
    decideDestinationUsing response: URLResponse,
    suggestedFilename: String,
    completionHandler: @escaping (URL?) -> Void
  ) {
    guard let requestId = downloadRequestIds[ObjectIdentifier(download)]
    else {
      completionHandler(nil)
      return
    }
    if let allow = downloadAnswers.removeValue(forKey: requestId) {
      let requested = downloadDestinations.removeValue(forKey: requestId)
      guard allow else {
        completionHandler(nil)
        return
      }
      let destination = requested ?? Self.downloadsDirectory()
      completionHandler(
        destination.hasDirectoryPath
          ? destination.appendingPathComponent(suggestedFilename)
          : destination)
      return
    }
    pendingDownloads[requestId] = (suggestedFilename, completionHandler)
  }

  func downloadDidFinish(_ download: WKDownload) {
    finishDownload(download)
  }

  func download(
    _ download: WKDownload, didFailWithError error: Error,
    resumeData: Data?
  ) {
    finishDownload(download)
  }

  private func finishDownload(_ download: WKDownload) {
    guard let requestId = downloadRequestIds.removeValue(
      forKey: ObjectIdentifier(download))
    else { return }
    downloadObservers.removeValue(forKey: requestId)?.invalidate()
    downloadViews.removeValue(forKey: requestId)
    pendingDownloads.removeValue(forKey: requestId)
    downloadAnswers.removeValue(forKey: requestId)
    downloadDestinations.removeValue(forKey: requestId)
  }

  private static func downloadsDirectory() -> URL {
    FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask)[0]
  }
}
