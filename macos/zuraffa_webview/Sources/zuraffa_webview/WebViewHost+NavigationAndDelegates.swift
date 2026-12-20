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
    let engineDecision: WKNavigationResponsePolicy =
      navigationResponse.canShowMIMEType ? .allow : .download
    guard let id = id(of: webView),
      navigationResponse.isForMainFrame,
      navigationPolicyViews.contains(id)
    else {
      decisionHandler(engineDecision)
      return
    }
    nextRequestId += 1
    let requestId = "navigation-\(nextRequestId)"
    pendingNavigations[requestId] = (id, .response(decisionHandler))
    emit(
      id: id, type: "navigationRequested",
      payload: [
        "requestId": requestId,
        "url": navigationResponse.response.url?.absoluteString ?? "",
        "isMainFrame": true,
        "navigationType": "",
        "isResponse": true,
        "mimeType": navigationResponse.response.mimeType ?? "",
        "canShowMIMEType": navigationResponse.canShowMIMEType,
        "shouldPerformDownload": false,
      ])
  }

  func webView(
    _ webView: WKWebView,
    decidePolicyFor navigationAction: WKNavigationAction,
    decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
  ) {
    // WebKit loads the navigation request in the child returned from
    // createWebViewWith before the app has answered. Cancel it: the allow
    // branch of respondToWindow loads the pending url, and a denied popup
    // must make no request at all.
    if pendingWindows.values.contains(where: { $0.child === webView }) {
      decisionHandler(.cancel)
      return
    }
    // The SSL-error proceed path re-issues the request verbatim (method,
    // body and headers), so the latest main-frame request is kept per view.
    if navigationAction.targetFrame?.isMainFrame == true,
      let id = id(of: webView)
    {
      lastRequests[id] = navigationAction.request
    }
    // Only a main-frame navigation is held: a subframe keeps WebKit's
    // decision so an opted-in page cannot stall its own resources.
    guard let id = id(of: webView),
      navigationAction.targetFrame?.isMainFrame == true,
      navigationPolicyViews.contains(id)
    else {
      decisionHandler(.allow)
      return
    }
    nextRequestId += 1
    let requestId = "navigation-\(nextRequestId)"
    pendingNavigations[requestId] = (id, .action(decisionHandler))
    emit(
      id: id, type: "navigationRequested",
      payload: [
        "requestId": requestId,
        "url": navigationAction.request.url?.absoluteString ?? "",
        "isMainFrame": true,
        "navigationType": Self.navigationTypeName(
          navigationAction.navigationType),
        "isResponse": false,
        "mimeType": "",
        "canShowMIMEType": false,
        "shouldPerformDownload": navigationAction.shouldPerformDownload,
      ])
  }

  /// WebKit's navigation-type name, stable across the two Darwin hosts.
  static func navigationTypeName(_ type: WKNavigationType) -> String {
    switch type {
    case .linkActivated: return "linkActivated"
    case .formSubmitted: return "formSubmitted"
    case .backForward: return "backForward"
    case .reload: return "reload"
    case .formResubmitted: return "formResubmitted"
    case .other: return "other"
    @unknown default: return "other"
    }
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

  /// Answers one held navigation decision with the app's choice.
  ///
  /// The decision is removed before it is answered, so a repeated request is
  /// refused instead of answering WebKit twice.
  func opRespondToNavigation(
    payload: [String: Any], id: String, result: @escaping FlutterResult
  ) {
    guard let requestId = payload["requestId"] as? String,
      let pending = pendingNavigations[requestId]
    else {
      result(Self.invalid("Unknown navigation request"))
      return
    }
    if let webViewId = payload["webViewId"] as? String,
      pending.0 != webViewId
    {
      result(Self.invalid("Unknown navigation request"))
      return
    }
    pendingNavigations.removeValue(forKey: requestId)
    let allow = payload["allow"] as? Bool ?? true
    let download = payload["download"] as? Bool ?? false
    switch pending.1 {
    case .action(let handler):
      handler(download ? .download : (allow ? .allow : .cancel))
    case .response(let handler):
      handler(download ? .download : (allow ? .allow : .cancel))
    }
    result(Self.ok(NSNull()))
  }
}

/// One held WebKit navigation decision, answered by the app.
enum PendingNavigationDecision {
  case action((WKNavigationActionPolicy) -> Void)
  case response((WKNavigationResponsePolicy) -> Void)
}
