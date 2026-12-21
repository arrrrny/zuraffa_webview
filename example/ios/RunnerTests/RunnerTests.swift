import Flutter
import Testing
import UIKit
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
  @available(iOS 17.0, *)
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
  @available(iOS 17.0, *)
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
    guard #available(iOS 17.0, *) else { return }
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

  /// An `incognito:` profile key is a per-process ephemeral profile: its store
  /// is non-persistent, so private-browsing data never reaches disk, and every
  /// view of one profile shares that one store.
  @Test @MainActor func incognitoProfileGetsOneNonPersistentStore() {
    let plugin = ZuraffaWebviewPlugin(
      channel: FlutterMethodChannel(
        name: "zuraffa_webview.itest",
        binaryMessenger: NullBinaryMessenger()
      ))
    let key = "incognito:itest:\(UUID().uuidString)"

    let store = plugin.host.dataStore(for: key)

    #expect(!store.isPersistent)
    #expect(plugin.host.dataStore(for: key) === store)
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
    guard #available(iOS 17.0, *) else { return }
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
