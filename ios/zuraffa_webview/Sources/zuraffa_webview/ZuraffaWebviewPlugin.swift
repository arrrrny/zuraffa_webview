import Flutter
import UIKit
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

  let host: WebViewHost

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

  let webView: WKWebView

  func view() -> UIView { webView }

}

/// Settles once when a one-shot navigation finishes or fails.
final class NavigationOnce: NSObject, WKNavigationDelegate {
  init(_ completion: @escaping (Error?) -> Void) {
    self.completion = completion
  }

  let completion: (Error?) -> Void
  var settled = false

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

extension WebViewHost {
  static func ok(_ value: Any) -> [String: Any] {
    ["ok": true, "value": value]
  }

  static func emptySettingsReport(_ platform: String) -> [String: Any] {
    [
      "platform": platform, "applied": [String](),
      "unsupported": [String](), "ignored": [String](),
      "conflicts": [String](), "effectiveJson": "{}",
    ]
  }

  /// The report of one apply: what was honored, what the platform cannot
  /// honor, and what is creation-only.
  static func settingsReport(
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

  static func escape(_ value: String) -> String {
    value
      .replacingOccurrences(of: "\\", with: "\\\\")
      .replacingOccurrences(of: "'", with: "\\'")
      .replacingOccurrences(of: "\n", with: "\\n")
  }

  static func snapshot(_ webView: WKWebView) -> [String: Any] {
    [
      "url": webView.url?.absoluteString ?? NSNull(),
      "title": webView.title ?? NSNull(),
      "isLoading": webView.isLoading,
      "progress": webView.estimatedProgress,
      "canGoBack": webView.canGoBack,
      "canGoForward": webView.canGoForward,
    ]
  }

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

  static func jsonString(_ object: Any) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: object),
      let text = String(data: data, encoding: .utf8)
    else { return "{}" }
    return text
  }

  // MARK: Downloads

  /// A typed invalid-request answer.
  static func invalid(_ message: String) -> [String: Any] {
    ["ok": false, "code": "invalidRequest", "message": message]
  }

  /// A typed unsupported answer.
  static func unsupported(_ message: String) -> [String: Any] {
    ["ok": false, "code": "unsupported", "message": message]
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

  /// The key window, or the first window when none is key.
  static func keyWindow() -> UIWindow? {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
    return windows.first(where: { $0.isKeyWindow }) ?? windows.first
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

  static func platformFailure(_ code: String, _ error: Error)
    -> [String: Any]
  {
    ["ok": false, "code": code, "message": error.localizedDescription]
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
}
