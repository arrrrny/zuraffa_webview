import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/ports/headless_view_pool_port.dart';
import '../../domain/entities/web_view_event/web_view_event.dart';
import 'webview_controller.dart';

/// Process-wide settings for headless WebViews.
///
/// The cap is a process-wide resource: it may be changed only while no
/// headless view is live, and never below one (FR-027).
final class HeadlessWebViewSettings {
  HeadlessWebViewSettings(this._pool);

  final HeadlessViewPoolPort _pool;

  /// The current live-instance cap.
  int get maxLiveInstances => _pool.maxLiveInstances;

  /// Changes the cap when no headless view is live or queued.
  Result<void, AppFailure> setMaxLiveInstances(int value) {
    if (value < 1) {
      return Result.err(
        AppFailure.unexpected(
          message: 'maxLiveInstances must be at least 1',
          code: 'webview.invalidRequest',
        ),
      );
    }
    if (_pool.liveCount > 0 || _pool.queuedCount > 0) {
      return Result.err(
        AppFailure.conflict(
          message:
              'maxLiveInstances cannot change while a headless view is live '
              'or queued',
          code: 'webview.conflict',
        ),
      );
    }
    _pool.maxLiveInstances = value;
    return Result.ok(null);
  }
}

/// Keeps [controller] alive as a headless WebView and renders nothing.
///
/// The view still serves JavaScript, navigation and cookies through its
/// controller, but it is never painted on screen (FR-008, SC-004).
///
/// While mounted the widget subscribes to [WebViewController.events], so the
/// view's event stream stays live for as long as the widget is in the tree.
/// The caller owns the controller's lifetime: this widget cancels its
/// subscription on dispose but never disposes the controller.
final class HeadlessWebView extends StatefulWidget {
  const HeadlessWebView({super.key, required this.controller});

  /// The headless view this widget keeps alive.
  final WebViewController controller;

  @override
  State<HeadlessWebView> createState() => _HeadlessWebViewState();
}

final class _HeadlessWebViewState extends State<HeadlessWebView> {
  StreamSubscription<WebViewEvent>? _events;

  @override
  void initState() {
    super.initState();
    _subscribe();
  }

  @override
  void didUpdateWidget(HeadlessWebView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      unawaited(_events?.cancel());
      _subscribe();
    }
  }

  void _subscribe() {
    _events = widget.controller.events.listen((_) {});
  }

  @override
  void dispose() {
    unawaited(_events?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
