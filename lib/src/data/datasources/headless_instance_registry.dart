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
  final StreamController<String> _resumed =
      StreamController<String>.broadcast();

  /// The live-instance cap; it is never below one.
  int get maxLiveInstances => _maxLiveInstances;

  /// Sets the cap and promotes queued views while there is room.
  set maxLiveInstances(int value) {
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
  Stream<String> get resumed => _resumed.stream;

  /// The state of [id], or null when it is not registered.
  HeadlessViewState? stateOf(String id) {
    if (_live.contains(id)) return HeadlessViewState.live;
    if (_queued.contains(id)) return HeadlessViewState.queued;
    return null;
  }

  /// Registers [id], queueing it when every live slot is taken.
  HeadlessViewState acquire(String id) {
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
  /// Returns the promoted id, or null when nothing was promoted.
  String? release(String id) {
    if (_queued.remove(id)) return null;
    if (!_live.remove(id)) return null;
    return _promoteWhileRoom();
  }

  /// Closes the resume stream.
  Future<void> dispose() => _resumed.close();

  String? _promoteWhileRoom() {
    String? promoted;
    while (_live.length < _maxLiveInstances && _queued.isNotEmpty) {
      promoted = _queued.first;
      _queued.remove(promoted);
      _live.add(promoted);
      _resumed.add(promoted);
    }
    return promoted;
  }

  void _touch(LinkedHashSet<String> set, String id) {
    set.remove(id);
    set.add(id);
  }
}
