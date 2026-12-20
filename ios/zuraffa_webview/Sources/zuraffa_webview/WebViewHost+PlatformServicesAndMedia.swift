import CryptoKit
import Flutter
import Network
import Security
import UIKit
import UniformTypeIdentifiers
import WebKit

extension WebViewHost {
  func handleDownloadOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
    case "respondToDownload":
      guard let requestId = payload["requestId"] as? String else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Unknown download request",
        ])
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
            Self.downloadDestination(
              requested, suggestedFilename: suggestedFilename))
        } else {
          answer(
            Self.downloadsDirectory()
              .appendingPathComponent(suggestedFilename))
        }
      } else {
        downloadAnswers[requestId] = allow
        if let requested = requested {
          downloadDestinations[requestId] = requested
        }
      }
      result(Self.ok(NSNull()))
    default:
      break
    }
  }

  func handlePlatformOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
    case "captureScreenshot":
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
        guard let image = image, let png = image.pngData() else {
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
    case "printPage":
      guard let webView = view(payload, result) else { return }
      guard let jobName = payload["jobName"] as? String, !jobName.isEmpty else {
        result(Self.invalid("Missing job name"))
        return
      }
      guard let window = Self.keyWindow() else {
        result([
          "ok": false, "code": "printUnavailable",
          "message": "No window to present the print dialog",
        ])
        return
      }
      let info = UIPrintInfo.printInfo()
      info.jobName = jobName
      info.outputType = .general
      let printer = UIPrintInteractionController.shared
      printer.printInfo = info
      printer.printFormatter = webView.viewPrintFormatter()
      let jobId = "print-\(UUID().uuidString)"
      let webViewId = self.id(of: webView) ?? ""
      let completion: UIPrintInteractionController.CompletionHandler = {
        _, completed, error in
        if completed {
          self.emit(
            id: webViewId, type: "printJobStateChanged",
            payload: ["jobId": jobId, "state": "completed"])
          result(Self.ok(["id": jobId, "name": jobName, "state": "completed"]))
        } else {
          let failure: [String: Any] = [
            "state": "failed", "code": "printFailed",
            "message": error?.localizedDescription ?? "The print operation failed",
          ]
          self.emit(
            id: webViewId, type: "printJobStateChanged",
            payload: ["jobId": jobId, "state": failure])
          result(Self.ok(["id": jobId, "name": jobName, "state": failure]))
        }
      }
      if !printer.present(
        from: window.bounds, in: window, animated: true,
        completionHandler: completion)
      {
        result([
          "ok": false, "code": "printUnavailable",
          "message": "The print dialog could not be presented",
        ])
      }
    case "createPdf":
      guard let webView = view(payload, result) else { return }
      let options = Self.jsonMap(payload["optionsJson"])
      let configuration = WKPDFConfiguration()
      if #available(iOS 17.0, *) {
        configuration.allowTransparentBackground =
          (options?["background"] as? Bool) == false
      }
      // Export the whole document: WKPDFConfiguration defaults to the
      // visible bounds, which drops everything below the fold.
      webView.evaluateJavaScript(Self.pageStyle(options)) { value, _ in
        if let size = value as? [String: Any],
          let width = (size["width"] as? NSNumber)?.doubleValue,
          let height = (size["height"] as? NSNumber)?.doubleValue,
          width > 0, height > 0
        {
          // The page reports CSS pixels while the PDF rect is in points:
          // scale by the page zoom.
          let zoom = webView.pageZoom > 0 ? webView.pageZoom : 1
          configuration.rect = CGRect(
            x: 0, y: 0, width: width * zoom, height: height * zoom)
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
    case "reportViewSize":
      guard let webView = view(payload, result) else { return }
      let width = (payload["width"] as? NSNumber)?.intValue ?? 0
      let height = (payload["height"] as? NSNumber)?.intValue ?? 0
      let ratio = (payload["devicePixelRatio"] as? NSNumber)?.doubleValue ?? 1
      // The page reads the embedded size from the global (or the resize
      // event's detail), so apply the values before nudging the layout.
      let script = """
        window.__zuraffaViewSize = {width: \(width), height: \(height), \
        devicePixelRatio: \(ratio)};
        window.dispatchEvent(new Event('resize'));
        """
      webView.evaluateJavaScript(script) { _, _ in
        result(Self.ok(NSNull()))
      }
    case "insertText":
      guard let webView = view(payload, result) else { return }
      guard let text = payload["text"] as? String else {
        result(Self.invalid("Missing text"))
        return
      }
      let script =
        "document.execCommand('insertText', false, \(Self.literal(text)));"
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result([
            "ok": false, "code": "javascriptException",
            "message": error.localizedDescription,
          ])
        } else {
          result(Self.ok(NSNull()))
        }
      }
    case "startLocalhostServer":
      guard let root = payload["root"] as? String,
        let port = payload["port"] as? Int,
        port > 0,
        let rawPort = UInt16(exactly: port)
      else {
        result(Self.invalid("The server needs a root and a port 1..65535"))
        return
      }
      // The old listener releases the port before the new one binds.
      localhostServer?.stop()
      localhostServer = nil
      let server = LocalhostServer(root: root, port: rawPort)
      localhostServer = server
      server.start { [weak self, weak server] outcome in
        switch outcome {
        case .success(let boundPort):
          result(
            Self.ok([
              "root": root, "port": Int(boundPort), "running": true,
            ]))
        case .failure(let error):
          if let server = server, self?.localhostServer === server {
            self?.localhostServer = nil
          }
          result(Self.platformFailure("server", error))
        }
      }
    case "listServiceWorkers":
      WKWebsiteDataStore.default().fetchDataRecords(
        ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]
      ) { records in
        result(
          Self.ok(
            records.map {
              ["scope": $0.displayName, "state": "registered", "origin": $0.displayName]
            }))
      }
    case "unregisterServiceWorker":
      guard let scope = payload["scope"] as? String else {
        result(Self.invalid("A service-worker scope is required"))
        return
      }
      // WebKit files a registration under its origin, not its scope: a scope
      // URL is therefore matched on scheme://host[:port].
      var origin: String?
      if let url = URL(string: scope), let scheme = url.scheme,
        let host = url.host
      {
        var value = "\(scheme)://\(host)"
        if let port = url.port { value += ":\(port)" }
        origin = value
      }
      let store = WKWebsiteDataStore.default()
      store.fetchDataRecords(ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]) {
        records in
        let matches: (WKWebsiteDataRecord) -> Bool = { record in
          guard let origin = origin else { return record.displayName == scope }
          return record.displayName.caseInsensitiveCompare(origin) == .orderedSame
        }
        let matching = records.filter(matches)
        let remaining = records.filter { !matches($0) }
        // Dart decodes the remaining workers as a list, never a map.
        let reply = {
          result(
            Self.ok(
              remaining.map {
                [
                  "scope": $0.displayName, "state": "registered",
                  "origin": $0.displayName,
                ]
              }))
        }
        if matching.isEmpty {
          reply()
        } else {
          store.removeData(
            ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations], for: matching,
            completionHandler: reply)
        }
      }
    case "saveWebArchive":
      guard let webView = view(payload, result) else { return }
      webView.createWebArchiveData { archiveResult in
        switch archiveResult {
        case .success(let data):
          result(
            Self.ok([
              "bytes": data.base64EncodedString(),
              "mimeType": "application/x-webarchive",
            ]))
        case .failure(let error):
          result([
            "ok": false, "code": "unknown",
            "message": error.localizedDescription,
          ])
        }
      }
    case "openWebArchive":
      guard let webView = view(payload, result) else { return }
      guard let encoded = payload["data"] as? String,
        let data = Data(base64Encoded: encoded), !data.isEmpty
      else {
        result([
          "ok": false, "code": "invalidRequest",
          "message": "Missing archive data",
        ])
        return
      }
      // A saved webarchive is a binary plist: the text loader would mangle it,
      // so it is written out and reopened as a file URL (FR-005).
      let archiveURL = FileManager.default.temporaryDirectory
        .appendingPathComponent("zuraffa-archive-\(UUID().uuidString).webarchive")
      do {
        try data.write(to: archiveURL, options: .atomic)
      } catch {
        result([
          "ok": false, "code": "unknown",
          "message": error.localizedDescription,
        ])
        return
      }
      webView.loadFileURL(
        archiveURL, allowingReadAccessTo: archiveURL.deletingLastPathComponent())
      result(Self.ok(NSNull()))
    case "stopMediaCapture":
      guard let webView = view(payload, result) else { return }
      webView.evaluateJavaScript(Self.stopMediaScript) { value, error in
        if let error = error {
          result([
            "ok": false, "code": "javascriptException",
            "message": error.localizedDescription,
          ])
          return
        }
        result(Self.ok(value ?? ["camera": false, "microphone": false]))
      }
    default:
      break
    }
  }

  func handleCaptureOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
    case "setProxy":
      let profileId = payload["profileId"] as? String
      guard let host = payload["host"] as? String,
        let port = payload["port"] as? Int
      else {
        proxySettings.removeValue(forKey: proxyKey(profileId))
        applyProxy(nil, profileId: profileId)
        result(Self.ok(["bypassList": [String]()]))
        return
      }
      guard #available(iOS 17.0, *) else {
        // Refuse before mutating: WebKit cannot route a proxy per data store
        // on this OS, and reporting the route as applied would be a silent lie.
        result(Self.unsupported(
          "Per-profile proxy routing requires iOS 17 or newer"))
        return
      }
      var settings: [String: Any] = ["host": host, "port": port]
      if let username = payload["username"] as? String {
        settings["username"] = username
      }
      if let password = payload["password"] as? String {
        settings["password"] = password
      }
      settings["bypassList"] = payload["bypassList"] as? [String] ?? []
      proxySettings[proxyKey(profileId)] = settings
      applyProxy(settings, profileId: profileId)
      result(Self.ok(settings))
    case "takeDroppedFiles":
      guard let id = payload["webViewId"] as? String else {
        result(Self.invalid("Missing webViewId"))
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
    default:
      break
    }
  }

  func beginDownload(_ download: WKDownload, in webView: WKWebView) {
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

  func finishDownload(_ download: WKDownload) {
    guard let requestId = downloadRequestIds.removeValue(
      forKey: ObjectIdentifier(download))
    else { return }
    downloadObservers.removeValue(forKey: requestId)?.invalidate()
    downloadViews.removeValue(forKey: requestId)
    pendingDownloads.removeValue(forKey: requestId)
    downloadAnswers.removeValue(forKey: requestId)
    downloadDestinations.removeValue(forKey: requestId)
  }

  static func downloadsDirectory() -> URL {
    // `.downloadsDirectory` is not served on iOS: downloads live under the
    // app's Documents container.
    FileManager.default.urls(
      for: .documentDirectory, in: .userDomainMask
    )[0].appendingPathComponent("Downloads", isDirectory: true)
  }

  /// The file to write: [requested] itself when it is a file, or
  /// `requested/<suggestedFilename>` when it is a directory.
  ///
  /// `URL.hasDirectoryPath` is lexical, so an existing directory without a
  /// trailing slash would be mistaken for a file; the resource value stats
  /// the path instead.
  static func downloadDestination(
    _ requested: URL, suggestedFilename: String
  ) -> URL {
    let values = try? requested.resourceValues(forKeys: [.isDirectoryKey])
    let isDirectory = values?.isDirectory ?? false
    return isDirectory
      ? requested.appendingPathComponent(suggestedFilename)
      : requested
  }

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
        Self.downloadDestination(
          destination, suggestedFilename: suggestedFilename))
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

  // MARK: Navigation policy

  /// The tracing settings as the host currently knows them.
  func tracingSettings() -> [String: Any] {
    [
      "categories": tracingCategories,
      "destination": tracingDestination ?? NSNull(),
    ]
  }

  /// Forwards the page's performance entries while tracing is active.
  ///
  /// Entries are filtered by `tracingCategories` (all entries when empty). A
  /// `tracingDestination` of `console` logs them, any other value appends JSON
  /// lines to that file, and no destination streams them to the Dart channel.
  func collectTrace(_ entries: [[String: Any]]) {
    guard tracingActive else { return }
    let filtered =
      tracingCategories.isEmpty
      ? entries
      : entries.filter {
        tracingCategories.contains($0["category"] as? String ?? "")
      }
    guard !filtered.isEmpty else { return }
    if let destination = tracingDestination, !destination.isEmpty {
      if destination == "console" {
        for entry in filtered {
          NSLog("trace: %@", entry.description as NSString)
        }
      } else {
        appendTrace(filtered, to: destination)
      }
      return
    }
    for entry in filtered {
      channel.invokeMethod(
        "event", arguments: ["type": "traceEvent", "payload": entry])
    }
  }

  /// Appends [entries] as JSON lines to the file at [path].
  private func appendTrace(_ entries: [[String: Any]], to path: String) {
    var lines: [String] = []
    for entry in entries {
      guard let data = try? JSONSerialization.data(withJSONObject: entry),
        let line = String(data: data, encoding: .utf8)
      else { continue }
      lines.append(line)
    }
    guard !lines.isEmpty else { return }
    let text = lines.joined(separator: "\n") + "\n"
    let url = URL(fileURLWithPath: path)
    if let handle = try? FileHandle(forWritingTo: url) {
      defer { try? handle.close() }
      _ = try? handle.seekToEnd()
      try? handle.write(contentsOf: Data(text.utf8))
    } else {
      try? text.write(to: url, atomically: true, encoding: .utf8)
    }
  }
}
