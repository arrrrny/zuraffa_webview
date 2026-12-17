import 'package:flutter/widgets.dart';

/// Where a pull gesture currently stands.
enum PullToRefreshPhase {
  /// No pull in progress (or below the trigger).
  idle,

  /// Pulled past the trigger; releasing refreshes.
  armed,

  /// A refresh is running.
  refreshing,
}

/// Decides when a downward drag at the top of the page refreshes it.
///
/// The controller is pure state: the page's scroll position is fed in as
/// [atScrollTop], and the refresh itself is the injected [onRefresh] callback,
/// so the whole decision is testable without a web view (SC-004).
final class PullToRefreshController extends ChangeNotifier {
  PullToRefreshController({
    required this.onRefresh,
    bool enabled = false,
    this.triggerDistance = 64,
    this.maxDistance = 96,
  }) : assert(triggerDistance > 0),
       assert(maxDistance >= triggerDistance),
       _gestureEnabled = enabled;

  /// Called when a release past the trigger starts a refresh.
  final Future<void> Function() onRefresh;

  /// The pull distance that arms a refresh.
  final double triggerDistance;

  /// The pull distance is clamped here for the indicator.
  final double maxDistance;

  bool _gestureEnabled;
  bool _atScrollTop = true;
  double _dragOffset = 0;
  PullToRefreshPhase _phase = PullToRefreshPhase.idle;
  Future<void>? _running;
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Notifies listeners unless this controller was already disposed.
  ///
  /// An in-flight [refresh] notifies when it settles, but the widget may have
  /// disposed the controller by then (a parent rebuild during the refresh).
  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }

  /// Whether the gesture is enabled at all.
  bool get enabled => _gestureEnabled;
  set enabled(bool value) {
    if (_gestureEnabled == value) return;
    _gestureEnabled = value;
    if (!value) {
      _dragOffset = 0;
      if (_phase != PullToRefreshPhase.refreshing) {
        _phase = PullToRefreshPhase.idle;
      }
    }
    _notify();
  }

  /// Whether the page is scrolled to its top; only then can a pull refresh.
  bool get atScrollTop => _atScrollTop;
  set atScrollTop(bool value) {
    if (_atScrollTop == value) return;
    _atScrollTop = value;
    if (!value && _phase != PullToRefreshPhase.refreshing) {
      _dragOffset = 0;
      _phase = PullToRefreshPhase.idle;
      _notify();
    }
  }

  /// The current pull distance, clamped to `0..maxDistance`.
  double get dragOffset => _dragOffset;

  /// Where the gesture stands.
  PullToRefreshPhase get phase => _phase;

  /// Feeds [delta] logical pixels of vertical drag.
  ///
  /// A downward pull is positive. While the page is not at its top, or the
  /// gesture is disabled or refreshing, the drag is ignored.
  void drag(double delta) {
    if (!_gestureEnabled || _phase == PullToRefreshPhase.refreshing) return;
    if (!_atScrollTop && delta > 0) return;
    final next = (_dragOffset + delta).clamp(0.0, maxDistance);
    if (next == _dragOffset) return;
    _dragOffset = next;
    _phase = _dragOffset >= triggerDistance
        ? PullToRefreshPhase.armed
        : PullToRefreshPhase.idle;
    _notify();
  }

  /// Ends the drag. Starts a refresh when armed and returns whether it did.
  Future<bool> release() async {
    if (_phase != PullToRefreshPhase.armed) {
      _dragOffset = 0;
      _notify();
      return false;
    }
    await refresh();
    return true;
  }

  /// Runs a refresh now, unless one is already running.
  Future<void> refresh() {
    final running = _running;
    if (running != null) return running;
    final future = _refresh();
    _running = future;
    return future;
  }

  Future<void> _refresh() async {
    _phase = PullToRefreshPhase.refreshing;
    _dragOffset = triggerDistance;
    _notify();
    try {
      await onRefresh();
    } finally {
      _dragOffset = 0;
      _phase = PullToRefreshPhase.idle;
      _running = null;
      _notify();
    }
  }
}

/// Wraps a page surface with the pull-to-refresh gesture and indicator.
final class WebViewPullToRefresh extends StatelessWidget {
  const WebViewPullToRefresh({
    super.key,
    required this.controller,
    required this.child,
    this.onDragStart,
  });

  /// The gesture state.
  final PullToRefreshController controller;

  /// The page surface.
  final Widget child;

  /// Runs before a drag is fed to [controller], e.g. to refresh the scroll
  /// position it arbitrates on.
  final VoidCallback? onDragStart;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onVerticalDragStart: (_) => onDragStart?.call(),
      onVerticalDragUpdate: (details) =>
          controller.drag(details.primaryDelta ?? 0),
      onVerticalDragEnd: (_) => controller.release(),
      onVerticalDragCancel: () => controller.drag(-controller.dragOffset),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) => Stack(
          alignment: Alignment.topLeft,
          children: [
            child!,
            if (controller.dragOffset > 0)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: controller.dragOffset,
                child: const _RefreshIndicator(),
              ),
          ],
        ),
        child: child,
      ),
    );
  }
}

final class _RefreshIndicator extends StatelessWidget {
  const _RefreshIndicator();

  @override
  Widget build(BuildContext context) => const Center(
    child: SizedBox(
      width: 16,
      height: 16,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Color(0x33000000),
          shape: BoxShape.circle,
        ),
      ),
    ),
  );
}
