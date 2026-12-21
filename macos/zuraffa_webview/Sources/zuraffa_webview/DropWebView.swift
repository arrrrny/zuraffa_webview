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

/// A [WKWebView] that accepts file drops and reports them to its owner.
final class DropWebView: WKWebView {
  var onFilesDropped: (([URL]) -> Void)?
  /// The app-defined context-menu entries, additive to the system entries.
  var contextMenuEntries: [(id: String, label: String)] = []
  var onContextMenuEntrySelected: ((String) -> Void)?

  /// Appends the app-defined entries to the menu the page opened.
  override func willOpenMenu(_ menu: NSMenu, with event: NSEvent) {
    super.willOpenMenu(menu, with: event)
    menu.items.removeAll { $0.target === self }
    for entry in contextMenuEntries {
      let item = NSMenuItem(
        title: entry.label, action: #selector(pickContextMenuEntry(_:)),
        keyEquivalent: "")
      item.target = self
      item.representedObject = entry.id
      menu.addItem(item)
    }
  }

  @objc private func pickContextMenuEntry(_ sender: NSMenuItem) {
    guard let id = sender.representedObject as? String else { return }
    onContextMenuEntrySelected?(id)
  }

  override init(frame: CGRect, configuration: WKWebViewConfiguration) {
    super.init(frame: frame, configuration: configuration)
    registerForDraggedTypes([.fileURL])
  }

  required init?(coder: NSCoder) {
    super.init(coder: coder)
    registerForDraggedTypes([.fileURL])
  }

  private func fileURLs(_ info: NSDraggingInfo) -> [URL] {
    let objects = info.draggingPasteboard.readObjects(
      forClasses: [NSURL.self],
      options: [.urlReadingFileURLsOnly: true])
    return objects as? [URL] ?? []
  }

  override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
    fileURLs(sender).isEmpty ? [] : .copy
  }

  override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
    let urls = fileURLs(sender)
    guard !urls.isEmpty else { return false }
    onFilesDropped?(urls)
    deliverDrop(urls, at: convert(sender.draggingLocation, from: nil))
    return true
  }

  /// The total file bytes one drop forwards to the page.
  ///
  /// The files cross into JavaScript as base64 strings, so an unbounded drop
  /// would trade a page's drop gesture for the whole process's memory. Files
  /// past the ceiling stay in the `takeDroppedFiles` buffer, drained by the
  /// app, and are not delivered to the page.
  static let maxDropDeliveryBytes = 64 * 1024 * 1024

  /// Forwards a file drop to the page the way a real drag would.
  ///
  /// Every file becomes a [File] in one [DataTransfer]; the events are
  /// dispatched at the drop point (in viewport coordinates) so a page's own
  /// drag handlers see the trusted shape. When the point lands on, or the
  /// page carries, a file input, the files are assigned there and its
  /// `input`/`change` events fire instead.
  private func deliverDrop(_ urls: [URL], at point: CGPoint) {
    // Reading the files can stall and allocate, so size-check and read them
    // off the main thread, then come back to dispatch the script.
    DispatchQueue.global(qos: .userInitiated).async { [weak self] in
      var files: [[String: Any]] = []
      var total = 0
      for url in urls {
        // Check the size before reading: a file past the ceiling is skipped
        // without ever being loaded into memory.
        let size =
          (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        if total + size > Self.maxDropDeliveryBytes { continue }
        guard let data = try? Data(contentsOf: url) else { continue }
        if total + data.count > Self.maxDropDeliveryBytes { continue }
        total += data.count
        let type =
          (try? url.resourceValues(forKeys: [.contentTypeKey]).contentType)
          ?? UTType(filenameExtension: url.pathExtension)
        files.append([
          "name": url.lastPathComponent,
          "mime": type?.preferredMIMEType ?? "application/octet-stream",
          "data": data.base64EncodedString(),
        ])
      }
      guard !files.isEmpty,
        let json = try? JSONSerialization.data(withJSONObject: files),
        let filesJson = String(data: json, encoding: .utf8)
      else { return }
      DispatchQueue.main.async {
        self?.dispatchDrop(filesJson, at: point)
      }
    }
  }

  /// Runs the drop script: viewport geometry and JavaScript are main-thread.
  private func dispatchDrop(_ filesJson: String, at point: CGPoint) {
    // The page's viewport is measured in CSS pixels while the drop point is
    // in view points: undo the page zoom before interpolating.
    let zoom = pageZoom > 0 ? pageZoom : 1
    // The page's viewport has a top-left origin; an unflipped view measures
    // from the bottom.
    let x = point.x / zoom
    let y = (isFlipped ? point.y : bounds.height - point.y) / zoom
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
    evaluateJavaScript(script, completionHandler: nil)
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

  func create(withViewIdentifier viewId: Int64, arguments args: Any?) -> NSView {
    let params = args as? [String: Any] ?? [:]
    let webViewId = params["webViewId"] as? String ?? ""
    return host.webView(for: webViewId) ?? WKWebView(frame: .zero)
  }

  func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol)? {
    FlutterStandardMessageCodec.sharedInstance()
  }

}

/// Fires one callback when a page finishes or fails its first load.
///
/// `WKWebView.navigationDelegate` is weak, so `withStoragePage` keeps this
/// alive through the closure until the load settles.
final class NavigationOnce: NSObject, WKNavigationDelegate {
  init(_ completion: @escaping (Error?) -> Void) {
    self.completion = completion
  }

  let completion: (Error?) -> Void
  private var fired = false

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

  private func finish(_ error: Error?) {
    if fired { return }
    fired = true
    completion(error)
  }
}

// MARK: - UI delegate surface (spec 006)

extension WebViewHost {
  // MARK: JavaScript dialogs (FR-001)

  func webView(
    _ webView: WKWebView,
    runJavaScriptAlertPanelWithMessage message: String,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping () -> Void
  ) {
    enqueueDialog(
      webView, kind: "alert", message: message, defaultText: ""
    ) { _, _ in completionHandler() }
  }

  func webView(
    _ webView: WKWebView,
    runJavaScriptConfirmPanelWithMessage message: String,
    initiatedByFrame frame: WKFrameInfo,
    completionHandler: @escaping (Bool) -> Void
  ) {
    enqueueDialog(
      webView, kind: "confirm", message: message, defaultText: ""
    ) { accepted, _ in completionHandler(accepted) }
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

  /// Registers one dialog and tells the app. The documented default (dismiss)
  /// is applied by the Dart adapter when the app does not answer.
  private func enqueueDialog(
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

  // MARK: New windows (FR-007)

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

  private static func windowFeaturesJson(_ features: WKWindowFeatures) -> String {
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
    guard let data = try? JSONSerialization.data(withJSONObject: map),
      let text = String(data: data, encoding: .utf8)
    else { return "{}" }
    return text
  }

  // MARK: File chooser (FR-008)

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
    // WKOpenPanelParameters on macOS exposes only allowsMultipleSelection and
    // allowsDirectories: WebKit never surfaces the page's accept list here, so
    // the hook reports the same limitation as the iOS host. JSON null means
    // "no filter known" (an empty array would mean the page specified no
    // accepted types); the contract is documented in doc/architecture.md.
    let acceptTypesJson = "null"
    emit(
      id: viewId, type: "fileChooserRequested",
      payload: [
        "requestId": requestId,
        "acceptTypesJson": acceptTypesJson,
        "allowsMultiple": parameters.allowsMultipleSelection,
      ])
  }

  // MARK: Permission requests (FR-006)

  /// Asks the app before the page gets camera or microphone access.
  ///
  /// Geolocation has no WKUIDelegate hook on macOS: WebKit defers to the
  /// platform's own permission UI, which is the spec's documented assumption
  /// when the app does not answer. Notification permission is served by the
  /// notification shim (spec 011).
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

  // MARK: Downloads (FR-010)

  func webView(
    _ webView: WKWebView,
    navigationAction: WKNavigationAction,
    didBecome download: WKDownload
  ) {
    beginDownload(download, in: webView)
  }

  func webView(
    _ webView: WKWebView,
    navigationResponse: WKNavigationResponse,
    didBecome download: WKDownload
  ) {
    beginDownload(download, in: webView)
  }

  private func beginDownload(_ download: WKDownload, in webView: WKWebView) {
    guard let viewId = id(of: webView) else {
      download.cancel(nil)
      return
    }
    nextRequestId += 1
    let requestId = "download-\(nextRequestId)"
    download.delegate = self
    downloadRequestIds[ObjectIdentifier(download)] = requestId
    downloadViews[requestId] = viewId
    let info = lastResponseInfo[viewId]
    emit(
      id: viewId, type: "downloadRequested",
      payload: [
        "requestId": requestId,
        "url": info?.2 ?? "",
        "mimeType": info?.0 ?? "",
        "filename": info?.1 ?? "",
        "disposition": "attachment",
      ])
    downloadObservers[requestId] = download.progress.observe(
      \.completedUnitCount, options: [.new]
    ) { [weak self] progress, _ in
      guard let self, let viewId = self.downloadViews[requestId] else { return }
      self.emit(
        id: viewId, type: "downloadProgress",
        payload: [
          "downloadId": requestId,
          "receivedBytes": progress.completedUnitCount,
          "totalBytes": progress.totalUnitCount,
          "done": progress.isFinished,
        ])
    }
  }

  func download(
    _ download: WKDownload,
    decideDestinationUsing response: URLResponse,
    suggestedFilename: String,
    completionHandler: @escaping (URL?) -> Void
  ) {
    guard let requestId = downloadRequestIds[ObjectIdentifier(download)]
    else {
      completionHandler(nil)
      return
    }
    if let allow = downloadAnswers.removeValue(forKey: requestId) {
      let requested = downloadDestinations.removeValue(forKey: requestId)
      guard allow else {
        completionHandler(nil)
        return
      }
      let destination = requested ?? Self.downloadsDirectory()
      completionHandler(
        destination.hasDirectoryPath
          ? destination.appendingPathComponent(suggestedFilename)
          : destination)
      return
    }
    pendingDownloads[requestId] = (suggestedFilename, completionHandler)
  }

  func downloadDidFinish(_ download: WKDownload) {
    finishDownload(download)
  }

  func download(
    _ download: WKDownload, didFailWithError error: Error,
    resumeData: Data?
  ) {
    finishDownload(download)
  }

  private func finishDownload(_ download: WKDownload) {
    guard let requestId = downloadRequestIds.removeValue(
      forKey: ObjectIdentifier(download))
    else { return }
    downloadObservers.removeValue(forKey: requestId)?.invalidate()
    downloadViews.removeValue(forKey: requestId)
    pendingDownloads.removeValue(forKey: requestId)
    downloadAnswers.removeValue(forKey: requestId)
    downloadDestinations.removeValue(forKey: requestId)
  }

  private static func downloadsDirectory() -> URL {
    FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask)[0]
  }
}
extension WebViewHost {

  func routeDrop(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "takeDroppedFiles": opTakeDroppedFiles(payload: payload, id: id, result: result)
    case "setPullToRefresh": opSetPullToRefresh(payload: payload, id: id, result: result)
    case "setContextMenuEntries": opSetContextMenuEntries(payload: payload, id: id, result: result)
    case "respondToPermission": opRespondToPermission(payload: payload, id: id, result: result)
    case "respondToWindow": opRespondToWindow(payload: payload, id: id, result: result)
    case "respondToNavigation": opRespondToNavigation(payload: payload, id: id, result: result)
    case "respondToFileChooser": opRespondToFileChooser(payload: payload, id: id, result: result)
    case "respondToDownload": opRespondToDownload(payload: payload, id: id, result: result)
    case "respondToContextMenu": opRespondToContextMenu(payload: payload, id: id, result: result)
    case "respondToJavaScriptDialog": opRespondToJavaScriptDialog(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opTakeDroppedFiles(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let id = payload["webViewId"] as? String else {
        result([
          "ok": false, "code": "invalidRequest", "message": "Missing webViewId",
        ])
        return
      }
      let urls = droppedFiles.removeValue(forKey: id) ?? []
      result(
        Self.ok(
          urls.map { url -> [String: Any] in
            let type =
              (try? url.resourceValues(forKeys: [.contentTypeKey]).contentType)
              ?? UTType(filenameExtension: url.pathExtension)
            return [
              "path": url.path, "mimeType": type?.preferredMIMEType ?? "",
            ]
          }))
  }

  func opSetPullToRefresh(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let id = payload["webViewId"] as? String,
        webViews[id] != nil
      else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      let enabled = payload["enabled"] as? Bool ?? false
      if enabled { pullToRefreshViews.insert(id) } else {
        pullToRefreshViews.remove(id)
      }
      webViews[id]?.evaluateJavaScript(
        "window.__zuraffaPullToRefresh && window.__zuraffaPullToRefresh.set(\(enabled));"
      ) { _, _ in
        result(Self.ok(NSNull()))
      }
  }

  func opSetContextMenuEntries(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let webView = view(payload, result) else { return }
      guard let dropView = webView as? DropWebView else {
        result([
          "ok": false, "code": "unsupported",
          "message": "This view does not carry a context menu",
        ])
        return
      }
      let entries = (payload["entries"] as? [[String: Any]] ?? []).compactMap {
        entry -> (id: String, label: String)? in
        guard let id = entry["id"] as? String,
          let label = entry["label"] as? String
        else { return nil }
        return (id: id, label: label)
      }
      dropView.contextMenuEntries = entries
      result(Self.ok(NSNull()))
  }

  func opRespondToPermission(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let requestId = payload["requestId"] as? String,
        let decision = pendingPermissionDecisions.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown permission request"))
        return
      }
      permissionDecisionViews.removeValue(forKey: requestId)
      decision((payload["granted"] as? Bool ?? false) ? .grant : .deny)
      result(Self.ok(NSNull()))
  }

  func opRespondToWindow(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let requestId = payload["requestId"] as? String,
        let pending = pendingWindows.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown window request"))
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

  func opRespondToFileChooser(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let requestId = payload["requestId"] as? String,
        let answer = pendingFileChoosers.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown file chooser request"))
        return
      }
      fileChooserViews.removeValue(forKey: requestId)
      let paths = payload["paths"] as? [String] ?? []
      answer(paths.isEmpty ? nil : paths.map { URL(fileURLWithPath: $0) })
      result(Self.ok(NSNull()))
  }

  func opRespondToDownload(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let requestId = payload["requestId"] as? String else {
        result(Self.invalid("Unknown download request"))
        return
      }
      let allow = payload["allow"] as? Bool ?? false
      let requested = (payload["destinationPath"] as? String).flatMap {
        $0.isEmpty ? nil : URL(fileURLWithPath: $0)
      }
      if let (suggestedFilename, answer) = pendingDownloads.removeValue(
        forKey: requestId)
      {
        if !allow {
          answer(nil)
        } else if let requested = requested {
          answer(
            requested.hasDirectoryPath
              ? requested.appendingPathComponent(suggestedFilename)
              : requested)
        } else {
          answer(
            FileManager.default.urls(
              for: .downloadsDirectory, in: .userDomainMask
            )[0].appendingPathComponent(suggestedFilename))
        }
      } else {
        // The delegate has not asked for a destination yet; remember the
        // answer for it.
        downloadAnswers[requestId] = allow
        if let requested = requested {
          downloadDestinations[requestId] = requested
        }
      }
      result(Self.ok(NSNull()))
  }

  func opRespondToContextMenu(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let requestId = payload["requestId"] as? String,
        pendingContextMenus.removeValue(forKey: requestId) != nil
      else {
        result(Self.invalid("Unknown context menu request"))
        return
      }
      result(Self.ok(NSNull()))
  }

  func opRespondToJavaScriptDialog(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let requestId = payload["requestId"] as? String,
        let answer = pendingDialogs.removeValue(forKey: requestId)
      else {
        result(Self.invalid("Unknown dialog request"))
        return
      }
      dialogViews.removeValue(forKey: requestId)
      answer(payload["accepted"] as? Bool ?? false, payload["text"] as? String)
      result(Self.ok(NSNull()))
  }
}
