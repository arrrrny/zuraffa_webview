import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/content_blocker_rule/content_blocker_rule.dart';
import 'package:zuraffa_webview/src/domain/entities/java_script_dialog_response/java_script_dialog_response.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/recording_webview_port.dart';

Future<WebViewController> liveController(RecordingWebViewPort port) async {
  final created = await WebViewController.create(port: port);
  expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
  return created.valueOrNull!;
}

void main() {
  group('WebViewController UI delegate (FR-001..FR-012)', () {
    test('every answer is forwarded to the port', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final dialog = JavaScriptDialogResponse.fromTrusted(
        accepted: true,
        text: 'typed',
      );

      await controller.respondToJavaScriptDialog(
        requestId: 'd1',
        response: dialog,
      );
      await controller.respondToPermission(requestId: 'p1', granted: true);
      await controller.respondToWindow(requestId: 'n1', allow: false);
      await controller.respondToNavigation(
        requestId: 'nav1',
        allow: true,
        download: true,
      );
      await controller.respondToFileChooser(
        requestId: 'f1',
        paths: const ['/tmp/a'],
      );
      await controller.respondToDownload(
        requestId: 'dl1',
        allow: true,
        destinationPath: '/tmp/file.zip',
      );
      await controller.respondToContextMenu(requestId: 'c1');

      expect(
        port.uiDelegateResponses.map(
          (entry) => '${entry.$1}|${entry.$2}|${entry.$3}|${entry.$4}',
        ),
        [
          'w1|d1|dialog|$dialog',
          'w1|p1|permission|true',
          'w1|n1|window|false',
          'w1|nav1|navigation|(true, true)',
          'w1|f1|fileChooser|[/tmp/a]',
          'w1|dl1|download|(true, /tmp/file.zip)',
          'w1|c1|contextMenu|null',
        ],
      );
      await controller.dispose();
    });

    test('an allowed window returns a controller for the child view', () async {
      final port = RecordingWebViewPort()..windowChildViewId = 'window-1';
      final controller = await liveController(port);

      final result = await controller.respondToWindow(
        requestId: 'n1',
        allow: true,
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      final child = result.valueOrNull;
      expect(child, isNotNull);
      expect(child!.handle.id, 'window-1');
      await child.dispose();
      await controller.dispose();
    });

    test('a denied window returns no child controller', () async {
      final port = RecordingWebViewPort()..windowChildViewId = 'window-1';
      final controller = await liveController(port);

      final result = await controller.respondToWindow(
        requestId: 'n1',
        allow: false,
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull, isNull);
      await controller.dispose();
    });

    test(
      'UI delegate events are observed without changing controller state',
      () async {
        final port = RecordingWebViewPort();
        final controller = await liveController(port);

        port.emit(
          JavaScriptDialogRequested.fromTrusted(
            webViewId: 'w1',
            requestId: 'd1',
            dialogKind: 'alert',
            message: 'hi',
            defaultText: '',
          ),
        );
        port.emit(
          ConsoleMessageLogged.fromTrusted(
            webViewId: 'w1',
            level: 'log',
            text: 'console',
            source: 'page.js',
          ),
        );
        port.emit(
          HttpErrorReceived.fromTrusted(
            webViewId: 'w1',
            url: Uri.parse('https://example.com/missing'),
            statusCode: 404,
          ),
        );
        port.emit(
          NetworkErrorReceived.fromTrusted(
            webViewId: 'w1',
            url: null,
            code: 'offline',
            description: 'unreachable',
          ),
        );
        port.emit(
          ProcessTerminated.fromTrusted(webViewId: 'w1', reason: 'crash'),
        );
        port.emit(ProcessUnresponsive.fromTrusted(webViewId: 'w1'));
        port.emit(
          PermissionRequested.fromTrusted(
            webViewId: 'w1',
            requestId: 'p1',
            resource: 'camera',
            origin: 'https://example.com',
          ),
        );
        port.emit(
          WindowRequested.fromTrusted(
            webViewId: 'w1',
            requestId: 'n1',
            targetUrl: 'https://example.com/new',
            windowFeaturesJson: '{}',
          ),
        );
        port.emit(
          FileChooserRequested.fromTrusted(
            webViewId: 'w1',
            requestId: 'f1',
            acceptTypesJson: '[]',
            allowsMultiple: false,
          ),
        );
        port.emit(
          FullscreenChanged.fromTrusted(webViewId: 'w1', isFullscreen: true),
        );
        port.emit(
          DownloadRequested.fromTrusted(
            webViewId: 'w1',
            requestId: 'dl1',
            url: 'https://example.com/file.zip',
            mimeType: 'application/zip',
            filename: 'file.zip',
            disposition: 'attachment',
          ),
        );
        port.emit(
          DownloadProgressChanged.fromTrusted(
            webViewId: 'w1',
            downloadId: 'dl1',
            receivedBytes: 1,
            totalBytes: 2,
            done: false,
          ),
        );
        port.emit(
          ContextMenuRequested.fromTrusted(
            webViewId: 'w1',
            requestId: 'c1',
            linkUrl: '',
            imageUrl: '',
            selectionText: 'selected',
            isEditable: false,
            pageUrl: 'https://example.com',
          ),
        );
        port.emit(
          ContextMenuEntrySelected.fromTrusted(
            webViewId: 'w1',
            entryId: 'copy-link',
          ),
        );

        await Future<void>.delayed(Duration.zero);

        expect(controller.isDisposed, isFalse);
        await controller.dispose();
      },
    );

    test('navigation requests are exposed as a typed stream', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      final requests = <NavigationRequested>[];
      final subscription = controller.navigationRequests.listen(requests.add);
      port.emit(
        NavigationRequested.fromTrusted(
          webViewId: 'w1',
          requestId: 'nav1',
          url: 'https://example.com/doc',
          isMainFrame: true,
          navigationType: 'linkActivated',
          isResponse: false,
          mimeType: '',
          canShowMIMEType: false,
          shouldPerformDownload: false,
        ),
      );
      port.emit(ProcessUnresponsive.fromTrusted(webViewId: 'w1'));
      await Future<void>.delayed(Duration.zero);

      expect(requests.single.requestId, 'nav1');
      await subscription.cancel();
      await controller.dispose();
    });

    test('a download without a destination forwards null', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);

      await controller.respondToDownload(requestId: 'dl1', allow: false);

      expect(port.uiDelegateResponses.single.$4, (false, null));
      await controller.dispose();
    });

    test('content blocker rules are forwarded', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      final rule = ContentBlockerRule.fromTrusted(
        identifier: 'ads',
        triggerJson: '{"url-filter":".*"}',
        actionJson: '{"type":"block"}',
      );

      await controller.addContentBlockerRules([rule]);
      await controller.removeContentBlockerRules(const ['ads']);

      expect(port.addedContentBlockers.single.$2.single, rule);
      expect(port.removedContentBlockers.single.$2, ['ads']);
      await controller.dispose();
    });

    test('a port failure is returned unchanged', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      port.uiDelegateResponseResult = Result.err(
        AppFailure.unexpected(message: 'busy', code: 'webview.timeout'),
      );
      port.contentBlockerResult = Result.err(
        AppFailure.unexpected(message: 'bad', code: 'webview.unknown'),
      );

      final response = await controller.respondToPermission(
        requestId: 'p1',
        granted: true,
      );
      final blocker = await controller.removeContentBlockerRules(const []);

      expect(response.errorOrNull?.code, 'webview.timeout');
      expect(blocker.errorOrNull?.code, 'webview.unknown');
      await controller.dispose();
    });

    test('every operation is refused after dispose', () async {
      final port = RecordingWebViewPort();
      final controller = await liveController(port);
      await controller.dispose();

      final results = [
        await controller.respondToJavaScriptDialog(
          requestId: 'd1',
          response: JavaScriptDialogResponse.fromTrusted(
            accepted: false,
            text: null,
          ),
        ),
        await controller.respondToPermission(requestId: 'p1', granted: true),
        await controller.respondToWindow(requestId: 'n1', allow: true),
        await controller.respondToNavigation(requestId: 'nav1', allow: true),
        await controller.respondToFileChooser(requestId: 'f1', paths: const []),
        await controller.respondToDownload(requestId: 'dl1', allow: true),
        await controller.respondToContextMenu(requestId: 'c1'),
        await controller.addContentBlockerRules(const []),
        await controller.removeContentBlockerRules(const []),
      ];

      for (final result in results) {
        expect(result.errorOrNull?.code, 'webview.disposed');
      }
      expect(port.uiDelegateResponses, isEmpty);
    });
  });
}
