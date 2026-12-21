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

  func routeNavigation(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "loadRequest": opLoadRequest(payload: payload, id: id, result: result)
    case "loadHtml": opLoadHtml(payload: payload, id: id, result: result)
    case "addUserScript": opAddUserScript(payload: payload, id: id, result: result)
    case "removeUserScript": opRemoveUserScript(payload: payload, id: id, result: result)
    case "reload": opReload(payload: payload, id: id, result: result)
    case "stopLoading": opStopLoading(payload: payload, id: id, result: result)
    case "goBack": opGoBack(payload: payload, id: id, result: result)
    case "goForward": opGoForward(payload: payload, id: id, result: result)
    case "evaluateJavaScript": opEvaluateJavaScript(payload: payload, id: id, result: result)
    case "readNavigationState": opReadNavigationState(payload: payload, id: id, result: result)
    case "goToHistoryEntry": opGoToHistoryEntry(payload: payload, id: id, result: result)
    case "readWebHistory": opReadWebHistory(payload: payload, id: id, result: result)
    case "reloadFromOrigin": opReloadFromOrigin(payload: payload, id: id, result: result)
    case "readPageInfo": opReadPageInfo(payload: payload, id: id, result: result)
    case "respondToAuthChallenge": opRespondToAuthChallenge(payload: payload, id: id, result: result)
    case "findInPage": opFindInPage(payload: payload, id: id, result: result)
    case "findNext": opFindNext(payload: payload, id: id, result: result)
    case "findPrevious": opFindPrevious(payload: payload, id: id, result: result)
    case "clearFind": opClearFind(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opLoadRequest(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result), let raw = payload["uri"] as? String,
        let url = URL(string: raw)
      else { return }
      let method = ((payload["method"] as? String) ?? "GET").uppercased()
      guard let headers = zuraffaHTTPHeaders(payload["headersJson"] as? String) else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "headersJson is not a JSON object of string values",
        ])
        return
      }
      let body = payload["body"] as? String
      if url.isFileURL {
        if method != "GET" || !headers.isEmpty || body != nil {
          result([
            "ok": false, "code": "unsupported",
            "message": "A file load cannot carry a method, headers or a body",
          ])
          return
        }
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
      } else {
        var request = URLRequest(url: url)
        request.httpMethod = method
        if !headers.isEmpty {
          request.allHTTPHeaderFields = headers
        }
        if let body = body {
          request.httpBody = body.data(using: .utf8)
        }
        webView.load(request)
      }
      result(Self.ok(NSNull()))
  }

  func opLoadHtml(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      let html = payload["html"] as? String ?? ""
      let base = (payload["baseUri"] as? String).flatMap { URL(string: $0) }
      webView.loadHTMLString(html, baseURL: base)
      result(Self.ok(NSNull()))
  }

  func opAddUserScript(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opRemoveUserScript(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
            forMainFrameOnly: false))
      }
      for script in (userScripts[viewId] ?? [:]).values {
        controller.addUserScript(script)
      }
      result(Self.ok(NSNull()))
  }

  func opReload(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      webView.reload()
      result(Self.ok(NSNull()))
  }

  func opStopLoading(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      webView.stopLoading()
      result(Self.ok(NSNull()))
  }

  func opGoBack(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      if webView.canGoBack { webView.goBack() }
      result(Self.ok(NSNull()))
  }

  func opGoForward(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      if webView.canGoForward { webView.goForward() }
      result(Self.ok(NSNull()))
  }

  func opEvaluateJavaScript(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opReadNavigationState(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.snapshot(webView)))
  }

  func opGoToHistoryEntry(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opReadWebHistory(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      result(Self.ok(Self.history(webView)))
  }

  func opReloadFromOrigin(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      webView.reloadFromOrigin()
      // As above: the reload commits later, so report no stale snapshot.
      result(Self.ok(NSNull()))
  }

  func opReadPageInfo(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      result(Self.ok(pageInfo(webView)))
  }

  func opRespondToAuthChallenge(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
              "isMainFrame": true,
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
  }

  func opFindInPage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      runFind(webView, query: payload["query"] as? String ?? "", result: result)
  }

  func opFindNext(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      runFind(webView, action: "next", result: result)
  }

  func opFindPrevious(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      runFind(webView, action: "previous", result: result)
  }

  func opClearFind(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      runFind(webView, action: "clear", result: result)
    // Merge repair: respondToPasskey's success branch was crossed into this
    // case; arrrrny/zuraffa_webview#39.
  }
}

/// Decodes a headers JSON object, or nil when it is not a string map.
///
/// An absent or empty value means no headers.
private func zuraffaHTTPHeaders(_ raw: String?) -> [String: String]? {
  guard let raw = raw, !raw.isEmpty else { return [:] }
  guard let data = raw.data(using: .utf8),
    let decoded = try? JSONSerialization.jsonObject(with: data)
  else { return nil }
  guard let map = decoded as? [String: Any] else { return nil }
  var headers: [String: String] = [:]
  for (name, value) in map {
    guard let value = value as? String else { return nil }
    headers[name] = value
  }
  return headers
}
