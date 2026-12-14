import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/context_menu_entry/context_menu_entry.dart';
import 'package:zuraffa_webview/src/domain/entities/embedded_view_size/embedded_view_size.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';

const channelName = 'dev.zuraffa.test/embedding';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const [
    'setPullToRefresh',
    'takeDroppedFiles',
    'setContextMenuEntries',
    'reportViewSize',
    'insertText',
  ],
  supportsEmbedded: true,
  supportsHeadless: true,
  supportsBrowser: true,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: true,
  notes: null,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  MethodChannelWebViewContentHost host() => MethodChannelWebViewContentHost(
    channel: channel,
    capabilities: capabilities(),
  );

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Map<String, Object?> payloadOf(MethodCall call) =>
      ((call.arguments as Map)['payload'] as Map).cast<String, Object?>();

  test('setPullToRefresh sends the enabled flag', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': null};
    });

    final result = await host().setPullToRefresh('w1', true);

    expect(result.isOk, isTrue);
    expect((received!.arguments as Map)['op'], 'setPullToRefresh');
    expect(payloadOf(received!), {'webViewId': 'w1', 'enabled': true});
  });

  test(
    'takeDroppedFiles decodes valid entries and skips malformed ones',
    () async {
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => {
          'ok': true,
          'value': [
            {'path': '/a.png', 'mimeType': 'image/png'},
            {'path': '', 'mimeType': 'text/plain'},
            {'mimeType': 'text/plain'},
            'not-a-map',
          ],
        },
      );

      final result = await host().takeDroppedFiles('w1');

      expect(result.valueOrNull, hasLength(1));
      expect(result.valueOrNull!.single.path, '/a.png');
      expect(result.valueOrNull!.single.mimeType, 'image/png');
    },
  );

  test('takeDroppedFiles defaults a missing MIME type to empty', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': true,
        'value': [
          {'path': '/a.bin'},
        ],
      },
    );

    final result = await host().takeDroppedFiles('w1');

    expect(result.valueOrNull!.single.mimeType, '');
  });

  test('takeDroppedFiles tolerates a non-string MIME type', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': true,
        'value': [
          {'path': '/a.bin', 'mimeType': 42},
        ],
      },
    );

    final result = await host().takeDroppedFiles('w1');

    expect(result.valueOrNull!.single.mimeType, '');
  });

  test('takeDroppedFiles answers a non-list as empty', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'ok': true, 'value': 'nope'},
    );

    final result = await host().takeDroppedFiles('w1');

    expect(result.valueOrNull, isEmpty);
  });

  test('takeDroppedFiles surfaces a typed failure', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {
        'ok': false,
        'code': 'unsupportedFileType',
        'message': 'no',
      },
    );

    final result = await host().takeDroppedFiles('w1');

    expect(result.errorOrNull?.code, 'webview.unsupportedFileType');
  });

  test('setContextMenuEntries encodes id and label pairs', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': null};
    });

    final result = await host().setContextMenuEntries('w1', const [
      ContextMenuEntry.fromTrusted(id: 'a', label: 'A'),
    ]);

    expect(result.isOk, isTrue);
    expect(payloadOf(received!), {
      'webViewId': 'w1',
      'entries': [
        {'id': 'a', 'label': 'A'},
      ],
    });
  });

  test('reportViewSize sends every dimension', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': null};
    });

    final result = await host().reportViewSize(
      'w1',
      const EmbeddedViewSize.fromTrusted(
        width: 300,
        height: 200,
        devicePixelRatio: 2,
      ),
    );

    expect(result.isOk, isTrue);
    expect(payloadOf(received!), {
      'webViewId': 'w1',
      'width': 300,
      'height': 200,
      'devicePixelRatio': 2.0,
    });
  });

  test('insertText sends the text', () async {
    MethodCall? received;
    messenger.setMockMethodCallHandler(channel, (call) async {
      received = call;
      return {'ok': true, 'value': null};
    });

    final result = await host().insertText('w1', 'héllo');

    expect(result.isOk, isTrue);
    expect(payloadOf(received!), {'webViewId': 'w1', 'text': 'héllo'});
  });
}
