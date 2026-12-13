import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/android/android_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';
import 'package:zuraffa_webview/src/data/platforms/macos/macos_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/ports/webview_platform_port.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  final cases = <String, (String, WebViewPlatformPort Function())>{
    'android': (androidWebViewChannelName, createAndroidWebViewAdapter),
    'ios': (iosWebViewChannelName, createIosWebViewAdapter),
    'macos': (macosWebViewChannelName, createMacosWebViewAdapter),
    'linux': (linuxWebViewChannelName, createLinuxWebViewAdapter),
  };

  for (final entry in cases.entries) {
    test('${entry.key} native error codes become typed failures', () async {
      final channel = MethodChannel(entry.value.$1);
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {'ok': false, 'code': 'timeout', 'message': 'slow'},
      );
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      final created = await entry.value.$2().createView(
        CreateWebViewIntent(
          profileId: 'default',
          initialUrl: null,
          settingsJson: '{}',
        ),
        requestId: 'r1',
        context: ZfaContext.root(traceId: 'errors'),
      );

      expect(created.errorOrNull?.code, 'webview.timeout');
    });
  }
}
