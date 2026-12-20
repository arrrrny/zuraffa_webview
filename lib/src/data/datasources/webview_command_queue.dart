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
/// it is refused when the context is already done, it is re-checked when its
/// turn comes, and an otherwise successful answer is rejected when the
/// context ended while it ran.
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
  /// failure without running anything, a context that ended while the command
  /// waited is rejected when its turn comes (the wait itself is not
  /// interrupted), and a context that ends while the command runs rejects an
  /// otherwise successful answer.
  Future<Result<T, AppFailure>> run<T>(
    Future<Result<T, AppFailure>> Function() command, {
    bool supersedable = false,
    ZfaContext? context,
  }) {
    if (_closed) {
      return Future.value(Result.err(_closedFailure));
    }
    final earlyAbort = context?.abortFailure;
    if (earlyAbort != null) {
      return Future.value(Result.err(earlyAbort));
    }
    final completer = Completer<Result<T, AppFailure>>();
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
      if (completer.isCompleted) return;
      // close() happened while this command waited: it never starts.
      if (_closed) {
        completer.complete(Result.err(_closedFailure));
        return;
      }
      final dispatchAbort = context?.abortFailure;
      if (dispatchAbort != null) {
        completer.complete(Result.err(dispatchAbort));
        return;
      }
      try {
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
      }
    });
    return completer.future;
  }

  /// Rejects every later command. Idempotent.
  void close() {
    _closed = true;
    _supersedeCurrent?.call(_closedFailure);
    _supersedeCurrent = null;
  }

  static AppFailure get _closedFailure => AppFailure.conflict(
    message: 'The command queue is closed',
    code: 'webview.disposed',
  );
}
