import Flutter
import UIKit
import UniformTypeIdentifiers
import UserNotifications
import WebKit

extension WebViewHost {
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
        var root = document.documentElement, body = document.body;
        return {
          width: Math.max(root.scrollWidth, body ? body.scrollWidth : 0),
          height: Math.max(root.scrollHeight, body ? body.scrollHeight : 0),
        };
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

  /// Installs the passkey/notification page shim and its message handlers.
  ///
  /// The passkey channel uses a reply-based handler: the answer is delivered to
  /// the frame that sent the request, so a nested iframe or a popup is served
  /// by the same implementation as the main frame. The shim therefore runs in
  /// every frame.
  func installPasskeyShim(
    on controller: WKUserContentController, viewId: String,
    webAuthenticationSupport: String
  ) {
    guard !passkeyViews.contains(viewId) else { return }
    // The WebKit Swift overlay unified the reply-based registration under
    // `addScriptMessageHandler(_:contentWorld:name:)` in the Swift 6 / Xcode 16
    // SDKs; the pre-Swift-6 toolchain keeps the original spelling. The split is
    // keyed on the compiler, not the SDK: Xcode 16.4 (Swift 6.1) already
    // rejects `addScriptMessageHandlerWithReply` with a rename error.
    #if compiler(>=6.0)
      controller.addScriptMessageHandler(
        self, contentWorld: .page, name: "zuraffaPasskey")
    #else
      controller.addScriptMessageHandlerWithReply(
        self, contentWorld: .page, name: "zuraffaPasskey")
    #endif
    controller.add(self, name: "zuraffaNotifications")
    controller.addUserScript(
      WKUserScript(
        source: Self.passkeyShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    passkeyViews.insert(viewId)
    webAuthModes[viewId] = webAuthenticationSupport
  }

  /// The page asked for a WebAuthn ceremony or the availability probe.
  ///
  /// Every branch answers the originating frame exactly once through
  /// [reply]: a malformed request, a native ceremony result, or the app's
  /// later `respondToPasskey`.
  func handlePasskeyMessage(
    _ message: WKScriptMessage, reply: @escaping (Any?, String?) -> Void
  ) {
    guard let body = message.body as? [String: Any] else {
      reply(nil, "The passkey message is malformed")
      return
    }
    if body["kind"] as? String == "availability" {
      // Platform capability, not window presence.
      reply(PasskeyPlatform.isUserVerifyingPlatformAuthenticatorAvailable, nil)
      return
    }
    guard let webView = message.webView, let viewId = id(of: webView) else {
      reply(nil, "Unknown web view")
      return
    }
    let requestId = body["requestId"] as? String ?? ""
    // Validation happens before any UI: a malformed request never reaches the
    // app or the system (FR-003).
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
      reply(
        [
          "status": "failed", "code": "invalidRequest",
          "message": "The passkey request is malformed",
        ], nil)
      return
    }
    // The ceremony is gated on the requesting frame's origin: a frame may only
    // name a relying party it is equal to or a subdomain of. WebKit's own
    // WebAuthn origin check never runs behind the shim (FR-003).
    let originHost = message.frameInfo.securityOrigin.host.lowercased()
    let relyingPartyHost = relyingParty.lowercased()
    guard !originHost.isEmpty,
      originHost == relyingPartyHost
        || originHost.hasSuffix("." + relyingPartyHost)
    else {
      reply(
        [
          "status": "failed", "code": "invalidRequest",
          "message":
            "The relying party does not match the requesting frame's origin",
        ], nil)
      return
    }
    pendingPasskeys[requestId] = viewId
    passkeyReplies[requestId] = reply
    if webAuthModes[viewId] == "FOR_BROWSER" {
      beginNativeCeremony(
        requestId: requestId, webView: webView, ceremony: ceremony,
        relyingParty: relyingParty, challenge: challenge,
        userJson: body["userJson"] as? String, optionsJson: optionsJson)
      return
    }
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

  /// Runs the native ceremony for a request, or answers it at once when the
  /// view cannot present one.
  private func beginNativeCeremony(
    requestId: String, webView: WKWebView, ceremony: String,
    relyingParty: String, challenge: String, userJson: String?,
    optionsJson: String
  ) {
    guard let anchor = webView.window,
      PasskeyPlatform.canPresentCeremony(anchor: anchor)
    else {
      settlePasskey(
        requestId: requestId,
        result: [
          "status": "failed", "code": "notInteractive",
          "message":
            "The passkey ceremony needs an active foreground window",
        ])
      return
    }
    let native = PasskeyCeremony(
      kind: ceremony, relyingParty: relyingParty, challenge: challenge,
      userJson: userJson, optionsJson: optionsJson, anchor: anchor
    ) { [weak self] result in
      guard let self = self else { return }
      self.passkeyCeremonies.removeValue(forKey: requestId)
      switch result {
      case .success(let credentialJson):
        self.settlePasskey(
          requestId: requestId,
          result: ["status": "credential", "credentialJson": credentialJson])
      case .failure(let failure):
        self.settlePasskey(
          requestId: requestId,
          result: failure.code == "cancelled"
            ? ["status": "cancelled"]
            : [
              "status": "failed", "code": failure.code,
              "message": failure.message,
            ])
      }
    }
    passkeyCeremonies[requestId] = native
    native.begin()
  }

  /// Answers one outstanding passkey request in its originating frame.
  func settlePasskey(requestId: String, result: [String: Any]) {
    pendingPasskeys.removeValue(forKey: requestId)
    guard let reply = passkeyReplies.removeValue(forKey: requestId) else {
      return
    }
    reply(result, nil)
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
    // The app answered first: a running platform ceremony is ended so it
    // cannot answer the page a second time.
    if let ceremony = passkeyCeremonies.removeValue(forKey: requestId) {
      ceremony.cancel(
        PasskeyCeremonyFailure(
          code: "appAnswered", message: "The app answered the request"))
    }
    let status = encoded["status"] as? String ?? "failed"
    if status == "credential" {
      settlePasskey(
        requestId: requestId,
        result: [
          "status": "credential",
          "credentialJson": encoded["credentialJson"] as? String ?? "{}",
        ])
    } else if status == "cancelled" {
      settlePasskey(requestId: requestId, result: ["status": "cancelled"])
    } else {
      settlePasskey(
        requestId: requestId,
        result: [
          "status": "failed",
          "code": encoded["code"] as? String ?? "failed",
          "message": encoded["message"] as? String
            ?? "The passkey ceremony failed",
        ])
    }
    result(Self.ok(NSNull()))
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
    let point = session.location(in: webView)
    let group = DispatchGroup()
    let box = DroppedPayloadBox()
    for item in session.items {
      let provider = item.itemProvider
      let typeIdentifier =
        provider.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier)
        ? UTType.fileURL.identifier : UTType.item.identifier
      group.enter()
      provider.loadFileRepresentation(
        forTypeIdentifier: typeIdentifier
      ) { url, _ in
        defer { group.leave() }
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
        // Check the size before reading: a file past the remaining ceiling
        // is never loaded into memory (append still enforces the ceiling).
        let size =
          (try? destination.resourceValues(forKeys: [.fileSizeKey]).fileSize)
          ?? 0
        guard box.wouldAccept(size) else { return }
        let data = (try? Data(contentsOf: destination)) ?? Data()
        let mime =
          provider.registeredTypeIdentifiers
            .compactMap { UTType($0)?.preferredMIMEType }.first
          ?? UTType(filenameExtension: url.pathExtension)?.preferredMIMEType
          ?? "application/octet-stream"
        box.append([
          "name": url.lastPathComponent, "mime": mime,
          "data": data.base64EncodedString(),
        ], byteCount: data.count)
      }
    }
    group.notify(queue: .main) { [weak self, weak webView] in
      guard let self = self, let webView = webView else { return }
      self.deliverDrop(box.files, at: point, in: webView)
    }
  }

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

  /// The total file bytes one drop forwards to the page.
  ///
  /// The files cross into JavaScript as base64 strings, so an unbounded drop
  /// would trade a page's drop gesture for the whole process's memory. Files
  /// past the ceiling stay in the `takeDroppedFiles` buffer, drained by the
  /// app, and are not delivered to the page.
  static let maxDropDeliveryBytes = 64 * 1024 * 1024

  /// Forwards a file drop to the page the way a real drag would.
  ///
  /// Every file becomes a File in one DataTransfer; the events are dispatched
  /// at the drop point so a page's own drag handlers see the trusted shape.
  /// When the point lands on, or the page carries, a file input, the files
  /// are assigned there and its `input`/`change` events fire instead.
  func deliverDrop(
    _ files: [[String: Any]], at point: CGPoint, in webView: WKWebView
  ) {
    guard !files.isEmpty,
      let json = try? JSONSerialization.data(withJSONObject: files),
      let filesJson = String(data: json, encoding: .utf8)
    else { return }
    // The page's viewport is measured in CSS pixels while the drop point is
    // in view points: undo the page zoom before interpolating.
    let zoom = webView.pageZoom > 0 ? webView.pageZoom : 1
    let x = point.x / zoom
    let y = point.y / zoom
    let script = """
      (function () {
        var files = \(filesJson);
        function bytes(b64) {
          var raw = atob(b64), out = new Uint8Array(raw.length);
          for (var i = 0; i < raw.length; i++) out[i] = raw.charCodeAt(i);
          return out;
        }
        var transfer = new DataTransfer();
        files.forEach(function (f) {
          transfer.items.add(new File([bytes(f.data)], f.name, {type: f.mime}));
        });
        var x = \(x), y = \(y);
        var target = document.elementFromPoint(x, y) || document.body;
        var input = target.closest ? target.closest('input[type=file]') : null;
        if (!input) input = document.querySelector('input[type=file]');
        if (input) {
          try {
            input.files = transfer.files;
            input.dispatchEvent(new Event('input', {bubbles: true}));
            input.dispatchEvent(new Event('change', {bubbles: true}));
            return 'input';
          } catch (error) {
            // A non-mutable input refuses the assignment: fall through to
            // the drag events instead of losing the drop.
          }
        }
        ['dragenter', 'dragover', 'drop'].forEach(function (type) {
          var event;
          try {
            event = new DragEvent(type, {
              bubbles: true, cancelable: true, clientX: x, clientY: y,
              dataTransfer: transfer,
            });
          } catch (error) {
            event = new Event(type, {bubbles: true, cancelable: true});
            Object.defineProperty(event, 'clientX', {value: x});
            Object.defineProperty(event, 'clientY', {value: y});
            Object.defineProperty(event, 'dataTransfer', {value: transfer});
          }
          target.dispatchEvent(event);
        });
        return 'page';
      })();
      """
    webView.evaluateJavaScript(script, completionHandler: nil)
  }
}

/// The files one drop collected, shared across its asynchronous providers.
final class DroppedPayloadBox {
  private let lock = NSLock()
  private var stored: [[String: Any]] = []
  private var bytes = 0

  /// The files collected under the delivery ceiling.
  var files: [[String: Any]] {
    lock.lock()
    defer { lock.unlock() }
    return stored
  }

  /// Whether one more file of [byteCount] still fits under the ceiling.
  ///
  /// The answer is advisory: [append] re-checks under the same lock, so a
  /// concurrent provider can only cause a wasted read, never an overrun.
  func wouldAccept(_ byteCount: Int) -> Bool {
    lock.lock()
    defer { lock.unlock() }
    return bytes + byteCount <= WebViewHost.maxDropDeliveryBytes
  }

  /// Keeps one file when the drop stays under the delivery ceiling.
  func append(_ file: [String: Any], byteCount: Int) {
    lock.lock()
    defer { lock.unlock() }
    guard bytes + byteCount <= WebViewHost.maxDropDeliveryBytes else { return }
    bytes += byteCount
    stored.append(file)
  }
}
