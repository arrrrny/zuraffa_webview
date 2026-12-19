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
  /// Answers one held authentication challenge, securely when the app's
  /// response is not usable. Returns whether the response was applied; the
  /// challenge is answered either way, never left held.
  func answer(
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

}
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
            forMainFrameOnly: true))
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
