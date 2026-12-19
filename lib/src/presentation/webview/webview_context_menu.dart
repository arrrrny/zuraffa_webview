import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A standard browser entry of the context menu (FR-008).
enum WebViewContextMenuStandard { cut, copy, paste, selectAll }

/// The label the platform menu shows for [standard].
String webViewContextMenuLabel(WebViewContextMenuStandard standard) =>
    switch (standard) {
      WebViewContextMenuStandard.cut => 'Cut',
      WebViewContextMenuStandard.copy => 'Copy',
      WebViewContextMenuStandard.paste => 'Paste',
      WebViewContextMenuStandard.selectAll => 'Select All',
    };

/// One app-defined context-menu entry (FR-009).
final class WebViewContextMenuAction {
  const WebViewContextMenuAction({
    required this.id,
    required this.label,
    required this.onSelected,
  });

  /// A stable identity, also sent to the platform.
  final String id;

  /// The text shown in the menu.
  final String label;

  /// Runs when the entry is chosen.
  final void Function() onSelected;
}

/// Shows the standard entries plus [actions] on a right-click of [child].
final class WebViewContextMenuRegion extends StatelessWidget {
  const WebViewContextMenuRegion({
    super.key,
    required this.child,
    required this.onStandard,
    this.actions = const <WebViewContextMenuAction>[],
    this.standardEntries = WebViewContextMenuStandard.values,
  });

  /// The wrapped surface.
  final Widget child;

  /// Runs the chosen standard entry.
  final void Function(WebViewContextMenuStandard standard) onStandard;

  /// App-defined entries, appended after the standard ones.
  final List<WebViewContextMenuAction> actions;

  /// Which standard entries to show.
  final List<WebViewContextMenuStandard> standardEntries;

  Future<void> _showMenu(BuildContext context, Offset globalPosition) async {
    if (standardEntries.isEmpty && actions.isEmpty) return;
    final overlay = Overlay.of(context);
    final overlayBox = overlay.context.findRenderObject();
    if (overlayBox is! RenderBox) return;
    final selected = await _openMenu(
      overlay,
      overlayBox.globalToLocal(globalPosition),
      standardEntries,
      actions,
    );
    switch (selected) {
      case WebViewContextMenuStandard standard:
        onStandard(standard);
      case WebViewContextMenuAction action:
        action.onSelected();
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onSecondaryTapDown: (details) =>
          _showMenu(context, details.globalPosition),
      child: child,
    );
  }
}

/// One row of the menu: [label] with the [value] reported when it is chosen,
/// or a divider when [value] is null.
typedef _MenuRow = ({String label, Object? value});

/// Inserts the menu into [overlay] and resolves with the chosen entry, or
/// null when it is dismissed.
Future<Object?> _openMenu(
  OverlayState overlay,
  Offset position,
  List<WebViewContextMenuStandard> standardEntries,
  List<WebViewContextMenuAction> actions,
) {
  final selection = Completer<Object?>();
  final rows = <_MenuRow>[
    for (final standard in standardEntries)
      (label: webViewContextMenuLabel(standard), value: standard),
    if (standardEntries.isNotEmpty && actions.isNotEmpty)
      (label: '', value: null),
    for (final action in actions) (label: action.label, value: action),
  ];
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _WebViewContextMenuOverlay(
      position: position,
      rows: rows,
      onSelected: (value) {
        if (!selection.isCompleted) selection.complete(value);
      },
      onDismissed: () {
        if (!selection.isCompleted) selection.complete(null);
      },
    ),
  );
  overlay.insert(entry);
  return selection.future.whenComplete(() {
    if (entry.mounted) entry.remove();
  });
}

/// The full-overlay menu: a dismiss backdrop with the panel on top of it.
final class _WebViewContextMenuOverlay extends StatefulWidget {
  const _WebViewContextMenuOverlay({
    required this.position,
    required this.rows,
    required this.onSelected,
    required this.onDismissed,
  });

  final Offset position;
  final List<_MenuRow> rows;
  final ValueChanged<Object> onSelected;
  final VoidCallback onDismissed;

  @override
  State<_WebViewContextMenuOverlay> createState() =>
      _WebViewContextMenuOverlayState();
}

final class _WebViewContextMenuOverlayState
    extends State<_WebViewContextMenuOverlay> {
  final FocusNode _focusNode = FocusNode(debugLabel: 'webview context menu');
  FocusNode? _previousFocus;

  @override
  void initState() {
    super.initState();
    _previousFocus = FocusManager.instance.primaryFocus;
    // The web view keeps focus while the menu is open, so keys (Escape) would
    // still reach the page unless the menu takes focus explicitly.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    // The overlay can be disposed while the menu is open (route popped, app
    // teardown): settle the awaiting selection instead of leaving it dangling.
    widget.onDismissed();
    final previous = _previousFocus;
    if (previous != null && previous.context != null) previous.requestFocus();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      autofocus: true,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.escape): widget.onDismissed,
        },
        child: Focus(
          focusNode: _focusNode,
          child: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: widget.onDismissed,
                  onSecondaryTap: widget.onDismissed,
                  child: const SizedBox.expand(),
                ),
              ),
              Positioned.fill(
                child: CustomSingleChildLayout(
                  delegate: _WebViewContextMenuLayout(
                    position: widget.position,
                  ),
                  child: _WebViewContextMenuPanel(
                    rows: widget.rows,
                    onSelected: widget.onSelected,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Places the panel at the pointer, clamped inside the overlay so a menu
/// opened near an edge is never clipped or untappable.
final class _WebViewContextMenuLayout extends SingleChildLayoutDelegate {
  _WebViewContextMenuLayout({required this.position});

  final Offset position;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    return Offset(
      position.dx.clamp(8.0, math.max(8.0, size.width - childSize.width - 8.0)),
      position.dy.clamp(
        8.0,
        math.max(8.0, size.height - childSize.height - 8.0),
      ),
    );
  }

  @override
  bool shouldRelayout(_WebViewContextMenuLayout oldDelegate) =>
      oldDelegate.position != position;
}

/// The menu surface: one tappable row per entry, a divider between groups.
final class _WebViewContextMenuPanel extends StatelessWidget {
  const _WebViewContextMenuPanel({
    required this.rows,
    required this.onSelected,
  });

  final List<_MenuRow> rows;
  final ValueChanged<Object> onSelected;

  @override
  Widget build(BuildContext context) {
    // Follow the app brightness instead of flashing a light menu in a dark app.
    final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    final surface = dark ? const Color(0xFF2B2B2B) : const Color(0xFFFFFFFF);
    final foreground = dark ? const Color(0xFFF0F0F0) : const Color(0xFF1F1F1F);
    final highlight = dark ? const Color(0x24FFFFFF) : const Color(0x14000000);
    final divider = dark ? const Color(0x1FFFFFFF) : const Color(0x1F000000);
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 112, maxWidth: 320),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: surface,
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: DefaultTextStyle(
          style: TextStyle(color: foreground, fontSize: 14, height: 1.4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final row in rows)
                if (row.value case final value?)
                  _WebViewContextMenuItem(
                    label: row.label,
                    highlightColor: highlight,
                    onTap: () => onSelected(value),
                  )
                else
                  _WebViewContextMenuDivider(color: divider),
            ],
          ),
        ),
      ),
    );
  }
}

final class _WebViewContextMenuItem extends StatefulWidget {
  const _WebViewContextMenuItem({
    required this.label,
    required this.onTap,
    required this.highlightColor,
  });

  final String label;
  final VoidCallback onTap;
  final Color highlightColor;

  @override
  State<_WebViewContextMenuItem> createState() =>
      _WebViewContextMenuItemState();
}

final class _WebViewContextMenuItemState extends State<_WebViewContextMenuItem> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final highlighted = _hovered || _focused || _pressed;
    return Semantics(
      button: true,
      label: widget.label,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (value) => setState(() => _hovered = value),
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onTap();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          onTapDown: (_) => _setPressed(true),
          onTapUp: (_) => _setPressed(false),
          onTapCancel: () => _setPressed(false),
          child: ColoredBox(
            color: highlighted ? widget.highlightColor : const Color(0x00000000),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              child: ExcludeSemantics(child: Text(widget.label)),
            ),
          ),
        ),
      ),
    );
  }
}

final class _WebViewContextMenuDivider extends StatelessWidget {
  const _WebViewContextMenuDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      key: const ValueKey<String>('webview-context-menu-divider'),
      height: 1,
      child: ColoredBox(color: color),
    );
  }
}
