import 'package:flutter/widgets.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/web_view_handle/web_view_handle.dart';
import '../../domain/ports/webview_platform_port.dart';
import 'webview_controller.dart';
import 'webview_platform_surface.dart';

/// The native platform-view id the Apple hosts register.

/// Builds the platform surface for a live view.
typedef WebViewSurfaceBuilder = Widget Function(
  BuildContext context,
  WebViewHandle handle,
);

/// An embedded WebView.
///
/// It owns one controller for its lifetime unless [controller] is supplied, in
/// which case the caller keeps ownership and is responsible for disposal.
/// The surface is injectable so widget tests can exercise the lifecycle without
/// a real platform view.
final class WebView extends StatefulWidget {
  const WebView({
    super.key,
    required this.port,
    required this.runner,
    this.controller,
    this.initialUrl,
    this.settingsJson = '{}',
    this.profileId = 'default',
    this.incognito = false,
    this.surfaceBuilder,
  });

  /// The platform adapter.
  final WebViewPlatformPort port;

  /// The durable runner the generated use cases execute on.
  final ZfaTaskRunner runner;

  /// An externally owned controller; when null the widget creates and owns one.
  final WebViewController? controller;

  /// The first page to load, if any.
  final String? initialUrl;

  /// The settings as JSON (see `WebViewSettings`).
  final String settingsJson;

  /// The browser profile.
  final String profileId;

  /// Whether the profile is incognito (nothing persists across a restart).
  final bool incognito;

  /// Overrides the platform surface (tests, custom chrome).
  final WebViewSurfaceBuilder? surfaceBuilder;

  @override
  State<WebView> createState() => _WebViewState();
}

final class _WebViewState extends State<WebView> {
  WebViewController? _owned;
  AppFailure? _failure;

  WebViewController? get _controller => widget.controller ?? _owned;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) _create();
  }

  Future<void> _create() async {
    final created = await WebViewController.create(
      port: widget.port,
      runner: widget.runner,
      initialUrl: widget.initialUrl,
      settingsJson: widget.settingsJson,
      profileId: widget.profileId,
      incognito: widget.incognito,
    );
    if (!mounted) {
      await created.valueOrNull?.dispose();
      return;
    }
    setState(() {
      _owned = created.valueOrNull;
      _failure = created.errorOrNull;
    });
  }

  @override
  void didUpdateWidget(WebView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A caller-owned controller is never touched; an owned one follows the
    // documented rule: a configuration change recreates the view (FR-012).
    if (widget.controller != null) return;
    final changed =
        oldWidget.settingsJson != widget.settingsJson ||
        oldWidget.initialUrl != widget.initialUrl ||
        oldWidget.profileId != widget.profileId ||
        oldWidget.incognito != widget.incognito ||
        oldWidget.port != widget.port ||
        oldWidget.runner != widget.runner;
    if (!changed) return;
    final previous = _owned;
    _owned = null;
    previous?.dispose();
    _create();
  }

  @override
  void dispose() {
    // Only a controller this widget created is disposed here.
    _owned?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller != null) {
      return widget.surfaceBuilder?.call(context, controller.handle) ??
          platformWebViewSurface(controller.handle);
    }
    final failure = _failure;
    if (failure != null) {
      return Text(
        'WebView failed: ${failure.code ?? 'error'} ${failure.message}',
      );
    }
    return const SizedBox.shrink();
  }
}
