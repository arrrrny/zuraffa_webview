
import 'zuraffa_webview_platform_interface.dart';

class ZuraffaWebview {
  Future<String?> getPlatformVersion() {
    return ZuraffaWebviewPlatform.instance.getPlatformVersion();
  }
}
