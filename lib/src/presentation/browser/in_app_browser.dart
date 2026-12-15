import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:zuraffa_flutter/zuraffa_flutter.dart';

import '../../domain/entities/browser_chrome_options/browser_chrome_options.dart';
import '../../domain/entities/navigation_state/navigation_state.dart';
import '../webview/webview_controller.dart';

/// How the in-app browser chrome is presented.
enum BrowserPresentationStyle { fullScreen, sheet, popover }

/// A custom action button in the in-app browser chrome.
final class BrowserAction {
  const BrowserAction({
    required this.id,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  /// The stable identity of the rendered button.
  final String id;

  /// The text shown when [icon] is null.
  final String label;

  /// The optional icon shown instead of [label].
  final IconData? icon;

  /// Runs when the button is tapped.
  final VoidCallback onPressed;
}

/// One entry of the in-app browser menu.
final class BrowserMenuItem {
  const BrowserMenuItem({
    required this.id,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  /// The stable identity of the rendered entry.
  final String id;

  /// The text of the entry.
  final String label;

  /// The optional leading icon.
  final IconData? icon;

  /// Runs when the entry is tapped.
  final VoidCallback onPressed;
}

/// An event reported by the in-app browser (FR-004).
sealed class BrowserEvent {
  const BrowserEvent();
}

/// The browser was opened.
final class BrowserOpened extends BrowserEvent {
  const BrowserOpened();
}

/// The browser was closed or dismissed.
final class BrowserClosed extends BrowserEvent {
  const BrowserClosed();
}

/// The page reported a new navigation state.
final class BrowserPageChanged extends BrowserEvent {
  const BrowserPageChanged(this.state);

  /// The state the page reported.
  final NavigationState state;
}

/// A browser surface over one [WebViewController].
///
/// Shows the live URL, title and progress from the controller's navigation
/// state, offers back/forward/reload/close, and honors optional
/// [BrowserChromeOptions]. The rendered web content is supplied as [surface]
/// (the embedded WebView), so this widget stays engine-agnostic.
final class InAppBrowser extends StatefulWidget {
  const InAppBrowser({
    super.key,
    required this.controller,
    this.chrome,
    this.surface,
    this.onShare,
    this.onCopy,
    this.onDismiss,
    this.actions = const <BrowserAction>[],
    this.menuItems = const <BrowserMenuItem>[],
    this.presentationStyle = BrowserPresentationStyle.fullScreen,
    this.onEvent,
  });

  /// The view this browser drives.
  final WebViewController controller;

  /// Optional chrome configuration.
  final BrowserChromeOptions? chrome;

  /// The web content area; defaults to an empty expanding box.
  final Widget? surface;

  /// Runs when the share action is tapped; the action renders only when the
  /// chrome options request it.
  final VoidCallback? onShare;

  /// Runs when the copy action is tapped; defaults to copying the live URL.
  final VoidCallback? onCopy;

  /// Runs when the dismiss button is tapped; the button renders only when it
  /// is set.
  final VoidCallback? onDismiss;

  /// Extra action buttons rendered in the chrome.
  final List<BrowserAction> actions;

  /// Entries of the browser menu; the menu renders only when it has entries.
  final List<BrowserMenuItem> menuItems;

  /// How the browser surface is presented.
  final BrowserPresentationStyle presentationStyle;

  /// Receives the browser's open, close and page events.
  final void Function(BrowserEvent event)? onEvent;

  @override
  State<InAppBrowser> createState() => _InAppBrowserState();
}

final class _InAppBrowserState extends State<InAppBrowser> {
  bool _menuOpen = false;
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    _checkUniqueIds();
    _navigationEffect = ZfaEffect(this, _onNavigation);
    widget.onEvent?.call(const BrowserOpened());
  }

  @override
  void didUpdateWidget(InAppBrowser oldWidget) {
    super.didUpdateWidget(oldWidget);
    _checkUniqueIds();
    if (!identical(oldWidget.controller, widget.controller)) {
      // The effect tracks the signal its callback reads, so it must be
      // re-created when the controller is swapped: reusing it would keep it
      // subscribed to the old controller's signal until that signal changed.
      _navigationEffect?.dispose();
      _navigationStarted = false;
      _navigationEffect = ZfaEffect(this, _onNavigation);
    }
  }

  /// Rejects duplicate ids before they become duplicate widget keys.
  void _checkUniqueIds() {
    _requireUniqueIds('BrowserAction', widget.actions.map((a) => a.id));
    _requireUniqueIds('BrowserMenuItem', widget.menuItems.map((i) => i.id));
  }

  static void _requireUniqueIds(String kind, Iterable<String> ids) {
    final seen = <String>{};
    for (final id in ids) {
      if (!seen.add(id)) {
        throw ArgumentError.value(
          id,
          'id',
          'Duplicate $kind id: every $kind needs a unique id',
        );
      }
    }
  }

  @override
  void dispose() {
    _navigationEffect?.dispose();
    _navigationEffect = null;
    super.dispose();
  }

  /// The effect subscribing this browser to the controller's navigation
  /// signal for the widget's lifetime.
  ZfaEffect? _navigationEffect;

  /// Whether the effect's first run (which fires on creation) is done.
  bool _navigationStarted = false;

  void _onNavigation() {
    final state = widget.controller.navigationState.value;
    if (!_navigationStarted) {
      _navigationStarted = true;
      return;
    }
    widget.onEvent?.call(BrowserPageChanged(state));
  }

  void _close() {
    if (_closed) return;
    _closed = true;
    widget.onEvent?.call(const BrowserClosed());
    unawaited(widget.controller.dispose());
  }

  void _dismiss() {
    if (_closed) return;
    try {
      widget.onDismiss?.call();
    } finally {
      _close();
    }
  }

  void _toggleMenu() => setState(() => _menuOpen = !_menuOpen);

  void _selectMenuItem(BrowserMenuItem item) {
    setState(() => _menuOpen = false);
    item.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    final chrome = widget.chrome;
    final foreground = Color(chrome?.foregroundColor ?? 0xFF000000);
    final content = Column(
      children: [
        if (chrome == null || chrome.showToolbar)
          ZfaSignalBuilder<NavigationState>(
            signal: widget.controller.navigationState,
            builder: (context, state) => _Toolbar(
              state: state,
              title: chrome?.title,
              foreground: foreground,
              showShareAction: chrome?.showShareAction ?? false,
              showCopyAction: chrome?.showCopyAction ?? false,
              actions: widget.actions,
              onShare: widget.onShare,
              onCopy: widget.onCopy,
              onMenu: widget.menuItems.isEmpty ? null : _toggleMenu,
              onDismiss: widget.onDismiss == null ? null : _dismiss,
              onBack: () => unawaited(widget.controller.goBack()),
              onForward: () => unawaited(widget.controller.goForward()),
              onReload: () => unawaited(widget.controller.reload()),
              onClose: _close,
            ),
          ),
        if (_menuOpen && widget.menuItems.isNotEmpty)
          _Menu(
            items: widget.menuItems,
            foreground: foreground,
            onSelected: _selectMenuItem,
          ),
        Expanded(child: widget.surface ?? const SizedBox.expand()),
      ],
    );
    return ColoredBox(
      color: Color(chrome?.backgroundColor ?? 0xFFFFFFFF),
      child: _present(content),
    );
  }

  Widget _present(Widget content) => switch (widget.presentationStyle) {
    BrowserPresentationStyle.fullScreen => content,
    BrowserPresentationStyle.sheet => Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ClipRRect(
          key: const ValueKey('browser-presentation-sheet'),
          borderRadius: BorderRadius.circular(16),
          child: _boundedSurface(maxWidth: 360, maxHeight: 480, child: content),
        ),
      ),
    ),
    BrowserPresentationStyle.popover => Align(
      alignment: Alignment.topRight,
      child: _boundedSurface(
        key: const ValueKey('browser-presentation-popover'),
        maxWidth: 320,
        maxHeight: 480,
        child: content,
      ),
    ),
  };

  /// Sizes [child] to the style's preferred box, clamped to the surface.
  ///
  /// A small phone or a large text scale shrinks the box instead of
  /// overflowing it.
  static Widget _boundedSurface({
    Key? key,
    required double maxWidth,
    required double maxHeight,
    required Widget child,
  }) => LayoutBuilder(
    key: key,
    builder: (context, constraints) {
      final width = constraints.maxWidth.isFinite
          ? math.min(maxWidth, constraints.maxWidth)
          : maxWidth;
      final height = constraints.maxHeight.isFinite
          ? math.min(maxHeight, constraints.maxHeight)
          : maxHeight;
      return SizedBox(width: width, height: height, child: child);
    },
  );
}

final class _Toolbar extends StatelessWidget {
  const _Toolbar({
    required this.state,
    required this.title,
    required this.foreground,
    required this.onBack,
    required this.onForward,
    required this.onReload,
    required this.onClose,
    this.actions = const <BrowserAction>[],
    this.showShareAction = false,
    this.showCopyAction = false,
    this.onShare,
    this.onCopy,
    this.onMenu,
    this.onDismiss,
  });

  final NavigationState state;
  final String? title;
  final Color foreground;
  final bool showShareAction;
  final bool showCopyAction;
  final List<BrowserAction> actions;
  final VoidCallback? onShare;
  final VoidCallback? onCopy;
  final VoidCallback? onMenu;
  final VoidCallback? onDismiss;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onReload;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final text = TextStyle(color: foreground, fontSize: 12);
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Action(
                id: 'browser-back',
                label: '<',
                onTap: state.canGoBack ? onBack : null,
                style: text,
              ),
              _Action(
                id: 'browser-forward',
                label: '>',
                onTap: state.canGoForward ? onForward : null,
                style: text,
              ),
              _Action(
                id: 'browser-reload',
                label: 'R',
                onTap: onReload,
                style: text,
              ),
              if (showShareAction)
                _Action(
                  id: 'browser-share',
                  label: 'S',
                  onTap: onShare,
                  style: text,
                ),
              if (showCopyAction)
                _Action(
                  id: 'browser-copy',
                  label: 'C',
                  onTap:
                      onCopy ??
                      () {
                        final url = state.url;
                        if (url != null) {
                          unawaited(
                            Clipboard.setData(
                              ClipboardData(text: url.toString()),
                            ),
                          );
                        }
                      },
                  style: text,
                ),
              for (final action in actions)
                _Action(
                  id: 'browser-action-${action.id}',
                  label: action.label,
                  icon: action.icon,
                  onTap: action.onPressed,
                  style: text,
                ),
              if (onMenu != null)
                _Action(
                  id: 'browser-menu',
                  label: 'M',
                  onTap: onMenu,
                  style: text,
                ),
              const Spacer(),
              if (onDismiss != null)
                _Action(
                  id: 'browser-dismiss',
                  label: 'D',
                  onTap: onDismiss,
                  style: text,
                ),
              _Action(
                id: 'browser-close',
                label: 'X',
                onTap: onClose,
                style: text,
              ),
            ],
          ),
          Text(title ?? state.title ?? '', style: text),
          Text(state.url?.toString() ?? '', style: text),
          Text('${(state.progress * 100).round()}%', style: text),
        ],
      ),
    );
  }
}

final class _Menu extends StatelessWidget {
  const _Menu({
    required this.items,
    required this.foreground,
    required this.onSelected,
  });

  final List<BrowserMenuItem> items;
  final Color foreground;
  final void Function(BrowserMenuItem item) onSelected;

  @override
  Widget build(BuildContext context) => Column(
    key: const ValueKey('browser-menu-panel'),
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final item in items)
        GestureDetector(
          key: ValueKey('browser-menu-item-${item.id}'),
          onTap: () => onSelected(item),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item.icon != null) ...[
                  Icon(item.icon, size: 16, color: foreground),
                  const SizedBox(width: 8),
                ],
                Text(
                  item.label,
                  style: TextStyle(color: foreground, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
    ],
  );
}

final class _Action extends StatelessWidget {
  const _Action({
    required this.id,
    required this.label,
    required this.onTap,
    required this.style,
    this.icon,
  });

  final String id;
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => GestureDetector(
    key: ValueKey(id),
    onTap: onTap,
    child: Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: icon == null
            ? Text(label, style: style)
            : Icon(icon, size: 16, color: style.color),
      ),
    ),
  );
}
