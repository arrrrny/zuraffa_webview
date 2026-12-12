import Cocoa
import FlutterMacOS

public class ZuraffaWebviewPlugin: NSObject, FlutterPlugin, ZuraffaWebviewPluginApi {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = ZuraffaWebviewPlugin()
    ZuraffaWebviewPluginApiSetup.setUp(binaryMessenger: registrar.messenger, api: instance)
  }

  public func getPlatformVersion() throws -> String {
    return "macOS " + ProcessInfo.processInfo.operatingSystemVersionString
  }
}
