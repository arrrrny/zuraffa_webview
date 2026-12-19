import AuthenticationServices
import CryptoKit
import Flutter
import Network
import Security
import UIKit
import UniformTypeIdentifiers
import UserNotifications
import WebKit

/// Registers the `dev.zuraffa.webview/ios` channel.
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
      name: "dev.zuraffa.webview/ios",
      binaryMessenger: registrar.messenger())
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

/// Owns the live `WKWebView` instances of the iOS adapter.
///
/// Views are created headless so automation works without any UI; embedding is a
/// presentation concern. Every failure crosses the channel as a typed envelope.
final class WebViewHost: NSObject, WKNavigationDelegate, WKScriptMessageHandler,
  WKUIDelegate, WKDownloadDelegate, UNUserNotificationCenterDelegate,
  UIDropInteractionDelegate
{
  private let channel: FlutterMethodChannel
  private var webViews: [String: WKWebView] = [:]
  /// What each view has in effect and the report of its last apply.
  private var effectiveSettings: [String: [String: Any]] = [:]
  private var settingsReports: [String: [String: Any]] = [:]
  /// The app-defined context-menu entries of each view.
  private var contextMenuEntries: [String: [(id: String, label: String)]] = [:]
  private var progressObservers: [String: NSKeyValueObservation] = [:]
  private var nextId = 0
  private var userScripts: [String: [String: WKUserScript]] = [:]
  private var bridgeEnabledViews: Set<String> = []
  private var dataStores: [String: WKWebsiteDataStore] = [:]
  /// Request id sequence for UI delegate events.
  private var nextRequestId = 0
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
  /// Downloads waiting for the app: request id -> (filename, completion).
  private var pendingDownloads: [String: (String, (URL?) -> Void)] = [:]
  /// Answers that arrived before the download delegate asked for a destination.
  private var downloadAnswers: [String: Bool] = [:]
  private var downloadDestinations: [String: URL] = [:]
  /// The request id of each live download object.
  private var downloadRequestIds: [ObjectIdentifier: String] = [:]
  private var downloadViews: [String: String] = [:]
  private var downloadObservers: [String: NSKeyValueObservation] = [:]
  /// The last navigation response of each view: MIME type, filename, URL.
  private var lastResponseInfo: [String: (String, String, String)] = [:]
  /// Compiled content blocker lists by identifier.
  private var contentRuleLists: [String: WKContentRuleList] = [:]
  /// The content blocker identifiers installed on each view.
  private var contentRuleListIds: [String: Set<String>] = [:]
  /// Authentication challenges held for the app's answer, by challenge id.
  private var pendingAuthChallenges: [String: PendingAuthChallenge] = [:]
  private var authChallengeCounter = 0
  /// The active web-authentication session, if any.
  private var webAuthSession: ASWebAuthenticationSession?
  /// Live web-message channels by view.
  private var messageChannels: [String: Set<String>] = [:]
  private var nextChannelId = 0
  /// Views whose `zuraffaWebview` message handler is installed.
  private var messageHandlerViews: Set<String> = []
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
  /// The app's notification-center delegate, chained instead of replaced.
  private weak var previousNotificationDelegate:
    UNUserNotificationCenterDelegate?
  /// Files dropped on each view, drained by `takeDroppedFiles`.
  private var droppedFiles: [String: [URL]] = [:]

  /// The proxy configuration last applied through the process-wide WebKit API.
  private var proxySettings: [String: Any] = [:]
  /// Stored auth credentials keyed `realm@host`.
  private var credentialStore: [String: [String: String]] = [:]
  /// The localhost static-file server, while one is running.
  private var localhostServer: LocalhostServer?
  /// The categories the tracing collector filters on.
  private var tracingCategories: [String] = []
  /// Where collected trace entries go: `console`, a file path, or the channel.
  private var tracingDestination: String?
  private var tracingActive = false
  /// The defaults key holding the stored credential keys.
  private static let credentialKeysDefaultsKey =
    "zuraffa_webview_credential_keys"
  /// The Keychain service every credential item is filed under.
  private static let credentialKeychainService =
    "dev.zuraffa.webview.credentials"

  /// One authentication challenge held for the app's answer.
  private struct PendingAuthChallenge {
    let viewId: String
    let kind: String
    let challenge: URLAuthenticationChallenge
    let completion: (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
  }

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
    applyProxy(to: store)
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
      // messageHandlerViews is the per-view "shim installed" flag: a
      // channel-only view (bridge off) must keep its shim too.
      if messageHandlerViews.contains(viewId) {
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
      result(Self.ok(NSNull()))
    case "readWebHistory":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.history(webView)))
    case "reloadFromOrigin":
      guard let webView = view(payload, result) else { return }
      webView.reloadFromOrigin()
      result(Self.ok(NSNull()))
    case "readPageInfo":
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.pageInfo(webView)))
    case "readEffectiveSettings":
      guard let id = payload["webViewId"] as? String, webViews[id] != nil else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      result(Self.ok([
        "settings": effectiveSettings[id] ?? [:],
        "report": settingsReports[id] ?? Self.emptySettingsReport("ios"),
      ]))
    case "setContextMenuEntries":
      guard view(payload, result) != nil,
        let id = payload["webViewId"] as? String
      else { return }
      contextMenuEntries[id] = (payload["entries"] as? [[String: Any]] ?? [])
        .compactMap { entry -> (id: String, label: String)? in
          guard let entryId = entry["id"] as? String,
            let label = entry["label"] as? String
          else { return nil }
          return (id: entryId, label: label)
        }
      result(Self.ok(NSNull()))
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
    case "setPullToRefresh":
      guard let id = payload["webViewId"] as? String, let webView = webViews[id]
      else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      let enabled = payload["enabled"] as? Bool ?? false
      if enabled {
        pullToRefreshViews.insert(id)
      } else {
        pullToRefreshViews.remove(id)
      }
      webView.evaluateJavaScript(
        "window.__zuraffaPullToRefresh && window.__zuraffaPullToRefresh.set(\(enabled));"
      ) { _, _ in
        result(Self.ok(NSNull()))
      }
    case "respondToJavaScriptDialog":
      guard let requestId = payload["requestId"] as? String,
        let answer = pendingDialogs.removeValue(forKey: requestId)
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown dialog request",
        ])
        return
      }
      dialogViews.removeValue(forKey: requestId)
      answer(payload["accepted"] as? Bool ?? false, payload["text"] as? String)
      result(Self.ok(NSNull()))
    case "respondToPermission":
      guard let requestId = payload["requestId"] as? String,
        let decision = pendingPermissionDecisions.removeValue(forKey: requestId)
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown permission request",
        ])
        return
      }
      permissionDecisionViews.removeValue(forKey: requestId)
      decision((payload["granted"] as? Bool ?? false) ? .grant : .deny)
      result(Self.ok(NSNull()))
    case "respondToWindow":
      guard let requestId = payload["requestId"] as? String,
        let pending = pendingWindows.removeValue(forKey: requestId)
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown window request",
        ])
        return
      }
      if payload["allow"] as? Bool == true, let webView = webViews[pending.0] {
        webView.load(URLRequest(url: pending.1))
      }
      result(Self.ok(NSNull()))
    case "respondToFileChooser":
      guard let requestId = payload["requestId"] as? String,
        let answer = pendingFileChoosers.removeValue(forKey: requestId)
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown file chooser request",
        ])
        return
      }
      fileChooserViews.removeValue(forKey: requestId)
      let paths = payload["paths"] as? [String] ?? []
      answer(paths.isEmpty ? nil : paths.map { URL(fileURLWithPath: $0) })
      result(Self.ok(NSNull()))
    case "respondToDownload":
      guard let requestId = payload["requestId"] as? String else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown download request",
        ])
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
            Self.downloadDestination(
              requested, suggestedFilename: suggestedFilename))
        } else {
          answer(
            Self.downloadsDirectory()
              .appendingPathComponent(suggestedFilename))
        }
      } else {
        downloadAnswers[requestId] = allow
        if let requested = requested {
          downloadDestinations[requestId] = requested
        }
      }
      result(Self.ok(NSNull()))
    case "addContentBlockerRules":
      addContentBlockerRules(payload: payload, result: result)
    case "removeContentBlockerRules":
      removeContentBlockerRules(payload: payload, result: result)
    case "respondToAuthChallenge":
      guard let viewId = payload["webViewId"] as? String,
        let challengeId = payload["challengeId"] as? String,
        let response = payload["response"] as? [String: Any]
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "A view, challenge and response are required",
        ])
        return
      }
      guard webViews[viewId] != nil else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      if let pending = pendingAuthChallenges[challengeId] {
        guard pending.viewId == viewId else {
          result([
            "ok": false, "code": "invalidRequest",
            "message": "The challenge belongs to another WebView",
          ])
          return
        }
        let status = response["status"] as? String ?? ""
        let answered = answer(pending, status: status, response: response)
        pendingAuthChallenges.removeValue(forKey: challengeId)
        result(
          answered
            ? Self.ok(NSNull())
            : [
              "ok": false, "code": "invalidRequest",
              "message":
                "The response did not answer the \(pending.kind) challenge",
            ])
        return
      }
      result([
        "ok": false, "code": "staleChallenge",
        "message": "The challenge is stale or already answered",
      ])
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
        guard let image = image, let png = image.pngData() else {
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
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      guard let channelId = payload["channelId"] as? String,
        let dataJson = payload["dataJson"] as? String
      else {
        result(Self.invalid("Missing channel or data"))
        return
      }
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
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      guard let channelId = payload["channelId"] as? String else {
        result(Self.invalid("Missing channel"))
        return
      }
      messageChannels[viewId]?.remove(channelId)
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.channelClosed', \
        {detail: {channelId: \(Self.literal(channelId))}}));
        """
      webView.evaluateJavaScript(script) { _, _ in
        result(Self.ok(NSNull()))
      }
    case "startWebAuthSession":
      guard let urlString = payload["url"] as? String,
        let callbackScheme = payload["callbackScheme"] as? String,
        let url = URL(string: urlString)
      else {
        result(
          Self.invalid("The session needs an http(s) URL and callback scheme"))
        return
      }
      let session = ASWebAuthenticationSession(
        url: url, callbackURLScheme: callbackScheme
      ) { [weak self] callbackURL, error in
        self?.webAuthSession = nil
        if let error = error {
          if (error as NSError).code
            == ASWebAuthenticationSessionError.canceledLogin.rawValue
          {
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
      if !session.start() {
        webAuthSession = nil
        result(
          Self.ok([
            "cancelled": false,
            "errorMessage": "The authentication session could not start",
          ]))
      }
    case "printPage":
      guard let webView = view(payload, result) else { return }
      guard let jobName = payload["jobName"] as? String, !jobName.isEmpty else {
        result(Self.invalid("Missing job name"))
        return
      }
      guard let window = Self.keyWindow() else {
        result([
          "ok": false, "code": "printUnavailable",
          "message": "No window to present the print dialog",
        ])
        return
      }
      let info = UIPrintInfo.printInfo()
      info.jobName = jobName
      info.outputType = .general
      let printer = UIPrintInteractionController.shared
      printer.printInfo = info
      printer.printFormatter = webView.viewPrintFormatter()
      let jobId = "print-\(UUID().uuidString)"
      let webViewId = self.id(of: webView) ?? ""
      let completion: UIPrintInteractionController.CompletionHandler = {
        _, completed, error in
        if completed {
          self.emit(
            id: webViewId, type: "printJobStateChanged",
            payload: ["jobId": jobId, "state": "completed"])
          result(Self.ok(["id": jobId, "name": jobName, "state": "completed"]))
        } else {
          let failure: [String: Any] = [
            "state": "failed", "code": "printFailed",
            "message": error?.localizedDescription ?? "The print operation failed",
          ]
          self.emit(
            id: webViewId, type: "printJobStateChanged",
            payload: ["jobId": jobId, "state": failure])
          result(Self.ok(["id": jobId, "name": jobName, "state": failure]))
        }
      }
      if !printer.present(
        from: window.bounds, in: window, animated: true,
        completionHandler: completion)
      {
        result([
          "ok": false, "code": "printUnavailable",
          "message": "The print dialog could not be presented",
        ])
      }
    case "createPdf":
      guard let webView = view(payload, result) else { return }
      let options = Self.jsonMap(payload["optionsJson"])
      let configuration = WKPDFConfiguration()
      if #available(iOS 17.0, *) {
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
    case "insertText":
      guard let webView = view(payload, result) else { return }
      guard let text = payload["text"] as? String else {
        result(Self.invalid("Missing text"))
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
    case "setProxy":
      guard let host = payload["host"] as? String,
        let port = payload["port"] as? Int
      else {
        proxySettings = [:]
        applyProxy(nil)
        result(Self.ok(["bypassList": [String]()]))
        return
      }
      var settings: [String: Any] = ["host": host, "port": port]
      if let username = payload["username"] as? String {
        settings["username"] = username
      }
      if let password = payload["password"] as? String {
        settings["password"] = password
      }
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
        port > 0,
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
      // WebKit files a registration under its origin, not its scope: a scope
      // URL is therefore matched on scheme://host[:port].
      var origin: String?
      if let url = URL(string: scope), let scheme = url.scheme,
        let host = url.host
      {
        var value = "\(scheme)://\(host)"
        if let port = url.port { value += ":\(port)" }
        origin = value
      }
      let store = WKWebsiteDataStore.default()
      store.fetchDataRecords(ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]) {
        records in
        let matches: (WKWebsiteDataRecord) -> Bool = { record in
          guard let origin = origin else { return record.displayName == scope }
          return record.displayName.caseInsensitiveCompare(origin) == .orderedSame
        }
        let matching = records.filter(matches)
        let remaining = records.filter { !matches($0) }
        // Dart decodes the remaining workers as a list, never a map.
        let reply = {
          result(
            Self.ok(
              remaining.map {
                [
                  "scope": $0.displayName, "state": "registered",
                  "origin": $0.displayName,
                ]
              }))
        }
        if matching.isEmpty {
          reply()
        } else {
          store.removeData(
            ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations], for: matching,
            completionHandler: reply)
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
    case "takeDroppedFiles":
      guard let id = payload["webViewId"] as? String else {
        result(Self.invalid("Missing webViewId"))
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

  private func createView(payload: [String: Any], result: @escaping FlutterResult) {
    let id = "ios-\(nextId)"
    nextId += 1
    let configuration = WKWebViewConfiguration()
    configuration.websiteDataStore = dataStore(
      for: payload["profileId"] as? String ?? "default")
    let settingsData = Data((payload["settingsJson"] as? String ?? "{}").utf8)
    let settings =
      (try? JSONSerialization.jsonObject(with: settingsData)) as? [String: Any] ?? [:]
    var applied: [String] = []
    if settings["bridgeEnabled"] as? Bool == true {
      applied.append("bridgeEnabled")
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
      on: configuration.userContentController, viewId: id)
    let webView = WKWebView(frame: .zero, configuration: configuration)
    webView.navigationDelegate = self
    webView.uiDelegate = self
    webView.addInteraction(UIDropInteraction(delegate: self))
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
      webView.load(URLRequest(url: url))
    }
    let effective = settings.filter { applied.contains($0.key) }
    effectiveSettings[id] = effective
    settingsReports[id] = Self.settingsReport(
      platform: "ios", requested: settings, applied: applied,
      ignored: [], effective: effective)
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
    progressObservers.removeValue(forKey: id)?.invalidate()
    userScripts.removeValue(forKey: id)
    bridgeEnabledViews.remove(id)
    effectiveSettings.removeValue(forKey: id)
    settingsReports.removeValue(forKey: id)
    contextMenuEntries.removeValue(forKey: id)
    messageChannels.removeValue(forKey: id)
    messageHandlerViews.remove(id)
    // Every pending request holds a completion owned by this view: clear
    // them so a disposed view does not leak them for the process lifetime.
    for requestId in dialogViews.filter({ $0.value == id }).map({ $0.key }) {
      dialogViews.removeValue(forKey: requestId)
      pendingDialogs.removeValue(forKey: requestId)
    }
    for requestId in permissionDecisionViews
      .filter({ $0.value == id }).map({ $0.key }) {
      permissionDecisionViews.removeValue(forKey: requestId)
      pendingPermissionDecisions.removeValue(forKey: requestId)
    }
    for requestId in fileChooserViews
      .filter({ $0.value == id }).map({ $0.key }) {
      fileChooserViews.removeValue(forKey: requestId)
      pendingFileChoosers.removeValue(forKey: requestId)
    }
    for requestId in pendingWindows
      .filter({ $0.value.0 == id }).map({ $0.key }) {
      pendingWindows.removeValue(forKey: requestId)
    }
    for requestId in downloadViews.filter({ $0.value == id }).map({ $0.key }) {
      downloadViews.removeValue(forKey: requestId)
      downloadObservers.removeValue(forKey: requestId)?.invalidate()
      pendingDownloads.removeValue(forKey: requestId)
      downloadAnswers.removeValue(forKey: requestId)
      downloadDestinations.removeValue(forKey: requestId)
    }
    for challengeId in pendingAuthChallenges
      .filter({ $0.value.viewId == id }).map({ $0.key }) {
      pendingAuthChallenges.removeValue(forKey: challengeId)
    }
    passkeyViews.remove(id)
    notificationPermissions.removeValue(forKey: id)
    for key in notificationPayloads.filter({ $0.value["webViewId"] == id }).keys {
      notificationPayloads.removeValue(forKey: key)
    }
    for requestId in pendingPasskeys.filter({ $0.value == id }).map({ $0.key }) {
      pendingPasskeys.removeValue(forKey: requestId)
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

  private static func emptySettingsReport(_ platform: String) -> [String: Any] {
    [
      "platform": platform, "applied": [String](),
      "unsupported": [String](), "ignored": [String](),
      "conflicts": [String](), "effectiveJson": "{}",
    ]
  }

  /// The report of one apply: what was honored, what the platform cannot
  /// honor, and what is creation-only.
  private static func settingsReport(
    platform: String, requested: [String: Any], applied: [String],
    ignored: [String], effective: [String: Any]
  ) -> [String: Any] {
    let data =
      (try? JSONSerialization.data(
        withJSONObject: effective, options: [.sortedKeys]))
      ?? Data("{}".utf8)
    return [
      "platform": platform,
      "applied": Array(Set(applied)).sorted(),
      "unsupported": requested.keys.sorted().filter {
        !applied.contains($0) && !ignored.contains($0)
      },
      "ignored": ignored.sorted(),
      "conflicts": [String](),
      "effectiveJson": String(data: data, encoding: .utf8) ?? "{}",
    ]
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
        if (typeof channelId === 'function') {
          window.addEventListener('zuraffaWebview.message', function (event) {
            channelId(event.detail);
          });
          return;
        }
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

  func userContentController(
    _ userContentController: WKUserContentController,
    didReceive message: WKScriptMessage
  ) {
    switch message.name {
    case "zuraffaPasskey":
      handlePasskeyMessage(message)
      return
    case "zuraffaNotifications":
      handleNotificationMessage(message)
      return
    default:
      break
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

  func create(
    withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
  ) -> FlutterPlatformView {
    let params = args as? [String: Any] ?? [:]
    let webViewId = params["webViewId"] as? String ?? ""
    let webView = host.webView(for: webViewId) ?? WKWebView(frame: frame)
    return WebViewPlatformView(webView: webView)
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }
}


/// Adapts a [WKWebView] to the Flutter platform-view protocol.
final class WebViewPlatformView: NSObject, FlutterPlatformView {
  init(webView: WKWebView) {
    self.webView = webView
    super.init()
  }

  private let webView: WKWebView

  func view() -> UIView { webView }

}

// MARK: - Mobile parity: navigation, storage, filtering, interactive delegates

extension WebViewHost {
  // MARK: Navigation and page info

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
      // Before the first load there is no current item: an empty history is
      // currentIndex -1, not a fabricated 0.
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
  static func pageInfo(_ webView: WKWebView) -> [String: Any] {
    [
      "url": webView.url?.absoluteString ?? NSNull(),
      "originalUrl": webView.url?.absoluteString ?? NSNull(),
      "title": webView.title ?? NSNull(),
      "progress": webView.estimatedProgress,
      "isLoading": webView.isLoading,
      "hasOnlySecureContent": webView.hasOnlySecureContent,
    ]
  }

  // MARK: Storage origins

  /// The `scheme://host[:port]` origin of the view's current page.
  func origin(of webView: WKWebView) -> String? {
    guard let url = webView.url, let scheme = url.scheme, let host = url.host else {
      return nil
    }
    let port = url.port.map { ":\($0)" } ?? ""
    return "\(scheme)://\(host)\(port)"
  }

  /// The JS storage object of [area].
  static func storageObject(_ area: String) -> String {
    area == "session" ? "sessionStorage" : "localStorage"
  }

  /// The origin WebKit attributes a storage record to.
  static func storageOrigin(_ record: WKWebsiteDataRecord) -> String {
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
          "message":
            "Session storage is only readable from the view's current origin",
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
      // Break the delegate -> closure -> delegate cycle once settled.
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
    // A load that never settles would leak the page and hang the Dart future.
    DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
      guard !settled else { return }
      page.stopLoading()
      page.navigationDelegate = nil
      delegate = nil
      settle(nil, "Timed out loading \(origin)")
    }
  }

  /// Deletes [area] of [origin] (every area when null) from the profile.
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
          "message":
            "Session storage is only deletable from the view's current origin",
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
  func deleteAllStorage(webView: WKWebView, result: @escaping FlutterResult) {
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

  // MARK: Content blockers

  func addContentBlockerRules(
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
      result([
        "ok": false, "code": "unknown",
        "message": "No content rule list store",
      ])
      return
    }
    for rule in rules {
      guard let identifier = rule["identifier"] as? String, !identifier.isEmpty,
        let triggerJson = rule["triggerJson"] as? String,
        let actionJson = rule["actionJson"] as? String
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "A content blocker rule needs an identifier and JSON",
        ])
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

  /// Removes content blocker rules from the view and the store.
  func removeContentBlockerRules(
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
      result([
        "ok": false, "code": "unknown",
        "message": "No content rule list store",
      ])
      return
    }
    for identifier in identifiers {
      contentRuleLists.removeValue(forKey: identifier)
      store.removeContentRuleList(forIdentifier: identifier) { _ in }
    }
    result(Self.ok(NSNull()))
  }

  // MARK: Authentication challenges

  func nextAuthChallengeId() -> String {
    authChallengeCounter += 1
    return "auth-\(authChallengeCounter)"
  }

  /// Answers one held authentication challenge. Returns whether the response
  /// was applied; the challenge is answered either way, never left held.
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

  static func fingerprint(_ certificate: SecCertificate) -> String {
    let der = SecCertificateCopyData(certificate) as Data
    return SHA256.hash(data: der).map { String(format: "%02x", $0) }.joined()
  }

  static func authoritiesJson(_ names: [Data]?) -> String {
    jsonString((names ?? []).map { $0.base64EncodedString() })
  }

  static func jsonString(_ object: Any) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: object),
      let text = String(data: data, encoding: .utf8)
    else { return "{}" }
    return text
  }

  // MARK: Downloads

  func beginDownload(_ download: WKDownload, in webView: WKWebView) {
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

  func finishDownload(_ download: WKDownload) {
    guard let requestId = downloadRequestIds.removeValue(
      forKey: ObjectIdentifier(download))
    else { return }
    downloadObservers.removeValue(forKey: requestId)?.invalidate()
    downloadViews.removeValue(forKey: requestId)
    pendingDownloads.removeValue(forKey: requestId)
    downloadAnswers.removeValue(forKey: requestId)
    downloadDestinations.removeValue(forKey: requestId)
  }

  static func downloadsDirectory() -> URL {
    // `.downloadsDirectory` is not served on iOS: downloads live under the
    // app's Documents container.
    FileManager.default.urls(
      for: .documentDirectory, in: .userDomainMask
    )[0].appendingPathComponent("Downloads", isDirectory: true)
  }

  /// The file to write: [requested] itself when it is a file, or
  /// `requested/<suggestedFilename>` when it is a directory.
  ///
  /// `URL.hasDirectoryPath` is lexical, so an existing directory without a
  /// trailing slash would be mistaken for a file; the resource value stats
  /// the path instead.
  static func downloadDestination(
    _ requested: URL, suggestedFilename: String
  ) -> URL {
    let values = try? requested.resourceValues(forKeys: [.isDirectoryKey])
    let isDirectory = values?.isDirectory ?? false
    return isDirectory
      ? requested.appendingPathComponent(suggestedFilename)
      : requested
  }
}

// MARK: - Web-auth, printing, PDF, find and message channels

extension WebViewHost {
  /// A typed invalid-request answer.
  static func invalid(_ message: String) -> [String: Any] {
    ["ok": false, "code": "invalidRequest", "message": message]
  }

  /// A JS string literal: JSON quoting is valid JavaScript.
  static func literal(_ value: String) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: [value]),
      let array = String(data: data, encoding: .utf8)
    else { return "\"\"" }
    return String(array.dropFirst().dropLast())
  }

  /// Parses a JSON object payload, or `nil` when it is absent or malformed.
  static func jsonMap(_ raw: Any?) -> [String: Any]? {
    guard let text = raw as? String, let data = text.data(using: .utf8),
      let map = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
    else { return nil }
    return map
  }

  /// The `@page` style applied while a PDF is generated.
  static func pageStyle(_ options: [String: Any]?) -> String {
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
  static func pdfPageCount(_ data: Data) -> Int {
    guard let text = String(data: data, encoding: .isoLatin1),
      let pattern = try? NSRegularExpression(pattern: "/Type\\s*/Page[^s]")
    else { return 1 }
    return max(
      1,
      pattern.numberOfMatches(
        in: text, range: NSRange(text.startIndex..., in: text)))
  }

  /// Runs one find-session step in the page and returns its state.
  func runFind(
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

  /// Installs the page shim and the script message handler of [viewId].
  func ensureMessageHandler(
    on controller: WKUserContentController, viewId: String
  ) {
    guard !messageHandlerViews.contains(viewId) else { return }
    controller.add(self, name: "zuraffaWebview")
    controller.addUserScript(
      WKUserScript(
        source: Self.bridgeShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: true))
    controller.addUserScript(
      WKUserScript(
        source: Self.mediaCaptureShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    messageHandlerViews.insert(viewId)
  }

  /// The key window, or the first window when none is key.
  static func keyWindow() -> UIWindow? {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
    return windows.first(where: { $0.isKeyWindow }) ?? windows.first
  }
}

extension WebViewHost: ASWebAuthenticationPresentationContextProviding {
  func presentationAnchor(for session: ASWebAuthenticationSession)
    -> ASPresentationAnchor
  {
    Self.keyWindow() ?? ASPresentationAnchor(frame: UIScreen.main.bounds)
  }
}

// MARK: - WKUIDelegate / WKDownloadDelegate / WKNavigationDelegate conformance

extension WebViewHost {
  // MARK: JavaScript dialogs

  func webView(
    _ webView: WKWebView,
    runJavaScriptAlertPanelWithMessage message: String,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping () -> Void
  ) {
    enqueueDialog(webView, kind: "alert", message: message, defaultText: "") {
      _, _ in completionHandler()
    }
  }

  func webView(
    _ webView: WKWebView,
    runJavaScriptConfirmPanelWithMessage message: String,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping (Bool) -> Void
  ) {
    enqueueDialog(webView, kind: "confirm", message: message, defaultText: "") {
      accepted, _ in completionHandler(accepted)
    }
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

  // MARK: Context menu

  /// Offers the app-defined entries. WebKit has no additive hook on iOS: a
  /// returned configuration replaces the system menu, so it is returned only
  /// when the app installed entries.
  @available(iOS 13.0, *)
  func webView(
    _ webView: WKWebView,
    contextMenuConfigurationForElement elementInfo: WKContextMenuElementInfo,
    completionHandler: @escaping (UIContextMenuConfiguration?) -> Void
  ) {
    guard let id = id(of: webView),
      let entries = contextMenuEntries[id], !entries.isEmpty
    else {
      completionHandler(nil)
      return
    }
    completionHandler(
      UIContextMenuConfiguration(identifier: nil, previewProvider: nil) {
        _ -> UIMenu? in
        UIMenu(
          title: "",
          children: entries.map { entry in
            UIAction(title: entry.label) { [weak self] _ in
              self?.emit(
                id: id, type: "contextMenuEntrySelected",
                payload: ["entryId": entry.id])
            }
          })
      })
  }

  /// Registers one dialog and tells the app. The documented default (dismiss)
  /// is applied by the Dart adapter when the app does not answer.
  func enqueueDialog(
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

  // MARK: New windows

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

  static func windowFeaturesJson(_ features: WKWindowFeatures) -> String {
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
    return jsonString(map)
  }

  // MARK: File chooser

  /// iOS 18.4 added the open-panel hook; older systems keep WebKit's own
  /// picker (the documented fallback).
  @available(iOS 18.4, *)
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

  // MARK: Permission requests

  /// Asks the app before the page gets camera or microphone access.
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

  // MARK: Downloads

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
        Self.downloadDestination(
          destination, suggestedFilename: suggestedFilename))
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

  // MARK: Navigation policy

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
    decisionHandler(navigationAction.shouldPerformDownload ? .download : .allow)
  }

  // MARK: Authentication challenge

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
}

/// Settles once when a one-shot navigation finishes or fails.
final class NavigationOnce: NSObject, WKNavigationDelegate {
  init(_ completion: @escaping (Error?) -> Void) {
    self.completion = completion
  }

  private let completion: (Error?) -> Void
  private var settled = false

  private func finish(_ error: Error?) {
    guard !settled else { return }
    settled = true
    completion(error)
  }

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
}

// MARK: - Passkeys, notifications and dropped files (specs 011/012)

extension WebViewHost {
  /// Installs the passkey/notification page shim and its message handlers.
  func installPasskeyShim(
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
  func handlePasskeyMessage(_ message: WKScriptMessage) {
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
  func handleNotificationMessage(_ message: WKScriptMessage) {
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
  func displayNotification(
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

  /// Answers one pending passkey ceremony in the page.
  func respondToPasskey(
    payload: [String: Any], result: @escaping FlutterResult
  ) {
    guard let webView = view(payload, result),
      let viewId = id(of: webView)
    else { return }
    guard let requestId = payload["requestId"] as? String,
      let encoded = payload["result"] as? [String: Any]
    else {
      result(Self.invalid("Missing passkey answer"))
      return
    }
    guard pendingPasskeys[requestId] == viewId else {
      result(Self.invalid("Unknown passkey request"))
      return
    }
    let status = encoded["status"] as? String ?? "failed"
    let script: String
    if status == "credential" {
      let credentialJson = encoded["credentialJson"] as? String ?? "{}"
      script =
        "window.__zuraffaPasskeyResolve(\(Self.literal(requestId)), \(Self.literal(credentialJson)));"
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
  }

  /// Answers one pending notification permission request in the page.
  func respondToNotificationPermission(
    payload: [String: Any], result: @escaping FlutterResult
  ) {
    guard let webView = view(payload, result),
      let viewId = id(of: webView)
    else { return }
    guard let requestId = payload["requestId"] as? String,
      let permission = payload["permission"] as? String
    else {
      result(Self.invalid("Missing notification answer"))
      return
    }
    guard pendingPermissions[requestId] == viewId else {
      result(Self.invalid("Unknown notification request"))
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
  }

  /// Shows one notification for a view whose page was granted permission.
  func showNotification(
    payload: [String: Any], result: @escaping FlutterResult
  ) {
    guard let webView = view(payload, result),
      let viewId = id(of: webView)
    else { return }
    guard let notification = payload["notification"] as? [String: Any],
      let notificationId = notification["id"] as? String
    else {
      result(Self.invalid("Missing notification"))
      return
    }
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
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler:
      @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    if notificationPayloads[notification.request.identifier] != nil {
      completionHandler([.banner, .sound])
    } else if let previous = previousNotificationDelegate {
      previous.userNotificationCenter?(
        center, willPresent: notification,
        withCompletionHandler: completionHandler)
    } else {
      completionHandler([])
    }
  }

  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let identifier = response.notification.request.identifier
    DispatchQueue.main.async {
      if let payload = self.notificationPayloads.removeValue(
        forKey: identifier)
      {
        if let viewId = payload["webViewId"] {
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
      } else if let previous = self.previousNotificationDelegate {
        // A notification the plugin did not create: the app's own delegate
        // keeps its say.
        previous.userNotificationCenter?(
          center, didReceive: response,
          withCompletionHandler: completionHandler)
      } else {
        completionHandler()
      }
    }
  }

  /// File drops land in a per-view buffer drained by `takeDroppedFiles`.
  func dropInteraction(
    _ interaction: UIDropInteraction, canHandle session: UIDropSession
  ) -> Bool {
    session.hasItemsConforming(toTypeIdentifiers: [UTType.item.identifier])
  }

  func dropInteraction(
    _ interaction: UIDropInteraction, sessionDidUpdate session: UIDropSession
  ) -> UIDropProposal {
    UIDropProposal(operation: .copy)
  }

  func dropInteraction(
    _ interaction: UIDropInteraction, performDrop session: UIDropSession
  ) {
    guard let webView = interaction.view as? WKWebView,
      let viewId = id(of: webView)
    else { return }
    for item in session.items {
      let provider = item.itemProvider
      let typeIdentifier =
        provider.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier)
        ? UTType.fileURL.identifier : UTType.item.identifier
      provider.loadFileRepresentation(
        forTypeIdentifier: typeIdentifier
      ) { url, _ in
        guard let url = url else { return }
        // The provider's URL is valid only during this completion: keep a copy.
        let destination = FileManager.default.temporaryDirectory
          .appendingPathComponent(
            "\(UUID().uuidString)-\(url.lastPathComponent)")
        do {
          try FileManager.default.copyItem(at: url, to: destination)
        } catch {
          return
        }
        DispatchQueue.main.async {
          self.droppedFiles[viewId, default: []].append(destination)
        }
      }
    }
  }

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
}

// MARK: - Platform services (spec 010)

extension WebViewHost {
  private static func platformFailure(_ code: String, _ error: Error)
    -> [String: Any]
  {
    ["ok": false, "code": code, "message": error.localizedDescription]
  }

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
  /// API and needs iOS 17; older systems keep the stored configuration only.
  /// WebKit's `ProxyConfiguration` carries only the CONNECT endpoint, so a
  /// username, password or bypass list is kept for `readProxy` but cannot be
  /// honored by the engine.
  private func applyProxy(_ settings: [String: Any]?) {
    guard #available(iOS 17.0, *) else { return }
    let configurations = proxyConfigurations(settings)
    for webView in webViews.values {
      webView.configuration.websiteDataStore.proxyConfigurations = configurations
    }
  }

  /// Applies the currently stored proxy to a data store created after the last
  /// `setProxy` call (a new view or profile).
  private func applyProxy(to store: WKWebsiteDataStore) {
    guard #available(iOS 17.0, *) else { return }
    store.proxyConfigurations = proxyConfigurations(proxySettings)
  }

  @available(iOS 17.0, *)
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

  static let stopMediaScript = """
    (function () {
      var camera = false, microphone = false;
      var streams = (window.__zuraffaMedia && window.__zuraffaMedia.streams) \
    || [];
      streams.forEach(function (stream) {
        stream.getTracks().forEach(function (track) {
          // stop() ends the track, so its state is read first.
          if (track.readyState === 'live') {
            if (track.kind === 'video') camera = true;
            if (track.kind === 'audio') microphone = true;
          }
          track.stop();
        });
      });
      if (window.__zuraffaMedia) window.__zuraffaMedia.streams = [];
      return {camera: camera, microphone: microphone};
    })();
    """
}

/// A loopback static-file HTTP server over Network.framework.
final class LocalhostServer {
  let root: String
  private(set) var port: UInt16
  private var listener: NWListener?
  private var connections: [NWConnection] = []
  private var pending: ((Result<UInt16, Error>) -> Void)?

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
    listener.start(queue: .main)
  }

  func stop() {
    listener?.cancel()
    listener = nil
    connections.forEach { $0.cancel() }
    connections.removeAll()
    settle(.failure(NWError.posix(.ECANCELED)))
  }

  deinit { stop() }

  private func settle(_ outcome: Result<UInt16, Error>) {
    guard let completion = pending else { return }
    pending = nil
    completion(outcome)
  }

  private func accept(_ connection: NWConnection) {
    connections.append(connection)
    connection.start(queue: .main)
    receive(on: connection, buffer: Data())
  }

  private func receive(on connection: NWConnection, buffer: Data) {
    connection.receive(minimumIncompleteLength: 1, maximumLength: 65536) {
      [weak self] data, _, isComplete, error in
      guard let self = self else { return }
      var buffer = buffer
      if let data = data { buffer.append(data) }
      if let end = buffer.range(of: Data("\r\n\r\n".utf8)) {
        self.respond(on: connection, request: buffer[..<end.lowerBound])
        return
      }
      if isComplete || error != nil {
        connection.cancel()
        return
      }
      self.receive(on: connection, buffer: buffer)
    }
  }

  private func respond(on connection: NWConnection, request: Data) {
    let line = String(decoding: request, as: UTF8.self)
      .split(separator: "\r\n").first ?? ""
    let parts = line.split(separator: " ")
    let target = parts.count > 1 ? String(parts[1]).split(separator: "?").first.map(String.init) ?? "/" : "/"
    let relative =
      String(target.drop(while: { $0 == "/" })).removingPercentEncoding ?? ""
    // Containment: `..` segments and symlinks must never escape `root`.
    // Both paths are standardized and symlink-resolved before the prefix
    // check, so neither a traversal nor a link under root can read outside it.
    let base = URL(fileURLWithPath: root).standardizedFileURL
      .resolvingSymlinksInPath()
    let file = base.appendingPathComponent(relative).standardizedFileURL
      .resolvingSymlinksInPath()
    var header: String
    var body = Data()
    if file.path == base.path || file.path.hasPrefix(base.path + "/") {
      if FileManager.default.fileExists(atPath: file.path),
        let contents = FileManager.default.contents(atPath: file.path)
      {
        body = contents
        header = "HTTP/1.1 200 OK\r\nContent-Type: \(LocalhostServer.contentType(for: (file.path as NSString).pathExtension))\r\nContent-Length: \(body.count)\r\nConnection: close\r\n\r\n"
      } else {
        body = Data("Not Found".utf8)
        header = "HTTP/1.1 404 Not Found\r\nContent-Type: text/plain\r\nContent-Length: \(body.count)\r\nConnection: close\r\n\r\n"
      }
    } else {
      body = Data("Forbidden".utf8)
      header = "HTTP/1.1 403 Forbidden\r\nContent-Type: text/plain\r\nContent-Length: \(body.count)\r\nConnection: close\r\n\r\n"
    }
    var outbound = Data(header.utf8)
    outbound.append(body)
    connection.send(
      content: outbound,
      completion: .contentProcessed { _ in connection.cancel() })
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
