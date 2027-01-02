import CryptoKit
import Flutter
import Network
import Security
import UIKit
import WebKit

extension WebViewHost {
  static func cookieDomainMatches(host: String, cookieDomain: String) -> Bool {
    let h = host.lowercased()
    let raw = cookieDomain.lowercased()
    if raw.isEmpty { return false }
    if !raw.hasPrefix(".") { return h == raw }
    let bare = String(raw.dropFirst())
    return h == bare || h.hasSuffix("." + bare)
  }

  static func cookiePathMatches(requestPath: String, cookiePath: String) -> Bool {
    if requestPath == cookiePath { return true }
    if requestPath.hasPrefix(cookiePath) {
      return cookiePath.hasSuffix("/") || requestPath.dropFirst(cookiePath.count).hasPrefix("/")
    }
    return false
  }

  static func normalizedDomain(_ domain: String) -> String {
    let lower = domain.lowercased()
    return lower.hasPrefix(".") ? String(lower.dropFirst()) : lower
  }

  /// The data store of a profile: `default` is the app default, every other
  /// profile gets its own persistent store (non-persistent before iOS 17 /
  /// macOS 14, which have no per-identifier store). A key starting with
  /// `incognito:` is a per-process ephemeral profile: it shares one
  /// non-persistent store within the process and nothing survives a restart.
  func dataStore(for profileId: String) -> WKWebsiteDataStore {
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
    applyProxy(to: store, profileId: profileId)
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

  /// Deletes every cookie in the payload view's store and answers once every
  /// delete callback has completed.
  func clearCookies(payload: [String: Any], result: @escaping FlutterResult) {
    guard let store = cookieStore(payload, result) else { return }
    store.getAllCookies { cookies in
      let group = DispatchGroup()
      for cookie in cookies {
        group.enter()
        store.delete(cookie) {
          group.leave()
        }
      }
      group.notify(queue: .main) {
        result(Self.ok(NSNull()))
      }
    }
  }

  /// The cookie store of the view named by the payload, or a typed refusal.
  func cookieStore(
    _ payload: [String: Any], _ result: @escaping FlutterResult
  ) -> WKHTTPCookieStore? {
    guard let webView = view(payload, result) else { return nil }
    return webView.configuration.websiteDataStore.httpCookieStore
  }

  /// The settings map carried by a payload.
  func settingsMap(_ payload: [String: Any]) -> [String: Any] {
    let data = Data((payload["settingsJson"] as? String ?? "{}").utf8)
    return
      (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
  }

  /// Applies the settings `WKWebViewConfiguration` accepts before the view
  /// exists. The Dart settings plan decides what is honored or reported.
  func configure(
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
    if let v = s["allowsInlineMediaPlayback"] as? Bool {
      configuration.allowsInlineMediaPlayback = v
      applied.append("allowsInlineMediaPlayback")
    }
    if let v = s["allowsPictureInPictureMediaPlayback"] as? Bool {
      configuration.allowsPictureInPictureMediaPlayback = v
      applied.append("allowsPictureInPictureMediaPlayback")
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
    if let v = s["incognito"] as? Bool, v {
      configuration.websiteDataStore = .nonPersistent()
      applied.append("incognito")
    }
    if let v = s["limitsNavigationsToAppBoundDomains"] as? Bool {
      configuration.limitsNavigationsToAppBoundDomains = v
      applied.append("limitsNavigationsToAppBoundDomains")
    }
    if let v = s["isTextInteractionEnabled"] as? Bool {
      configuration.preferences.isTextInteractionEnabled = v
      applied.append("isTextInteractionEnabled")
    }
    if let v = s["upgradeKnownHostsToHTTPS"] as? Bool {
      configuration.upgradeKnownHostsToHTTPS = v
      applied.append("upgradeKnownHostsToHTTPS")
    }
    if #available(iOS 15.4, *) {
      if let v = s["isElementFullscreenEnabled"] as? Bool {
        configuration.preferences.isElementFullscreenEnabled = v
        applied.append("isElementFullscreenEnabled")
      }
    }
    if #available(iOS 16.4, *) {
      if let v = s["shouldPrintBackgrounds"] as? Bool {
        configuration.preferences.shouldPrintBackgrounds = v
        applied.append("shouldPrintBackgrounds")
      }
    }
  }

  /// Applies the settings a live `WKWebView` accepts, including the
  /// `UIScrollView` surface.
  func applyLive(
    _ webView: WKWebView, _ s: [String: Any], applied: inout [String]
  ) {
    if let v = s["useShouldOverrideUrlLoading"] as? Bool, let id = id(of: webView)
    {
      if v {
        navigationPolicyViews.insert(id)
      } else {
        navigationPolicyViews.remove(id)
      }
      applied.append("useShouldOverrideUrlLoading")
    }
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
      webView.isOpaque = !v
      webView.backgroundColor = v ? UIColor.clear : nil
      applied.append("transparentBackground")
    }
    if let v = s["underPageBackgroundColor"] as? Int {
      webView.underPageBackgroundColor = Self.color(argb: v)
      applied.append("underPageBackgroundColor")
    }
    if let v = s["pageZoom"] as? Double {
      webView.pageZoom = CGFloat(v)
      applied.append("pageZoom")
    }
    if let v = s["mediaType"] as? String {
      webView.mediaType = v
      applied.append("mediaType")
    }
    if #available(iOS 16.4, *) {
      if let v = s["isInspectable"] as? Bool {
        webView.isInspectable = v
        applied.append("isInspectable")
      }
    }
    if let v = s["decelerationRate"] as? String {
      webView.scrollView.decelerationRate = v == "FAST" ? .fast : .normal
      applied.append("decelerationRate")
    }
    if let v = s["contentInsetAdjustmentBehavior"] as? String {
      switch v {
      case "AUTOMATIC":
        webView.scrollView.contentInsetAdjustmentBehavior = .automatic
      case "SCROLLABLE_AXES":
        webView.scrollView.contentInsetAdjustmentBehavior = .scrollableAxes
      case "ALWAYS":
        webView.scrollView.contentInsetAdjustmentBehavior = .always
      default:
        webView.scrollView.contentInsetAdjustmentBehavior = .never
      }
      applied.append("contentInsetAdjustmentBehavior")
    }
    if let v = s["scrollsToTop"] as? Bool {
      webView.scrollView.scrollsToTop = v
      applied.append("scrollsToTop")
    }
    if let v = s["alwaysBounceVertical"] as? Bool {
      webView.scrollView.alwaysBounceVertical = v
      applied.append("alwaysBounceVertical")
    }
    if let v = s["alwaysBounceHorizontal"] as? Bool {
      webView.scrollView.alwaysBounceHorizontal = v
      applied.append("alwaysBounceHorizontal")
    }
  }

  /// Records the settings a view has in effect and the report of this apply.
  ///
  /// [applied] is what the host actually honored, so a requested field the
  /// platform cannot honor is reported instead of silently pretending.
  func recordSettings(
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
      "platform": "ios",
      "applied": Array(Set(applied)).sorted(),
      "unsupported": unsupported,
      "ignored": ignored.sorted(),
      "conflicts": [String](),
      "effectiveJson": String(data: data, encoding: .utf8) ?? "{}",
    ]
  }

  /// An sRGB color from a 32-bit ARGB value.
  private static func color(argb: Int) -> UIColor {
    let a = CGFloat((argb >> 24) & 0xFF) / 255
    let r = CGFloat((argb >> 16) & 0xFF) / 255
    let g = CGFloat((argb >> 8) & 0xFF) / 255
    let b = CGFloat(argb & 0xFF) / 255
    return UIColor(srgbRed: r, green: g, blue: b, alpha: a)
  }

  /// Applies a runtime settings change to a live view.
  func applySettings(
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

  func handleStorageOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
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
    case "readCookies":
      guard let store = cookieStore(payload, result) else { return }
      guard let raw = payload["url"] as? String, let url = URL(string: raw) else {
        result(["ok": false, "code": "invalidRequest", "message": "Missing url"])
        return
      }
      store.getAllCookies { cookies in
        let host = url.host?.lowercased() ?? ""
        let path = url.path.isEmpty ? "/" : url.path
        let scheme = url.scheme?.lowercased() ?? ""
        let now = Date()
        let matching = cookies.filter { cookie in
          if !(cookie.isSecure ? scheme == "https" : true) { return false }
          guard cookie.expiresDate.map({ $0 > now }) ?? true else { return false }
          let domainMatch = Self.cookieDomainMatches(host: host, cookieDomain: cookie.domain)
          let pathMatch = Self.cookiePathMatches(requestPath: path, cookiePath: cookie.path)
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
    case "deleteCookie":
      guard let store = cookieStore(payload, result),
        let name = payload["name"] as? String
      else { return }
      let domain = payload["domain"] as? String
      let path = payload["path"] as? String
      store.getAllCookies { cookies in
        let matching = cookies.filter { cookie in
          guard cookie.name == name else { return false }
          if let domain = domain {
            guard Self.normalizedDomain(cookie.domain) == Self.normalizedDomain(domain) else {
              return false
            }
          }
          return path == nil || cookie.path == path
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
    default:
      break
    }
  }

  func handleCredentialOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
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
    default:
      break
    }
  }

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

  /// The Keychain query of one credential, keyed `realm@host`.
  private static func credentialQuery(_ key: String) -> [String: Any] {
    [
      kSecClass as String: kSecClassInternetPassword,
      kSecAttrServer as String: key,
      kSecAttrAccount as String: credentialKeychainService,
    ]
  }

  /// Loads the credentials index from defaults and each secret from Keychain.
  func loadCredentials() {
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

  /// The proxy registry key of a profile: null is the process default.
  func proxyKey(_ profileId: String?) -> String { profileId ?? "default" }

  /// Applies [settings] (or clears the proxy when nil) for [profileId] only.
  ///
  /// `WKWebsiteDataStore.proxyConfigurations` is set per data store and needs
  /// iOS 17; older systems keep the stored configuration only (the op answers
  /// a typed `unsupported` instead of reporting it applied). Each profile owns
  /// its store, so one profile's route never overwrites another's. WebKit's
  /// `ProxyConfiguration` carries only the CONNECT endpoint, so a username,
  /// password or bypass list is kept for `readProxy` but cannot be honored by
  /// the engine. The Dart boundary refuses such a configuration with
  /// `webview.unsupported` before it reaches this host (issue 181).
  func applyProxy(_ settings: [String: Any]?, profileId: String?) {
    guard #available(iOS 17.0, *) else { return }
    let key = proxyKey(profileId)
    let configurations = proxyConfigurations(settings)
    for (id, webView) in webViews where viewProfiles[id] == key {
      webView.configuration.websiteDataStore.proxyConfigurations = configurations
    }
    dataStore(for: key).proxyConfigurations = configurations
  }

  /// Applies the route stored for [profileId] to a data store created after
  /// the last `setProxy` call (a new view or profile).
  func applyProxy(to store: WKWebsiteDataStore, profileId: String?) {
    guard #available(iOS 17.0, *) else { return }
    store.proxyConfigurations = proxyConfigurations(
      proxySettings[proxyKey(profileId)])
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
}
