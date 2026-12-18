import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/data/datasources/print_job_manager.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job/print_job.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';

PrintJob job(String id, {PrintJobState? state}) => PrintJob.fromTrusted(
  webViewId: 'w1',
  id: id,
  name: 'Job $id',
  state: state ?? PrintJobQueued(),
);

void main() {
  group('PrintJobManager (spec 008 FR-002)', () {
    test('a registered job starts queued and is observable', () async {
      final manager = PrintJobManager();
      final changes = <PrintJob>[];
      final subscription = manager.changes.listen(changes.add);

      final result = manager.register(job('j1'));

      expect(result.isOk, isTrue);
      expect(result.valueOrNull!.state, isA<PrintJobQueued>());
      expect(manager.job('j1')!.name, 'Job j1');
      expect(manager.job('missing'), isNull);
      await Future<void>.delayed(Duration.zero);
      expect(changes.map((entry) => entry.id), everyElement('j1'));
      await subscription.cancel();
      await manager.dispose();
    });

    test('a registered job keeps its reported terminal state', () {
      final manager = PrintJobManager();

      final result = manager.register(job('j1', state: PrintJobCompleted()));

      expect(result.valueOrNull!.state, isA<PrintJobCompleted>());
      expect(PrintJobManager.isTerminal(result.valueOrNull!.state), isTrue);
      expect(PrintJobManager.isTerminal(PrintJobQueued()), isFalse);
    });

    test('a job moves through printing to completed', () {
      final manager = PrintJobManager();
      manager.register(job('j1'));

      final printing = manager.transition('j1', PrintJobPrinting());
      final completed = manager.transition('j1', PrintJobCompleted());

      expect(printing.valueOrNull!.state, isA<PrintJobPrinting>());
      expect(completed.valueOrNull!.state, isA<PrintJobCompleted>());
    });

    test('a terminal job never moves again', () {
      final manager = PrintJobManager();
      manager.register(job('j1', state: PrintJobCompleted()));

      final result = manager.transition('j1', PrintJobPrinting());

      expect(result.errorOrNull?.code, 'webview.conflict');
    });

    test('an unknown id is refused typed', () {
      final manager = PrintJobManager();

      final result = manager.transition('missing', PrintJobPrinting());

      expect(result.errorOrNull?.code, 'webview.notFound');
    });

    test('an empty id and a duplicate id are refused', () {
      final manager = PrintJobManager();
      manager.register(job('j1'));

      expect(
        manager.register(job('')).errorOrNull?.code,
        'webview.invalidRequest',
      );
      expect(manager.register(job('j1')).errorOrNull?.code, 'webview.conflict');
    });

    test('the oldest job is evicted past the retention limit', () {
      final manager = PrintJobManager(maxRetainedJobs: 1);
      manager.register(job('j1', state: PrintJobCompleted()));

      manager.register(job('j2'));

      expect(manager.job('j1'), isNull);
      expect(manager.job('j2'), isNotNull);
    });

    test('with no terminal job the oldest live job is evicted', () {
      final manager = PrintJobManager(maxRetainedJobs: 1);
      manager.register(job('j1'));

      manager.register(job('j2'));

      expect(manager.job('j1'), isNull);
      expect(manager.job('j2'), isNotNull);
      expect(manager.jobs, hasLength(1));
    });

    test('a retention limit below one is refused', () {
      expect(
        () => PrintJobManager(maxRetainedJobs: 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('a retention limit below one names the field and the reason', () {
      try {
        PrintJobManager(maxRetainedJobs: 0);
        fail('expected an ArgumentError');
      } on ArgumentError catch (error) {
        expect(error.name, 'maxRetainedJobs');
        expect(error.message, 'must keep at least one job');
        expect(error.invalidValue, 0);
      }
    });

    test('a job never moves backwards', () {
      final manager = PrintJobManager();
      manager.register(job('j1'));
      manager.transition('j1', PrintJobPrinting());

      final result = manager.transition('j1', PrintJobQueued());

      expect(result.errorOrNull?.code, 'webview.conflict');
      expect(manager.job('j1')!.state, isA<PrintJobPrinting>());
    });

    test(
      'a transition after dispose updates state but emits nothing',
      () async {
        final manager = PrintJobManager();
        manager.register(job('j1'));
        final changes = <PrintJob>[];
        final subscription = manager.changes.listen(changes.add);
        await manager.dispose();

        final result = manager.transition('j1', PrintJobCompleted());

        expect(result.valueOrNull!.state, isA<PrintJobCompleted>());
        expect(manager.job('j1')!.state, isA<PrintJobCompleted>());
        await Future<void>.delayed(Duration.zero);
        expect(changes, isEmpty);
        await subscription.cancel();
      },
    );
  });
}
