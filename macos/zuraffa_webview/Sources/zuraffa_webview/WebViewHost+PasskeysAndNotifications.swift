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

extension WebViewHost {

  func routePasskeys(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "respondToPasskey": opRespondToPasskey(payload: payload, id: id, result: result)
    case "respondToNotificationPermission": opRespondToNotificationPermission(payload: payload, id: id, result: result)
    case "showNotification": opShowNotification(payload: payload, id: id, result: result)
    case "addContentBlockerRules": opAddContentBlockerRules(payload: payload, id: id, result: result)
    case "removeContentBlockerRules": opRemoveContentBlockerRules(payload: payload, id: id, result: result)
    case "printPage": opPrintPage(payload: payload, id: id, result: result)
    case "createPdf": opCreatePdf(payload: payload, id: id, result: result)
    case "captureScreenshot": opCaptureScreenshot(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opRespondToPasskey(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opRespondToNotificationPermission(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opShowNotification(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opAddContentBlockerRules(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      addContentBlockerRules(payload: payload, result: result)
  }

  func opRemoveContentBlockerRules(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      removeContentBlockerRules(payload: payload, result: result)
  }

  func opPrintPage(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opCreatePdf(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      let options = Self.json(payload["optionsJson"])
      let configuration = WKPDFConfiguration()
      if #available(macOS 14.0, *) {
        configuration.allowTransparentBackground =
          (options?["background"] as? Bool) == false
      }
      // A caller-supplied rect wins; otherwise export the whole document.
      // WKPDFConfiguration defaults to the visible bounds, which drops
      // everything below the fold.
      if let rect = Self.pdfRect(options?["rect"]) {
        configuration.rect = rect
      }
      webView.evaluateJavaScript(Self.pageStyle(options)) { value, _ in
        if (configuration.rect ?? .zero).isEmpty,
          let size = value as? [String: Any],
          let width = (size["width"] as? NSNumber)?.doubleValue,
          let height = (size["height"] as? NSNumber)?.doubleValue,
          width > 0, height > 0
        {
          configuration.rect = CGRect(
            x: 0, y: 0, width: width, height: height)
        }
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
            let nsError = error as NSError
            result([
              "ok": false, "code": "pdfExportFailed",
              "message":
                "\(nsError.localizedDescription) [\(nsError.domain) \(nsError.code)]",
            ])
          }
        }
      }
    // Merge repair: master carried crossed code here (the success lines lived
    // in the web-auth closure); arrrrny/zuraffa_webview#39.
  }

  func opCaptureScreenshot(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }
}
