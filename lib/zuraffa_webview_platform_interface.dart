import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'zuraffa_webview_pigeon.dart';

abstract class ZuraffaWebviewPlatform extends PlatformInterface {
  /// Constructs a ZuraffaWebviewPlatform.
  ZuraffaWebviewPlatform() : super(token: _token);

  static final Object _token = Object();

  static ZuraffaWebviewPlatform _instance = PigeonZuraffaWebview();

  /// The instance of [ZuraffaWebviewPlatform] to use.
  ///
  /// Defaults to [PigeonZuraffaWebview].
  static ZuraffaWebviewPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ZuraffaWebviewPlatform] when
  /// they register themselves.
  static set instance(ZuraffaWebviewPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
