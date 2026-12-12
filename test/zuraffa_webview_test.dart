import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/zuraffa_webview.dart';
import 'package:zuraffa_webview/zuraffa_webview_pigeon.dart';
import 'package:zuraffa_webview/zuraffa_webview_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockZuraffaWebviewPlatform
    with MockPlatformInterfaceMixin
    implements ZuraffaWebviewPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final initialPlatform = ZuraffaWebviewPlatform.instance;

  test('PigeonZuraffaWebview is the default instance', () {
    expect(initialPlatform, isInstanceOf<PigeonZuraffaWebview>());
  });

  test('getPlatformVersion', () async {
    ZuraffaWebview zuraffaWebviewPlugin = ZuraffaWebview();
    MockZuraffaWebviewPlatform fakePlatform = MockZuraffaWebviewPlatform();
    ZuraffaWebviewPlatform.instance = fakePlatform;

    expect(await zuraffaWebviewPlugin.getPlatformVersion(), '42');
  });
}
