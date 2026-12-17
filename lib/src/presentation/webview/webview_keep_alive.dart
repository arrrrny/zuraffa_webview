import 'dart:collection';

import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/keep_alive_config/keep_alive_config.dart';
import 'webview_controller.dart';

/// Holds detached controllers so their pages keep running while unbounded
/// from the widget tree.
///
/// The registry is bounded by [KeepAliveConfig.limit]: parking past the limit
/// releases the oldest entry (FIFO) and reports its key. A key identifies one
/// retained view, so parking a second view under a live key is a conflict.
final class KeepAliveViewRegistry {
  KeepAliveViewRegistry({
    KeepAliveConfig config = const KeepAliveConfig.fromTrusted(limit: 3),
  })
    : _keepAliveConfig = config;

  final KeepAliveConfig _keepAliveConfig;
  final LinkedHashMap<String, WebViewController> _views =
      LinkedHashMap<String, WebViewController>();

  /// The documented maximum number of retained views.
  int get limit => _keepAliveConfig.limit;

  /// How many views are retained right now.
  int get length => _views.length;

  /// The retained keys, oldest first.
  List<String> get keys => List<String>.unmodifiable(_views.keys);

  /// Whether [key] is retained.
  bool contains(String key) => _views.containsKey(key);

  /// Parks [controller] under [key].
  ///
  /// Returns the key it evicted to stay within the limit, or null. The evicted
  /// controller is disposed, so its resources are released exactly once.
  Future<Result<String?, AppFailure>> park(
    String key,
    WebViewController controller,
  ) async {
    if (key.isEmpty) {
      return Result.err(
        AppFailure.unexpected(
          message: 'A keep-alive view needs a non-empty key',
          code: 'webview.invalidRequest',
        ),
      );
    }
    if (_keepAliveConfig.limit < 1) {
      return Result.err(
        AppFailure.unexpected(
          message: 'The keep-alive limit must be at least 1',
          code: 'webview.invalidRequest',
        ),
      );
    }
    if (_views.containsKey(key)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A keep-alive view with key $key already exists',
          code: 'webview.conflict',
        ),
      );
    }
    _views[key] = controller;
    String? evicted;
    while (_views.length > _keepAliveConfig.limit) {
      evicted = _views.keys.first;
      final victim = _views.remove(evicted);
      await victim?.dispose();
    }
    return Result.ok(evicted);
  }

  /// Removes and returns the retained view for [key], or null.
  WebViewController? take(String key) => _views.remove(key);

  /// Disposes the retained view for [key], if any.
  Future<void> release(String key) async {
    await _views.remove(key)?.dispose();
  }

  /// Disposes every retained view.
  Future<void> disposeAll() async {
    final views = _views.values.toList(growable: false);
    _views.clear();
    for (final view in views) {
      await view.dispose();
    }
  }
}
