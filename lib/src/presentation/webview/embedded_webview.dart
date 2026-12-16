import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../domain/entities/dropped_file/dropped_file.dart';
import '../../domain/entities/java_script_result/java_script_result.dart';
import '../../domain/entities/web_view_handle/web_view_handle.dart';
import 'webview_context_menu.dart';
import 'webview_controller.dart';
import 'webview_file_drop.dart';
import 'webview_input.dart';
import 'webview_platform_surface.dart';
import 'webview_pull_to_refresh.dart';
import 'webview_scroll_policy.dart';

/// Runs the standard context-menu entries of a page.
abstract interface class WebViewContextMenuHandler {
  /// Copies the selection to the clipboard.
  Future<void> copy();

  /// Copies the selection and removes it from the page.
  Future<void> cut();

  /// Inserts the clipboard text at the caret.
  Future<void> paste();

  /// Selects everything on the page.
  Future<void> selectAll();
}

/// A [WebViewContextMenuHandler] over a [WebViewController].
final class ControllerContextMenuHandler implements WebViewContextMenuHandler {
  ControllerContextMenuHandler(this.controller);

  /// The page the entries act on.
  final WebViewController controller;

  Future<String> _selection() async {
    final result = await controller.evaluateJavaScript(
      script: 'String(window.getSelection())',
    );
    return switch (result.valueOrNull) {
      JavaScriptString(:final value) => value,
      _ => '',
    };
  }

  @override
  Future<void> copy() async {
    final text = await _selection();
    if (text.isNotEmpty) await Clipboard.setData(ClipboardData(text: text));
  }

  @override
  Future<void> cut() async {
    await copy();
    await controller.evaluateJavaScript(
      script: "document.execCommand('delete')",
    );
  }

  @override
  Future<void> paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text != null && text.isNotEmpty) await controller.insertText(text);
  }

  @override
  Future<void> selectAll() async {
    await controller.evaluateJavaScript(
      script: "document.execCommand('selectAll')",
    );
  }
}

/// Builds the embedded surface for [handle].
typedef EmbeddedSurfaceBuilder = Widget Function(
  BuildContext context,
  WebViewHandle handle,
);

/// A web view embedded with the full input and interaction UX.
///
/// It fills the constraints it is given (an unbounded axis is reported as
/// zero), reports every size change to the page, routes IME and key input,
/// and composes pull-to-refresh, file drop and the context menu. Every
/// collaborator is injectable so the behavior is testable without a device.
final class EmbeddedWebView extends StatefulWidget {
  const EmbeddedWebView({
    super.key,
    required this.controller,
    this.pullToRefresh = false,
    this.atScrollTop = _alwaysAtTop,
    this.contextMenuActions = const <WebViewContextMenuAction>[],
    this.contextMenuHandler,
    this.onFileDropped,
    this.onFileRejected,
    this.supportedMimeTypes,
    this.nativeDrops,
    this.onSizeChanged,
    this.scrollPolicy = WebViewScrollPolicy.pageFirst,
    this.enableInputCapture = true,
    this.surfaceBuilder,
  });

  /// The live view this widget shows.
  final WebViewController controller;

  /// Whether the pull gesture refreshes the page.
  final bool pullToRefresh;

  /// Reports whether the page is scrolled to its top.
  final bool Function() atScrollTop;

  /// App-defined context-menu entries.
  final List<WebViewContextMenuAction> contextMenuActions;

  /// Runs the standard entries; defaults to the controller-backed handler.
  final WebViewContextMenuHandler? contextMenuHandler;

  /// Receives an accepted dropped file.
  final void Function(DroppedFile file)? onFileDropped;

  /// Receives a rejected dropped file.
  final void Function(DroppedFile file)? onFileRejected;

  /// The accepted MIME types; null accepts every non-empty type.
  final Set<String>? supportedMimeTypes;

  /// Host-reported file drops.
  final Stream<DroppedFile>? nativeDrops;

  /// Receives every change of the embedded size: the logical size and the
  /// device pixel ratio.
  final void Function(({int width, int height, double devicePixelRatio}) size)?
  onSizeChanged;

  /// How page and parent scroll arbitrate.
  final WebViewScrollPolicy scrollPolicy;

  /// Whether the IME capture field is mounted.
  final bool enableInputCapture;

  /// Overrides the platform surface (tests, custom chrome).
  final EmbeddedSurfaceBuilder? surfaceBuilder;

  static bool _alwaysAtTop() => true;

  /// The integer pixel count for [value], clamped at zero.
  ///
  /// An unbounded or non-finite extent is documented as zero.
  static int pixelsFor(double value) {
    if (!value.isFinite) return 0;
    return value < 0 ? 0 : value.round();
  }

  @override
  State<EmbeddedWebView> createState() => _EmbeddedWebViewState();
}

final class _EmbeddedWebViewState extends State<EmbeddedWebView> {
  final FocusNode _keyFocus = FocusNode(debugLabel: 'embedded-webview-input');
  late PullToRefreshController _refresher;
  late FileDropController _drops;
  late WebViewContextMenuHandler _menu;
  ({int width, int height, double devicePixelRatio})? _lastSize;

  @override
  void initState() {
    super.initState();
    _bind();
  }

  void _bind() {
    _refresher = PullToRefreshController(
      enabled: widget.pullToRefresh,
      onRefresh: () async {
        await widget.controller.reload();
      },
    );
    _drops = FileDropController(
      onDropped: widget.onFileDropped ?? _ignoreFile,
      onRejected: widget.onFileRejected ?? _ignoreFile,
      supportedMimeTypes: widget.supportedMimeTypes,
    );
    _menu =
        widget.contextMenuHandler ??
        ControllerContextMenuHandler(widget.controller);
  }

  static void _ignoreFile(DroppedFile file) {}

  @override
  void didUpdateWidget(EmbeddedWebView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller ||
        oldWidget.pullToRefresh != widget.pullToRefresh ||
        oldWidget.contextMenuHandler != widget.contextMenuHandler ||
        oldWidget.supportedMimeTypes != widget.supportedMimeTypes ||
        oldWidget.onFileDropped != widget.onFileDropped ||
        oldWidget.onFileRejected != widget.onFileRejected) {
      _refresher.dispose();
      _bind();
    }
  }

  @override
  void dispose() {
    _refresher.dispose();
    _keyFocus.dispose();
    super.dispose();
  }

  void _onKey(KeyEvent event) {
    final stroke = resolveWebViewKeyStroke(
      event,
      pressed: HardwareKeyboard.instance.logicalKeysPressed,
    );
    if (stroke != null) {
      unawaited(
        widget.controller.evaluateJavaScript(script: stroke.toScript()),
      );
    }
  }

  void _onStandard(WebViewContextMenuStandard standard) {
    unawaited(switch (standard) {
      WebViewContextMenuStandard.cut => _menu.cut(),
      WebViewContextMenuStandard.copy => _menu.copy(),
      WebViewContextMenuStandard.paste => _menu.paste(),
      WebViewContextMenuStandard.selectAll => _menu.selectAll(),
    });
  }

  void _reportSize(int width, int height, double devicePixelRatio) {
    final size = (
      width: width,
      height: height,
      devicePixelRatio: devicePixelRatio,
    );
    if (size == _lastSize) return;
    _lastSize = size;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      widget.onSizeChanged?.call(size);
      unawaited(
        widget.controller.reportViewSize(
          width: width,
          height: height,
          devicePixelRatio: devicePixelRatio,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final handle = controller.handle;
    final ratio = MediaQuery.devicePixelRatioOf(context);
    return KeyboardListener(
      focusNode: _keyFocus,
      autofocus: true,
      onKeyEvent: _onKey,
      child: WebViewContextMenuRegion(
        onStandard: _onStandard,
        actions: widget.contextMenuActions,
        child: WebViewFileDropRegion(
          controller: _drops,
          nativeDrops: widget.nativeDrops,
          child: WebViewPullToRefresh(
            controller: _refresher,
            onDragStart: () => _refresher.atScrollTop = widget.atScrollTop(),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.hasBoundedWidth
                    ? constraints.maxWidth
                    : 0.0;
                final height = constraints.hasBoundedHeight
                    ? constraints.maxHeight
                    : 0.0;
                _reportSize(
                  EmbeddedWebView.pixelsFor(width),
                  EmbeddedWebView.pixelsFor(height),
                  ratio,
                );
                final surface =
                    widget.surfaceBuilder?.call(context, handle) ??
                    platformWebViewSurface(handle);
                return SizedBox(
                  width: width,
                  height: height,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      surface,
                      if (widget.enableInputCapture)
                        WebViewInputField(
                          onText: (text) =>
                              unawaited(controller.insertText(text)),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// The context-menu entries declared by [actions], in order.
List<({String id, String label})> contextMenuEntriesOf(
  List<WebViewContextMenuAction> actions,
) => [for (final action in actions) (id: action.id, label: action.label)];
