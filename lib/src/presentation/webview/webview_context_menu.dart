import 'package:material_ui/material_ui.dart';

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
    final overlay = Overlay.of(context).context.findRenderObject();
    if (overlay is! RenderBox) return;
    final selected = await showMenu<Object>(
      context: context,
      position: RelativeRect.fromRect(
        globalPosition & Size.zero,
        Offset.zero & overlay.size,
      ),
      items: <PopupMenuEntry<Object>>[
        for (final standard in standardEntries)
          PopupMenuItem<Object>(
            value: standard,
            child: Text(webViewContextMenuLabel(standard)),
          ),
        if (standardEntries.isNotEmpty && actions.isNotEmpty)
          const PopupMenuDivider(),
        for (final action in actions)
          PopupMenuItem<Object>(value: action, child: Text(action.label)),
      ],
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
