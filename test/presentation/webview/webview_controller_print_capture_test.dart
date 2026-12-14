import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_webview/src/data/platforms/host_webview_adapter.dart';
import 'package:zuraffa_webview/src/domain/entities/media_capture_state/media_capture_state.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_margins/pdf_margins.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_options/pdf_options.dart';
import 'package:zuraffa_webview/src/domain/entities/pdf_page_size/pdf_page_size.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/print_settings/print_settings.dart';
import 'package:zuraffa_webview/src/domain/entities/web_archive/web_archive.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_event/web_view_event.dart';
import 'package:zuraffa_webview/src/presentation/webview/webview_controller.dart';

import '../../helpers/fake_webview_content_host.dart';
import '../../helpers/recording_webview_port.dart';

PdfOptions pdfOptions({
  double width = 612,
  double height = 792,
  bool background = true,
}) => PdfOptions.fromTrusted(
  pageSize: PdfPageSize.fromTrusted(width: width, height: height),
  margins: PdfMargins.fromTrusted(top: 0, right: 0, bottom: 0, left: 0),
  background: background,
);

PrintSettings printSettings({int copies = 1}) =>
    PrintSettings.fromTrusted(options: pdfOptions(), copies: copies);

void main() {
  group('WebViewController media, print and capture (spec 008)', () {
    late FakeWebViewContentHost host;
    late WebViewController controller;

    setUp(() async {
      host = FakeWebViewContentHost();
      controller = (await WebViewController.create(
        port: HostWebViewAdapter(host),
        runner: testTaskRunner(),
      )).valueOrNull!;
    });

    tearDown(() async {
      await controller.dispose();
      await host.close();
    });

    test('printPage prints and tracks the job to its terminal state', () async {
      final changes = <String>[];
      controller.printJobChanges.listen((job) {
        changes.add('${job.id}:${job.state.runtimeType}');
      });

      final result = await controller.printPage(
        jobName: 'Invoice',
        frameName: 'main',
        settings: printSettings(),
      );

      expect(result.isOk, isTrue);
      expect(controller.printJobs.single.id, 'job-1');
      expect(host.printPageArgs!.$2, 'Invoice');

      host.emit(
        PrintJobStateChanged.fromTrusted(
          webViewId: 'w1',
          jobId: 'job-1',
          state: PrintJobCompleted(),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(controller.printJobs.single.state, isA<PrintJobCompleted>());
      expect(changes, ['job-1:PrintJobQueued', 'job-1:PrintJobCompleted']);
    });

    test('printPage does not track a failed job', () async {
      host.printPageResult = Result.err(
        AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
      );

      final result = await controller.printPage(
        jobName: 'Invoice',
        settings: printSettings(),
      );

      expect(result.errorOrNull?.code, 'webview.unsupported');
      expect(controller.printJobs, isEmpty);
    });

    test('createPdf forwards the options', () async {
      final result = await controller.createPdf(pdfOptions(width: 100));

      expect(result.valueOrNull!.pageCount, 2);
      expect(host.createPdfArgs!.$2, contains('100.0'));
    });

    test('createPdf surfaces a typed failure', () async {
      host.createPdfResult = Result.err(
        AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
      );

      final result = await controller.createPdf(pdfOptions());

      expect(result.errorOrNull?.code, 'webview.unsupported');
    });

    test('captureScreenshot forwards the region', () async {
      final result = await controller.captureScreenshot(
        x: 1,
        y: 2,
        width: 3,
        height: 4,
      );

      expect(result.valueOrNull!.width, 10);
      expect(host.captureScreenshotArgs, ('w1', 1, 2, 3, 4));
    });

    test('saveWebArchive returns the archive', () async {
      final result = await controller.saveWebArchive();

      expect(result.valueOrNull!.bytes, <int>[1, 2, 3]);
      expect(host.saveWebArchiveCalls, 1);
    });

    test('openWebArchive forwards the archive', () async {
      final result = await controller.openWebArchive(
        WebArchive.fromTrusted(
          bytes: const <int>[1, 2],
          mimeType: 'application/x-webarchive',
        ),
      );

      expect(result.valueOrNull!.id, 'w1');
      expect(host.openWebArchiveArgs!.$2, 'AQI=');
    });

    test('findInPage and its moves update the session', () async {
      host.findInPageResult = Result.ok(<String, Object?>{
        'query': 'needle',
        'matchCount': 2,
        'activeIndex': 0,
      });

      final found = await controller.findInPage('needle');
      final next = await controller.findNext();
      final previous = await controller.findPrevious();
      final cleared = await controller.clearFind();

      expect(found.valueOrNull!.matchCount, 2);
      expect(next.valueOrNull!.activeIndex, 1);
      expect(previous.valueOrNull!.activeIndex, 0);
      expect(cleared.isOk, isTrue);
      expect(controller.findSession!.activeIndex, -1);
    });

    test('a failed find does not replace the session', () async {
      host.findInPageResult = Result.err(
        AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
      );

      final result = await controller.findInPage('needle');

      expect(result.errorOrNull?.code, 'webview.unsupported');
      expect(controller.findSession, isNull);
    });

    test('stopMediaCapture updates the capture state', () async {
      host.stopMediaCaptureResult = Result.ok(<String, Object?>{
        'camera': true,
        'microphone': false,
      });

      final result = await controller.stopMediaCapture();

      expect(result.isOk, isTrue);
      expect(controller.mediaCaptureState, isA<MediaCaptureStopped>());
      expect(
        (controller.mediaCaptureState! as MediaCaptureStopped).camera,
        isTrue,
      );
    });

    test('a failed stop keeps the previous capture state', () async {
      host.stopMediaCaptureResult = Result.err(
        AppFailure.unexpected(message: 'no', code: 'webview.unsupported'),
      );

      final result = await controller.stopMediaCapture();

      expect(result.errorOrNull?.code, 'webview.unsupported');
      expect(controller.mediaCaptureState, isNull);
    });

    test('media capture events update the observed state', () async {
      host.emit(
        MediaCaptureStateChanged.fromTrusted(
          webViewId: 'w1',
          state: MediaCaptureStarted.fromTrusted(
            camera: true,
            microphone: true,
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(controller.mediaCaptureState, isA<MediaCaptureStarted>());
    });

    test(
      'every print and capture operation is refused after dispose',
      () async {
        await controller.dispose();

        final operations = <Future<Result<Object?, AppFailure>>>[
          controller.printPage(jobName: 'j', settings: printSettings()),
          controller.createPdf(pdfOptions()),
          controller.captureScreenshot(),
          controller.saveWebArchive(),
          controller.openWebArchive(
            WebArchive.fromTrusted(
              bytes: const <int>[1],
              mimeType: 'application/x-webarchive',
            ),
          ),
          controller.findInPage('x'),
          controller.findNext(),
          controller.findPrevious(),
          controller.clearFind(),
          controller.stopMediaCapture(),
        ];
        for (final result in await Future.wait(operations)) {
          expect(result.errorOrNull?.code, 'webview.disposed');
        }
      },
    );
  });
}
