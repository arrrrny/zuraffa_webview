import 'package:zuraffa_core/zuraffa_core.dart';

import '../../data/datasources/headless_instance_registry.dart';

/// Process-wide settings for headless WebViews.
///
/// The cap is a process-wide resource: it may be changed only while no
/// headless view is live, and never below one (FR-027).
final class HeadlessWebViewSettings {
  HeadlessWebViewSettings(this._registry);

  final HeadlessInstanceRegistry _registry;

  /// The current live-instance cap.
  int get maxLiveInstances => _registry.maxLiveInstances;

  /// Changes the cap when no headless view is live.
  Result<void, AppFailure> setMaxLiveInstances(int value) {
    if (value < 1) {
      return Result.err(
        AppFailure.unexpected(
          message: 'maxLiveInstances must be at least 1',
          code: 'webview.invalidRequest',
        ),
      );
    }
    if (_registry.liveCount > 0) {
      return Result.err(
        AppFailure.conflict(
          message:
              'maxLiveInstances cannot change while a headless view is live',
          code: 'webview.conflict',
        ),
      );
    }
    _registry.maxLiveInstances = value;
    return Result.ok(null);
  }
}
