import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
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
/// surface adds: web-auth, printing, PDF, find and web-message channels.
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
  });
}
