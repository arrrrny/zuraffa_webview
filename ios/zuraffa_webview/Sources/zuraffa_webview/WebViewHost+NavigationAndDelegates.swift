import AuthenticationServices
import CryptoKit
import Flutter
import Security
import UIKit
import WebKit

extension WebViewHost: ASWebAuthenticationPresentationContextProviding {
  func handleNavigationOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
    case "loadRequest":
      guard let webView = view(payload, result), let raw = payload["uri"] as? String,
        let url = URL(string: raw)
      else { return }
      let method = ((payload["method"] as? String) ?? "GET").uppercased()
      guard let headers = Self.httpHeaders(payload["headersJson"] as? String)
      else {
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
    case "evaluateJavaScript":
      guard let webView = view(payload, result),
        let script = payload["script"] as? String
      else { return }
      // The Dart side composes the script into one async expression that
      // catches its own errors; callAsyncJavaScript awaits its completion
      // value (a returned promise included) and supports arguments.
      webView.callAsyncJavaScript(
        "return await \(script)", arguments: [:], in: nil, in: .page
      ) { outcome in
        switch outcome {
        case .success(let value):
          result(["ok": true, "value": value is NSNull ? NSNull() : value])
        case .failure(let error):
          let nsError = error as NSError
          let line = nsError.userInfo["WKJavaScriptExceptionLineNumber"] ?? ""
          let column = nsError.userInfo["WKJavaScriptExceptionColumnNumber"] ?? ""
          let source = nsError.userInfo["WKJavaScriptExceptionSourceURL"] ?? ""
          let jsMessage = nsError.userInfo["WKJavaScriptExceptionMessage"] as? String
          result([
            "ok": true,
            "value": [
              "__zuraffaException": true,
              "message": jsMessage ?? nsError.localizedDescription,
              "stack": "\(source):\(line):\(column)",
            ],
          ])
        }
      }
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
    default:
      break
    }
  }

  func handleInteractiveOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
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
      if payload["allow"] as? Bool == true {
        // The allowed popup becomes a hostable view under its child id; the
        // app builds a controller from the id this call returns.
        webViews[pending.childViewId] = pending.child
        inheritPopupRecords(
          from: pending.openerViewId, to: pending.childViewId,
          webView: pending.child)
        // Its first request was cancelled until the app answered: load it
        // now that the window is allowed.
        pending.child.load(URLRequest(url: pending.url))
        result(Self.ok(pending.childViewId))
      } else {
        // Denied: blank the popup and detach it from the host.
        pending.child.stopLoading()
        pending.child.load(URLRequest(url: URL(string: "about:blank")!))
        pending.child.navigationDelegate = nil
        pending.child.uiDelegate = nil
        result(Self.ok(NSNull()))
      }
    case "respondToNavigation":
      guard let requestId = payload["requestId"] as? String,
        let pending = pendingNavigations[requestId]
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown navigation request",
        ])
        return
      }
      if let webViewId = payload["webViewId"] as? String,
        pending.0 != webViewId
      {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown navigation request",
        ])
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
    default:
      break
    }
  }

  func handleAuthOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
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
    default:
      break
    }
  }

  func webView(_ webView: WKWebView, didStartProvisionalNavigation: WKNavigation!)
  {
    guard let id = id(of: webView), let url = webView.url else { return }
    originalUrls[id] = url
    emit(id: id, type: "loadStarted", payload: ["url": url.absoluteString])
  }

  func webView(_ webView: WKWebView, didCommit: WKNavigation!) {
    guard let id = id(of: webView) else { return }
    // A real navigation delegate callback: the back-forward list has just
    // changed, so this is a live source for the history event.
    emit(
      id: id, type: "historyChanged",
      payload: [
        "canGoBack": webView.canGoBack, "canGoForward": webView.canGoForward,
      ])
  }

  func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
    guard let id = id(of: webView) else { return }
    emit(id: id, type: "processTerminated", payload: ["reason": "crash"])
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
  func pageInfo(_ webView: WKWebView) -> [String: Any] {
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

  // MARK: Storage origins

  func nextAuthChallengeId() -> String {
    authChallengeCounter += 1
    return "auth-\(authChallengeCounter)"
  }

  /// Answers one held authentication challenge. Returns whether the response
  /// was applied; the challenge is answered either way, never left held.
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

  func presentationAnchor(for session: ASWebAuthenticationSession)
    -> ASPresentationAnchor
  {
    Self.keyWindow() ?? ASPresentationAnchor(frame: UIScreen.main.bounds)
  }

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
    // Return a real child so WebKit keeps the opener relationship
    // (`window.opener`, `postMessage`, `popup.closed`). The passed
    // configuration already carries the opener's process pool and data
    // store; the child becomes a registered, hostable view only when the
    // app allows the request.
    let child = WKWebView(frame: .zero, configuration: configuration)
    child.navigationDelegate = self
    child.uiDelegate = self
    pendingWindows[requestId] = PendingWindow(
      openerViewId: viewId,
      url: url,
      childViewId: requestId,
      child: child,
    )
    emit(
      id: viewId, type: "windowRequested",
      payload: [
        "requestId": requestId,
        "targetUrl": url.absoluteString,
        "windowFeaturesJson": Self.windowFeaturesJson(windowFeatures),
      ])
    return child
  }

  /// The popup closed itself (`window.close`): retire its view and any
  /// pending request that still points at it.
  func webViewDidClose(_ webView: WKWebView) {
    for (requestId, pending) in Array(pendingWindows)
    where pending.child === webView {
      pendingWindows.removeValue(forKey: requestId)
    }
    guard let viewId = id(of: webView) else { return }
    webViews.removeValue(forKey: viewId)
    retirePopupRecords(viewId)
    emit(id: viewId, type: "disposed", payload: [:])
  }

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
    // WKOpenPanelParameters on iOS exposes only allowsMultipleSelection and
    // allowsDirectories: WebKit never surfaces the page's accept list here.
    // JSON null reports that limitation (an empty array would mean the page
    // specified no accepted types); the contract is documented in
    // doc/architecture.md.
    let acceptTypesJson = "null"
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
    let engineDecision: WKNavigationActionPolicy =
      navigationAction.shouldPerformDownload ? .download : .allow
    // WebKit loads the navigation request in the child returned from
    // createWebViewWith before the app has answered. Cancel it: the allow
    // branch of respondToWindow loads the pending url, and a denied popup
    // must make no request at all.
    if pendingWindows.values.contains(where: { $0.child === webView }) {
      decisionHandler(.cancel)
      return
    }
    // A load failure compares against this to name its frame.
    if navigationAction.targetFrame?.isMainFrame == true,
      let id = id(of: webView)
    {
      mainFrameTargets[id] = navigationAction.request.url
    }
    // Only a main-frame navigation is held: a subframe keeps WebKit's
    // decision so an opted-in page cannot stall its own resources.
    guard let id = id(of: webView),
      navigationAction.targetFrame?.isMainFrame == true,
      navigationPolicyViews.contains(id)
    else {
      decisionHandler(engineDecision)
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

extension WebViewHost {
  /// Decodes a headers JSON object, or nil when it is not a string map.
  ///
  /// An absent or empty value means no headers.
  static func httpHeaders(_ raw: String?) -> [String: String]? {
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
}

/// One held WebKit navigation decision, answered by the app.
enum PendingNavigationDecision {
  case action((WKNavigationActionPolicy) -> Void)
  case response((WKNavigationResponsePolicy) -> Void)
}
