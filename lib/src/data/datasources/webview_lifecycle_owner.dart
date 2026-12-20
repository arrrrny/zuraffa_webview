import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';

/// Owns the disposable state of one WebView.
///
/// Tracks in-flight operations and releasable resources so that a single
/// [dispose] settles everything exactly once: pending operations complete with
/// [disposedFailure], registered resources are released, and any later
/// operation is refused without touching the platform (FR-007, FR-008).
final class WebViewLifecycleOwner {
  bool _disposed = false;
  final List<FutureOr<void> Function()> _resources = [];
  final List<void Function()> _settlePending = [];

  /// Whether [dispose] has run.
  bool get isDisposed => _disposed;

  /// The stable, typed failure every post-dispose operation returns.
  AppFailure get disposedFailure => AppFailure.conflict(
    message: 'The WebView has been disposed',
    code: 'webview.disposed',
  );

  /// Registers a release callback that runs exactly once on [dispose].
  ///
  /// After disposal the callback runs immediately instead of being queued.
  void addResource(FutureOr<void> Function() release) {
    if (_disposed) {
      unawaited(Future.sync(release).catchError((Object _) {}));
      return;
    }
    _resources.add(release);
  }

  /// Runs [operation] unless disposed.
  ///
  /// A dispose during the operation settles the returned future with
  /// [disposedFailure] immediately; the platform answer is then ignored. A raw
  /// error is normalized through [AppFailure.from].
  Future<Result<T, AppFailure>> run<T>(
    Future<Result<T, AppFailure>> Function() operation,
  ) {
    if (_disposed) return Future.value(Result.err(disposedFailure));

    final completer = Completer<Result<T, AppFailure>>();
    void settle() {
      if (!completer.isCompleted) {
        completer.complete(Result.err(disposedFailure));
      }
    }

    _settlePending.add(settle);
    unawaited(
      operation()
          .then(
            (result) {
              if (!completer.isCompleted) completer.complete(result);
            },
            onError: (Object error, StackTrace stackTrace) {
              if (!completer.isCompleted) {
                completer.complete(
                  Result.err(AppFailure.from(error, stackTrace)),
                );
              }
            },
          )
          .whenComplete(() => _settlePending.remove(settle)),
    );
    return completer.future;
  }

  /// Releases every resource and settles every pending operation.
  ///
  /// Idempotent. A failing release is isolated so the remaining resources are
  /// still released.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;

    for (final settle in List<void Function()>.of(_settlePending)) {
      settle();
    }
    _settlePending.clear();

    final resources = List<FutureOr<void> Function()>.of(_resources);
    _resources.clear();
    for (final release in resources) {
      try {
        await release();
      } on Object {
        // A resource's failure must not strand the others.
      }
    }
  }
}
