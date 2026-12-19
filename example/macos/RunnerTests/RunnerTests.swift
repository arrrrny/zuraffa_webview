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

  func setMessageHandler(
    onChannel name: String, handler: FlutterBinaryMessageHandler?
  ) {}
}

struct RunnerTests {

  /// Every persistent store identifier the OS lists for this app.
  @available(macOS 14.0, *)
  private func allStoreIdentifiers() async -> [UUID] {
    await withCheckedContinuation { continuation in
      WKWebsiteDataStore.fetchAllDataStoreIdentifiers {
        continuation.resume(returning: $0)
      }
    }
  }

  /// The os-level half of `sweepOrphanedStores`: an active profile's store
  /// survives the sweep while an orphaned one is removed.
  ///
  /// It sweeps every store this example app owns that is not in the active
  /// list, so it runs against the example app's own (throwaway) container.
  @Test func sweepOrphanedStoresKeepsActiveAndRemovesOrphan() async throws {
    guard #available(macOS 14.0, *) else { return }
    let plugin = ZuraffaWebviewPlugin(
      channel: FlutterMethodChannel(
        name: "zuraffa_webview.itest",
        binaryMessenger: NullBinaryMessenger()
      ))
    let suffix = UUID().uuidString
    let active = "itest-active-\(suffix)"
    let orphan = "itest-orphan-\(suffix)"
    let activeId = ZuraffaWebviewPlugin.identifier(for: active)
    let orphanId = ZuraffaWebviewPlugin.identifier(for: orphan)

    // Instantiating a store materializes its on-disk directory, which is what
    // the OS enumeration lists.
    let activeStore = WKWebsiteDataStore(forIdentifier: activeId)
    let orphanStore = WKWebsiteDataStore(forIdentifier: orphanId)
    _ = activeStore
    _ = orphanStore

    let before = await allStoreIdentifiers()
    #expect(before.contains(activeId))
    #expect(before.contains(orphanId))

    let reply = await withCheckedContinuation {
      (continuation: CheckedContinuation<[String: Any], Never>) in
      plugin.handle(
        op: "sweepOrphanedStores",
        payload: ["activeProfileIds": [active]],
        id: "itest"
      ) { value in
        continuation.resume(returning: (value as? [String: Any]) ?? [:])
      }
    }

    #expect(reply["ok"] as? Bool == true)
    let report = reply["value"] as? [String: Any]
    let removed = report?["removedIdentifiers"] as? [String] ?? []
    #expect(report?["sweptCount"] as? Int == removed.count)
    #expect(removed.contains(orphanId.uuidString))
    #expect(!removed.contains(activeId.uuidString))
    let after = await allStoreIdentifiers()
    #expect(after.contains(activeId))
    #expect(!after.contains(orphanId))
  }

}
