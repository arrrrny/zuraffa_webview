import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/platforms/channel/method_channel_webview_content_host.dart';
import 'package:zuraffa_webview/src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';

const channelName = 'dev.zuraffa.test/uidelegate';

PlatformCapabilities capabilities() => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: const [
    'createView',
    'disposeView',
    'respondToJavaScriptDialog',
    'respondToPermission',
    'respondToWindow',
    'respondToFileChooser',
    'respondToDownload',
    'respondToContextMenu',
    'addContentBlockerRules',
    'removeContentBlockerRules',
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
    timeout: const Duration(seconds: 5),
  );

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('a window answer decodes the child view id', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      return {'ok': true, 'value': 'window-1'};
    });
    final h = host();

    final result = await h.respondToWindow('w1', 'n1', true);

    expect(result.isOk, isTrue);
    expect(result.valueOrNull, 'window-1');
  });

  test('a window answer without a child decodes null', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      return {'ok': true, 'value': null};
    });
    final h = host();

    final result = await h.respondToWindow('w1', 'n1', false);

    expect(result.isOk, isTrue);
    expect(result.valueOrNull, isNull);
  });

  test('every UI delegate command sends its operation and payload', () async {
    final received = <Map<String, Object?>>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      received.add((call.arguments as Map).cast<String, Object?>());
      return {'ok': true, 'value': null};
    });
    final h = host();

    await h.respondToJavaScriptDialog(
      'w1',
      'd1',
      JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'typed'),
    );
    await h.respondToPermission('w1', 'p1', true);
    await h.respondToWindow('w1', 'n1', false);
    await h.respondToFileChooser('w1', 'f1', const ['/tmp/a', '/tmp/b']);
    await h.respondToDownload('w1', 'dl1', true, '/tmp/file.zip');
    await h.respondToContextMenu('w1', 'c1');
    await h.addContentBlockerRules('w1', [
      ContentBlockerRule.fromTrusted(
        identifier: 'ads',
        triggerJson: '{"url-filter":".*"}',
        actionJson: '{"type":"block"}',
      ),
    ]);
    await h.removeContentBlockerRules('w1', const ['ads']);
    await h.respondToNavigation('w1', 'nav1', true);
    await h.respondToNavigation('w1', 'nav2', false, download: true);

    expect(received.map((envelope) => envelope['op']), [
      'respondToJavaScriptDialog',
      'respondToPermission',
      'respondToWindow',
      'respondToFileChooser',
      'respondToDownload',
      'respondToContextMenu',
      'addContentBlockerRules',
      'removeContentBlockerRules',
      'respondToNavigation',
      'respondToNavigation',
    ]);
    final dialog = (received[0]['payload'] as Map).cast<String, Object?>();
    expect(dialog['webViewId'], 'w1');
    expect(dialog['requestId'], 'd1');
    expect(dialog['accepted'], isTrue);
    expect(dialog['text'], 'typed');
    final chooser = (received[3]['payload'] as Map).cast<String, Object?>();
    expect(chooser['paths'], ['/tmp/a', '/tmp/b']);
    final download = (received[4]['payload'] as Map).cast<String, Object?>();
    expect(download['allow'], isTrue);
    expect(download['destinationPath'], '/tmp/file.zip');
    final blockers = (received[6]['payload'] as Map).cast<String, Object?>();
    expect((blockers['rules'] as List).single, {
      'identifier': 'ads',
      'triggerJson': '{"url-filter":".*"}',
      'actionJson': '{"type":"block"}',
    });
    final removal = (received[7]['payload'] as Map).cast<String, Object?>();
    expect(removal['identifiers'], ['ads']);
    final navigation = (received[8]['payload'] as Map).cast<String, Object?>();
    expect(navigation['webViewId'], 'w1');
    expect(navigation['requestId'], 'nav1');
    expect(navigation['allow'], isTrue);
    expect(navigation['download'], isFalse);
    final navigationDownload = (received[9]['payload'] as Map)
        .cast<String, Object?>();
    expect(navigationDownload['requestId'], 'nav2');
    expect(navigationDownload['allow'], isFalse);
    expect(navigationDownload['download'], isTrue);
  });

  Future<List<WebViewEvent>> decode(Map<String, Object?> event) async {
    final h = host();
    final events = <WebViewEvent>[];
    h.eventsOf('w1').listen(events.add);
    await messenger.handlePlatformMessage(
      channelName,
      const StandardMethodCodec().encodeMethodCall(MethodCall('event', event)),
      (_) {},
    );
    await Future<void>.delayed(Duration.zero);
    return events;
  }

  test('every UI delegate event decodes with its payload', () async {
    final cases = <Map<String, Object?>, Matcher Function(WebViewEvent)>{
      {
        'type': 'javaScriptDialog',
        'payload': {
          'requestId': 'd1',
          'dialogKind': 'prompt',
          'message': 'Name?',
          'defaultText': 'anon',
        },
      }: (event) => isA<JavaScriptDialogRequested>()
          .having((e) => e.requestId, 'requestId', 'd1')
          .having((e) => e.dialogKind, 'dialogKind', 'prompt')
          .having((e) => e.message, 'message', 'Name?')
          .having((e) => e.defaultText, 'defaultText', 'anon'),
      {
        'type': 'consoleMessage',
        'payload': {'level': 'error', 'text': 'boom', 'source': 'a.js'},
      }: (event) => isA<ConsoleMessageLogged>()
          .having((e) => e.level, 'level', 'error')
          .having((e) => e.text, 'text', 'boom')
          .having((e) => e.source, 'source', 'a.js'),
      {
        'type': 'httpError',
        'payload': {'url': 'https://a.test/missing', 'statusCode': 404},
      }: (event) => isA<HttpErrorReceived>()
          .having((e) => e.url, 'url', Uri.parse('https://a.test/missing'))
          .having((e) => e.statusCode, 'statusCode', 404),
      {
        'type': 'networkError',
        'payload': {'code': '-1009', 'description': 'offline'},
      }: (event) => isA<NetworkErrorReceived>()
          .having((e) => e.url, 'url', null)
          .having((e) => e.code, 'code', '-1009')
          .having((e) => e.description, 'description', 'offline'),
      {
        'type': 'processTerminated',
        'payload': {'reason': 'crash'},
      }: (event) =>
          isA<ProcessTerminated>().having((e) => e.reason, 'reason', 'crash'),
      {'type': 'processUnresponsive', 'payload': <String, Object?>{}}: (
        event,
      ) => isA<ProcessUnresponsive>(),
      {
        'type': 'permissionRequested',
        'payload': {
          'requestId': 'p1',
          'resource': 'camera',
          'origin': 'https://a.test',
        },
      }: (event) => isA<PermissionRequested>()
          .having((e) => e.requestId, 'requestId', 'p1')
          .having((e) => e.resource, 'resource', 'camera')
          .having((e) => e.origin, 'origin', 'https://a.test'),
      {
        'type': 'windowRequested',
        'payload': {
          'requestId': 'n1',
          'targetUrl': 'https://a.test/popup',
          'windowFeaturesJson': '{"width":1}',
        },
      }: (event) => isA<WindowRequested>()
          .having((e) => e.requestId, 'requestId', 'n1')
          .having((e) => e.targetUrl, 'targetUrl', 'https://a.test/popup')
          .having((e) => e.windowFeaturesJson, 'features', '{"width":1}'),
      {
        'type': 'navigationRequested',
        'payload': {
          'requestId': 'nav1',
          'url': 'https://a.test/next',
          'isMainFrame': true,
          'navigationType': 'linkActivated',
          'isResponse': false,
          'mimeType': 'text/html',
          'canShowMIMEType': true,
          'shouldPerformDownload': false,
        },
      }: (event) => isA<NavigationRequested>()
          .having((e) => e.requestId, 'requestId', 'nav1')
          .having((e) => e.url, 'url', 'https://a.test/next')
          .having((e) => e.isMainFrame, 'isMainFrame', true)
          .having((e) => e.navigationType, 'navigationType', 'linkActivated')
          .having((e) => e.isResponse, 'isResponse', false)
          .having((e) => e.mimeType, 'mimeType', 'text/html')
          .having((e) => e.canShowMIMEType, 'canShowMIMEType', true)
          .having(
            (e) => e.shouldPerformDownload,
            'shouldPerformDownload',
            false,
          ),
      {
        'type': 'fileChooserRequested',
        'payload': {
          'requestId': 'f1',
          'acceptTypesJson': '["text/plain"]',
          'allowsMultiple': true,
        },
      }: (event) => isA<FileChooserRequested>()
          .having((e) => e.requestId, 'requestId', 'f1')
          .having((e) => e.acceptTypesJson, 'acceptTypes', '["text/plain"]')
          .having((e) => e.allowsMultiple, 'allowsMultiple', true),
      {
        'type': 'fileChooserRequested',
        'payload': {
          'requestId': 'f2',
          'acceptTypesJson': 'null',
          'allowsMultiple': false,
        },
      }: (event) => isA<FileChooserRequested>()
          .having((e) => e.requestId, 'requestId', 'f2')
          .having((e) => e.acceptTypesJson, 'acceptTypes', 'null')
          .having((e) => e.allowsMultiple, 'allowsMultiple', false),
      {
        'type': 'fullscreenChanged',
        'payload': {'isFullscreen': true},
      }: (event) =>
          isA<FullscreenChanged>().having((e) => e.isFullscreen, 'full', true),
      {
        'type': 'downloadRequested',
        'payload': {
          'requestId': 'dl1',
          'url': 'https://a.test/file.zip',
          'mimeType': 'application/zip',
          'filename': 'file.zip',
          'disposition': 'attachment',
        },
      }: (event) => isA<DownloadRequested>()
          .having((e) => e.requestId, 'requestId', 'dl1')
          .having((e) => e.url, 'url', 'https://a.test/file.zip')
          .having((e) => e.mimeType, 'mimeType', 'application/zip')
          .having((e) => e.filename, 'filename', 'file.zip')
          .having((e) => e.disposition, 'disposition', 'attachment'),
      {
        'type': 'downloadProgress',
        'payload': {
          'downloadId': 'dl1',
          'receivedBytes': 10,
          'totalBytes': 100,
          'done': false,
        },
      }: (event) => isA<DownloadProgressChanged>()
          .having((e) => e.downloadId, 'downloadId', 'dl1')
          .having((e) => e.receivedBytes, 'received', 10)
          .having((e) => e.totalBytes, 'total', 100)
          .having((e) => e.done, 'done', false),
      {
        'type': 'contextMenuRequested',
        'payload': {
          'requestId': 'c1',
          'linkUrl': 'https://a.test/',
          'selectionText': 'picked',
          'isEditable': true,
          'pageUrl': 'https://a.test/page',
        },
      }: (event) => isA<ContextMenuRequested>()
          .having((e) => e.requestId, 'requestId', 'c1')
          .having((e) => e.linkUrl, 'linkUrl', 'https://a.test/')
          .having((e) => e.imageUrl, 'imageUrl', '')
          .having((e) => e.selectionText, 'selection', 'picked')
          .having((e) => e.isEditable, 'isEditable', true)
          .having((e) => e.pageUrl, 'pageUrl', 'https://a.test/page'),
      {
        'type': 'contextMenuEntrySelected',
        'payload': {'entryId': 'copy-link'},
      }: (event) => isA<ContextMenuEntrySelected>().having(
        (e) => e.entryId,
        'entryId',
        'copy-link',
      ),
    };

    for (final entry in cases.entries) {
      final events = await decode({'webViewId': 'w1', ...entry.key});
      expect(events, hasLength(1), reason: '${entry.key['type']}');
      expect(
        events.single,
        entry.value(events.single),
        reason: '${entry.key['type']}',
      );
    }
  });

  test('a request event without an id is dropped', () async {
    for (final type in [
      'javaScriptDialog',
      'permissionRequested',
      'windowRequested',
      'navigationRequested',
      'fileChooserRequested',
      'downloadRequested',
      'contextMenuRequested',
      'contextMenuEntrySelected',
    ]) {
      final events = await decode({
        'webViewId': 'w1',
        'type': type,
        'payload': <String, Object?>{},
      });
      expect(events, isEmpty, reason: type);
    }
  });

  test('an HTTP error without its status is dropped', () async {
    final events = await decode({
      'webViewId': 'w1',
      'type': 'httpError',
      'payload': {'url': 'https://a.test/'},
    });

    expect(events, isEmpty);
  });

  test(
    'an oversized console message is truncated to the documented cap',
    () async {
      final text =
          'x' * (MethodChannelWebViewContentHost.maxConsoleMessageChars + 1);
      final events = await decode({
        'webViewId': 'w1',
        'type': 'consoleMessage',
        'payload': {'level': 'log', 'text': text, 'source': 'a.js'},
      });

      expect(
        (events.single as ConsoleMessageLogged).text.length,
        MethodChannelWebViewContentHost.maxConsoleMessageChars,
      );
    },
  );
}
