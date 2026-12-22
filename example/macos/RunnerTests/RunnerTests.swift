import AuthenticationServices
import Cocoa
import FlutterMacOS
import Testing
import WebKit

// If your plugin has been explicitly set to "type: .dynamic" in the Package.swift,
// you will need to add your plugin as a dependency of RunnerTests within Xcode.

@testable import zuraffa_webview

/// A binary messenger with no engine behind it: the plugin only installs its
/// method-call handler, and these tests drive [ZuraffaWebviewPlugin.handle]
/// directly instead of sending channel calls.
private final class NullBinaryMessenger: NSObject, FlutterBinaryMessenger {
  func send(onChannel name: String, message: Data?) {}

  func send(
    onChannel name: String, message: Data?, binaryReply callback: FlutterBinaryReply?
  ) {
    callback?(nil)
  }

  func setMessageHandlerOnChannel(
    _ channel: String, binaryMessageHandler handler: FlutterBinaryMessageHandler? = nil
  ) -> FlutterBinaryMessengerConnection {
    0
  }

  func cleanUpConnection(_ connection: FlutterBinaryMessengerConnection) {}
}

struct RunnerTests {

  /// Every persistent store identifier the OS lists for this app.
  @available(macOS 14.0, *)
  @MainActor
  private func allStoreIdentifiers() async -> [UUID] {
    await withCheckedContinuation { continuation in
      WKWebsiteDataStore.fetchAllDataStoreIdentifiers {
        continuation.resume(returning: $0)
      }
    }
  }

  /// Waits (bounded) for the OS enumeration to list every identifier: a new
  /// `WKWebsiteDataStore` materializes on disk asynchronously, so a single
  /// immediate read races it.
  @available(macOS 14.0, *)
  @MainActor
  private func waitForStoreIdentifiers(
    _ ids: [UUID], timeout: TimeInterval = 15
  ) async -> [UUID] {
    let deadline = Date().addingTimeInterval(timeout)
    var listed = await allStoreIdentifiers()
    while !ids.allSatisfy({ listed.contains($0) }) && Date() < deadline {
      do { try await Task.sleep(nanoseconds: 250_000_000) } catch { break }
      listed = await allStoreIdentifiers()
    }
    return listed
  }

  /// The os-level half of `sweepOrphanedStores`: an active profile's store
  /// survives the sweep while an orphaned one is removed.
  ///
  /// It sweeps every store this example app owns that is not in the active
  /// list, so it runs against the example app's own (throwaway) container.
  @Test @MainActor func sweepOrphanedStoresKeepsActiveAndRemovesOrphan() async throws {
    guard #available(macOS 14.0, *) else { return }
    let plugin = ZuraffaWebviewPlugin(
      channel: FlutterMethodChannel(
        name: "zuraffa_webview.itest",
        binaryMessenger: NullBinaryMessenger()
      ))
    let suffix = UUID().uuidString
    let active = "itest-active-\(suffix)"
    let orphan = "itest-orphan-\(suffix)"
    let activeId = ZuraffaWebviewPlugin.storeIdentifier(for: active)
    let orphanId = ZuraffaWebviewPlugin.storeIdentifier(for: orphan)

    // Instantiating a store materializes its on-disk directory, which is what
    // the OS enumeration lists.
    let activeStore = WKWebsiteDataStore(forIdentifier: activeId)
    let orphanStore = WKWebsiteDataStore(forIdentifier: orphanId)
    _ = activeStore
    _ = orphanStore

    let before = await waitForStoreIdentifiers([activeId, orphanId])
    #expect(before.contains(activeId))
    #expect(before.contains(orphanId))

    let call = FlutterMethodCall(
      methodName: "invoke",
      arguments: [
        "v": 1,
        "id": "itest",
        "op": "sweepOrphanedStores",
        "payload": ["activeProfileIds": [active]],
      ] as [String: Any]
    )
    let reply = await withCheckedContinuation {
      (continuation: CheckedContinuation<[String: Any], Never>) in
      plugin.handle(call) { value in
        continuation.resume(returning: (value as? [String: Any]) ?? [:])
      }
    }

    #expect(reply["ok"] as? Bool == true)
    let report = reply["value"] as? [String: Any]
    let removed: [String] = (report?["removedIdentifiers"] as? [String]) ?? []
    #expect((report?["sweptCount"] as? Int) == removed.count)
    #expect(removed.contains(orphanId.uuidString))
    #expect(!removed.contains(activeId.uuidString))
    let after = await allStoreIdentifiers()
    #expect(after.contains(activeId))
    #expect(!after.contains(orphanId))
  }

  /// Drives one plugin operation through the method-call boundary and returns
  /// its reply envelope.
  @MainActor
  private func invoke(
    _ plugin: ZuraffaWebviewPlugin, op: String, payload: [String: Any]
  ) async -> [String: Any] {
    let call = FlutterMethodCall(
      methodName: "invoke",
      arguments: ["v": 1, "id": "itest", "op": op, "payload": payload] as [String: Any]
    )
    return await withCheckedContinuation {
      (continuation: CheckedContinuation<[String: Any], Never>) in
      plugin.handle(call) { value in
        continuation.resume(returning: (value as? [String: Any]) ?? [:])
      }
    }
  }

  /// The proxy registry is keyed by profile: two profiles keep their own
  /// route, and clearing one leaves the other in place.
  ///
  /// It runs against the example app's own (throwaway) container, so the
  /// stores it materializes are swept like the orphaned-store test's.
  @Test @MainActor func proxyRoutesStayPerProfile() async throws {
    guard #available(macOS 14.0, *) else { return }
    let plugin = ZuraffaWebviewPlugin(
      channel: FlutterMethodChannel(
        name: "zuraffa_webview.itest",
        binaryMessenger: NullBinaryMessenger()
      ))
    let suffix = UUID().uuidString
    let work = "itest-proxy-work-\(suffix)"
    let home = "itest-proxy-home-\(suffix)"

    let workSet = await invoke(
      plugin, op: "setProxy",
      payload: [
        "profileId": work, "host": "work.proxy", "port": 3128,
        "bypassList": [String](),
      ])
    #expect(workSet["ok"] as? Bool == true)
    let homeSet = await invoke(
      plugin, op: "setProxy",
      payload: [
        "profileId": home, "host": "home.proxy", "port": 8080,
        "bypassList": [String](),
      ])
    #expect(homeSet["ok"] as? Bool == true)

    let workRead = await invoke(plugin, op: "readProxy", payload: ["profileId": work])
    let homeRead = await invoke(plugin, op: "readProxy", payload: ["profileId": home])
    #expect((workRead["value"] as? [String: Any])?["host"] as? String == "work.proxy")
    #expect((homeRead["value"] as? [String: Any])?["host"] as? String == "home.proxy")

    _ = await invoke(plugin, op: "clearProxy", payload: ["profileId": work])
    let workAfter = await invoke(plugin, op: "readProxy", payload: ["profileId": work])
    let homeAfter = await invoke(plugin, op: "readProxy", payload: ["profileId": home])
    #expect((workAfter["value"] as? [String: Any])?.isEmpty == true)
    #expect((homeAfter["value"] as? [String: Any])?["host"] as? String == "home.proxy")

    _ = await invoke(plugin, op: "clearProxy", payload: ["profileId": home])
  }

}
/// Darwin evidence for the passkey transport (arrrrny/zuraffa_webview#204):
/// the native ceremony's completion contract, the headless/background gate and
/// the popup/nested-frame relay records.
struct PasskeyDarwinTests {
  /// A host with no engine behind its channel: these tests drive the host's
  /// own record bookkeeping directly.
  private func makeHost() -> WebViewHost {
    WebViewHost(
      channel: FlutterMethodChannel(
        name: "zuraffa_webview.darwin-tests",
        binaryMessenger: NullBinaryMessenger()))
  }

  /// A window that was never ordered on screen: the offscreen/background case.
  private func offscreenWindow() -> NSWindow {
    NSWindow(
      contentRect: NSRect(x: 0, y: 0, width: 320, height: 240),
      styleMask: [.titled], backing: .buffered, defer: true)
  }

  private func base64URL(_ data: Data) -> String {
    data.base64EncodedString()
      .replacingOccurrences(of: "+", with: "-")
      .replacingOccurrences(of: "/", with: "_")
      .replacingOccurrences(of: "=", with: "")
  }

  private func failureCode(
    _ result: Result<String, PasskeyCeremonyFailure>?
  ) -> String? {
    guard case .failure(let failure) = result else { return nil }
    return failure.code
  }

  /// A ceremony with a malformed challenge answers the page exactly once with
  /// the typed `invalidRequest` failure, and a later cancel cannot answer it a
  /// second time.
  @Test @MainActor func ceremonyAnswersAMalformedChallengeOnce() {
    var results: [Result<String, PasskeyCeremonyFailure>] = []
    let ceremony = PasskeyCeremony(
      kind: "get", relyingParty: "example.com", challenge: "not*base64",
      userJson: nil, optionsJson: "{}", anchor: offscreenWindow()
    ) { results.append($0) }
    ceremony.begin()
    #expect(results.count == 1)
    #expect(failureCode(results.first) == "invalidRequest")
    ceremony.cancel(
      PasskeyCeremonyFailure(code: "cancelled", message: "late cancel"))
    #expect(results.count == 1)
    #expect(failureCode(results.first) == "invalidRequest")
  }

  /// A create ceremony refuses a malformed user and an oversized user id
  /// before it reaches the system, exactly once each.
  @Test @MainActor func createCeremonyRefusesMalformedAndOversizedUsers() {
    let challenge = base64URL(Data([1, 2, 3]))
    let cases: [String] = [
      "{}",
      "{\"id\":{\"__buffer\":\"\(base64URL(Data(repeating: 7, count: 65)))\"},\"name\":\"alice\"}",
    ]
    for userJson in cases {
      var results: [Result<String, PasskeyCeremonyFailure>] = []
      let ceremony = PasskeyCeremony(
        kind: "create", relyingParty: "example.com", challenge: challenge,
        userJson: userJson, optionsJson: "{}", anchor: offscreenWindow()
      ) { results.append($0) }
      ceremony.begin()
      #expect(results.count == 1)
      #expect(failureCode(results.first) == "invalidRequest")
    }
  }

  /// A cancel is idempotent: the first failure wins and the page gets one
  /// answer.
  @Test @MainActor func cancelIsIdempotent() {
    var results: [Result<String, PasskeyCeremonyFailure>] = []
    let ceremony = PasskeyCeremony(
      kind: "get", relyingParty: "example.com",
      challenge: base64URL(Data([1])), userJson: nil, optionsJson: "{}",
      anchor: offscreenWindow()
    ) { results.append($0) }
    ceremony.cancel(
      PasskeyCeremonyFailure(code: "appAnswered", message: "first"))
    ceremony.cancel(PasskeyCeremonyFailure(code: "timeout", message: "second"))
    #expect(results.count == 1)
    #expect(failureCode(results.first) == "appAnswered")
  }

  /// Every platform error maps to the typed code the page sees, and a second
  /// delegate callback cannot answer it again.
  @Test @MainActor func platformErrorsMapToTypedFailures() {
    let provider = ASAuthorizationPlatformPublicKeyCredentialProvider(
      relyingPartyIdentifier: "example.com")
    let request = provider.createCredentialAssertionRequest(
      challenge: Data([1]))
    let controller = ASAuthorizationController(
      authorizationRequests: [request])
    let cases: [(Error, String)] = [
      (ASAuthorizationError(.canceled), "cancelled"),
      (ASAuthorizationError(.notInteractive), "notInteractive"),
      (ASAuthorizationError(.notHandled), "notHandled"),
      (ASAuthorizationError(.invalidResponse), "invalidResponse"),
      (ASAuthorizationError(.failed), "failed"),
      (
        NSError(
          domain: "dev.zuraffa.test", code: 1,
          userInfo: [NSLocalizedDescriptionKey: "boom"]), "failed"
      ),
    ]
    for (error, expected) in cases {
      var results: [Result<String, PasskeyCeremonyFailure>] = []
      let ceremony = PasskeyCeremony(
        kind: "get", relyingParty: "example.com",
        challenge: base64URL(Data([1])), userJson: nil, optionsJson: "{}",
        anchor: offscreenWindow()
      ) { results.append($0) }
      ceremony.authorizationController(
        controller: controller, didCompleteWithError: error)
      ceremony.authorizationController(
        controller: controller, didCompleteWithError: error)
      #expect(results.count == 1)
      #expect(failureCode(results.first) == expected)
    }
  }

  /// Headless and offscreen views are refused before any sheet: no anchor and
  /// an invisible window both answer false; a visible window follows the
  /// app-activity decision it is handed.
  @Test @MainActor func ceremonyNeedsAVisibleActiveWindow() {
    #expect(!PasskeyPlatform.canPresentCeremony(anchor: nil, isApplicationActive: true))
    let window = offscreenWindow()
    #expect(!PasskeyPlatform.canPresentCeremony(anchor: window, isApplicationActive: true))
    window.orderFront(nil)
    #expect(window.isVisible)
    #expect(PasskeyPlatform.canPresentCeremony(anchor: window, isApplicationActive: true))
    #expect(!PasskeyPlatform.canPresentCeremony(anchor: window, isApplicationActive: false))
    window.orderOut(nil)
  }

  /// The shim is installed for every frame, once per view; a popup inherits
  /// the opener's records, and a popup that closes answers its pending request
  /// instead of leaving the page hanging.
  @Test @MainActor func shimIsInstalledForEveryFrameAndPopupsInheritRecords() {
    let host = makeHost()
    let controller = WKUserContentController()
    host.installPasskeyShim(
      on: controller, viewId: "opener", webAuthenticationSupport: "FOR_BROWSER")
    #expect(host.passkeyViews.contains("opener"))
    #expect(host.webAuthModes["opener"] == "FOR_BROWSER")
    #expect(controller.userScripts.count == 1)
    // The WebKit Swift overlay renamed the property; older toolchains keep
    // the original spelling. Keyed on 6.0 like installPasskeyShim's handler:
    // Xcode 16.4 (Swift 6.1) already rejects `forMainFrameOnly` with the
    // rename error, so the 6.2 split left the CI runner on the dead branch.
    #if compiler(>=6.0)
      #expect(controller.userScripts.first?.isForMainFrameOnly == false)
    #else
      #expect(controller.userScripts.first?.forMainFrameOnly == false)
    #endif
    #expect(controller.userScripts.first?.injectionTime == .atDocumentStart)

    // A second install is a no-op: no second shim, the first mode kept.
    host.installPasskeyShim(
      on: controller, viewId: "opener", webAuthenticationSupport: "NONE")
    #expect(controller.userScripts.count == 1)
    #expect(host.webAuthModes["opener"] == "FOR_BROWSER")

    // The popup shares the opener's controller: only its records are copied.
    let child = WKWebView(frame: .zero, configuration: WKWebViewConfiguration())
    host.inheritPopupRecords(from: "opener", to: "popup", webView: child)
    #expect(host.passkeyViews.contains("popup"))
    #expect(host.webAuthModes["popup"] == "FOR_BROWSER")

    var reply: [String: Any]?
    host.pendingPasskeys["request-1"] = "popup"
    host.passkeyReplies["request-1"] = { value, _ in
      reply = value as? [String: Any]
    }
    host.retirePopupRecords("popup")
    #expect(!host.passkeyViews.contains("popup"))
    #expect(host.pendingPasskeys["request-1"] == nil)
    #expect(reply?["status"] as? String == "failed")
    #expect(reply?["code"] as? String == "webview.disposed")
  }
}
