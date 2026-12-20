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
    if #available(macOS 12.3, *) {
      if let v = s["isElementFullscreenEnabled"] as? Bool {
        configuration.preferences.isElementFullscreenEnabled = v
        applied.append("isElementFullscreenEnabled")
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
  static func setIfAvailable(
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

  /// The proxy registry key of a profile: null is the process default.
  func proxyKey(_ profileId: String?) -> String { profileId ?? "default" }

  /// Applies [settings] (or clears the proxy when nil) for [profileId] only.
  ///
  /// `WKWebsiteDataStore.proxyConfigurations` is set per data store and needs
  /// macOS 14; older systems keep the stored configuration only (the op
  /// answers a typed `unsupported` instead of reporting it applied). Each
  /// profile owns its store, so one profile's route never overwrites
  /// another's. WebKit's `ProxyConfiguration` carries only the CONNECT
  /// endpoint, so a username, password or bypass list is kept for `readProxy`
  /// but cannot be honored by the engine. The Dart boundary refuses such a
  /// configuration with `webview.unsupported` before it reaches this host
  /// (issue 181).
  func applyProxy(_ settings: [String: Any]?, profileId: String?) {
    guard #available(macOS 14.0, *) else { return }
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
    guard #available(macOS 14.0, *) else { return }
    store.proxyConfigurations = proxyConfigurations(
      proxySettings[proxyKey(profileId)])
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

}
