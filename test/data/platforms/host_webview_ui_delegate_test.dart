import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/dispose_webview_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

const allUiOperations = <String>[
  'respondToJavaScriptDialog',
  'respondToPermission',
  'respondToWindow',
  'respondToNavigation',
  'respondToFileChooser',
  'respondToDownload',
  'respondToContextMenu',
  'addContentBlockerRules',
  'removeContentBlockerRules',
];

PlatformCapabilities uiCapabilities({
  List<String> operations = allUiOperations,
}) => PlatformCapabilities.fromTrusted(
  platform: 'macos',
  supportedOperations: <String>{
    'createView',
    'disposeView',
    ...operations,
  }.toList(),
  supportsEmbedded: true,
  supportsHeadless: false,
  supportsBrowser: false,
  supportsBridge: false,
  supportsCapture: false,
  supportsInterception: false,
  supportsFileAccess: false,
  notes: null,
);

/// A timer factory whose timers only fire when the test asks.
final class FakeTimerFactory {
  final List<(Duration, void Function())> timers =
      <(Duration, void Function())>[];
  final List<Timer> created = <Timer>[];

  Timer call(Duration duration, void Function() callback) {
    timers.add((duration, callback));
    final timer = _FakeTimer();
    created.add(timer);
    return timer;
  }

  void fireLast() => timers.last.$2();
}

final class _FakeTimer implements Timer {
  bool _active = true;

  @override
  bool get isActive => _active;

  @override
  int get tick => 0;

  @override
  void cancel() => _active = false;
}

Future<HostWebViewAdapter> live({
  FakeWebViewContentHost? host,
  List<String> operations = allUiOperations,
  Duration timeout = const Duration(minutes: 5),
  FakeTimerFactory? timers,
}) async {
  final contentHost = host ?? FakeWebViewContentHost();
  contentHost.capabilities = uiCapabilities(operations: operations);
  final adapter = HostWebViewAdapter(
    contentHost,
    defaultResponseTimeout: timeout,
    timerFactory: timers?.call,
  );
  final created = await adapter.createView(
    CreateWebViewIntent(
      profileId: 'default',
      initialUrl: 'about:blank',
      settingsJson: '{}',
    ),
    requestId: 'create',
    context: context,
  );
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return adapter;
}

Future<void> settle() => Future<void>.delayed(Duration.zero);

JavaScriptDialogRequested dialog({
  String webViewId = 'w1',
  String requestId = 'd1',
  String dialogKind = 'confirm',
  String message = 'Continue?',
  String defaultText = '',
}) => JavaScriptDialogRequested.fromTrusted(
  webViewId: webViewId,
  requestId: requestId,
  dialogKind: dialogKind,
  message: message,
  defaultText: defaultText,
);

PermissionRequested permission({String requestId = 'p1'}) =>
    PermissionRequested.fromTrusted(
      webViewId: 'w1',
      requestId: requestId,
      resource: 'camera',
      origin: 'https://a.test',
    );

WindowRequested window({String requestId = 'n1'}) =>
    WindowRequested.fromTrusted(
      webViewId: 'w1',
      requestId: requestId,
      targetUrl: 'https://a.test/popup',
      windowFeaturesJson: '{}',
    );

NavigationRequested navigation({
  String requestId = 'nav1',
  bool isResponse = false,
  bool canShowMIMEType = true,
  bool shouldPerformDownload = false,
}) => NavigationRequested.fromTrusted(
  webViewId: 'w1',
  requestId: requestId,
  url: 'https://a.test/doc',
  isMainFrame: true,
  navigationType: isResponse ? '' : 'linkActivated',
  isResponse: isResponse,
  mimeType: isResponse ? 'application/pdf' : '',
  canShowMIMEType: canShowMIMEType,
  shouldPerformDownload: shouldPerformDownload,
);

FileChooserRequested fileChooser({String requestId = 'f1'}) =>
    FileChooserRequested.fromTrusted(
      webViewId: 'w1',
      requestId: requestId,
      acceptTypesJson: '["text/plain"]',
      allowsMultiple: true,
    );

DownloadRequested download({String requestId = 'dl1'}) =>
    DownloadRequested.fromTrusted(
      webViewId: 'w1',
      requestId: requestId,
      url: 'https://a.test/file.zip',
      mimeType: 'application/zip',
      filename: 'file.zip',
      disposition: 'attachment',
    );

ContextMenuRequested contextMenu({String requestId = 'c1'}) =>
    ContextMenuRequested.fromTrusted(
      webViewId: 'w1',
      requestId: requestId,
      linkUrl: 'https://a.test/',
      imageUrl: '',
      selectionText: 'picked',
      isEditable: false,
      pageUrl: 'https://a.test/',
    );

void main() {
  group('event delivery', () {
    test('every new event leaf is forwarded with its payload', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter
          .eventsOf('w1')
          .where((event) => event is! Created)
          .listen(events.add);
      await settle();

      final emitted = <WebViewEvent>[
        ConsoleMessageLogged.fromTrusted(
          webViewId: 'w1',
          level: 'warn',
          text: 'careful',
          source: 'app.js',
        ),
        HttpErrorReceived.fromTrusted(
          webViewId: 'w1',
          url: Uri.parse('https://a.test/missing'),
          statusCode: 404,
        ),
        NetworkErrorReceived.fromTrusted(
          webViewId: 'w1',
          url: null,
          code: '-1009',
          description: 'offline',
        ),
        ProcessTerminated.fromTrusted(webViewId: 'w1', reason: 'crash'),
        ProcessUnresponsive.fromTrusted(webViewId: 'w1'),
        FullscreenChanged.fromTrusted(webViewId: 'w1', isFullscreen: true),
        DownloadProgressChanged.fromTrusted(
          webViewId: 'w1',
          downloadId: 'dl1',
          receivedBytes: 10,
          totalBytes: 100,
          done: false,
        ),
        ContextMenuEntrySelected.fromTrusted(
          webViewId: 'w1',
          entryId: 'copy-link',
        ),
      ];
      for (final event in emitted) {
        host.emit(event);
      }
      await settle();

      expect(events, hasLength(emitted.length));
      for (var index = 0; index < emitted.length; index++) {
        expect(events[index].runtimeType, emitted[index].runtimeType);
      }
    });

    test('a request event with an empty id is dropped', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter
          .eventsOf('w1')
          .where((event) => event is! Created)
          .listen(events.add);
      await settle();

      host.emit(dialog(requestId: ''));
      host.emit(permission(requestId: ''));
      host.emit(window(requestId: ''));
      host.emit(navigation(requestId: ''));
      host.emit(fileChooser(requestId: ''));
      host.emit(download(requestId: ''));
      host.emit(contextMenu(requestId: ''));
      host.emit(
        ContextMenuEntrySelected.fromTrusted(webViewId: 'w1', entryId: ''),
      );
      await settle();

      expect(events, isEmpty);
    });

    test('a dialog of an unknown kind is dropped', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      final events = <WebViewEvent>[];
      adapter
          .eventsOf('w1')
          .where((event) => event is! Created)
          .listen(events.add);
      await settle();

      host.emit(dialog(dialogKind: 'banner'));
      await settle();

      expect(events, isEmpty);
    });

    test('every request kind is remembered as answerable', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      adapter.eventsOf('w1').listen((_) {});
      await settle();

      final requests = <String, String>{
        'dialog': 'd1',
        'permission': 'p1',
        'window': 'n1',
        'navigation': 'nav1',
        'fileChooser': 'f1',
        'download': 'dl1',
        'contextMenu': 'c1',
      };
      host.pendingEventRequests.addAll({
        for (final entry in requests.entries) entry.key: <String>{entry.value},
      });
      host.emit(dialog(requestId: 'd1'));
      host.emit(permission(requestId: 'p1'));
      host.emit(window(requestId: 'n1'));
      host.emit(navigation(requestId: 'nav1'));
      host.emit(fileChooser(requestId: 'f1'));
      host.emit(download(requestId: 'dl1'));
      host.emit(contextMenu(requestId: 'c1'));
      await settle();

      final answers = <String, Future<Result<void, AppFailure>>>{
        'dialog': adapter.respondToJavaScriptDialog(
          'w1',
          'd1',
          JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'yes'),
        ),
        'permission': adapter.respondToPermission('w1', 'p1', true),
        'window': adapter.respondToWindow('w1', 'n1', true),
        'navigation': adapter.respondToNavigation('w1', 'nav1', true),
        'fileChooser': adapter.respondToFileChooser('w1', 'f1', const [
          '/tmp/a.txt',
        ]),
        'download': adapter.respondToDownload('w1', 'dl1', true),
        'contextMenu': adapter.respondToContextMenu('w1', 'c1'),
      };
      for (final entry in answers.entries) {
        final result = await entry.value;
        expect(
          result.isOk,
          isTrue,
          reason: '${entry.key}: ${result.errorOrNull}',
        );
      }
      expect(host.eventResponses, hasLength(7));
    });
  });

  group('responses', () {
    test('the dialog answer carries the acceptance and text', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['dialog'] = <String>{'d1'};
      host.emit(dialog());
      await settle();

      final result = await adapter.respondToJavaScriptDialog(
        'w1',
        'd1',
        JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'typed'),
      );

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {
        'accepted': true,
        'text': 'typed',
      });
    });

    test('the permission answer carries the grant', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['permission'] = <String>{'p1'};
      host.emit(permission());
      await settle();

      final result = await adapter.respondToPermission('w1', 'p1', true);

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {'granted': true});
    });

    test('the window answer carries the allow', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['window'] = <String>{'n1'};
      host.emit(window());
      await settle();

      final result = await adapter.respondToWindow('w1', 'n1', true);

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {'allow': true});
    });

    test('the navigation answer carries the allow and download', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['navigation'] = <String>{'nav1'};
      host.emit(navigation());
      await settle();

      final result = await adapter.respondToNavigation(
        'w1',
        'nav1',
        false,
        download: true,
      );

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {'allow': false, 'download': true});
    });
    test(
      'an allowed window surfaces its child view as a live handle',
      () async {
        final host = FakeWebViewContentHost();
        final adapter = await live(host: host);
        host.pendingEventRequests['window'] = <String>{'n1'};
        host.windowChildViewId = 'window-1';
        host.emit(window());
        await settle();

        final result = await adapter.respondToWindow('w1', 'n1', true);

        expect(result.isOk, isTrue);
        expect(result.valueOrNull?.id, 'window-1');
        // The child is live: its created event replays to a late listener and
        // its lifecycle reaches the host.
        final created = await adapter.eventsOf('window-1').first;
        expect(created, isA<Created>());
        final disposed = await adapter.disposeView(
          DisposeWebViewIntent(webViewId: 'window-1'),
          requestId: 'dispose-window',
          context: context,
        );
        expect(disposed.isOk, isTrue, reason: '${disposed.errorOrNull}');
        expect(host.calls, contains('dispose(window-1)'));
      },
    );

    test('an allowed window inherits the opener settings and bridge', () async {
      final host = FakeWebViewContentHost();
      host.capabilities = uiCapabilities();
      final adapter = HostWebViewAdapter(host);
      final created = await adapter.createView(
        CreateWebViewIntent(
          profileId: 'default',
          initialUrl: 'about:blank',
          settingsJson: jsonEncode({
            'bridgeEnabled': true,
            'bridgeAllowedOrigins': ['https://a.test'],
          }),
        ),
        requestId: 'create',
        context: context,
      );
      expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
      host.pendingEventRequests['window'] = <String>{'n1'};
      host.windowChildViewId = 'window-1';
      host.emit(window());
      await settle();

      final result = await adapter.respondToWindow('w1', 'n1', true);

      expect(result.isOk, isTrue);
      expect(result.valueOrNull?.id, 'window-1');
      // The popup shares the opener's configuration, so its handle carries
      // the opener's settings record instead of an empty one.
      expect(
        result.valueOrNull?.settingsReport,
        created.valueOrNull?.settingsReport,
      );
      // And its page bridge answers under the child id.
      host.emit(
        BridgeMessageReceived.fromTrusted(
          webViewId: 'window-1',
          messageId: 'm1',
          handler: 'geo.lookup',
          payloadJson: '{}',
          origin: 'https://a.test',
        ),
      );
      await settle();
      await settle();
      expect(host.bridgeMessages.map((m) => m.$1), contains('window-1'));
    });

    test('a denied window surfaces no child handle', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['window'] = <String>{'n1'};
      host.windowChildViewId = 'window-1';
      host.emit(window());
      await settle();

      final result = await adapter.respondToWindow('w1', 'n1', false);

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, isNull);
    });

    test('the file chooser answer carries the paths', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['fileChooser'] = <String>{'f1'};
      host.emit(fileChooser());
      await settle();

      final result = await adapter.respondToFileChooser('w1', 'f1', const [
        '/tmp/a.txt',
        '/tmp/b.txt',
      ]);

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {
        'paths': ['/tmp/a.txt', '/tmp/b.txt'],
      });
    });

    test('a cancelled download passes no destination', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['download'] = <String>{'dl1'};
      host.emit(download());
      await settle();

      final result = await adapter.respondToDownload(
        'w1',
        'dl1',
        false,
        destinationPath: '/tmp/ignored.zip',
      );

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {
        'allow': false,
        'destinationPath': null,
      });
    });

    test('an allowed download passes its destination', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['download'] = <String>{'dl2'};
      host.emit(download(requestId: 'dl2'));
      await settle();

      final result = await adapter.respondToDownload(
        'w1',
        'dl2',
        true,
        destinationPath: '/tmp/file.zip',
      );

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$4, {
        'allow': true,
        'destinationPath': '/tmp/file.zip',
      });
    });

    test('an empty download destination is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['download'] = <String>{'dl3'};
      host.emit(download(requestId: 'dl3'));
      await settle();

      final result = await adapter.respondToDownload(
        'w1',
        'dl3',
        true,
        destinationPath: '',
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.eventResponses, isEmpty);
    });

    test('the context-menu answer is acknowledged', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['contextMenu'] = <String>{'c1'};
      host.emit(contextMenu());
      await settle();

      final result = await adapter.respondToContextMenu('w1', 'c1');

      expect(result.isOk, isTrue);
      expect(host.eventResponses.single.$3, 'contextMenu');
    });

    test('one request is answered exactly once', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['dialog'] = <String>{'d1'};
      host.emit(dialog());
      await settle();

      final first = await adapter.respondToJavaScriptDialog(
        'w1',
        'd1',
        JavaScriptDialogResponse.fromTrusted(accepted: false, text: null),
      );
      final second = await adapter.respondToJavaScriptDialog(
        'w1',
        'd1',
        JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'again'),
      );

      expect(first.isOk, isTrue);
      expect(second.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.eventResponses, hasLength(1));
    });

    test('an unknown request id is refused typed', () async {
      final adapter = await live();

      final result = await adapter.respondToPermission('w1', 'missing', true);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('an answer of the wrong kind is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['dialog'] = <String>{'x1'};
      host.emit(dialog(requestId: 'x1'));
      await settle();

      final result = await adapter.respondToWindow('w1', 'x1', true);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.eventResponses, isEmpty);
    });

    test('a disposed view refuses with webview.disposed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      final results = [
        await adapter.respondToJavaScriptDialog(
          'w1',
          'd1',
          JavaScriptDialogResponse.fromTrusted(accepted: false, text: null),
        ),
        await adapter.respondToPermission('w1', 'p1', true),
        await adapter.respondToWindow('w1', 'n1', true),
        await adapter.respondToFileChooser('w1', 'f1', const []),
        await adapter.respondToDownload('w1', 'dl1', true),
        await adapter.respondToContextMenu('w1', 'c1'),
      ];

      for (final result in results) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
    });

    test('an undeclared operation refuses with webview.unsupported', () async {
      final adapter = await live(operations: const []);

      final results = [
        await adapter.respondToJavaScriptDialog(
          'w1',
          'd1',
          JavaScriptDialogResponse.fromTrusted(accepted: false, text: null),
        ),
        await adapter.respondToPermission('w1', 'p1', true),
        await adapter.respondToWindow('w1', 'n1', true),
        await adapter.respondToFileChooser('w1', 'f1', const []),
        await adapter.respondToDownload('w1', 'dl1', true),
        await adapter.respondToContextMenu('w1', 'c1'),
      ];

      for (final result in results) {
        expect(result.errorOrNull?.code, 'webview.unsupported');
      }
    });

    test('a host failure keeps the request answerable', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.pendingEventRequests['dialog'] = <String>{'d1'};
      host.emit(dialog());
      await settle();
      host.eventResponseResult = Result.err(
        AppFailure.unexpected(message: 'busy', code: 'webview.timeout'),
      );

      final failed = await adapter.respondToJavaScriptDialog(
        'w1',
        'd1',
        JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'x'),
      );
      expect(failed.errorOrNull?.code, 'webview.timeout');

      host.eventResponseResult = Result.ok(null);
      final retried = await adapter.respondToJavaScriptDialog(
        'w1',
        'd1',
        JavaScriptDialogResponse.fromTrusted(accepted: true, text: 'x'),
      );
      expect(retried.isOk, isTrue);
    });
  });

  group('documented defaults', () {
    final defaults =
        <String, (WebViewEvent, String, String, Map<String, Object?>)>{
          'dialog': (
            dialog(),
            'dialog',
            'd1',
            {'accepted': false, 'text': null},
          ),
          'permission': (permission(), 'permission', 'p1', {'granted': false}),
          'window': (window(), 'window', 'n1', {'allow': false}),
          'navigation': (
            navigation(),
            'navigation',
            'nav1',
            {'allow': true, 'download': false},
          ),
          'fileChooser': (
            fileChooser(),
            'fileChooser',
            'f1',
            {'paths': <String>[]},
          ),
          'download': (
            download(),
            'download',
            'dl1',
            {'allow': false, 'destinationPath': null},
          ),
          'contextMenu': (
            contextMenu(),
            'contextMenu',
            'c1',
            <String, Object?>{},
          ),
        };

    for (final entry in defaults.entries) {
      test('an unanswered ${entry.key} gets its default on timeout', () async {
        final host = FakeWebViewContentHost();
        final timers = FakeTimerFactory();
        final adapter = await live(host: host, timers: timers);
        adapter.eventsOf('w1').listen((_) {});
        await settle();

        host.pendingEventRequests[entry.value.$2] = <String>{entry.value.$3};
        host.emit(entry.value.$1);
        await settle();
        expect(timers.timers, hasLength(1));

        timers.fireLast();
        await settle();

        expect(host.eventResponses.single.$3, entry.value.$2);
        expect(host.eventResponses.single.$4, entry.value.$4);
      });
    }

    test('a held navigation waits the shorter navigation timeout', () async {
      final host = FakeWebViewContentHost();
      final timers = FakeTimerFactory();
      final adapter = await live(host: host, timers: timers);
      adapter.eventsOf('w1').listen((_) {});
      await settle();

      host.pendingEventRequests['navigation'] = <String>{'nav1'};
      host.emit(navigation());
      await settle();

      expect(timers.timers.single.$1, const Duration(seconds: 30));
    });

    test('an unanswered response keeps the engine MIME decision', () async {
      final host = FakeWebViewContentHost();
      final timers = FakeTimerFactory();
      final adapter = await live(host: host, timers: timers);
      adapter.eventsOf('w1').listen((_) {});
      await settle();

      host.pendingEventRequests['navigation'] = <String>{'nav1'};
      host.emit(navigation(isResponse: true, canShowMIMEType: false));
      await settle();

      timers.fireLast();
      await settle();

      expect(host.eventResponses.single.$4, {'allow': false, 'download': true});
    });

    test('an unanswered download action keeps the engine download', () async {
      final host = FakeWebViewContentHost();
      final timers = FakeTimerFactory();
      final adapter = await live(host: host, timers: timers);
      adapter.eventsOf('w1').listen((_) {});
      await settle();

      host.pendingEventRequests['navigation'] = <String>{'nav1'};
      host.emit(navigation(shouldPerformDownload: true));
      await settle();

      timers.fireLast();
      await settle();

      expect(host.eventResponses.single.$4, {'allow': true, 'download': true});
    });

    test('a timer that fires after the answer does nothing', () async {
      final host = FakeWebViewContentHost();
      final timers = FakeTimerFactory();
      final adapter = await live(host: host, timers: timers);
      host.pendingEventRequests['permission'] = <String>{'p1'};
      host.emit(permission());
      await settle();

      await adapter.respondToPermission('w1', 'p1', true);
      timers.fireLast();
      await settle();

      expect(host.eventResponses, hasLength(1));
    });

    test('dispose answers every pending request with its default', () async {
      final host = FakeWebViewContentHost();
      final timers = FakeTimerFactory();
      final adapter = await live(host: host, timers: timers);
      final requests = <String, String>{
        'dialog': 'd1',
        'permission': 'p1',
        'window': 'n1',
        'navigation': 'nav1',
        'fileChooser': 'f1',
        'download': 'dl1',
        'contextMenu': 'c1',
      };
      host.pendingEventRequests.addAll({
        for (final entry in requests.entries) entry.key: <String>{entry.value},
      });
      for (final event in [
        dialog(),
        permission(),
        window(),
        navigation(),
        fileChooser(),
        download(),
        contextMenu(),
      ]) {
        host.emit(event);
      }
      await settle();

      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      expect(host.eventResponses, hasLength(7));
      expect(timers.created.every((timer) => !timer.isActive), isTrue);
    });
  });

  group('content blockers', () {
    ContentBlockerRule rule({String identifier = 'ads'}) =>
        ContentBlockerRule.fromTrusted(
          identifier: identifier,
          triggerJson: '{"url-filter":".*"}',
          actionJson: '{"type":"block"}',
        );

    test('adding rules forwards them to the host', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.addContentBlockerRules('w1', [rule()]);

      expect(result.isOk, isTrue);
      expect(host.addedContentBlockers.single.$2.single.identifier, 'ads');
    });

    test('adding a rule without an identifier is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.addContentBlockerRules('w1', [
        rule(identifier: ''),
      ]);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.addedContentBlockers, isEmpty);
    });

    test('a host failure propagates', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      host.contentBlockerResult = Result.err(
        AppFailure.unexpected(message: 'bad rules', code: 'webview.unknown'),
      );

      final added = await adapter.addContentBlockerRules('w1', [rule()]);
      final removed = await adapter.removeContentBlockerRules('w1', const [
        'ads',
      ]);

      expect(added.errorOrNull?.code, 'webview.unknown');
      expect(removed.errorOrNull?.code, 'webview.unknown');
    });

    test('removing rules forwards the identifiers', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.removeContentBlockerRules('w1', const [
        'ads',
        'trackers',
      ]);

      expect(result.isOk, isTrue);
      expect(host.removedContentBlockers.single.$2, ['ads', 'trackers']);
    });

    test('removing an empty identifier is refused typed', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);

      final result = await adapter.removeContentBlockerRules('w1', const ['']);

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
      expect(host.removedContentBlockers, isEmpty);
    });

    test('a disposed view refuses both operations', () async {
      final host = FakeWebViewContentHost();
      final adapter = await live(host: host);
      await adapter.disposeView(
        DisposeWebViewIntent(webViewId: 'w1'),
        requestId: 'dispose',
        context: context,
      );

      final added = await adapter.addContentBlockerRules('w1', [rule()]);
      final removed = await adapter.removeContentBlockerRules('w1', const [
        'ads',
      ]);

      expect(added.errorOrNull?.code, 'webview.disposed');
      expect(removed.errorOrNull?.code, 'webview.disposed');
    });

    test('an undeclared operation refuses with webview.unsupported', () async {
      final adapter = await live(operations: const []);

      final added = await adapter.addContentBlockerRules('w1', const []);
      final removed = await adapter.removeContentBlockerRules('w1', const []);

      expect(added.errorOrNull?.code, 'webview.unsupported');
      expect(removed.errorOrNull?.code, 'webview.unsupported');
    });
  });
}
