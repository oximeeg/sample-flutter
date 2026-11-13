import Flutter
import UIKit

public class Plugin: NSObject, FlutterPlugin, PluginApi {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = Plugin()
    PluginApiSetup.setUp(binaryMessenger: registrar.messenger(), api: instance)
  }

  public func getPlatformVersion() throws -> String {
    return "iOS " + UIDevice.current.systemVersion
  }
}
