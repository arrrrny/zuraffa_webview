import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/ios/ios_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(iosWebViewChannelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('the iOS adapter answers on the iOS channel', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': 'w1'};
    });

    final adapter = createIosWebViewAdapter();
    final created = await adapter.createView(
      CreateWebViewIntent(
        profileId: 'default',
        initialUrl: 'about:blank',
        settingsJson: '{}',
      ),
      requestId: 'r1',
      context: ZfaContext.root(traceId: 'ios-test'),
    );

    expect(created.valueOrNull?.id, 'w1');
    expect(received!.method, 'invoke');
    expect((received!.arguments as Map)['op'], 'createView');
  });

  test('the descriptor names iOS and its operations', () {
    final capabilities = createIosWebViewAdapter().capabilities;

    expect(capabilities.platform, 'ios');
    expect(capabilities.supportedOperations, contains('createView'));
    expect(capabilities.supportsEmbedded, isTrue);
  });

  test('the descriptor declares the mobile interactive surface', () {
    final capabilities =
        createIosWebViewAdapter().capabilities.supportedOperations;

    expect(
      capabilities,
      containsAll(<String>[
        'readPageInfo',
        'readWebHistory',
        'goToHistoryEntry',
        'reloadFromOrigin',
        'respondToJavaScriptDialog',
        'respondToWindow',
        'respondToNavigation',
        'respondToAuthChallenge',
        'respondToDownload',
        'respondToPermission',
        'respondToFileChooser',
        'setPullToRefresh',
        'captureScreenshot',
        'addContentBlockerRules',
        'removeContentBlockerRules',
        'listStorageOrigins',
        'readOriginStorage',
        'deleteOriginStorage',
        'deleteAllStorage',
        'startWebAuthSession',
        'printPage',
        'createPdf',
        'findInPage',
        'findNext',
        'findPrevious',
        'clearFind',
        'createWebMessageChannel',
        'postWebMessage',
        'closeWebMessageChannel',
        'respondToPasskey',
        'respondToNotificationPermission',
        'showNotification',
        'reportViewSize',
        'insertText',
        'takeDroppedFiles',
      ]),
    );
  });

  test('the descriptor declares the platform services surface', () {
    final capabilities =
        createIosWebViewAdapter().capabilities.supportedOperations;

    expect(
      capabilities,
      containsAll(<String>[
        'setProxy',
        'readProxy',
        'clearProxy',
        'storeCredentials',
        'readCredentials',
        'deleteCredentials',
        'startLocalhostServer',
        'stopLocalhostServer',
        'listServiceWorkers',
        'unregisterServiceWorker',
        'configureTracing',
        'startTracing',
        'stopTracing',
        'saveWebArchive',
        'openWebArchive',
        'stopMediaCapture',
      ]),
    );
  });
}
