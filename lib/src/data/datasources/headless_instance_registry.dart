import 'dart:async';
import 'dart:collection';

/// Whether a headless WebView owns a live slot or waits for one.
enum HeadlessViewState { live, queued }

/// Tracks headless WebView ids, enforces the process-wide live cap and queues
/// the excess instead of destroying it (FR-006, FR-007).
///
/// Both sets are insertion-ordered and every use touches its id, so iteration
/// is least-recently-used first. A released live slot promotes the oldest
/// queued id and reports it on [resumed].
final class HeadlessInstanceRegistry {
  HeadlessInstanceRegistry({int maxLiveInstances = 3})
    : _maxLiveInstances = _checkCap(maxLiveInstances);

  int _maxLiveInstances;
  final LinkedHashSet<String> _live = LinkedHashSet<String>();
  final LinkedHashSet<String> _queued = LinkedHashSet<String>();
  // Created on first use: a registry whose owner never listens to promotions
  // holds no controller at all.
  StreamController<String>? _resumed;
  bool _disposed = false;

  /// The live-instance cap; it is never below one.
  int get maxLiveInstances => _maxLiveInstances;

  /// Sets the cap and promotes queued views while there is room.
  set maxLiveInstances(int value) {
    _checkActive();
    _maxLiveInstances = _checkCap(value);
    _promoteWhileRoom();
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

  /// Number of live instances.
  int get liveCount => _live.length;

  /// Number of instances waiting for a live slot.
  int get queuedCount => _queued.length;

  /// Live ids, least recently used first.
  List<String> get liveIds => List<String>.unmodifiable(_live);

  /// Queued ids, oldest first.
  List<String> get queuedIds => List<String>.unmodifiable(_queued);

  /// Ids promoted from the queue to a live slot.
  ///
  /// Empty and already done once the registry is disposed.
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
  HeadlessViewState acquire(String id) {
    _checkActive();
    if (_live.contains(id)) {
      _touch(_live, id);
      return HeadlessViewState.live;
    }
    if (_queued.contains(id)) {
      _touch(_queued, id);
      return HeadlessViewState.queued;
    }
    if (_live.length < maxLiveInstances) {
      _live.add(id);
      return HeadlessViewState.live;
    }
    _queued.add(id);
    return HeadlessViewState.queued;
  }

  /// Releases [id], promoting the oldest queued view when a live slot frees.
  ///
  /// Returns the first promoted id, or null when nothing was promoted.
  String? release(String id) {
    _checkActive();
    if (_queued.remove(id)) return null;
    if (!_live.remove(id)) return null;
    return _promoteWhileRoom();
  }

  /// Closes the resume stream; the registry accepts no further changes.
  ///
  /// Idempotent: a second call is a no-op.
  Future<void> dispose() {
    if (_disposed) return Future<void>.value();
    _disposed = true;
    final controller = _resumed;
    _resumed = null;
    return controller?.close() ?? Future<void>.value();
  }

  String? _promoteWhileRoom() {
    String? firstPromoted;
    while (_live.length < _maxLiveInstances && _queued.isNotEmpty) {
      final promoted = _queued.first;
      _queued.remove(promoted);
      _live.add(promoted);
      _resumed?.add(promoted);
      firstPromoted ??= promoted;
    }
    return firstPromoted;
  }

  void _checkActive() {
    if (_disposed) {
      throw StateError('HeadlessInstanceRegistry has been disposed');
    }
  }

  void _touch(LinkedHashSet<String> set, String id) {
    set.remove(id);
    set.add(id);
  }
}
