import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/linux/linux_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(linuxWebViewChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('the Linux adapter answers on the Linux channel', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': 'w1'};
    });

    final adapter = createLinuxWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'r1',
      context: ZfaContext.root(traceId: 'linux-test'),
    );

    expect(created.valueOrNull?.id, 'w1');
    expect(received!.method, 'invoke');
    expect((received!.arguments as Map)['op'], 'createView');
  });

  test('a missing native host is a typed unsupported failure', () async {
    // No mock handler: the platform answers MissingPluginException.
    final adapter = createLinuxWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'r1',
      context: ZfaContext.root(traceId: 'linux-test'),
    );

    expect(created.isErr, isTrue);
    expect(created.errorOrNull?.code, 'webview.unsupported');
  });

  test('the descriptor declares what the native host serves', () {
    final capabilities = createLinuxWebViewAdapter().capabilities;

    expect(capabilities.platform, 'linux');
    expect(capabilities.supportedOperations, contains('createView'));
    expect(capabilities.supportedOperations, contains('evaluateJavaScript'));
    expect(capabilities.supportsHeadless, isTrue);
    expect(capabilities.notes, contains('WebKitGTK'));
  });
}
