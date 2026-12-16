import 'dart:async';

import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/print_job/print_job.dart';
import '../../domain/entities/print_job_state/print_job_state.dart';
import '../../domain/ports/print_job_registry.dart';

/// Tracks the lifecycle of the print jobs a view started.
///
/// A job is born `queued` and only moves forward or to a terminal state:
/// `printing` before a terminal `completed` or `failed`, and never back to an
/// earlier state. A terminal job never moves again, and an unknown id is
/// refused typed instead of silently registered, so the manager's view can
/// never disagree with the host's report.
///
/// The jobs live in a [ZfaStore] keyed by job id instead of a hand-rolled map:
/// the store owns the normalized row, its principal key and the insertion order
/// the retention policy evicts by.
final class PrintJobManager implements PrintJobRegistry {
  PrintJobManager({this.maxRetainedJobs = 20})
    : _store = ZfaStore(
        registry: ZfaTypeRegistry(<ZorphyEntityDescriptor>[
          PrintJob.descriptor,
        ]),
      ) {
    if (maxRetainedJobs < 1) {
      throw ArgumentError.value(
        maxRetainedJobs,
        'maxRetainedJobs',
        'must keep at least one job',
      );
    }
  }

  /// The number of jobs kept before the oldest one is evicted.
  final int maxRetainedJobs;

  final ZfaStore _store;
  final StreamController<PrintJob> _changes =
      StreamController<PrintJob>.broadcast();

  /// Every job state change, in order.
  @override
  Stream<PrintJob> get changes => _changes.stream;

  /// Every tracked job, oldest first.
  @override
  List<PrintJob> get jobs =>
      List<PrintJob>.unmodifiable(_store.readAll(PrintJob.descriptor));

  /// The job [id], or null when it was never registered or was evicted.
  @override
  PrintJob? job(String id) => _byId(id);

  /// The first stored job carrying [id].
  ///
  /// [PrintJob]'s principal key is `[webViewId, id]`, so a row is addressed by
  /// its components map, never by the bare id: the id-only API resolves
  /// through a query instead.
  PrintJob? _byId(String id) => _store
      .query(PrintJob.descriptor)
      .where(PrintJobFields.id.equals(id))
      .firstOrNull();

  /// Whether [state] is terminal (no later state exists).
  static bool isTerminal(PrintJobState state) =>
      state is PrintJobCompleted || state is PrintJobFailed;

  /// Registers [job] and applies its state.
  ///
  /// A duplicate id or an id past its terminal state is refused typed.
  @override
  Result<PrintJob, AppFailure> register(PrintJob job) {
    if (job.id.isEmpty) {
      return Result.err(_invalid('A print job needs an id'));
    }
    if (_byId(job.id) != null) {
      return Result.err(_conflict('Print job ${job.id} is already tracked'));
    }
    final queued = PrintJob.fromTrusted(
      webViewId: job.webViewId,
      id: job.id,
      name: job.name,
      state: PrintJobQueued(),
    );
    _record(queued);
    if (job.state is PrintJobQueued) return Result.ok(queued);
    return transition(job.id, job.state);
  }

  /// Moves job [id] to [next].
  @override
  Result<PrintJob, AppFailure> transition(String id, PrintJobState next) {
    final current = _byId(id);
    if (current == null) {
      return Result.err(_notFound('No print job $id'));
    }
    if (isTerminal(current.state)) {
      return Result.err(_conflict('Print job $id already finished'));
    }
    if (_rank(next) < _rank(current.state)) {
      return Result.err(_conflict('Print job $id cannot move backwards'));
    }
    final updated = current.copyWith(state: next);
    _record(updated);
    return Result.ok(updated);
  }

  /// How far [state] is along the forward-only lifecycle.
  static int _rank(PrintJobState state) {
    if (state is PrintJobQueued) return 0;
    if (state is PrintJobPrinting) return 1;
    return 2;
  }

  void _record(PrintJob job) {
    _store.upsert(PrintJob.descriptor, job);
    while (_store.readAll(PrintJob.descriptor).length > maxRetainedJobs) {
      final retained = _store.readAll(PrintJob.descriptor);
      final terminal = retained
          .where((candidate) => isTerminal(candidate.state))
          .toList();
      final evicted = terminal.isEmpty ? retained.first : terminal.first;
      _store.delete(
        PrintJob.descriptor,
        PrintJob.descriptor.zfaPrincipalKeyOf(evicted),
      );
    }
    if (!_changes.isClosed) _changes.add(job);
  }

  /// Closes [changes]; later transitions update [jobs] but emit nothing.
  @override
  Future<void> dispose() => _changes.close();

  AppFailure _invalid(String message) =>
      AppFailure.unexpected(message: message, code: 'webview.invalidRequest');

  AppFailure _conflict(String message) =>
      AppFailure.conflict(message: message, code: 'webview.conflict');

  AppFailure _notFound(String message) =>
      AppFailure.notFound(message: message, code: 'webview.notFound');
}
