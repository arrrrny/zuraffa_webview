import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_margins/pdf_margins.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_options/pdf_options.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_page_size/pdf_page_size.dart';
import 'package:zuraffa_webview/src/domain/entities/platform_capabilities/platform_capabilities.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/print_settings/print_settings.dart';
import 'package:zuraffa_webview/src/domain/intents/capture_screenshot_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/clear_find_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_pdf_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/create_webview_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_in_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_next_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/find_previous_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/open_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/print_page_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/save_web_archive_intent.dart';
import 'package:zuraffa_webview/src/domain/intents/stop_media_capture_intent.dart';

import '../../helpers/fake_webview_content_host.dart';

final context = ZfaContext.root(traceId: 't');

Future<HostWebViewAdapter> liveAdapter({FakeWebViewContentHost? host}) async {
  final adapter = HostWebViewAdapter(host ?? FakeWebViewContentHost());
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

PrintSettings settings({
  double width = 612,
  double height = 792,
  double marginTop = 0,
  int copies = 1,
}) => PrintSettings.fromTrusted(
  options: PdfOptions.fromTrusted(
    pageSize: PdfPageSize.fromTrusted(width: width, height: height),
    margins: PdfMargins.fromTrusted(
      top: marginTop,
      right: 0,
      bottom: 0,
      left: 0,
    ),
    background: true,
  ),
  copies: copies,
);

PrintPageIntent printIntent({
  String jobName = 'job',
  String? frameName = 'main',
  PrintSettings? printSettings,
}) => PrintPageIntent(
  webViewId: 'w1',
  jobName: jobName,
  frameName: frameName,
  pageWidth: (printSettings ?? settings()).options.pageSize.width,
  pageHeight: (printSettings ?? settings()).options.pageSize.height,
  marginTop: (printSettings ?? settings()).options.margins.top,
  marginRight: 0,
  marginBottom: 0,
  marginLeft: 0,
  background: true,
  copies: (printSettings ?? settings()).copies,
  requestNonce: 'n',
);

CreatePdfIntent pdfIntent({
  double pageWidth = 612,
  double pageHeight = 792,
  double marginTop = 0,
}) => CreatePdfIntent(
  webViewId: 'w1',
  pageWidth: pageWidth,
  pageHeight: pageHeight,
  marginTop: marginTop,
  marginRight: 0,
  marginBottom: 0,
  marginLeft: 0,
  background: true,
  requestNonce: 'n',
);

void main() {
  group('HostWebViewAdapter print and capture (spec 008)', () {
    test('printPage forwards the settings and returns the host job', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'name': 'Invoice',
          'state': 'queued',
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(jobName: 'Invoice'),
        requestId: 'r',
        context: context,
      );

      expect(result.isOk, isTrue);
      expect(result.valueOrNull!.id, 'j1');
      expect(result.valueOrNull!.name, 'Invoice');
      expect(result.valueOrNull!.state, isA<PrintJobQueued>());
      expect(host.printPageArgs!.$2, 'Invoice');
      expect(host.printPageArgs!.$3, 'main');
      final wire = jsonDecode(host.printPageArgs!.$4) as Map<Object?, Object?>;
      expect((wire['options'] as Map)['background'], true);
    });

    test('printPage falls back to the intent name', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'state': 'printing',
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(jobName: 'Fallback'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.name, 'Fallback');
      expect(result.valueOrNull!.state, isA<PrintJobPrinting>());
    });

    test('printPage decodes a failed state with its typed cause', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'name': 'j',
          'state': <String, Object?>{
            'state': 'failed',
            'code': 'webview.timeout',
            'message': 'Printer offline',
          },
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      final state = result.valueOrNull!.state;
      expect(state, isA<PrintJobFailed>());
      expect((state as PrintJobFailed).code, 'webview.timeout');
      expect(state.message, 'Printer offline');
    });

    test('printPage defaults a failed cause', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'state': <String, Object?>{'state': 'failed'},
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      final state = result.valueOrNull!.state as PrintJobFailed;
      expect(state.code, 'webview.unknown');
      expect(state.message, 'The print job failed');
    });

    test('printPage decodes a completed state', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'state': 'completed',
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.state, isA<PrintJobCompleted>());
    });

    test('printPage accepts an already typed state', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'state': PrintJobQueued(),
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.state, isA<PrintJobQueued>());
    });

    test('printPage refuses an unknown state', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{
          'id': 'j1',
          'state': 'sideways',
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('printPage refuses a reply without an id', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.ok(<String, Object?>{'state': 'queued'});
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('printPage refuses a non-map reply', () async {
      final host = FakeWebViewContentHost()..printPageResult = Result.ok(null);
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('printPage refuses an empty job name', () async {
      final adapter = await liveAdapter();

      final result = await adapter.printPage(
        printIntent(jobName: '  '),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('printPage refuses zero copies', () async {
      final adapter = await liveAdapter();

      final result = await adapter.printPage(
        printIntent(printSettings: settings(copies: 0)),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('printPage refuses a non-positive page size', () async {
      final adapter = await liveAdapter();

      final result = await adapter.printPage(
        printIntent(printSettings: settings(width: 0)),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('printPage surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..printPageResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('printPage is refused on a disposed view', () async {
      final adapter = HostWebViewAdapter(FakeWebViewContentHost());

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.disposed');
    });

    test('printPage answers unsupported when the platform lacks it', () async {
      final host = FakeWebViewContentHost()
        ..capabilities = PlatformCapabilities.fromTrusted(
          platform: 'web',
          supportedOperations: const <String>['createView', 'disposeView'],
          supportsEmbedded: true,
          supportsHeadless: false,
          supportsBrowser: true,
          supportsBridge: false,
          supportsCapture: false,
          supportsInterception: false,
          supportsFileAccess: false,
          notes: null,
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.printPage(
        printIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('createPdf returns the bytes and page count', () async {
      final host = FakeWebViewContentHost()
        ..createPdfResult = Result.ok(<String, Object?>{
          'bytes': base64Encode(<int>[1, 2, 3]),
          'pageCount': 3,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.createPdf(
        pdfIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.bytes, <int>[1, 2, 3]);
      expect(result.valueOrNull!.pageCount, 3);
      final wire = jsonDecode(host.createPdfArgs!.$2) as Map<Object?, Object?>;
      expect((wire['pageSize'] as Map)['width'], 612);
    });

    test('createPdf accepts a byte list', () async {
      final host = FakeWebViewContentHost()
        ..createPdfResult = Result.ok(<String, Object?>{
          'bytes': <int>[9, 8],
          'pageCount': 1,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.createPdf(
        pdfIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.bytes, <int>[9, 8]);
    });

    test('createPdf refuses malformed bytes', () async {
      for (final bytes in <Object?>[
        'not base64!',
        <Object?>[1, 300],
        42,
      ]) {
        final host = FakeWebViewContentHost()
          ..createPdfResult = Result.ok(<String, Object?>{
            'bytes': bytes,
            'pageCount': 1,
          });
        final adapter = await liveAdapter(host: host);

        final result = await adapter.createPdf(
          pdfIntent(),
          requestId: 'r',
          context: context,
        );

        expect(result.errorOrNull?.code, 'webview.invalidRequest');
      }
    });

    test('createPdf refuses empty bytes', () async {
      final host = FakeWebViewContentHost()
        ..createPdfResult = Result.ok(<String, Object?>{
          'bytes': <int>[],
          'pageCount': 1,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.createPdf(
        pdfIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('createPdf refuses a missing page count', () async {
      final host = FakeWebViewContentHost()
        ..createPdfResult = Result.ok(<String, Object?>{
          'bytes': <int>[1],
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.createPdf(
        pdfIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('createPdf refuses a zero page count', () async {
      final host = FakeWebViewContentHost()
        ..createPdfResult = Result.ok(<String, Object?>{
          'bytes': <int>[1],
          'pageCount': 0,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.createPdf(
        pdfIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('createPdf refuses a NaN page size', () async {
      final adapter = await liveAdapter();

      final result = await adapter.createPdf(
        pdfIntent(pageWidth: double.nan),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('createPdf refuses a NaN margin', () async {
      final adapter = await liveAdapter();

      final result = await adapter.createPdf(
        pdfIntent(marginTop: double.nan),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('createPdf surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..createPdfResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.createPdf(
        pdfIntent(),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('captureScreenshot returns the viewport image', () async {
      final adapter = await liveAdapter();

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.width, 10);
      expect(result.valueOrNull!.height, 20);
      expect(result.valueOrNull!.bytes, <int>[1, 2, 3]);
    });

    test('captureScreenshot forwards a full region', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      await adapter.captureScreenshot(
        CaptureScreenshotIntent(
          webViewId: 'w1',
          x: 1,
          y: 2,
          width: 3,
          height: 4,
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(host.captureScreenshotArgs, ('w1', 1, 2, 3, 4));
    });

    test('captureScreenshot refuses a partial region', () async {
      final adapter = await liveAdapter();

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(webViewId: 'w1', x: 1, requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('captureScreenshot refuses a non-positive region', () async {
      final adapter = await liveAdapter();

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(
          webViewId: 'w1',
          x: 0,
          y: 0,
          width: 0,
          height: 4,
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('captureScreenshot refuses a negative origin', () async {
      final adapter = await liveAdapter();

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(
          webViewId: 'w1',
          x: -1,
          y: 0,
          width: 3,
          height: 4,
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('captureScreenshot refuses a zero-size view', () async {
      final host = FakeWebViewContentHost()
        ..captureScreenshotResult = Result.ok(<String, Object?>{
          'bytes': <int>[1],
          'width': 0,
          'height': 20,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('captureScreenshot refuses a missing dimension', () async {
      final host = FakeWebViewContentHost()
        ..captureScreenshotResult = Result.ok(<String, Object?>{
          'bytes': <int>[1],
          'width': 10,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('captureScreenshot surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..captureScreenshotResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.captureScreenshot(
        CaptureScreenshotIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('saveWebArchive returns the archive and its mime type', () async {
      final adapter = await liveAdapter();

      final result = await adapter.saveWebArchive(
        SaveWebArchiveIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.bytes, <int>[1, 2, 3]);
      expect(result.valueOrNull!.mimeType, 'application/x-webarchive');
    });

    test('saveWebArchive defaults the mime type', () async {
      final host = FakeWebViewContentHost()
        ..saveWebArchiveResult = Result.ok(<String, Object?>{
          'bytes': <int>[1],
          'mimeType': '',
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.saveWebArchive(
        SaveWebArchiveIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.mimeType, 'application/x-webarchive');
    });

    test('saveWebArchive refuses an empty archive', () async {
      final host = FakeWebViewContentHost()
        ..saveWebArchiveResult = Result.ok(<String, Object?>{'bytes': ''});
      final adapter = await liveAdapter(host: host);

      final result = await adapter.saveWebArchive(
        SaveWebArchiveIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('saveWebArchive surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..saveWebArchiveResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.saveWebArchive(
        SaveWebArchiveIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('openWebArchive forwards base64 data and returns the view', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.openWebArchive(
        OpenWebArchiveIntent(
          webViewId: 'w1',
          data: <int>[1, 2, 3],
          mimeType: 'application/x-webarchive',
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.id, 'w1');
      expect(host.openWebArchiveArgs!.$2, base64Encode(<int>[1, 2, 3]));
      expect(host.openWebArchiveArgs!.$3, 'application/x-webarchive');
    });

    test('openWebArchive refuses empty data', () async {
      final adapter = await liveAdapter();

      final result = await adapter.openWebArchive(
        OpenWebArchiveIntent(
          webViewId: 'w1',
          data: const <int>[],
          mimeType: 'application/x-webarchive',
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('openWebArchive refuses an empty mime type', () async {
      final adapter = await liveAdapter();

      final result = await adapter.openWebArchive(
        OpenWebArchiveIntent(
          webViewId: 'w1',
          data: <int>[1],
          mimeType: ' ',
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('openWebArchive surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..openWebArchiveResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.openWebArchive(
        OpenWebArchiveIntent(
          webViewId: 'w1',
          data: <int>[1],
          mimeType: 'application/x-webarchive',
          requestNonce: 'n',
        ),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('findInPage returns the host session', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: 'needle', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.query, 'needle');
      expect(result.valueOrNull!.matchCount, 2);
      expect(result.valueOrNull!.activeIndex, 0);
      expect(host.findInPageArgs, ('w1', 'needle'));
    });

    test('findInPage pins an out-of-range active index', () async {
      final host = FakeWebViewContentHost()
        ..findInPageResult = Result.ok(<String, Object?>{
          'query': 'needle',
          'matchCount': 2,
          'activeIndex': 9,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: 'needle', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.activeIndex, 0);
    });

    test('findInPage reports no active match when nothing matches', () async {
      final host = FakeWebViewContentHost()
        ..findInPageResult = Result.ok(<String, Object?>{
          'matchCount': 0,
          'activeIndex': 0,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: 'needle', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.activeIndex, -1);
      expect(result.valueOrNull!.query, 'needle');
    });

    test('findInPage clears an empty query', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: '', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.matchCount, 0);
      expect(result.valueOrNull!.activeIndex, -1);
      expect(host.clearFindCalls, 1);
    });

    test('findInPage surfaces a clear failure', () async {
      final host = FakeWebViewContentHost()
        ..clearFindResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: '', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('findInPage surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..findInPageResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: 'x', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('findInPage refuses a missing match count', () async {
      final host = FakeWebViewContentHost()
        ..findInPageResult = Result.ok(<String, Object?>{'activeIndex': 0});
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: 'x', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('findInPage refuses a negative match count', () async {
      final host = FakeWebViewContentHost()
        ..findInPageResult = Result.ok(<String, Object?>{'matchCount': -1});
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findInPage(
        FindInPageIntent(webViewId: 'w1', query: 'x', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.invalidRequest');
    });

    test('findNext moves forward', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findNext(
        FindNextIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.activeIndex, 1);
      expect(host.findNextCalls, 1);
    });

    test('findPrevious moves back', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findPrevious(
        FindPreviousIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.activeIndex, 0);
      expect(host.findPreviousCalls, 1);
    });

    test('findNext surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..findNextResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.findNext(
        FindNextIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('clearFind empties the session', () async {
      final host = FakeWebViewContentHost();
      final adapter = await liveAdapter(host: host);

      final result = await adapter.clearFind(
        ClearFindIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.valueOrNull!.matchCount, 0);
      expect(result.valueOrNull!.activeIndex, -1);
      expect(host.clearFindCalls, 1);
    });

    test('clearFind surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..clearFindResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.clearFind(
        ClearFindIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('stopMediaCapture reports what still captures', () async {
      final host = FakeWebViewContentHost()
        ..stopMediaCaptureResult = Result.ok(<String, Object?>{
          'camera': true,
          'microphone': true,
        });
      final adapter = await liveAdapter(host: host);

      final result = await adapter.stopMediaCapture(
        StopMediaCaptureIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      final state = result.valueOrNull!;
      expect(state, isA<MediaCaptureStopped>());
      expect((state as MediaCaptureStopped).camera, isTrue);
      expect(state.microphone, isTrue);
      expect(host.stopMediaCaptureCalls, 1);
    });

    test('stopMediaCapture defaults a non-map reply', () async {
      final host = FakeWebViewContentHost()
        ..stopMediaCaptureResult = Result.ok(null);
      final adapter = await liveAdapter(host: host);

      final result = await adapter.stopMediaCapture(
        StopMediaCaptureIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      final state = result.valueOrNull! as MediaCaptureStopped;
      expect(state.camera, isFalse);
      expect(state.microphone, isFalse);
    });

    test('stopMediaCapture surfaces the host failure', () async {
      final host = FakeWebViewContentHost()
        ..stopMediaCaptureResult = Result.err(
          AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
        );
      final adapter = await liveAdapter(host: host);

      final result = await adapter.stopMediaCapture(
        StopMediaCaptureIntent(webViewId: 'w1', requestNonce: 'n'),
        requestId: 'r',
        context: context,
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });
  });
}
