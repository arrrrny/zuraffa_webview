import 'dart:async';

import 'package:zuraffa_core/zuraffa_core.dart';

/// Whether a headless WebView owns a live slot or waits for one.
enum HeadlessViewState { live, queued }

/// Bounds live headless WebViews with a FIFO [ZfaPool].
///
/// The pool owns admission: a live view holds one slot for as long as it is
/// live, and a released slot promotes the oldest queued view in wait order.
/// A wait bound to a [ZfaContext] is re-checked when its slot is granted, so
/// a view whose context was cancelled (or whose deadline passed) while it
/// waited is reported to `onAbandoned` and never goes live.
final class HeadlessViewPool {
  /// Creates a pool bounded to [maxLiveInstances].
  ///
  /// When [pool] is supplied it is adopted: admission runs through it, the
  /// cap is its own `maxAllocated` (so [maxLiveInstances] is ignored), and
  /// [dispose] leaves it open because its owner still holds it.
  HeadlessViewPool({int maxLiveInstances = 3, ZfaPool? pool})
    : _ownsPool = pool == null,
      _maxLive = _checkCap(pool?.stats.maxAllocated ?? maxLiveInstances),
      _pool = pool ?? ZfaPool(_checkCap(maxLiveInstances));

  int _maxLive;
  ZfaPool _pool;
  bool _ownsPool;
  final Set<String> _live = <String>{};
  final Set<String> _queued = <String>{};
  final Set<String> _releasedWhileQueued = <String>{};
  final Map<String, Completer<void>> _holds = <String, Completer<void>>{};
  int _pending = 0;
  StreamController<String>? _resumed;
  bool _disposed = false;

  /// The pool admission runs through.
  ZfaPool get pool => _pool;

  /// The live-instance cap; it is never below one.
  int get maxLiveInstances => _maxLive;

  /// Sets the cap. ZfaPool's bound is fixed, so a different cap is a new pool;
  /// it is only allowed while no view is registered.
  set maxLiveInstances(int value) {
    _checkActive();
    final next = _checkCap(value);
    if (next == _maxLive) return;
    if (_live.isNotEmpty || _queued.isNotEmpty) {
      throw StateError(
        'maxLiveInstances cannot change while headless views are registered',
      );
    }
    final previous = _pool;
    final previousOwned = _ownsPool;
    _maxLive = next;
    _pool = ZfaPool(next);
    _ownsPool = true;
    // An adopted pool belongs to its caller; replacing our bound must not
    // close it behind their back.
    if (previousOwned) unawaited(previous.close());
  }

  /// Number of live instances.
  int get liveCount => _live.length;

  /// Number of instances waiting for a live slot.
  int get queuedCount => _queued.length;

  /// Live ids, oldest admission first.
  List<String> get liveIds => List<String>.unmodifiable(_live);

  /// Queued ids, in wait order.
  List<String> get queuedIds => List<String>.unmodifiable(_queued);

  /// Ids promoted from the queue to a live slot.
  ///
  /// Empty and already done once the pool is disposed.
  Stream<String> get resumed => _disposed
      ? const Stream<String>.empty()
      : (_resumed ??= StreamController<String>.broadcast()).stream;

  /// Whether [dispose] has run.
  bool get isDisposed => _disposed;

  /// The state of [id], or null when it is not registered.
  HeadlessViewState? stateOf(String id) {
    if (_live.contains(id)) return HeadlessViewState.live;
    if (_queued.contains(id)) return HeadlessViewState.queued;
    return null;
  }

  /// Registers [id], queueing it when every live slot is taken.
  ///
  /// Admission is ZfaPool's FIFO wait, so the state becomes `live` on the
  /// pool's next turn; [stateOf] reports it. When [context] is given, the wait
  /// is bound to it: a context that is already done registers nothing, and one
  /// that ends while the view waits is dropped from the queue and reported to
  /// [onAbandoned] (so the owner can dispose the queued view) instead of
  /// taking a slot later.
  void acquire(
    String id, {
    ZfaContext? context,
    void Function(String id)? onAbandoned,
  }) {
    _checkActive();
    if (_live.contains(id) || _queued.contains(id)) return;
    if (context?.abortFailure != null) {
      onAbandoned?.call(id);
      return;
    }
    final hold = Completer<void>();
    _holds[id] = hold;
    // ZfaPool admits in FIFO order, so an id is live now exactly when the
    // admitted count leaves room ahead of every queued wait.
    final admittedNow = _live.length + _pending < _maxLive;
    if (admittedNow) {
      _live.add(id);
    } else {
      _queued.add(id);
      _pending++;
    }
    _pool
        .withResource<void>(() async {
          if (_disposed) return;
          if (_releasedWhileQueued.remove(id)) {
            if (!admittedNow) _pending--;
            return;
          }
          final abort = context?.abortFailure;
          if (abort != null) {
            _queued.remove(id);
            _holds.remove(id);
            if (admittedNow) {
              // The id was admitted before this callback ran, so its live
              // slot is ours to give back; release() never touches _live.
              _live.remove(id);
            } else {
              _pending--;
            }
            onAbandoned?.call(id);
            return;
          }
          if (!admittedNow) {
            _queued.remove(id);
            _pending--;
            _live.add(id);
            _resumed?.add(id);
          }
          await hold.future;
          _live.remove(id);
        })
        .ignore();
  }

  /// Releases [id], promoting the oldest queued view when a live slot frees.
  void release(String id) {
    if (_disposed) return;
    if (_queued.remove(id)) _releasedWhileQueued.add(id);
    final hold = _holds.remove(id);
    if (hold != null && !hold.isCompleted) hold.complete();
  }

  /// Closes the resume stream and drains the pool; no further changes are
  /// accepted.
  ///
  /// Idempotent: a second call is a no-op.
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    for (final hold in _holds.values) {
      if (!hold.isCompleted) hold.complete();
    }
    _holds.clear();
    _queued.clear();
    _releasedWhileQueued.clear();
    _live.clear();
    _pending = 0;
    final controller = _resumed;
    _resumed = null;
    await controller?.close();
    // An adopted pool outlives this wrapper: its owner closes it.
    if (_ownsPool) await _pool.close();
  }

  void _checkActive() {
    if (_disposed) {
      throw StateError('HeadlessViewPool has been disposed');
    }
  }

  static int _checkCap(int value) {
    if (value < 1) {
      throw ArgumentError.value(
        value,
        'maxLiveInstances',
        'must be at least 1',
      );
    }
    return value;
  }
}
