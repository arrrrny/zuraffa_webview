import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/notification_permission/notification_permission.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_request/passkey_request.dart';
import 'package:zuraffa_webview/src/domain/entities/passkey_result/passkey_result.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/web_notification/web_notification.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_find_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_pdf_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_in_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_next_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_previous_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/print_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/start_web_auth_session_intent/start_web_auth_session_intent.dart';

import 'platform_port_contract.dart';

/// Runs the shared contract of the mobile parity operations the issue #83
/// surface adds (web-auth, printing, PDF, find, web-message channels) and the
/// Spec 011/012 surface issue #86 adds (passkeys, web notifications, embedding
/// input UX).
///
/// The harness answers each host call with a well-formed reply, so every
/// adapter that declares an operation must decode it into its typed value.
void runMobileParityContract(
  String name,
  PortHarness Function() harnessFactory,
) {
  group('$name mobile parity contract', () {
    late PortHarness harness;
    late ZfaContext context;
    late String viewId;

    setUp(() async {
      harness = harnessFactory();
      context = ZfaContext.root(traceId: 'mobile-parity');
      final created = await harness.port.createView(
        CreateWebViewIntent(
          profileId: 'default',
          initialUrl: 'https://a.test/',
          settingsJson: '{}',
        ),
        requestId: 'create',
        context: context,
      );
      expect(
        created.isOk,
        isTrue,
        reason: 'create failed: ${created.errorOrNull}',
      );
      viewId = created.valueOrNull!.id;
    });

    tearDown(() => harness.close());

    test('startWebAuthSession decodes the callback url', () async {
      final result = await harness.port.startWebAuthSession(
        StartWebAuthSessionIntent(
          url: 'https://a.test/auth',
          callbackScheme: 'app',
        ),
        requestId: 'auth',
        context: context,
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      expect(result.valueOrNull!.cancelled, isFalse);
      expect(result.valueOrNull!.callbackUrl, 'app://callback?code=abc');
    });

    test('printPage decodes the print job', () async {
      final result = await harness.port.printPage(
        PrintPageIntent(
          webViewId: viewId,
          jobName: 'job',
          pageWidth: 612,
          pageHeight: 792,
          marginTop: 0,
          marginRight: 0,
          marginBottom: 0,
          marginLeft: 0,
          background: true,
          copies: 1,
        ),
        requestId: 'print',
        context: context,
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      final job = result.valueOrNull!;
      expect(job.id, 'print-1');
      expect(job.name, 'job');
      expect(job.state, isA<PrintJobCompleted>());
    });

    test('createPdf decodes the document', () async {
      final result = await harness.port.createPdf(
        CreatePdfIntent(
          webViewId: viewId,
          pageWidth: 612,
          pageHeight: 792,
          marginTop: 0,
          marginRight: 0,
          marginBottom: 0,
          marginLeft: 0,
          background: true,
        ),
        requestId: 'pdf',
        context: context,
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      final document = result.valueOrNull!;
      expect(document.pageCount, 2);
      expect(document.bytes, utf8.encode('%PDF-1.4 zuraffa'));
    });

    test('the find session decodes and keeps its invariants', () async {
      final found = await harness.port.findInPage(
        FindInPageIntent(webViewId: viewId, query: 'needle'),
        requestId: 'find',
        context: context,
      );
      expect(found.isOk, isTrue, reason: '${found.errorOrNull}');
      expect(found.valueOrNull!.query, 'needle');
      expect(found.valueOrNull!.matchCount, 3);
      expect(found.valueOrNull!.activeIndex, 1);

      final next = await harness.port.findNext(
        FindNextIntent(webViewId: viewId),
        requestId: 'next',
        context: context,
      );
      expect(next.isOk, isTrue, reason: '${next.errorOrNull}');
      expect(next.valueOrNull!.matchCount, 3);

      final previous = await harness.port.findPrevious(
        FindPreviousIntent(webViewId: viewId),
        requestId: 'previous',
        context: context,
      );
      expect(previous.isOk, isTrue, reason: '${previous.errorOrNull}');
      expect(previous.valueOrNull!.activeIndex, 1);

      final cleared = await harness.port.clearFind(
        ClearFindIntent(webViewId: viewId),
        requestId: 'clear',
        context: context,
      );
      expect(cleared.isOk, isTrue, reason: '${cleared.errorOrNull}');
      expect(cleared.valueOrNull!.matchCount, 0);
      expect(cleared.valueOrNull!.activeIndex, -1);
    });

    test('the web message channel round-trips', () async {
      final created = await harness.port.createWebMessageChannel(viewId);
      expect(created.isOk, isTrue, reason: '${created.errorOrNull}');
      expect(created.valueOrNull!.id, 'channel-1');
      expect(created.valueOrNull!.webViewId, viewId);

      final posted = await harness.port.postWebMessage(
        viewId,
        'channel-1',
        '{"a":1}',
      );
      expect(posted.isOk, isTrue, reason: '${posted.errorOrNull}');

      final closed = await harness.port.closeWebMessageChannel(
        viewId,
        'channel-1',
      );
      expect(closed.isOk, isTrue, reason: '${closed.errorOrNull}');
    });

    test('reportViewSize forwards the embedded size', () async {
      final result = await harness.port.reportViewSize(
        viewId,
        width: 640,
        height: 480,
        devicePixelRatio: 2,
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
    });

    test('insertText forwards the text', () async {
      final result = await harness.port.insertText(viewId, 'hello');

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
    });

    test('takeDroppedFiles decodes the dropped entries', () async {
      final result = await harness.port.takeDroppedFiles(viewId);

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
      expect(result.valueOrNull!.map((file) => (file.path, file.mimeType)), [
        ('/tmp/a.txt', 'text/plain'),
        ('/tmp/b.pdf', 'application/pdf'),
      ]);
    });

    test('a requested passkey ceremony is answered', () async {
      final events = <WebViewEvent>[];
      final subscription = harness.port.eventsOf(viewId).listen(events.add);
      addTearDown(subscription.cancel);

      harness.emit(
        PasskeyRequested.fromTrusted(
          webViewId: viewId,
          request: PasskeyRequest.fromTrusted(
            requestId: 'pk-1',
            kind: 'create',
            relyingParty: 'a.test',
            challenge: 'Y2hhbGxlbmdl',
            userJson: null,
            optionsJson: '{}',
          ),
        ),
      );
      await pumpEventQueue();
      expect(events.whereType<PasskeyRequested>(), hasLength(1));

      final result = await harness.port.respondToPasskey(
        viewId,
        'pk-1',
        PasskeyCancelled.fromTrusted(),
      );

      expect(result.isOk, isTrue, reason: '${result.errorOrNull}');
    });

    test('a notification decision enables showing', () async {
      final subscription = harness.port.eventsOf(viewId).listen((_) {});
      addTearDown(subscription.cancel);
      harness.emit(
        NotificationPermissionRequested.fromTrusted(
          webViewId: viewId,
          requestId: 'perm-1',
        ),
      );
      await pumpEventQueue();

      final answered = await harness.port.respondToNotificationPermission(
        viewId,
        'perm-1',
        NotificationGranted.fromTrusted(),
      );
      final shown = await harness.port.showNotification(
        viewId,
        WebNotification.fromTrusted(
          id: 'n1',
          title: 'T',
          body: 'B',
          dataJson: '{}',
        ),
      );

      expect(answered.isOk, isTrue, reason: '${answered.errorOrNull}');
      expect(shown.isOk, isTrue, reason: '${shown.errorOrNull}');
    });
  });
}
