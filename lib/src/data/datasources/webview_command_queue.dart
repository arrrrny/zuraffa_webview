import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';

/// Serializes the commands sent to one WebView.
///
/// Commands run one at a time in call order, so a slow load never reorders a
/// later reload. Each caller owns its result: one failed command does not
/// poison the queue. A [supersedable] command (a navigation) settles as
/// `webview.cancelled` when a newer navigation is enqueued, and [close]
/// rejects everything after it with `webview.disposed` (FR-044).
///
/// A command run under a [ZfaContext] is bound to that context's lifetime:
/// it is refused when the context is already done, it settles with the typed
/// abort the moment the context is cancelled, expires or runs out of budget
/// while it waits, and a live context is re-checked at dispatch and after the
/// command answers.
final class WebViewCommandQueue {
  Future<void> _tail = Future<void>.value();
  bool _closed = false;
  void Function(AppFailure failure)? _supersedeCurrent;

  /// Whether the queue no longer accepts commands.
  bool get isClosed => _closed;

  /// Runs [command] after every previously enqueued command.
  ///
  /// When [supersedable] is true the command is the current navigation: a
  /// later supersedable command settles it early with a cancelled failure.
  /// When [context] is given, its cancellation, deadline and budget are
  /// enforced on this command: an already-done context answers its typed
  /// failure without running anything, a context that ends while the command
  /// waits settles it early, and a context that ends while the command runs
  /// rejects an otherwise successful answer.
  Future<Result<T, AppFailure>> run<T>(
    Future<Result<T, AppFailure>> Function() command, {
    bool supersedable = false,
    ZfaContext? context,
  }) {
    if (_closed) {
      return Future.value(
        Result.err(
          AppFailure.conflict(
            message: 'The command queue is closed',
            code: 'webview.disposed',
          ),
        ),
      );
    }
    final earlyAbort = context?.abortFailure;
    if (earlyAbort != null) {
      return Future.value(Result.err(earlyAbort));
    }
    final completer = Completer<Result<T, AppFailure>>();
    void Function()? removeCancelListener;
    if (context != null) {
      removeCancelListener = context.cancellation.addCancelListener(() {
        final abort = context.abortFailure;
        if (abort != null && !completer.isCompleted) {
          completer.complete(Result.err(abort));
        }
      });
    }
    if (supersedable) {
      _supersedeCurrent?.call(
        AppFailure.cancelled(
          message: 'Superseded by a newer navigation',
          code: 'webview.cancelled',
        ),
      );
      _supersedeCurrent = (failure) {
        if (!completer.isCompleted) completer.complete(Result.err(failure));
      };
    }
    _tail = _tail.then((_) async {
      try {
        if (completer.isCompleted) return;
        final dispatchAbort = context?.abortFailure;
        if (dispatchAbort != null) {
          completer.complete(Result.err(dispatchAbort));
          return;
        }
        final result = await command();
        if (completer.isCompleted) return;
        final afterAbort = context?.abortFailure;
        if (afterAbort != null && result.isOk) {
          completer.complete(Result.err(afterAbort));
          return;
        }
        completer.complete(result);
      } on Object catch (error, stackTrace) {
        if (!completer.isCompleted) {
          completer.complete(Result.err(AppFailure.from(error, stackTrace)));
        }
      } finally {
        removeCancelListener?.call();
      }
    });
    return completer.future;
  }

  /// Rejects every later command. Idempotent.
  void close() {
    _closed = true;
    _supersedeCurrent?.call(
      AppFailure.conflict(
        message: 'The command queue is closed',
        code: 'webview.disposed',
      ),
    );
    _supersedeCurrent = null;
  }
}
