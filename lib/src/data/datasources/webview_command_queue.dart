import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';

/// Serializes the commands sent to one WebView.
///
/// Commands run one at a time in call order, so a slow load never reorders a
/// later reload. Each caller owns its result: one failed command does not
/// poison the queue. A [supersedable] command (a navigation) settles as
/// `webview.cancelled` when a newer navigation is enqueued, and [close]
/// rejects everything after it with `webview.disposed` (FR-044).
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
  Future<Result<T, AppFailure>> run<T>(
    Future<Result<T, AppFailure>> Function() command, {
    bool supersedable = false,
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
      try {
        final result = await command();
        if (!completer.isCompleted) completer.complete(result);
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
    _supersedeCurrent?.call(
      AppFailure.conflict(
        message: 'The command queue is closed',
        code: 'webview.disposed',
      ),
    );
    _supersedeCurrent = null;
  }
}
