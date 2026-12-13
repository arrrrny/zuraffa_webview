import 'dart:collection';

import 'package:zuraffa_core/zuraffa_core.dart';

/// Tracks live headless WebView ids and enforces the process-wide cap.
///
/// The set is insertion-ordered and every use touches its id, so iteration is
/// least-recently-used first. The registry decides *which* instance to evict;
/// the caller performs the actual release.
final class HeadlessInstanceRegistry {
  HeadlessInstanceRegistry({
    int maxLiveInstances = 3,
    bool Function(String id)? canRelease,
  }) : this._(maxLiveInstances, canRelease ?? ((_) => true));

  HeadlessInstanceRegistry._(int maxLiveInstances, this.canRelease)
    : _maxLiveInstances = _checkCap(maxLiveInstances);

  int _maxLiveInstances;

  /// Decides whether a live instance may be evicted.
  bool Function(String id) canRelease;
  final LinkedHashSet<String> _live = LinkedHashSet<String>();

  /// The live-instance cap; it is never below one.
  int get maxLiveInstances => _maxLiveInstances;
  set maxLiveInstances(int value) => _maxLiveInstances = _checkCap(value);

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

  /// Live ids, least recently used first.
  List<String> get liveIds => List<String>.unmodifiable(_live);

  /// Registers [id], naming the least-recently-used instance to release when
  /// the cap is reached.
  ///
  /// Returns the victim id (or null when there was room) and fails with
  /// `webview.capacityExceeded` when no live instance is releasable.
  Result<String?, AppFailure> acquire(String id) {
    if (_live.contains(id)) {
      _touch(id);
      return Result.ok(null);
    }
    if (_live.length < maxLiveInstances) {
      _live.add(id);
      return Result.ok(null);
    }
    String? victim;
    for (final candidate in _live) {
      if (canRelease(candidate)) {
        victim = candidate;
        break;
      }
    }
    if (victim == null) {
      return Result.err(
        AppFailure.conflict(
          message: 'The headless WebView cap ($maxLiveInstances) is reached',
          code: 'webview.capacityExceeded',
        ),
      );
    }
    _live.remove(victim);
    _live.add(id);
    return Result.ok(victim);
  }

  /// Removes [id] from the live set.
  void release(String id) => _live.remove(id);

  void _touch(String id) {
    _live.remove(id);
    _live.add(id);
  }
}
