import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/windows/windows_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(windowsWebViewChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('the Windows adapter answers on the Windows channel', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': 'w1'};
    });

    final adapter = createWindowsWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'r1',
      context: ZfaContext.root(traceId: 'windows-test'),
    );

    expect(created.valueOrNull?.id, 'w1');
    expect(received!.method, 'invoke');
    expect((received!.arguments as Map)['op'], 'createView');
  });

  test('the descriptor declares only what the native host serves', () {
    final capabilities = createWindowsWebViewAdapter().capabilities;

    expect(capabilities.platform, 'windows');
    expect(capabilities.supportedOperations, isEmpty);
    expect(capabilities.supportsEmbedded, isFalse);
    expect(capabilities.notes, contains('does not implement'));
  });
}
