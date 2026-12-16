import 'package:zuraffa_core/zuraffa_core.dart';

import '../entities/print_job/print_job.dart';
import '../entities/print_job_state/print_job_state.dart';

/// Tracks the lifecycle of the print jobs a view started.
///
/// A job is born `queued` and only moves forward or to a terminal state, and
/// an unknown id is refused typed instead of silently registered, so a view's
/// registry can never disagree with the host's report.
abstract interface class PrintJobRegistry {
  /// Every job state change, in order.
  Stream<PrintJob> get changes;

  /// Every tracked job, oldest first.
  List<PrintJob> get jobs;

  /// The job [id], or null when it was never registered or was evicted.
  PrintJob? job(String id);

  /// Registers [job] and answers the stored row, or a typed refusal.
  Result<PrintJob, AppFailure> register(PrintJob job);

  /// Moves the job [id] to [next], or answers a typed refusal.
  Result<PrintJob, AppFailure> transition(String id, PrintJobState next);

  /// Closes the change stream.
  Future<void> dispose();
}
