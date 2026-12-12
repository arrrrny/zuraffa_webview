import 'package:flutter/foundation.dart';

import 'zuraffa_webview_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [ZuraffaWebviewPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonZuraffaWebview extends ZuraffaWebviewPlatform {
  /// Creates a new plugin implementation instance.
  PigeonZuraffaWebview({@visibleForTesting ZuraffaWebviewPluginApi? api})
    : _hostApi = api ?? ZuraffaWebviewPluginApi();

  final ZuraffaWebviewPluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }
}
