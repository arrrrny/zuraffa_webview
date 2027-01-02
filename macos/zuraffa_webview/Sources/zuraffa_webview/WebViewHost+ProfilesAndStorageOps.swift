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

  private func cookieStore(
    _ payload: [String: Any], _ result: @escaping FlutterResult
  ) -> WKHTTPCookieStore? {
    guard let webView = view(payload, result) else { return nil }
    return webView.configuration.websiteDataStore.httpCookieStore
  }

  func routeProfiles(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "setCookie": opSetCookie(payload: payload, id: id, result: result)
    case "clearCookies": opClearCookies(payload: payload, id: id, result: result)
    case "readCookies": opReadCookies(payload: payload, id: id, result: result)
    case "deleteCookie": opDeleteCookie(payload: payload, id: id, result: result)
    case "writeStorage": opWriteStorage(payload: payload, id: id, result: result)
    case "readStorage": opReadStorage(payload: payload, id: id, result: result)
    case "clearStorage": opClearStorage(payload: payload, id: id, result: result)
    case "listStorageOrigins": opListStorageOrigins(payload: payload, id: id, result: result)
    case "readOriginStorage": opReadOriginStorage(payload: payload, id: id, result: result)
    case "deleteOriginStorage": opDeleteOriginStorage(payload: payload, id: id, result: result)
    case "deleteAllStorage": opDeleteAllStorage(payload: payload, id: id, result: result)
    case "sweepOrphanedStores": opSweepOrphanedStores(payload: payload, id: id, result: result)
    case "readEffectiveSettings": opReadEffectiveSettings(payload: payload, id: id, result: result)
    case "setProxy": opSetProxy(payload: payload, id: id, result: result)
    case "readProxy": opReadProxy(payload: payload, id: id, result: result)
    case "clearProxy": opClearProxy(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opSetCookie(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opClearCookies(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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

  func opReadCookies(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opDeleteCookie(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opWriteStorage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opReadStorage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opClearStorage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opListStorageOrigins(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      listStorageOrigins(
        webView: webView, area: payload["area"] as? String, result: result)
  }

  func opReadOriginStorage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result),
        let origin = payload["origin"] as? String,
        let area = payload["area"] as? String
      else { return }
      readOriginStorage(
        webView: webView, origin: origin, area: area, result: result)
  }

  func opDeleteOriginStorage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result),
        let origin = payload["origin"] as? String
      else { return }
      deleteOriginStorage(
        webView: webView, origin: origin, area: payload["area"] as? String,
        result: result)
  }

  func opDeleteAllStorage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      deleteAllStorage(webView: webView, result: result)
  }

  func opReadEffectiveSettings(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opSetProxy(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      let profileId = payload["profileId"] as? String
      guard let host = payload["host"] as? String, let port = payload["port"] as? Int else {
        proxySettings.removeValue(forKey: proxyKey(profileId))
        applyProxy(nil, profileId: profileId)
        result(Self.ok(["bypassList": [String]()]))
        return
      }
      guard #available(macOS 14.0, *) else {
        // Refuse before mutating: WebKit cannot route a proxy per data store
        // on this OS, and reporting the route as applied would be a silent lie.
        result(Self.unsupported(
          "Per-profile proxy routing requires macOS 14 or newer"))
        return
      }
      var settings: [String: Any] = ["host": host, "port": port]
      if let username = payload["username"] as? String { settings["username"] = username }
      if let password = payload["password"] as? String { settings["password"] = password }
      settings["bypassList"] = payload["bypassList"] as? [String] ?? []
      proxySettings[proxyKey(profileId)] = settings
      applyProxy(settings, profileId: profileId)
      result(Self.ok(settings))
  }

  func opReadProxy(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      let profileId = payload["profileId"] as? String
      result(Self.ok(proxySettings[proxyKey(profileId)] ?? [String: Any]()))
  }

  func opClearProxy(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      let profileId = payload["profileId"] as? String
      proxySettings.removeValue(forKey: proxyKey(profileId))
      applyProxy(nil, profileId: profileId)
      result(Self.ok(["bypassList": [String]()]))
  }

  func opSweepOrphanedStores(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }
}
