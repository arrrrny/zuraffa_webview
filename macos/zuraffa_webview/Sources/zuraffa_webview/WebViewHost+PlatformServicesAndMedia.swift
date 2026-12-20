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

extension WebViewHost: ASWebAuthenticationPresentationContextProviding {
  public func presentationAnchor(for session: ASWebAuthenticationSession)
    -> ASPresentationAnchor
  {
    NSApplication.shared.keyWindow ?? NSApplication.shared.windows.first ?? NSWindow()
  }
}
extension WebViewHost {
  /// The defaults key holding only the non-secret index of stored credentials.
  private static let credentialKeysDefaultsKey = "zuraffa_webview_credential_keys"
  /// The Keychain service every credential item is filed under.
  private static let credentialKeychainService = "dev.zuraffa.webview.credentials"

  /// The Keychain query of one credential, keyed `realm@host`.
  private static func credentialQuery(_ key: String) -> [String: Any] {
    [
      kSecClass as String: kSecClassInternetPassword,
      kSecAttrServer as String: key,
      kSecAttrAccount as String: credentialKeychainService,
    ]
  }

  /// Loads the credentials index from defaults and each secret from Keychain.
  func loadCredentials() {
    let keys =
      UserDefaults.standard.stringArray(forKey: Self.credentialKeysDefaultsKey)
      ?? []
    for key in keys {
      var query = Self.credentialQuery(key)
      query[kSecReturnData as String] = true
      query[kSecMatchLimit as String] = kSecMatchLimitOne
      var item: CFTypeRef?
      guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
        let data = item as? Data,
        let object = try? JSONSerialization.jsonObject(with: data),
        let entry = object as? [String: String]
      else { continue }
      credentialStore[key] = entry
    }
  }

  /// Writes one credential to Keychain (or removes it when [entry] is nil) and
  /// keeps only its key in defaults.
  private func persistCredential(_ entry: [String: String]?, key: String) {
    var keys = Set(
      UserDefaults.standard.stringArray(forKey: Self.credentialKeysDefaultsKey)
        ?? [])
    SecItemDelete(Self.credentialQuery(key) as CFDictionary)
    if let entry = entry,
      let data = try? JSONSerialization.data(withJSONObject: entry)
    {
      var add = Self.credentialQuery(key)
      add[kSecValueData as String] = data
      if SecItemAdd(add as CFDictionary, nil) == errSecSuccess {
        keys.insert(key)
      }
    } else {
      keys.remove(key)
    }
    UserDefaults.standard.set(
      Array(keys), forKey: Self.credentialKeysDefaultsKey)
  }

  /// The tracing settings as the host currently knows them.
  private func tracingSettings() -> [String: Any] {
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

  /// The platform's print queue as `id`/`name`/`state` entries.
  private static func printJobs() -> [[String: Any]] {
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/lpstat")
    process.arguments = ["-o"]
    let pipe = Pipe()
    process.standardOutput = pipe
    guard (try? process.run()) != nil else { return [] }
    process.waitUntilExit()
    let output =
      String(data: pipe.fileHandleForReading.readDataToEndOfFile(), encoding: .utf8) ?? ""
    return output.split(separator: "\n").map { line in
      let parts = line.split(separator: " ")
      let id = parts.first.map(String.init) ?? ""
      return [
        "id": id,
        "name": parts.count > 2 ? String(parts[2]) : id,
        "state": "pending",
      ]
    }
  }

  /// Cancels one queued print job.
  private static func cancelPrintJob(_ jobId: String) {
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/cancel")
    process.arguments = [jobId]
    guard (try? process.run()) != nil else { return }
    process.waitUntilExit()
  }

  /// Maps a WebKit JavaScript error to the typed exception envelope.
  static func javascriptFailure(_ error: Error) -> [String: Any] {
    let nsError = error as NSError
    let line = nsError.userInfo["WKJavaScriptExceptionLineNumber"] ?? ""
    let column = nsError.userInfo["WKJavaScriptExceptionColumnNumber"] ?? ""
    let source = nsError.userInfo["WKJavaScriptExceptionSourceURL"] ?? ""
    let jsMessage = nsError.userInfo["WKJavaScriptExceptionMessage"] as? String
    return [
      "ok": true,
      "value": [
        "__zuraffaException": true,
        "message": jsMessage ?? nsError.localizedDescription,
        "stack": "\(source):\(line):\(column)",
      ],
    ]
  }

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

  /// A caller-supplied PDF rect, when the options carry one.
  static func pdfRect(_ raw: Any?) -> CGRect? {
    guard let map = raw as? [String: Any],
      let width = (map["width"] as? NSNumber)?.doubleValue,
      let height = (map["height"] as? NSNumber)?.doubleValue,
      width > 0, height > 0
    else { return nil }
    return CGRect(
      x: (map["x"] as? NSNumber)?.doubleValue ?? 0,
      y: (map["y"] as? NSNumber)?.doubleValue ?? 0,
      width: width, height: height)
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

  /// Starts the liveness watchdog once the first view exists.
  func startWatchdog() {
    guard watchdog == nil else { return }
    watchdog = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) {
      [weak self] _ in
      self?.checkHeartbeats()
    }
  }

  /// Reports a view whose page stopped heartbeating as unresponsive, once
  /// per stall (FR-005).
  private func checkHeartbeats() {
    let now = Date()
    for (viewId, last) in heartbeats {
      // WebKit suspends page timers while the view is hidden or offscreen, so
      // a stale heartbeat there is not evidence of an unresponsive process.
      guard let webView = webViews[viewId], webView.window != nil,
        !webView.isHidden,
        !reportedUnresponsive.contains(viewId)
      else { continue }
      if now.timeIntervalSince(last) > 15 {
        reportedUnresponsive.insert(viewId)
        emit(id: viewId, type: "processUnresponsive", payload: [:])
      }
    }
  }

}
extension WebViewHost {

  func routeServices(
    op: String, payload: [String: Any], id: String,
    result: @escaping FlutterResult
  ) -> Bool {
    switch op {
    case "storeCredentials": opStoreCredentials(payload: payload, id: id, result: result)
    case "readCredentials": opReadCredentials(payload: payload, id: id, result: result)
    case "deleteCredentials": opDeleteCredentials(payload: payload, id: id, result: result)
    case "startLocalhostServer": opStartLocalhostServer(payload: payload, id: id, result: result)
    case "stopLocalhostServer": opStopLocalhostServer(payload: payload, id: id, result: result)
    case "listServiceWorkers": opListServiceWorkers(payload: payload, id: id, result: result)
    case "unregisterServiceWorker": opUnregisterServiceWorker(payload: payload, id: id, result: result)
    case "configureTracing": opConfigureTracing(payload: payload, id: id, result: result)
    case "startTracing": opStartTracing(payload: payload, id: id, result: result)
    case "stopTracing": opStopTracing(payload: payload, id: id, result: result)
    case "startWebAuthSession": opStartWebAuthSession(payload: payload, id: id, result: result)
    case "saveWebArchive": opSaveWebArchive(payload: payload, id: id, result: result)
    case "openWebArchive": opOpenWebArchive(payload: payload, id: id, result: result)
    case "listPrintJobs": opListPrintJobs(payload: payload, id: id, result: result)
    case "cancelPrintJob": opCancelPrintJob(payload: payload, id: id, result: result)
    case "stopMediaCapture": opStopMediaCapture(payload: payload, id: id, result: result)
    default: return false
    }
    return true
  }

  func opStoreCredentials(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let host = payload["host"] as? String,
        let realm = payload["realm"] as? String,
        let username = payload["username"] as? String,
        let password = payload["password"] as? String
      else {
        result(Self.invalid("Credentials need host, realm, username and password"))
        return
      }
      let entry = [
        "host": host, "realm": realm, "username": username, "password": password,
      ]
      let key = "\(realm)@\(host)"
      credentialStore[key] = entry
      persistCredential(entry, key: key)
      result(Self.ok(entry))
  }

  func opReadCredentials(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let host = payload["host"] as? String,
        let realm = payload["realm"] as? String
      else {
        result(Self.invalid("Credentials need host and realm"))
        return
      }
      result(
        Self.ok(
          credentialStore["\(realm)@\(host)"]
            ?? ["host": host, "realm": realm, "username": "", "password": ""]))
  }

  func opDeleteCredentials(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let host = payload["host"] as? String,
        let realm = payload["realm"] as? String
      else {
        result(Self.invalid("Credentials need host and realm"))
        return
      }
      let key = "\(realm)@\(host)"
      credentialStore.removeValue(forKey: key)
      persistCredential(nil, key: key)
      result(Self.ok(NSNull()))
  }

  func opStartLocalhostServer(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let root = payload["root"] as? String,
        let port = payload["port"] as? Int,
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
        // The completion runs on LocalhostServer's serial queue, and
        // FlutterResult is platform-thread-only: every reply hops to main.
        switch outcome {
        case .success(let boundPort):
          DispatchQueue.main.async {
            result(
              Self.ok([
                "root": root, "port": Int(boundPort), "running": true,
              ]))
          }
        case .failure(let error):
          DispatchQueue.main.async {
            if let server = server, self?.localhostServer === server {
              self?.localhostServer = nil
            }
            result(Self.platformFailure("server", error))
          }
        }
      }
  }

  func opStopLocalhostServer(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      let root = localhostServer?.root ?? ""
      localhostServer?.stop()
      localhostServer = nil
      result(Self.ok(["root": root, "port": 0, "running": false]))
  }

  func opListServiceWorkers(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      WKWebsiteDataStore.default().fetchDataRecords(
        ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]
      ) { records in
        result(
          Self.ok(
            records.map {
              ["scope": $0.displayName, "state": "registered", "origin": $0.displayName]
            }))
      }
  }

  func opUnregisterServiceWorker(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let scope = payload["scope"] as? String else {
        result(Self.invalid("A service-worker scope is required"))
        return
      }
      let store = WKWebsiteDataStore.default()
      store.fetchDataRecords(ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations]) {
        records in
        let matching = records.filter { $0.displayName == scope }
        store.removeData(
          ofTypes: [WKWebsiteDataTypeServiceWorkerRegistrations], for: matching
        ) {
          // Dart decodes the remaining workers as a list, never a map.
          result(
            Self.ok(
              records.filter { $0.displayName != scope }.map {
                [
                  "scope": $0.displayName, "state": "registered",
                  "origin": $0.displayName,
                ]
              }))
        }
      }
  }

  func opConfigureTracing(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      tracingCategories = payload["categories"] as? [String] ?? []
      tracingDestination = payload["destination"] as? String
      result(Self.ok(tracingSettings()))
  }

  func opStartTracing(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      tracingActive = true
      result(Self.ok(tracingSettings()))
  }

  func opStopTracing(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      tracingActive = false
      result(Self.ok(tracingSettings()))
  }

  func opStartWebAuthSession(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let urlString = payload["url"] as? String,
        let callbackScheme = payload["callbackScheme"] as? String,
        let url = URL(string: urlString)
      else {
        result(Self.invalid("The session needs an http(s) URL and callback scheme"))
        return
      }
      let session = ASWebAuthenticationSession(
        url: url, callbackURLScheme: callbackScheme
      ) { [weak self] callbackURL, error in
        self?.webAuthSession = nil
        if let error = error {
          if (error as NSError).code == ASWebAuthenticationSessionError.canceledLogin.rawValue {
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
      session.start()
  }

  func opSaveWebArchive(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opOpenWebArchive(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }

  func opListPrintJobs(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      // lpstat blocks until it exits: run it off the main thread and answer
      // on the main thread.
      DispatchQueue.global(qos: .userInitiated).async {
        let jobs = Self.printJobs()
        DispatchQueue.main.async { result(Self.ok(jobs)) }
      }
  }

  func opCancelPrintJob(payload: [String: Any], id: String, result: @escaping FlutterResult) {
      guard let jobId = payload["jobId"] as? String else {
        result(Self.invalid("A print job id is required"))
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        Self.cancelPrintJob(jobId)
        let jobs = Self.printJobs()
        DispatchQueue.main.async { result(Self.ok(jobs)) }
      }
  }

  func opStopMediaCapture(payload: [String: Any], id: String, result: @escaping FlutterResult) {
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
  }
}
