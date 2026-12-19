import 'dart:async';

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
final class _WebViewContextMenuOverlay extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onDismissed,
            onSecondaryTap: onDismissed,
            child: const SizedBox.expand(),
          ),
        ),
        CustomSingleChildLayout(
          delegate: _WebViewContextMenuLayout(position),
          child: _WebViewContextMenuPanel(rows: rows, onSelected: onSelected),
        ),
      ],
    );
  }
}

/// Puts the panel at the pointer, pulled back inside the overlay at an edge.
final class _WebViewContextMenuLayout extends SingleChildLayoutDelegate {
  const _WebViewContextMenuLayout(this.position);

  final Offset position;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final maxX = size.width > childSize.width
        ? size.width - childSize.width
        : 0.0;
    final maxY = size.height > childSize.height
        ? size.height - childSize.height
        : 0.0;
    return Offset(
      position.dx.clamp(0.0, maxX).toDouble(),
      position.dy.clamp(0.0, maxY).toDouble(),
    );
  }

  @override
  bool shouldRelayout(_WebViewContextMenuLayout oldDelegate) =>
      position != oldDelegate.position;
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
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 112, maxWidth: 320),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Color(0xFFFFFFFF),
          boxShadow: [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: DefaultTextStyle(
          style: const TextStyle(
            color: Color(0xFF1F1F1F),
            fontSize: 14,
            height: 1.4,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final row in rows)
                if (row.value case final value?)
                  _WebViewContextMenuItem(
                    label: row.label,
                    onTap: () => onSelected(value),
                  )
                else
                  const _WebViewContextMenuDivider(),
            ],
          ),
        ),
      ),
    );
  }
}

final class _WebViewContextMenuItem extends StatelessWidget {
  const _WebViewContextMenuItem({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}

final class _WebViewContextMenuDivider extends StatelessWidget {
  const _WebViewContextMenuDivider();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      key: ValueKey<String>('webview-context-menu-divider'),
      height: 1,
      child: ColoredBox(color: Color(0x1F000000)),
    );
  }
}
